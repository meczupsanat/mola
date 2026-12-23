-- "Verilerimi sil" (Müslüm'ün 24 Aralık 2026 onayıyla; KVKK m.11 silme hakkı).
-- Kullanıcı uygulamadan kendi kaydını siler: puanlar, ziyaretler,
-- değerlendirmeler, oylar, bildirimler, bildirim fotoğrafları ve adsız hesap.
-- Uygulama önce fotoğrafları depodan siler (bildirim_fotograflarim + depo API),
-- sonra verilerimi_sil'i çağırır.

-- Kullanıcı kendi klasöründeki bildirim fotoğraflarını görebilir ve silebilir
-- (silme için depo API'si okuma izni de istiyor). Başkasınınkine erişemez.
drop policy if exists "bildirim fotografi kendi okur" on storage.objects;
create policy "bildirim fotografi kendi okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'bildirim-fotograflari'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "bildirim fotografi kendi siler" on storage.objects;
create policy "bildirim fotografi kendi siler"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'bildirim-fotograflari'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

create or replace function public.bildirim_fotograflarim()
returns text[]
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(array_agg(o.name), '{}')
    from storage.objects o
   where o.bucket_id = 'bildirim-fotograflari'
     and o.name like auth.uid()::text || '/%';
$$;

revoke all on function public.bildirim_fotograflarim() from public, anon;
grant execute on function public.bildirim_fotograflarim() to authenticated;

create or replace function public.verilerimi_sil()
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
  -- Bildirimler ve onlara verilen oylar (oylar cascade ile gider).
  delete from public.geri_bildirimler where kullanici = k;
  -- Hesap silinince puanlar, ziyaretler, değerlendirmeler ve oylar
  -- "on delete cascade" ile gider.
  delete from auth.users where id = k;
end;
$$;

revoke all on function public.verilerimi_sil() from public, anon;
grant execute on function public.verilerimi_sil() to authenticated;
