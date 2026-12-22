-- Topluluk yer önerisi ve yer hakkında geri bildirim.
-- Kullanıcılar menüden ya da yer sayfasından eksik yer, yanlış bilgi ya da
-- "kültürel değil" bildirir. Kayıtları yalnız MOLA ekibi Supabase
-- panelinden görür; hiçbir öneri onaylanmadan haritaya girmez.

create table public.geri_bildirimler (
  id bigint generated always as identity primary key,
  kullanici uuid references auth.users (id) on delete set null,
  tur text not null check (tur in ('eksikYer', 'bilgiYanlis', 'kulturelDegil')),
  mekan_id text check (char_length(mekan_id) <= 80),
  mekan_adi text check (char_length(mekan_adi) <= 200),
  enlem numeric check (enlem between -90 and 90),
  boylam numeric check (boylam between -180 and 180),
  "not" text not null default '' check (char_length("not") <= 1000),
  durum text not null default 'bekliyor'
    check (durum in ('bekliyor', 'onaylandi', 'reddedildi')),
  zaman timestamptz not null default now()
);

comment on table public.geri_bildirimler is
  'Kullanıcıların yer önerileri ve geri bildirimleri. durum elle güncellenir.';

create index geri_bildirimler_durum on public.geri_bildirimler (durum, zaman);

alter table public.geri_bildirimler enable row level security;
revoke all on public.geri_bildirimler from anon, authenticated;

create or replace function public.geri_bildirim_gonder(
  p_tur text,
  p_mekan_id text default null,
  p_mekan_adi text default null,
  p_enlem numeric default null,
  p_boylam numeric default null,
  p_not text default ''
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  sayi integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  -- Bir hesap günde en çok 30 bildirim gönderebilir.
  select count(*) into sayi
    from public.geri_bildirimler g
   where g.kullanici = k and g.zaman > now() - interval '1 day';
  if sayi >= 30 then
    return;
  end if;
  insert into public.geri_bildirimler
    (kullanici, tur, mekan_id, mekan_adi, enlem, boylam, "not")
  values (
    k, p_tur, left(p_mekan_id, 80), left(p_mekan_adi, 200),
    p_enlem, p_boylam, left(coalesce(p_not, ''), 1000)
  );
end;
$$;

revoke all on function public.geri_bildirim_gonder(text, text, text, numeric, numeric, text)
  from public, anon;
grant execute on function public.geri_bildirim_gonder(text, text, text, numeric, numeric, text)
  to authenticated;
