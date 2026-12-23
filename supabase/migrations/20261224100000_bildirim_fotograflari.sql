-- Bildirimlere fotoğraf (Müslüm'ün 24 Aralık 2026 onayıyla).
-- Kurallar: bildirim başına en çok 3 fotoğraf; fotoğraflar kapalı bir
-- depoda durur, yalnız MOLA ekibi Supabase panelinden görür. Uygulama
-- fotoğrafı telefonda küçültür ve konum/cihaz bilgisini (EXIF) siler.
-- Gönderen, fotoğrafın kendisine ait olduğunu ve MOLA'nın onu yerin
-- sayfasında kullanabileceğini onaylar (foto_izni). Hiçbir fotoğraf
-- ekip onaylamadan uygulamada gösterilmez.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('bildirim-fotograflari', 'bildirim-fotograflari', false, 1048576, array['image/jpeg'])
on conflict (id) do update
  set public = false,
      file_size_limit = 1048576,
      allowed_mime_types = array['image/jpeg'];

-- Kullanıcı yalnız kendi klasörüne yükleyebilir; okuma, silme ve değiştirme
-- izni yok (panel servis rolüyle görür).
drop policy if exists "bildirim fotografi yukle" on storage.objects;
create policy "bildirim fotografi yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'bildirim-fotograflari'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

alter table public.geri_bildirimler
  add column if not exists fotograflar text[] not null default '{}',
  add column if not exists foto_izni boolean not null default false;

alter table public.geri_bildirimler
  drop constraint if exists geri_bildirimler_foto_sayisi;
alter table public.geri_bildirimler
  add constraint geri_bildirimler_foto_sayisi
  check (coalesce(array_length(fotograflar, 1), 0) <= 3);

drop function if exists public.geri_bildirim_gonder(text, text, text, numeric, numeric, text);

create or replace function public.geri_bildirim_gonder(
  p_tur text,
  p_mekan_id text default null,
  p_mekan_adi text default null,
  p_enlem numeric default null,
  p_boylam numeric default null,
  p_not text default '',
  p_fotograflar text[] default '{}',
  p_foto_izni boolean default false
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  sayi integer;
  fotolar text[];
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
  -- Yalnız kendi klasöründeki fotoğraflar kabul edilir; en çok 3 tane.
  select coalesce(array_agg(f), '{}') into fotolar
    from (
      select f from unnest(coalesce(p_fotograflar, '{}')) as f
       where f like k::text || '/%' and char_length(f) <= 200
       limit 3
    ) s;
  insert into public.geri_bildirimler
    (kullanici, tur, mekan_id, mekan_adi, enlem, boylam, "not", fotograflar, foto_izni)
  values (
    k, p_tur, left(p_mekan_id, 80), left(p_mekan_adi, 200),
    p_enlem, p_boylam, left(coalesce(p_not, ''), 1000),
    fotolar, coalesce(p_foto_izni, false) and coalesce(array_length(fotolar, 1), 0) > 0
  );
end;
$$;

revoke all on function public.geri_bildirim_gonder(text, text, text, numeric, numeric, text, text[], boolean)
  from public, anon;
grant execute on function public.geri_bildirim_gonder(text, text, text, numeric, numeric, text, text[], boolean)
  to authenticated;
