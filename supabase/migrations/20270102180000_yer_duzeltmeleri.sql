-- "Ben buradayım, yerini düzelt" (Müslüm, 2 Ocak 2027). Yerin başında duran
-- kullanıcı, haritada yanlış duran bir MOLA yerinin doğru noktasını önerir.
-- Harita yalnız yönetici onaylayınca değişir; aramadan gelen yerlere
-- (MOLA'nın listesinde olmayanlara) öneri yapılamaz, çünkü düğme yalnız yer
-- sayfasında durur. Konum yalnız kullanıcı düğmeye basıp onaylayınca gönderilir.

create table if not exists public.yer_duzeltmeleri (
  id bigint generated always as identity primary key,
  kullanici uuid references auth.users (id) on delete set null,
  mekan_id text not null check (char_length(mekan_id) between 1 and 80),
  mekan_adi text not null check (char_length(mekan_adi) between 1 and 200),
  enlem numeric(8, 5) not null check (enlem between 35 and 43),
  boylam numeric(8, 5) not null check (boylam between 25 and 46),
  eski_enlem numeric(8, 5) not null check (eski_enlem between 35 and 43),
  eski_boylam numeric(8, 5) not null check (eski_boylam between 25 and 46),
  metre integer not null check (metre between 20 and 2000),
  durum text not null default 'bekliyor'
    check (durum in ('bekliyor', 'onaylandi', 'reddedildi', 'eski')),
  zaman timestamptz not null default now()
);
create unique index if not exists yer_duzeltmeleri_tek_bekleyen
  on public.yer_duzeltmeleri (mekan_id, kullanici) where durum = 'bekliyor';
create unique index if not exists yer_duzeltmeleri_tek_onayli
  on public.yer_duzeltmeleri (mekan_id) where durum = 'onaylandi';
alter table public.yer_duzeltmeleri enable row level security;
revoke all on public.yer_duzeltmeleri from anon, authenticated;

-- Hesabını silen kullanıcının bekleyen önerisi de silinir; onaylanmış yerin
-- noktası kalır, kimin önerdiği kalmaz.
create or replace function public.yer_duzeltme_sahipsiz()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  delete from public.yer_duzeltmeleri
   where id = new.id and durum <> 'onaylandi';
  return null;
end;
$$;
revoke all on function public.yer_duzeltme_sahipsiz() from public, anon, authenticated;
drop trigger if exists yer_duzeltme_sahipsiz on public.yer_duzeltmeleri;
create trigger yer_duzeltme_sahipsiz
  after update of kullanici on public.yer_duzeltmeleri
  for each row when (new.kullanici is null)
  execute function public.yer_duzeltme_sahipsiz();

create or replace function public.yer_duzelt_oner(
  p_mekan_id text, p_mekan_adi text,
  p_enlem numeric, p_boylam numeric,
  p_eski_enlem numeric, p_eski_boylam numeric
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  m double precision;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  -- Kısa uzaklıkta düz hesap yeter.
  m := sqrt(
    power((p_enlem - p_eski_enlem)::double precision * 111320, 2) +
    power((p_boylam - p_eski_boylam)::double precision * 111320
          * cos(radians(p_eski_enlem::double precision)), 2));
  if m is null or m < 20 or m > 2000 then
    raise exception 'Uzaklık uygun değil' using errcode = '22023';
  end if;
  if (select count(*) from public.yer_duzeltmeleri y
       where y.kullanici = k and y.zaman > now() - interval '1 day') >= 20 then
    raise exception 'Bugün için sınır doldu' using errcode = '22023';
  end if;
  insert into public.yer_duzeltmeleri
    (kullanici, mekan_id, mekan_adi, enlem, boylam, eski_enlem, eski_boylam, metre)
  values (k, p_mekan_id, left(p_mekan_adi, 200), p_enlem, p_boylam,
          p_eski_enlem, p_eski_boylam, round(m))
  on conflict (mekan_id, kullanici) where durum = 'bekliyor'
  do update set enlem = excluded.enlem, boylam = excluded.boylam,
                eski_enlem = excluded.eski_enlem,
                eski_boylam = excluded.eski_boylam,
                metre = excluded.metre, zaman = now();
end;
$$;
revoke all on function public.yer_duzelt_oner(text, text, numeric, numeric, numeric, numeric)
  from public, anon;
grant execute on function public.yer_duzelt_oner(text, text, numeric, numeric, numeric, numeric)
  to authenticated;

-- Yalnız yönetici görür; aynı yer için kaç kişinin önerdiği de yazar.
create or replace function public.yer_duzeltme_kuyrugu()
returns table (
  id bigint, mekan_id text, mekan_adi text, enlem numeric, boylam numeric,
  eski_enlem numeric, eski_boylam numeric, metre integer, kisi bigint,
  zaman timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if public.yonetici_mi() is not true then
    raise exception 'Yetki yok' using errcode = '42501';
  end if;
  return query
    select y.id, y.mekan_id, y.mekan_adi, y.enlem, y.boylam,
           y.eski_enlem, y.eski_boylam, y.metre,
           (select count(*) from public.yer_duzeltmeleri x
             where x.mekan_id = y.mekan_id and x.durum = 'bekliyor'),
           y.zaman
      from public.yer_duzeltmeleri y
     where y.durum = 'bekliyor'
     order by y.mekan_id, y.zaman desc
     limit 100;
end;
$$;
revoke all on function public.yer_duzeltme_kuyrugu() from public, anon;
grant execute on function public.yer_duzeltme_kuyrugu() to authenticated;

create or replace function public.yer_duzeltme_karar(p_id bigint, p_onay boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  yer text;
begin
  if public.yonetici_mi() is not true then
    raise exception 'Yetki yok' using errcode = '42501';
  end if;
  select y.mekan_id into yer from public.yer_duzeltmeleri y
   where y.id = p_id and y.durum = 'bekliyor' for update;
  if yer is null then
    return;
  end if;
  if p_onay is not true then
    update public.yer_duzeltmeleri set durum = 'reddedildi' where id = p_id;
    return;
  end if;
  -- Önceki onaylı nokta ve aynı yerin öbür önerileri düşer.
  update public.yer_duzeltmeleri set durum = 'eski'
   where mekan_id = yer and id <> p_id and durum in ('onaylandi', 'bekliyor');
  update public.yer_duzeltmeleri set durum = 'onaylandi' where id = p_id;
end;
$$;
revoke all on function public.yer_duzeltme_karar(bigint, boolean) from public, anon;
grant execute on function public.yer_duzeltme_karar(bigint, boolean) to authenticated;

-- Onaylı noktalar; uygulama açılışta uygular.
create or replace function public.yer_duzeltmeleri_oku()
returns table (
  mekan_id text, enlem numeric, boylam numeric,
  eski_enlem numeric, eski_boylam numeric
)
language sql
stable
security definer
set search_path = ''
as $$
  select y.mekan_id, y.enlem, y.boylam, y.eski_enlem, y.eski_boylam
    from public.yer_duzeltmeleri y
   where y.durum = 'onaylandi' and auth.uid() is not null
   limit 2000;
$$;
revoke all on function public.yer_duzeltmeleri_oku() from public, anon;
grant execute on function public.yer_duzeltmeleri_oku() to authenticated;
