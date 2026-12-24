-- Yerel anlatıcı sesleri (Müslüm, 24 Aralık 2026; madde 14 ve paylaşım
-- kararları). Gezgin bir yeri kendi sesiyle anlatır (en çok 2 dakika).
-- Kayıt kapalı depoya gider; gönderen, sesin kendisine ait olduğunu ve
-- MOLA'nın onu yerin sayfasında yayınlayabileceğini onaylar. Yönetici
-- onaylayınca yerin sayfasında herkes dinler; gönderene 100 puan.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('yerel-sesler', 'yerel-sesler', false, 3145728,
        array['audio/mp4', 'audio/m4a', 'audio/aac', 'audio/x-m4a'])
on conflict (id) do update
  set file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "yerel ses yukle" on storage.objects;
create policy "yerel ses yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'yerel-sesler'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "yerel ses kendi okur" on storage.objects;
create policy "yerel ses kendi okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'yerel-sesler'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "yerel ses kendi siler" on storage.objects;
create policy "yerel ses kendi siler"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'yerel-sesler'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

create table if not exists public.yerel_sesler (
  id bigint generated always as identity primary key,
  kullanici uuid references auth.users (id) on delete cascade,
  mekan_id text not null check (char_length(mekan_id) <= 80),
  mekan_adi text check (char_length(mekan_adi) <= 200),
  yol text not null unique check (char_length(yol) <= 200),
  sure_sn integer not null check (sure_sn between 3 and 120),
  durum text not null default 'bekliyor'
    check (durum in ('bekliyor', 'onaylandi', 'reddedildi')),
  zaman timestamptz not null default now()
);
create index if not exists yerel_sesler_mekan on public.yerel_sesler (mekan_id, durum);
alter table public.yerel_sesler enable row level security;
revoke all on public.yerel_sesler from anon, authenticated;

drop policy if exists "yerel ses yonetici okur" on storage.objects;
create policy "yerel ses yonetici okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'yerel-sesler'
    and exists (select 1 from public.yoneticiler y where y.kullanici = auth.uid())
  );

drop policy if exists "onayli ses herkes okur" on storage.objects;
create policy "onayli ses herkes okur"
  on storage.objects for select to anon, authenticated
  using (
    bucket_id = 'yerel-sesler'
    and exists (select 1 from public.yerel_sesler s
                 where s.yol = name and s.durum = 'onaylandi')
  );

-- p_izin: "Ses benim; MOLA yayınlayabilir" onayı. Onaysız kayıt alınmaz.
create or replace function public.ses_gonder(
  p_mekan_id text, p_mekan_adi text, p_yol text, p_sure_sn integer, p_izin boolean
)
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
  if not coalesce(p_izin, false) then
    raise exception 'İzin gerekli' using errcode = '22023';
  end if;
  if p_yol not like k::text || '/%' then
    raise exception 'Geçersiz kayıt' using errcode = '22023';
  end if;
  if (select count(*) from public.yerel_sesler s
       where s.kullanici = k and s.zaman > now() - interval '1 day') >= 5 then
    raise exception 'Bugün için sınır doldu' using errcode = '22023';
  end if;
  insert into public.yerel_sesler (kullanici, mekan_id, mekan_adi, yol, sure_sn)
  values (k, p_mekan_id, left(p_mekan_adi, 200), p_yol, p_sure_sn);
end;
$$;
revoke all on function public.ses_gonder(text, text, text, integer, boolean) from public, anon;
grant execute on function public.ses_gonder(text, text, text, integer, boolean) to authenticated;

create or replace function public.onay_bekleyen_sesler()
returns table (id bigint, mekan_id text, mekan_adi text, yol text, sure_sn integer, zaman timestamptz)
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
    select s.id, s.mekan_id, s.mekan_adi, s.yol, s.sure_sn, s.zaman
      from public.yerel_sesler s where s.durum = 'bekliyor'
     order by s.zaman limit 50;
end;
$$;
revoke all on function public.onay_bekleyen_sesler() from public, anon;
grant execute on function public.onay_bekleyen_sesler() to authenticated;

create or replace function public.ses_karar(p_id bigint, p_onay boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  s public.yerel_sesler%rowtype;
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  select * into s from public.yerel_sesler where id = p_id for update;
  if s.id is null or s.durum <> 'bekliyor' then
    return;
  end if;
  update public.yerel_sesler
     set durum = case when p_onay then 'onaylandi' else 'reddedildi' end
   where id = p_id;
  if p_onay and s.kullanici is not null then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
    values (s.kullanici, 'katki', 100, s.mekan_id);
  end if;
end;
$$;
revoke all on function public.ses_karar(bigint, boolean) from public, anon;
grant execute on function public.ses_karar(bigint, boolean) to authenticated;

create or replace function public.mekan_sesleri(p_mekan_id text)
returns table (yol text, sure_sn integer)
language sql
stable
security definer
set search_path = ''
as $$
  select s.yol, s.sure_sn from public.yerel_sesler s
   where s.mekan_id = p_mekan_id and s.durum = 'onaylandi'
   order by s.zaman desc limit 5;
$$;
revoke all on function public.mekan_sesleri(text) from public;
grant execute on function public.mekan_sesleri(text) to anon, authenticated;

-- "Verilerimi sil": kullanıcının kendi ses kayıtlarının yolları.
create or replace function public.ses_kayitlarim()
returns text[]
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(array_agg(o.name), '{}')
    from storage.objects o
   where o.bucket_id = 'yerel-sesler'
     and o.name like auth.uid()::text || '/%';
$$;
revoke all on function public.ses_kayitlarim() from public, anon;
grant execute on function public.ses_kayitlarim() to authenticated;
