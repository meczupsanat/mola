-- Onay ekranı (Müslüm, 24 Aralık 2026: "26 dediğin gibi olabilir").
-- Yalnız yönetici kodunu bilen telefon yönetici olur. Kodun kendisi hiçbir
-- yerde durmaz: GitHub'daki YONETICI_KODU sırrından sunucu iş akışı
-- yonetici_kodu_ayarla ile şifrelenmiş özetini yazar.
-- Yönetici, izinli bildirim fotoğraflarını görür; onaylanan fotoğraf yerin
-- sayfasında görünür ve gönderene 100 puan yazılır.

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.yonetim_ayari (
  tek boolean primary key default true check (tek),
  kod_ozeti text not null
);
alter table public.yonetim_ayari enable row level security;
revoke all on public.yonetim_ayari from anon, authenticated;

create table if not exists public.yoneticiler (
  kullanici uuid primary key references auth.users (id) on delete cascade,
  zaman timestamptz not null default now()
);
alter table public.yoneticiler enable row level security;
revoke all on public.yoneticiler from anon, authenticated;

create table if not exists public.yonetici_denemeleri (
  id bigint generated always as identity primary key,
  kullanici uuid not null references auth.users (id) on delete cascade,
  zaman timestamptz not null default now()
);
alter table public.yonetici_denemeleri enable row level security;
revoke all on public.yonetici_denemeleri from anon, authenticated;

-- Yalnız sunucu iş akışı (servis anahtarıyla) çağırır.
create or replace function public.yonetici_kodu_ayarla(p_kod text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if char_length(coalesce(p_kod, '')) < 8 then
    raise exception 'Yönetici kodu en az 8 karakter olmalı';
  end if;
  insert into public.yonetim_ayari (tek, kod_ozeti)
  values (true, extensions.crypt(p_kod, extensions.gen_salt('bf', 10)))
  on conflict (tek) do update set kod_ozeti = excluded.kod_ozeti
  where extensions.crypt(p_kod, public.yonetim_ayari.kod_ozeti)
        <> public.yonetim_ayari.kod_ozeti;
end;
$$;
revoke all on function public.yonetici_kodu_ayarla(text) from public, anon, authenticated;

create or replace function public.yonetici_mi()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.yoneticiler y where y.kullanici = auth.uid());
$$;
revoke all on function public.yonetici_mi() from public, anon;
grant execute on function public.yonetici_mi() to authenticated;

-- Kod doğruysa bu hesap yönetici olur. Bir hesap saatte en çok 5 deneme yapar.
create or replace function public.yonetici_ol(p_kod text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  ozet text;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if (select count(*) from public.yonetici_denemeleri d
       where d.kullanici = k and d.zaman > now() - interval '1 hour') >= 5 then
    raise exception 'Çok fazla deneme; bir saat sonra yeniden dene' using errcode = '22023';
  end if;
  insert into public.yonetici_denemeleri (kullanici) values (k);
  select a.kod_ozeti into ozet from public.yonetim_ayari a where a.tek;
  if ozet is null or extensions.crypt(coalesce(p_kod, ''), ozet) <> ozet then
    return false;
  end if;
  insert into public.yoneticiler (kullanici) values (k) on conflict do nothing;
  delete from public.yonetici_denemeleri d where d.kullanici = k;
  return true;
end;
$$;
revoke all on function public.yonetici_ol(text) from public, anon;
grant execute on function public.yonetici_ol(text) to authenticated;

-- Fotoğraf kararları.
alter table public.geri_bildirimler
  add column if not exists foto_durum text not null default 'bekliyor'
    check (foto_durum in ('bekliyor', 'onaylandi', 'reddedildi'));

create table if not exists public.onayli_fotograflar (
  yol text primary key,
  bildirim bigint not null references public.geri_bildirimler (id) on delete cascade,
  mekan_id text not null,
  zaman timestamptz not null default now()
);
create index if not exists onayli_fotograflar_mekan on public.onayli_fotograflar (mekan_id, zaman desc);
alter table public.onayli_fotograflar enable row level security;
revoke all on public.onayli_fotograflar from anon, authenticated;

alter table public.puan_hareketleri
  drop constraint if exists puan_hareketleri_tur_check;
alter table public.puan_hareketleri
  add constraint puan_hareketleri_tur_check
  check (tur in ('yuruyus', 'ugrama', 'kalkis', 'hizli_kalkis', 'kesif',
                 'aktarim', 'rota_yuruyus', 'katki'));

-- Yönetici bütün bildirim fotoğraflarını görebilir (imzalı adres için).
drop policy if exists "bildirim fotografi yonetici okur" on storage.objects;
create policy "bildirim fotografi yonetici okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'bildirim-fotograflari'
    and exists (select 1 from public.yoneticiler y where y.kullanici = auth.uid())
  );

