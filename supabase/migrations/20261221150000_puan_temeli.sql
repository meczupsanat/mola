-- MOLA sunucu temeli: kullanıcılar ve puan hareketleri.
-- Puan sunucuda hesaplanır: uygulama yalnız "ne oldu" der (yürüdüm,
-- uğradım, keşfettim); kaç puan verileceğine ve günlük sınırlara burası
-- karar verir. Tablolara uygulamadan doğrudan yazılamaz.

-- Kullanıcılar --------------------------------------------------------------

create table public.kullanicilar (
  id uuid primary key references auth.users (id) on delete cascade,
  misafir boolean not null default true,
  olusturma timestamptz not null default now()
);

comment on table public.kullanicilar is
  'Her MOLA hesabı. Misafir = telefona bağlı, e-postası olmayan hesap.';

alter table public.kullanicilar enable row level security;

create policy "kendi kaydini gorur" on public.kullanicilar
  for select to authenticated
  using (id = (select auth.uid()));

revoke insert, update, delete on public.kullanicilar from anon, authenticated;
grant select on public.kullanicilar to authenticated;

create or replace function public.yeni_kullanici()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.kullanicilar (id, misafir)
  values (new.id, coalesce(new.is_anonymous, false))
  on conflict (id) do nothing;
  return new;
end;
$$;

create trigger mola_yeni_kullanici
  after insert on auth.users
  for each row execute function public.yeni_kullanici();

-- Misafir hesap e-postayla kalıcı olunca işaret güncellenir.
create or replace function public.kullanici_guncellendi()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.kullanicilar
     set misafir = coalesce(new.is_anonymous, false)
   where id = new.id;
  return new;
end;
$$;

create trigger mola_kullanici_guncellendi
  after update of is_anonymous on auth.users
  for each row execute function public.kullanici_guncellendi();

-- Puan hareketleri -----------------------------------------------------------

create table public.puan_hareketleri (
  id bigint generated always as identity primary key,
  kullanici uuid not null references auth.users (id) on delete cascade,
  tur text not null
    check (tur in ('yuruyus', 'ugrama', 'kalkis', 'hizli_kalkis', 'kesif', 'aktarim')),
  puan integer not null check (puan >= 0),
  mekan_id text,
  metre numeric,
  gun date not null default (now() at time zone 'Europe/Istanbul')::date,
  zaman timestamptz not null default now()
);

comment on table public.puan_hareketleri is
  'Kazanılan her puan. Yalnız puan_ekle işleviyle yazılır.';

create index puan_hareketleri_kullanici_gun
  on public.puan_hareketleri (kullanici, gun);

-- Her yere ilk uğrama puanı bir kez.
create unique index puan_ugrama_tek
  on public.puan_hareketleri (kullanici, mekan_id) where tur = 'ugrama';

-- Aynı yerin keşif puanı günde bir kez.
create unique index puan_kesif_gunde_tek
  on public.puan_hareketleri (kullanici, mekan_id, gun) where tur = 'kesif';

-- Telefonda biriken eski puanlar bir kez aktarılır.
create unique index puan_aktarim_tek
  on public.puan_hareketleri (kullanici) where tur = 'aktarim';

alter table public.puan_hareketleri enable row level security;

create policy "kendi puanlarini gorur" on public.puan_hareketleri
  for select to authenticated
  using (kullanici = (select auth.uid()));

revoke insert, update, delete on public.puan_hareketleri from anon, authenticated;
grant select on public.puan_hareketleri to authenticated;

-- Toplam -----------------------------------------------------------------------

create or replace function public.puan_toplam()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(sum(h.puan), 0)::integer
    from public.puan_hareketleri h
   where h.kullanici = auth.uid();
$$;

-- Puan ekleme --------------------------------------------------------------------
-- Kurallar uygulamadakiyle aynı (lib/durum/puanlar.dart,
-- lib/durum/hareketsizlik_puani.dart):
--   yürüyüş: 10 metre 1 puan; tek seferde en çok 5 km, günde en çok 40 km
--   uğrama: her yer için bir kez 50
--   kalkış: öneri haberinden sonra kalkıp yürüyene 100 ya da 150;
--           günde en çok 9, arada en az 20 dakika
--   hızlı kalkış: 50; günde kalkış sayısını geçemez
--   keşif: 300; aynı yer günde bir kez, günde en çok 10
--   aktarım: telefonda biriken eski puanlar, bir kez, en çok 50.000

create or replace function public.puan_ekle(
  p_tur text,
  p_mekan_id text default null,
  p_metre numeric default null,
  p_puan integer default null
)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  verilen integer := 0;
  metre numeric := null;
  gunluk numeric;
  sayi integer;
  sayi2 integer;
  son timestamptz;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;

  if p_tur = 'yuruyus' then
    if p_metre is null or p_metre <= 0 then
      return public.puan_toplam();
    end if;
    select coalesce(sum(h.metre), 0) into gunluk
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'yuruyus';
    metre := least(p_metre, 5000, greatest(0, 40000 - gunluk));
    verilen := floor(metre / 10);

  elsif p_tur = 'ugrama' then
    if p_mekan_id is null then
      raise exception 'Yer kimliği gerekli' using errcode = '22023';
    end if;
    verilen := 50;

  elsif p_tur = 'kalkis' then
    select count(*), max(h.zaman) into sayi, son
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'kalkis';
    if sayi < 9 and (son is null or now() - son >= interval '20 minutes') then
      verilen := case when p_puan = 150 then 150 else 100 end;
    end if;

  elsif p_tur = 'hizli_kalkis' then
    select count(*) filter (where h.tur = 'kalkis'),
           count(*) filter (where h.tur = 'hizli_kalkis')
      into sayi, sayi2
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun;
    if sayi2 < sayi then
      verilen := 50;
    end if;

  elsif p_tur = 'kesif' then
    if p_mekan_id is null then
      raise exception 'Yer kimliği gerekli' using errcode = '22023';
    end if;
    select count(*) into sayi
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'kesif';
    if sayi < 10 then
      verilen := 300;
    end if;

  elsif p_tur = 'aktarim' then
    verilen := least(greatest(coalesce(p_puan, 0), 0), 50000);

  else
    raise exception 'Bilinmeyen puan türü: %', p_tur using errcode = '22023';
  end if;

  if verilen > 0 then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id, metre, gun)
    values (k, p_tur, verilen, p_mekan_id, metre, bugun)
    on conflict do nothing;
  end if;

  return public.puan_toplam();
end;
$$;

revoke all on function public.puan_toplam() from public, anon;
revoke all on function public.puan_ekle(text, text, numeric, integer) from public, anon;
grant execute on function public.puan_toplam() to authenticated;
grant execute on function public.puan_ekle(text, text, numeric, integer) to authenticated;
revoke all on function public.yeni_kullanici() from public, anon, authenticated;
revoke all on function public.kullanici_guncellendi() from public, anon, authenticated;
