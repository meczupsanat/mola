-- Yerel anlatım yerleri (Müslüm, 24 Aralık 2026; madde 28 ve paylaşım
-- kararları). Bir gezgin, yazılı kaynağı olmayan ama yerel halkın bildiği bir
-- yeri, o yerdeyken anlatır. Başka 3 kişi "Burayı biliyorum" deyince
-- yöneticinin onay ekranına düşer; onaylanınca şehrin sayfasında herkes
-- görür. Puan: onaylanan yer 100 (anlatana), doğrulama 20 (onaydan sonra,
-- doğrulayan her kişiye).

create table if not exists public.yerel_yerler (
  id bigint generated always as identity primary key,
  kullanici uuid references auth.users (id) on delete cascade,
  sehir text not null check (char_length(sehir) <= 40),
  ad text not null check (char_length(ad) between 3 and 80),
  anlatim text not null check (char_length(anlatim) between 20 and 1000),
  enlem numeric not null check (enlem between -90 and 90),
  boylam numeric not null check (boylam between -180 and 180),
  durum text not null default 'dogrulama'
    check (durum in ('dogrulama', 'onay', 'onaylandi', 'reddedildi', 'gizli')),
  zaman timestamptz not null default now()
);
create index if not exists yerel_yerler_sehir on public.yerel_yerler (sehir, durum);
alter table public.yerel_yerler enable row level security;
revoke all on public.yerel_yerler from anon, authenticated;

