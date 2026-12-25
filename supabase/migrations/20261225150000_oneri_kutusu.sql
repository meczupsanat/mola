-- Öneri kutusu (Müslüm, 25 Aralık 2026). Kullanıcılar MOLA ile ilgili her
-- şeyi önerebilir ve önerisini kendisi 30 günlük oylamaya açar. Geçmesi
-- için: oy verenlerin üçte ikisi "evet" ve en az 50 oy ya da son 30 günün
-- aktif kullanıcılarının %10'u (hangisi büyükse). Geçen öneri MOLA
-- ekibinin değerlendirmesine gelir; son karar ekipte. Yapılan önerinin
-- sahibine 100 puan.

create table if not exists public.oneriler (
  id bigint generated always as identity primary key,
  kullanici uuid references auth.users (id) on delete cascade,
  baslik text not null check (char_length(baslik) between 5 and 80),
  aciklama text not null default '' check (char_length(aciklama) <= 600),
  durum text not null default 'oylamada'
    check (durum in ('oylamada', 'gecti', 'gecmedi', 'yapiliyor', 'yapildi',
                     'yapilmayacak', 'gizli')),
  oylama_bitis timestamptz not null default now() + interval '30 days',
  esik integer,
  karar_notu text check (char_length(karar_notu) <= 300),
  zaman timestamptz not null default now()
);
create index if not exists oneriler_durum on public.oneriler (durum, zaman desc);
alter table public.oneriler enable row level security;
revoke all on public.oneriler from anon, authenticated;

create table if not exists public.oneri_kutusu_oylari (
  oneri bigint not null references public.oneriler (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  deger smallint not null check (deger in (-1, 1)),
  zaman timestamptz not null default now(),
  primary key (oneri, kullanici)
);
alter table public.oneri_kutusu_oylari enable row level security;
revoke all on public.oneri_kutusu_oylari from anon, authenticated;

-- Son 30 günde puan kazanan (yürüyen, uğrayan, keşfeden) hesap sayısı.
create or replace function public.aktif_kullanici_sayisi()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select count(distinct p.kullanici)::integer
    from public.puan_hareketleri p
   where p.zaman > now() - interval '30 days';
$$;
revoke all on function public.aktif_kullanici_sayisi() from public, anon, authenticated;

create or replace function public.oneri_esigi()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select greatest(50, ceil(public.aktif_kullanici_sayisi() * 0.10)::integer);
$$;
revoke all on function public.oneri_esigi() from public, anon, authenticated;

-- Süresi biten oylamaları sonuçlandırır (okunurken çağrılır).
create or replace function public.oneri_sonuclari_isle()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_esik integer := public.oneri_esigi();
begin
  update public.oneriler o
     set esik = v_esik,
         durum = case
           when (select count(*) from public.oneri_kutusu_oylari v where v.oneri = o.id) >= v_esik
            and 3 * (select count(*) from public.oneri_kutusu_oylari v
                      where v.oneri = o.id and v.deger = 1)
                >= 2 * (select count(*) from public.oneri_kutusu_oylari v where v.oneri = o.id)
           then 'gecti' else 'gecmedi' end
   where o.durum = 'oylamada' and o.oylama_bitis <= now();
end;
$$;
revoke all on function public.oneri_sonuclari_isle() from public, anon, authenticated;

create or replace function public.oneri_yaz(p_baslik text, p_aciklama text)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  yeni bigint;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if public.uygunsuz_mu(p_baslik) or public.uygunsuz_mu(p_aciklama) then
    raise exception 'Öneride uygunsuz söz var' using errcode = '22023';
  end if;
  -- Kişi başı 30 günde en çok 3 öneri.
  if (select count(*) from public.oneriler o
       where o.kullanici = k and o.zaman > now() - interval '30 days') >= 3 then
    raise exception 'Öneri sınırı' using errcode = '22023';
  end if;
  insert into public.oneriler (kullanici, baslik, aciklama)
  values (k, btrim(p_baslik), btrim(coalesce(p_aciklama, '')))
  returning id into yeni;
  return yeni;
end;
$$;
revoke all on function public.oneri_yaz(text, text) from public, anon;
grant execute on function public.oneri_yaz(text, text) to authenticated;

create or replace function public.oneri_kutusu_oyla(p_id bigint, p_deger integer)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  o public.oneriler%rowtype;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  select * into o from public.oneriler where id = p_id;
  if o.id is null or o.durum <> 'oylamada' or o.oylama_bitis <= now()
     or o.kullanici = k then
    return;
  end if;
  if p_deger = 0 then
    delete from public.oneri_kutusu_oylari v where v.oneri = p_id and v.kullanici = k;
    return;
  end if;
  insert into public.oneri_kutusu_oylari (oneri, kullanici, deger)
  values (p_id, k, case when p_deger > 0 then 1 else -1 end)
  on conflict (oneri, kullanici) do update set deger = excluded.deger, zaman = now();
end;
$$;
revoke all on function public.oneri_kutusu_oyla(bigint, integer) from public, anon;
grant execute on function public.oneri_kutusu_oyla(bigint, integer) to authenticated;

create or replace function public.oneri_kutusu()
returns table (
  id bigint, baslik text, aciklama text, durum text, oylama_bitis timestamptz,
  evet integer, hayir integer, esik integer, oyum smallint, benim boolean,
  karar_notu text
)
language plpgsql
security definer
set search_path = ''
as $$
declare
  guncel integer;
begin
  perform public.oneri_sonuclari_isle();
  guncel := public.oneri_esigi();
  return query
  select o.id, o.baslik, o.aciklama, o.durum, o.oylama_bitis,
         (select count(*) from public.oneri_kutusu_oylari v where v.oneri = o.id and v.deger = 1)::integer,
         (select count(*) from public.oneri_kutusu_oylari v where v.oneri = o.id and v.deger = -1)::integer,
         coalesce(o.esik, guncel),
         (select v.deger from public.oneri_kutusu_oylari v where v.oneri = o.id and v.kullanici = auth.uid()),
         o.kullanici = auth.uid(),
         o.karar_notu
    from public.oneriler o
   where o.durum <> 'gizli'
   order by (o.durum = 'oylamada') desc, o.zaman desc
   limit 200;
end;
$$;
revoke all on function public.oneri_kutusu() from public;
grant execute on function public.oneri_kutusu() to anon, authenticated;

-- Yönetici kararı. 'yapildi' olunca önerene bir kez 100 puan.
create or replace function public.oneri_karar(p_id bigint, p_durum text, p_not text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  o public.oneriler%rowtype;
begin
  if not exists (select 1 from public.yoneticiler y where y.kullanici = auth.uid()) then
    raise exception 'Yetki yok' using errcode = '42501';
  end if;
  if p_durum not in ('yapiliyor', 'yapildi', 'yapilmayacak', 'gizli') then
    raise exception 'Geçersiz durum' using errcode = '22023';
  end if;
  select * into o from public.oneriler where id = p_id for update;
  if o.id is null then
    return;
  end if;
  update public.oneriler
     set durum = p_durum, karar_notu = nullif(btrim(coalesce(p_not, '')), '')
   where id = p_id;
  if p_durum = 'yapildi' and o.durum <> 'yapildi' and o.kullanici is not null then
    insert into public.puan_hareketleri (kullanici, tur, puan)
    values (o.kullanici, 'katki', 100);
  end if;
end;
$$;
revoke all on function public.oneri_karar(bigint, text, text) from public, anon;
grant execute on function public.oneri_karar(bigint, text, text) to authenticated;
