-- Yer sayfasında kaç kişinin sevdiği (Müslüm, 16 ve 31 Aralık 2026).
-- Kalbe dokununca yerin kimliği adsız hesapla yazılır, geri alınca silinir.
-- Başkaları yalnız sayıyı görür; kimin sevdiği hiçbir işlevden dönmez.
-- "Verilerimi sil" hesabı silince satırlar da gider (on delete cascade).

create table if not exists public.yer_sevenleri (
  kullanici uuid not null references auth.users (id) on delete cascade,
  mekan_id text not null check (char_length(mekan_id) between 1 and 80),
  zaman timestamptz not null default now(),
  primary key (kullanici, mekan_id)
);
create index if not exists yer_sevenleri_mekan on public.yer_sevenleri (mekan_id);
alter table public.yer_sevenleri enable row level security;
revoke all on public.yer_sevenleri from anon, authenticated;

-- Yayın koruması açıkken yeni açılmış hesapların kalbi, kendisi dışında
-- kimseye sayılmaz (oylardaki kuralın aynısı).
create or replace function public.yer_seven_sayisi(p_mekan_id text)
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select count(*)::integer
    from public.yer_sevenleri s
    join auth.users u on u.id = s.kullanici
   where s.mekan_id = p_mekan_id
     and (u.created_at <= (select public.oy_siniri()) or s.kullanici = auth.uid());
$$;
revoke all on function public.yer_seven_sayisi(text) from public, anon;
grant execute on function public.yer_seven_sayisi(text) to authenticated;

create or replace function public.yeri_sev(p_mekan_id text, p_sev boolean)
returns integer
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
  if p_mekan_id is null or char_length(p_mekan_id) not between 1 and 80 then
    raise exception 'Geçersiz yer' using errcode = '22023';
  end if;
  if coalesce(p_sev, false) then
    -- Haritadaki yer sayısının çok üstünde; yalnız kötüye kullanımı keser.
    if (select count(*) from public.yer_sevenleri where kullanici = k) >= 3000 then
      raise exception 'Sevilen yer sınırı doldu' using errcode = '54000';
    end if;
    insert into public.yer_sevenleri (kullanici, mekan_id) values (k, p_mekan_id)
    on conflict do nothing;
  else
    delete from public.yer_sevenleri where kullanici = k and mekan_id = p_mekan_id;
  end if;
  return public.yer_seven_sayisi(p_mekan_id);
end;
$$;
revoke all on function public.yeri_sev(text, boolean) from public, anon;
grant execute on function public.yeri_sev(text, boolean) to authenticated;