create table if not exists public.yerel_yer_dogrulamalari (
  yer bigint not null references public.yerel_yerler (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  zaman timestamptz not null default now(),
  primary key (yer, kullanici)
);
alter table public.yerel_yer_dogrulamalari enable row level security;
revoke all on public.yerel_yer_dogrulamalari from anon, authenticated;

create table if not exists public.yerel_yer_sikayetleri (
  yer bigint not null references public.yerel_yerler (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  primary key (yer, kullanici)
);
alter table public.yerel_yer_sikayetleri enable row level security;
revoke all on public.yerel_yer_sikayetleri from anon, authenticated;

alter table public.puan_hareketleri
  drop constraint if exists puan_hareketleri_tur_check;
alter table public.puan_hareketleri
  add constraint puan_hareketleri_tur_check
  check (tur in ('yuruyus', 'ugrama', 'kalkis', 'hizli_kalkis', 'kesif',
                 'aktarim', 'rota_yuruyus', 'katki', 'dogrulama'));

create or replace function public.yerel_yer_oner(
  p_sehir text, p_ad text, p_anlatim text, p_enlem numeric, p_boylam numeric
)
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
  if public.uygunsuz_mu(p_ad) or public.uygunsuz_mu(p_anlatim) then
    raise exception 'Uygunsuz söz var' using errcode = '22023';
  end if;
  if (select count(*) from public.yerel_yerler y
       where y.kullanici = k and y.zaman > now() - interval '1 day') >= 5 then
    raise exception 'Bugün için sınır doldu' using errcode = '22023';
  end if;
  insert into public.yerel_yerler (kullanici, sehir, ad, anlatim, enlem, boylam)
  values (k, p_sehir, btrim(p_ad), btrim(p_anlatim), p_enlem, p_boylam)
  returning id into yeni;
  return yeni;
end;
$$;
revoke all on function public.yerel_yer_oner(text, text, text, numeric, numeric) from public, anon;
grant execute on function public.yerel_yer_oner(text, text, text, numeric, numeric) to authenticated;

-- Şehrin onaylı yerleri ve doğrulama bekleyenleri (anlatanın kim olduğu
-- gösterilmez; "benim" ve "dogruladim" yalnız bu hesap için).
create or replace function public.sehir_yerel_yerleri(p_sehir text)
returns table (
  id bigint, ad text, anlatim text, enlem numeric, boylam numeric,
  durum text, dogrulama integer, benim boolean, dogruladim boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select y.id, y.ad, y.anlatim, y.enlem, y.boylam, y.durum,
         (select count(*) from public.yerel_yer_dogrulamalari d where d.yer = y.id)::integer,
         y.kullanici = auth.uid(),
         exists (select 1 from public.yerel_yer_dogrulamalari d
                  where d.yer = y.id and d.kullanici = auth.uid())
    from public.yerel_yerler y
   where y.sehir = p_sehir and y.durum in ('dogrulama', 'onay', 'onaylandi')
   order by (y.durum = 'onaylandi') desc, y.zaman desc
   limit 100;
$$;
revoke all on function public.sehir_yerel_yerleri(text) from public, anon;
grant execute on function public.sehir_yerel_yerleri(text) to authenticated;

create or replace function public.yerel_yer_dogrula(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  y public.yerel_yerler%rowtype;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  select * into y from public.yerel_yerler where id = p_id for update;
  if y.id is null or y.durum <> 'dogrulama' or y.kullanici = k then
    return;
  end if;
  insert into public.yerel_yer_dogrulamalari (yer, kullanici) values (p_id, k)
  on conflict do nothing;
  if (select count(*) from public.yerel_yer_dogrulamalari d where d.yer = p_id) >= 3 then
    update public.yerel_yerler set durum = 'onay' where id = p_id;
  end if;
end;
$$;
revoke all on function public.yerel_yer_dogrula(bigint) from public, anon;
grant execute on function public.yerel_yer_dogrula(bigint) to authenticated;

create or replace function public.yerel_yer_sikayet(p_id bigint)
returns void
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
  insert into public.yerel_yer_sikayetleri (yer, kullanici) values (p_id, k)
  on conflict do nothing;
  if (select count(*) from public.yerel_yer_sikayetleri s where s.yer = p_id) >= 3 then
    update public.yerel_yerler set durum = 'gizli' where id = p_id and durum <> 'reddedildi';
  end if;
end;
$$;
revoke all on function public.yerel_yer_sikayet(bigint) from public, anon;
grant execute on function public.yerel_yer_sikayet(bigint) to authenticated;

-- Yönetici: 3 doğrulamayı geçenler ve şikâyetle gizlenenler.
create or replace function public.onay_bekleyen_yerel_yerler()
returns table (
  id bigint, sehir text, ad text, anlatim text, enlem numeric, boylam numeric,
  durum text, dogrulama integer, sikayet integer, zaman timestamptz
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
    select y.id, y.sehir, y.ad, y.anlatim, y.enlem, y.boylam, y.durum,
           (select count(*) from public.yerel_yer_dogrulamalari d where d.yer = y.id)::integer,
           (select count(*) from public.yerel_yer_sikayetleri s where s.yer = y.id)::integer,
           y.zaman
      from public.yerel_yerler y
     where y.durum in ('onay', 'gizli')
     order by y.zaman
     limit 50;
end;
$$;
revoke all on function public.onay_bekleyen_yerel_yerler() from public, anon;
grant execute on function public.onay_bekleyen_yerel_yerler() to authenticated;

create or replace function public.yerel_yer_karar(p_id bigint, p_onay boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  y public.yerel_yerler%rowtype;
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  select * into y from public.yerel_yerler where id = p_id for update;
  if y.id is null or y.durum not in ('onay', 'gizli') then
    return;
  end if;
  if not p_onay then
    update public.yerel_yerler set durum = 'reddedildi' where id = p_id;
    return;
  end if;
  update public.yerel_yerler set durum = 'onaylandi' where id = p_id;
  if y.kullanici is not null then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
    values (y.kullanici, 'katki', 100, 'yerel-' || p_id);
  end if;
  insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
    select d.kullanici, 'dogrulama', 20, 'yerel-' || p_id
      from public.yerel_yer_dogrulamalari d where d.yer = p_id;
end;
$$;
revoke all on function public.yerel_yer_karar(bigint, boolean) from public, anon;
grant execute on function public.yerel_yer_karar(bigint, boolean) to authenticated;