-- Onaylanmış fotoğrafı herkes görebilir.
drop policy if exists "onayli fotograf herkes okur" on storage.objects;
create policy "onayli fotograf herkes okur"
  on storage.objects for select to anon, authenticated
  using (
    bucket_id = 'bildirim-fotograflari'
    and exists (select 1 from public.onayli_fotograflar o where o.yol = name)
  );

-- Onay bekleyen, gönderenin izin verdiği fotoğraflı bildirimler.
create or replace function public.onay_bekleyen_fotograflar()
returns table (
  id bigint, tur text, mekan_id text, mekan_adi text, "not" text,
  fotograflar text[], zaman timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return query
    select g.id, g.tur, g.mekan_id, g.mekan_adi, g."not", g.fotograflar, g.zaman
      from public.geri_bildirimler g
     where g.foto_izni and g.foto_durum = 'bekliyor'
       and coalesce(array_length(g.fotograflar, 1), 0) > 0
     order by g.zaman
     limit 50;
end;
$$;
revoke all on function public.onay_bekleyen_fotograflar() from public, anon;
grant execute on function public.onay_bekleyen_fotograflar() to authenticated;

-- p_secilenler: onaylanan fotoğrafların yolları (boşsa ret).
create or replace function public.foto_karar(p_id bigint, p_secilenler text[])
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  b public.geri_bildirimler%rowtype;
  secilen text[];
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  select * into b from public.geri_bildirimler g where g.id = p_id for update;
  if b.id is null or b.foto_durum <> 'bekliyor' then
    return;
  end if;
  select coalesce(array_agg(f), '{}') into secilen
    from unnest(coalesce(p_secilenler, '{}')) f
   where f = any (b.fotograflar);
  if coalesce(array_length(secilen, 1), 0) = 0 or b.mekan_id is null then
    update public.geri_bildirimler set foto_durum = 'reddedildi' where id = p_id;
    return;
  end if;
  update public.geri_bildirimler set foto_durum = 'onaylandi' where id = p_id;
  insert into public.onayli_fotograflar (yol, bildirim, mekan_id)
    select f, b.id, b.mekan_id from unnest(secilen) f
  on conflict do nothing;
  if b.kullanici is not null then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
    values (b.kullanici, 'katki', 100, b.mekan_id);
  end if;
end;
$$;
revoke all on function public.foto_karar(bigint, text[]) from public, anon;
grant execute on function public.foto_karar(bigint, text[]) to authenticated;

-- Bir yerin onaylı fotoğrafları, en yeni önce.
create or replace function public.mekan_fotograflari(p_mekan_id text)
returns text[]
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(array_agg(yol order by zaman desc), '{}')
    from (select o.yol, o.zaman from public.onayli_fotograflar o
           where o.mekan_id = p_mekan_id order by o.zaman desc limit 12) s;
$$;
revoke all on function public.mekan_fotograflari(text) from public;
grant execute on function public.mekan_fotograflari(text) to anon, authenticated;
