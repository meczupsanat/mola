-- Yürüyüş yolu geçidinin (functions/yol) günlük sayacı. Her çağrı bir
-- artırır; geçit sınırı aşanı geri çevirir. Kayıtlar 7 günden eski
-- olunca silinir.
create table if not exists public.yol_istekleri (
  kullanici uuid not null references auth.users (id) on delete cascade,
  gun date not null default (now() at time zone 'Europe/Istanbul')::date,
  sayi int not null default 0,
  primary key (kullanici, gun)
);
alter table public.yol_istekleri enable row level security;

create or replace function public.yol_istegi_say()
returns int
language plpgsql
security definer
set search_path = public
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  yeni int;
begin
  if k is null then
    raise exception 'oturum yok';
  end if;
  delete from public.yol_istekleri where gun < bugun - 7 and kullanici = k;
  insert into public.yol_istekleri (kullanici, gun, sayi)
  values (k, bugun, 1)
  on conflict (kullanici, gun) do update set sayi = public.yol_istekleri.sayi + 1
  returning sayi into yeni;
  return yeni;
end;
$$;

revoke all on function public.yol_istegi_say() from public, anon;
grant execute on function public.yol_istegi_say() to authenticated;
