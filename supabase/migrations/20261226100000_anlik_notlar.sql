-- Şehrin nabzı: anlık notlar (Müslüm, 26 Aralık 2026). Gezgin bulunduğu
-- yerden kısa bir not bırakır. Tam konum saklanmaz ve gösterilmez: uygulama
-- notu en yakın MOLA yerine ya da semte bağlar, yalnız o yerin adı ve
-- noktası gelir. Not 140 karakter, anlık yayınlanır; her yerde son 50 not
-- kalır, en fazla 3 gün. Günlük sınır yok, iki not arasında 1 dakika.
-- Yorum yok; yalnız Teşekkür ve Doğru değil. Üç "Doğru değil" not solar.

create table if not exists public.anlik_notlar (
  id bigint generated always as identity primary key,
  kullanici uuid not null references auth.users (id) on delete cascade,
  sehir text not null check (sehir in ('gaziantep', 'istanbul', 'mersin')),
  yer_adi text not null check (char_length(yer_adi) between 1 and 120),
  enlem double precision not null check (enlem between -90 and 90),
  boylam double precision not null check (boylam between -180 and 180),
  metin text not null check (char_length(metin) between 1 and 140),
  olusturma timestamptz not null default now()
);
create index if not exists anlik_notlar_sehir on public.anlik_notlar (sehir, olusturma desc);
create index if not exists anlik_notlar_yer on public.anlik_notlar (sehir, yer_adi, olusturma desc);
alter table public.anlik_notlar enable row level security;
revoke all on public.anlik_notlar from anon, authenticated;

create table if not exists public.anlik_not_tepkileri (
  "not" bigint not null references public.anlik_notlar (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  tur text not null check (tur in ('tesekkur', 'yanlis')),
  primary key ("not", kullanici, tur)
);
alter table public.anlik_not_tepkileri enable row level security;
revoke all on public.anlik_not_tepkileri from anon, authenticated;

create or replace function public.anlik_not_yaz(
  p_sehir text, p_yer text, p_enlem double precision,
  p_boylam double precision, p_metin text
)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  m text := btrim(coalesce(p_metin, ''));
  y text := btrim(coalesce(p_yer, ''));
  yeni bigint;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if m = '' or char_length(m) > 140 then
    raise exception 'Not 1-140 karakter olmalı' using errcode = '22023';
  end if;
  if public.uygunsuz_mu(m) then
    raise exception 'Notta uygunsuz söz var' using errcode = '22023';
  end if;
  if exists (select 1 from public.anlik_notlar n
              where n.kullanici = k
                and n.olusturma > now() - interval '1 minute') then
    raise exception 'Biraz bekle' using errcode = '22023';
  end if;
  insert into public.anlik_notlar (kullanici, sehir, yer_adi, enlem, boylam, metin)
  values (k, p_sehir, y, p_enlem, p_boylam, m)
  returning id into yeni;
  -- Eskiler: 3 günü geçen ve bu yerdeki son 50'nin dışında kalan notlar.
  delete from public.anlik_notlar n where n.olusturma < now() - interval '3 days';
  delete from public.anlik_notlar n
   where n.sehir = p_sehir and n.yer_adi = y
     and n.id not in (
       select x.id from public.anlik_notlar x
        where x.sehir = p_sehir and x.yer_adi = y
        order by x.olusturma desc limit 50);
  return yeni;
end;
$$;
revoke all on function public.anlik_not_yaz(text, text, double precision, double precision, text) from public, anon;
grant execute on function public.anlik_not_yaz(text, text, double precision, double precision, text) to authenticated;

create or replace function public.anlik_notlar(p_sehir text)
returns table (
  id bigint, yer_adi text, enlem double precision, boylam double precision,
  metin text, olusturma timestamptz, tesekkur int, yanlis int,
  benim_tesekkur boolean, benim_yanlis boolean, benim boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select n.id, n.yer_adi, n.enlem, n.boylam, n.metin, n.olusturma,
         (select count(*) from public.anlik_not_tepkileri t
           where t."not" = n.id and t.tur = 'tesekkur')::int,
         (select count(*) from public.anlik_not_tepkileri t
           where t."not" = n.id and t.tur = 'yanlis')::int,
         exists (select 1 from public.anlik_not_tepkileri t
                  where t."not" = n.id and t.kullanici = auth.uid()
                    and t.tur = 'tesekkur'),
         exists (select 1 from public.anlik_not_tepkileri t
                  where t."not" = n.id and t.kullanici = auth.uid()
                    and t.tur = 'yanlis'),
         n.kullanici = auth.uid()
    from public.anlik_notlar n
   where n.sehir = p_sehir
     and n.olusturma > now() - interval '3 days'
   order by n.olusturma desc
   limit 150;
$$;
revoke all on function public.anlik_notlar(text) from public, anon;
grant execute on function public.anlik_notlar(text) to authenticated;

create or replace function public.anlik_not_tepki(p_not bigint, p_tur text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if p_tur not in ('tesekkur', 'yanlis') then
    raise exception 'Tepki türü yanlış' using errcode = '22023';
  end if;
  if exists (select 1 from public.anlik_notlar n where n.id = p_not and n.kullanici = k) then
    raise exception 'Kendi notuna tepki verilmez' using errcode = '22023';
  end if;
  delete from public.anlik_not_tepkileri t
   where t."not" = p_not and t.kullanici = k and t.tur = p_tur;
  if found then
    return false;
  end if;
  insert into public.anlik_not_tepkileri ("not", kullanici, tur) values (p_not, k, p_tur);
  return true;
end;
$$;
revoke all on function public.anlik_not_tepki(bigint, text) from public, anon;
grant execute on function public.anlik_not_tepki(bigint, text) to authenticated;
