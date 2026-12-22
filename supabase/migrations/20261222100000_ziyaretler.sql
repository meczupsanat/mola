-- "Bugün buradaydılar": bir yerde birkaç dakika duran kişilerin günlük sayısı.
-- Yalnız hesap, yer kimliği ve gün tutulur; konum, saat ve ad tutulmaz.
-- Kayıtlar 7 günden eski olunca silinir. Satırları kimse okuyamaz; sayı
-- yalnız bugun_buradaydilar işleviyle ve en az 3 kişiyse verilir.

create table public.ziyaretler (
  kullanici uuid not null references auth.users (id) on delete cascade,
  mekan_id text not null check (char_length(mekan_id) between 1 and 80),
  gun date not null default (now() at time zone 'Europe/Istanbul')::date,
  primary key (mekan_id, gun, kullanici)
);

comment on table public.ziyaretler is
  'Kim hangi gün hangi yerde durdu. 7 gün tutulur; yalnız sayısı paylaşılır.';

create index ziyaretler_gun on public.ziyaretler (gun);

alter table public.ziyaretler enable row level security;
revoke all on public.ziyaretler from anon, authenticated;

create or replace function public.ziyaret_et(p_mekan_id text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  sayi integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if p_mekan_id is null or char_length(p_mekan_id) not between 1 and 80 then
    raise exception 'Yer kimliği gerekli' using errcode = '22023';
  end if;
  -- Bir hesap günde en çok 200 yere uğrayabilir.
  select count(*) into sayi
    from public.ziyaretler z
   where z.kullanici = k and z.gun = bugun;
  if sayi >= 200 then
    return;
  end if;
  insert into public.ziyaretler (kullanici, mekan_id, gun)
  values (k, p_mekan_id, bugun)
  on conflict do nothing;
  delete from public.ziyaretler z where z.gun < bugun - 7;
end;
$$;

create or replace function public.bugun_buradaydilar(p_mekan_id text)
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select case when c >= 3 then c else 0 end
    from (
      select count(*)::integer as c
        from public.ziyaretler z
       where z.mekan_id = p_mekan_id
         and z.gun = (now() at time zone 'Europe/Istanbul')::date
    ) s;
$$;

revoke all on function public.ziyaret_et(text) from public, anon;
revoke all on function public.bugun_buradaydilar(text) from public, anon;
grant execute on function public.ziyaret_et(text) to authenticated;
grant execute on function public.bugun_buradaydilar(text) to authenticated;
