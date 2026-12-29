-- Güvenlik, Storage RLS, topluluk koruması ve KVKK uyumu (29 Aralık 2026).
-- 1. Storage RLS SELECT politikaları REVOKE ALL tablolara doğrudan baktığı
--    için 42501 veriyordu; SECURITY DEFINER yardımcı işlevlere taşındı.
-- 2. Yayındaki fotoğraf, ses ve şarkıların kullanıcı tarafından silinip
--    değiştirilmesi engellendi; ses ve şarkı depolarına yükleme sınırı eklendi.
-- 3. KVKK m.11 silme akışı için iceriklerimi_kaldir() eklendi ve
--    verilerimi_sil() yetim teşekkür kayıtlarını temizliyor.
-- 4. Yönetici kodu denemelerine küresel saatlik sınır ve kod değişiminde
--    eski yöneticilerin düşürülmesi eklendi.
-- 5. Rota paylaşımı/yürüyüşü, yerel yer/öneri kararı, değerlendirme çift
--    pencere sayımı, toplu şikâyet sansürü ve anlık not tepkileri sıkılaştırıldı.

-- 1. Storage RLS yardımcı işlevleri -----------------------------------------

create or replace function public.onayli_fotograf_mi(p_yol text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (select 1 from public.onayli_fotograflar o where o.yol = p_yol);
$$;
revoke all on function public.onayli_fotograf_mi(text) from public;
grant execute on function public.onayli_fotograf_mi(text) to anon, authenticated;

create or replace function public.onayli_ses_mi(p_yol text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.yerel_sesler s
     where s.yol = p_yol and s.durum = 'onaylandi'
  );
$$;
revoke all on function public.onayli_ses_mi(text) from public;
grant execute on function public.onayli_ses_mi(text) to anon, authenticated;

create or replace function public.oylamadaki_sarki_mi(p_yol text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.sehir_sarkilari s
     where s.yol = p_yol and s.durum = 'oylamada'
  );
$$;
revoke all on function public.oylamadaki_sarki_mi(text) from public;
grant execute on function public.oylamadaki_sarki_mi(text) to anon, authenticated;

create or replace function public.yayinda_medya_mi(p_depo text, p_yol text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select case p_depo
    when 'bildirim-fotograflari' then public.onayli_fotograf_mi(p_yol)
    when 'yerel-sesler' then public.onayli_ses_mi(p_yol)
    when 'sehir-sarkilari' then public.oylamadaki_sarki_mi(p_yol)
    else false
  end;
$$;
revoke all on function public.yayinda_medya_mi(text, text) from public, anon;
grant execute on function public.yayinda_medya_mi(text, text) to authenticated;

create or replace function public.kayitli_medya_yolu_mu(p_depo text, p_yol text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select case p_depo
    when 'bildirim-fotograflari' then (
      exists (select 1 from public.onayli_fotograflar o where o.yol = p_yol)
      or exists (select 1 from public.geri_bildirimler g where p_yol = any (g.fotograflar))
    )
    when 'yerel-sesler' then exists (
      select 1 from public.yerel_sesler s where s.yol = p_yol
    )
    when 'sehir-sarkilari' then exists (
      select 1 from public.sehir_sarkilari s where s.yol = p_yol
    )
    else false
  end;
$$;
revoke all on function public.kayitli_medya_yolu_mu(text, text) from public, anon;
grant execute on function public.kayitli_medya_yolu_mu(text, text) to authenticated;

create or replace function public.yerel_ses_yukleme_sayisi()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select count(*)::integer
    from storage.objects o
   where o.bucket_id = 'yerel-sesler'
     and (storage.foldername(o.name))[1] = auth.uid()::text
     and o.created_at > now() - interval '1 day';
$$;
revoke all on function public.yerel_ses_yukleme_sayisi() from public, anon;
grant execute on function public.yerel_ses_yukleme_sayisi() to authenticated;

create or replace function public.sarki_yukleme_sayisi()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select count(*)::integer
    from storage.objects o
   where o.bucket_id = 'sehir-sarkilari'
     and (storage.foldername(o.name))[1] = auth.uid()::text
     and o.created_at > now() - interval '7 days';
$$;
revoke all on function public.sarki_yukleme_sayisi() from public, anon;
grant execute on function public.sarki_yukleme_sayisi() to authenticated;

-- 6 kırık Storage SELECT politikası SECURITY DEFINER yardımcılarıyla yenilenir.
drop policy if exists "bildirim fotografi yonetici okur" on storage.objects;
create policy "bildirim fotografi yonetici okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'bildirim-fotograflari'
    and public.yonetici_mi()
  );

drop policy if exists "onayli fotograf herkes okur" on storage.objects;
create policy "onayli fotograf herkes okur"
  on storage.objects for select to anon, authenticated
  using (
    bucket_id = 'bildirim-fotograflari'
    and public.onayli_fotograf_mi(name)
  );

drop policy if exists "yerel ses yonetici okur" on storage.objects;
create policy "yerel ses yonetici okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'yerel-sesler'
    and public.yonetici_mi()
  );

drop policy if exists "onayli ses herkes okur" on storage.objects;
create policy "onayli ses herkes okur"
  on storage.objects for select to anon, authenticated
  using (
    bucket_id = 'yerel-sesler'
    and public.onayli_ses_mi(name)
  );

drop policy if exists "sarki yonetici okur" on storage.objects;
create policy "sarki yonetici okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'sehir-sarkilari'
    and public.yonetici_mi()
  );

drop policy if exists "oylamadaki sarki herkes okur" on storage.objects;
create policy "oylamadaki sarki herkes okur"
  on storage.objects for select to anon, authenticated
  using (
    bucket_id = 'sehir-sarkilari'
    and public.oylamadaki_sarki_mi(name)
  );

-- 2. Onaylı medya değiştirme/silme engeli ve yükleme hız sınırları ----------

drop policy if exists "bildirim fotografi yukle" on storage.objects;
create policy "bildirim fotografi yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'bildirim-fotograflari'
    and name ~ ('^' || auth.uid()::text || '/[A-Za-z0-9_-]{1,80}\.jpg$')
    and public.bildirim_foto_sayisi() < 30
    and not public.kayitli_medya_yolu_mu('bildirim-fotograflari', name)
  );

drop policy if exists "yerel ses yukle" on storage.objects;
create policy "yerel ses yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'yerel-sesler'
    and name ~ ('^' || auth.uid()::text || '/[A-Za-z0-9_-]{1,80}\.m4a$')
    and public.yerel_ses_yukleme_sayisi() < 10
    and not public.kayitli_medya_yolu_mu('yerel-sesler', name)
  );

drop policy if exists "sarki yukle" on storage.objects;
create policy "sarki yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'sehir-sarkilari'
    and name ~ ('^' || auth.uid()::text || '/[A-Za-z0-9_-]{1,80}\.(mp3|m4a)$')
    and public.sarki_yukleme_sayisi() < 5
    and not public.kayitli_medya_yolu_mu('sehir-sarkilari', name)
  );

drop policy if exists "bildirim fotografi kendi siler" on storage.objects;
create policy "bildirim fotografi kendi siler"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'bildirim-fotograflari'
    and (storage.foldername(name))[1] = auth.uid()::text
    and not public.yayinda_medya_mi(bucket_id, name)
  );

drop policy if exists "yerel ses kendi siler" on storage.objects;
create policy "yerel ses kendi siler"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'yerel-sesler'
    and (storage.foldername(name))[1] = auth.uid()::text
    and not public.yayinda_medya_mi(bucket_id, name)
  );

drop policy if exists "sarki kendi siler" on storage.objects;
create policy "sarki kendi siler"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'sehir-sarkilari'
    and (storage.foldername(name))[1] = auth.uid()::text
    and not public.yayinda_medya_mi(bucket_id, name)
  );

-- KVKK m.11: depodaki dosyalar silinmeden önce yayın kayıtlarını kaldırır;
-- böylece yayinda_medya_mi() engeli meşru hesap silmeyi durdurmaz.
create or replace function public.iceriklerimi_kaldir()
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
  delete from public.tesekkurler where hedef like k::text || '/%';
  delete from public.geri_bildirimler where kullanici = k;
  delete from public.yerel_sesler where kullanici = k;
  delete from public.sehir_sarkilari where kullanici = k;
end;
$$;
revoke all on function public.iceriklerimi_kaldir() from public, anon;
grant execute on function public.iceriklerimi_kaldir() to authenticated;

-- 3. Yönetici kodu deneme sınırı ve kod değişiminde oturum sıfırlama --------

create or replace function public.yonetici_kodu_ayarla(p_kod text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  eski text;
  yeni_ozet text;
begin
  if char_length(coalesce(p_kod, '')) < 8 then
    raise exception 'Yönetici kodu en az 8 karakter olmalı';
  end if;
  select a.kod_ozeti into eski from public.yonetim_ayari a where a.tek;
  if eski is not null and extensions.crypt(p_kod, eski) = eski then
    return;
  end if;
  yeni_ozet := extensions.crypt(p_kod, extensions.gen_salt('bf', 10));
  insert into public.yonetim_ayari (tek, kod_ozeti)
  values (true, yeni_ozet)
  on conflict (tek) do update set kod_ozeti = excluded.kod_ozeti;
  -- Kod değiştiğinde eski yönetici yetkileri kaldırılır.
  delete from public.yoneticiler;
  delete from public.yonetici_denemeleri;
end;
$$;
revoke all on function public.yonetici_kodu_ayarla(text) from public, anon, authenticated;

create or replace function public.yonetici_ol(p_kod text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  ozet text;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('yonetici_ol_global'));
  delete from public.yonetici_denemeleri where zaman < now() - interval '1 day';
  if (select count(*) from public.yonetici_denemeleri d
       where d.kullanici = k and d.zaman > now() - interval '1 hour') >= 5 then
    raise exception 'Çok fazla deneme; bir saat sonra yeniden dene' using errcode = '22023';
  end if;
  if (select count(*) from public.yonetici_denemeleri d
       where d.zaman > now() - interval '1 hour') >= 20 then
    raise exception 'Çok fazla deneme; bir saat sonra yeniden dene' using errcode = '22023';
  end if;
  insert into public.yonetici_denemeleri (kullanici) values (k);
  select a.kod_ozeti into ozet from public.yonetim_ayari a where a.tek;
  if ozet is null or extensions.crypt(coalesce(p_kod, ''), ozet) <> ozet then
    return false;
  end if;
  insert into public.yoneticiler (kullanici) values (k) on conflict do nothing;
  delete from public.yonetici_denemeleri d where d.kullanici = k;
  return true;
end;
$$;
revoke all on function public.yonetici_ol(text) from public, anon;
grant execute on function public.yonetici_ol(text) to authenticated;

-- 4. Topluluk koruması, puan suistimali ve mantık düzeltmeleri --------------

-- Eski 3 argümanlı rota_paylas kaldırılır.
drop function if exists public.rota_paylas(text, text, text[]);

create or replace function public.rota_paylas(
  p_sehir text, p_ad text, p_duraklar text[], p_adlar text[]
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  yeni uuid;
  adlar text[] := coalesce(p_adlar, '{}');
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('rota_paylas:' || k::text));
  if public.uygunsuz_mu(p_ad) then
    raise exception 'Rota adında uygunsuz söz var' using errcode = '22023';
  end if;
  if cardinality(adlar) <> cardinality(p_duraklar) or cardinality(adlar) > 12 then
    raise exception 'Durak adları geçersiz' using errcode = '22023';
  end if;
  if exists (
    select 1 from unnest(adlar) a
     where char_length(coalesce(a, '')) > 120 or public.uygunsuz_mu(a)
  ) then
    raise exception 'Durak adında uygunsuz ya da uzun söz var' using errcode = '22023';
  end if;
  if (select count(*) from public.paylasilan_rotalar r
       where r.kullanici = k and r.zaman > now() - interval '1 day') >= 10 then
    raise exception 'Bugün için paylaşım sınırı doldu' using errcode = '22023';
  end if;
  insert into public.paylasilan_rotalar (kullanici, sehir, ad, duraklar, durak_adlari)
  values (k, p_sehir, btrim(p_ad), p_duraklar, adlar)
  returning id into yeni;
  return yeni;
end;
$$;
revoke all on function public.rota_paylas(text, text, text[], text[]) from public, anon;
grant execute on function public.rota_paylas(text, text, text[], text[]) to authenticated;

create or replace function public.rota_yurudum(p_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  sahip uuid;
  gunluk integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  select r.kullanici into sahip from public.paylasilan_rotalar r
   where r.id = p_id and not r.gizli;
  if sahip is null or sahip = k then
    return;
  end if;
  perform pg_advisory_xact_lock(hashtext('rota_yurudum:' || sahip::text));
  insert into public.rota_yuruyusleri (rota, kullanici) values (p_id, k)
  on conflict do nothing;
  if not found then
    return;
  end if;
  -- Yeni açılmış anonim hesaplarla puan kasılamaz; rota sahibi günde en çok 100 puan alır.
  if not exists (
    select 1 from auth.users u
     where u.id = k and u.created_at <= now() - interval '1 day'
  ) then
    return;
  end if;
  select coalesce(sum(h.puan), 0)::integer into gunluk
    from public.puan_hareketleri h
   where h.kullanici = sahip and h.gun = bugun and h.tur = 'rota_yuruyus';
  if gunluk < 100 then
    insert into public.puan_hareketleri (kullanici, tur, puan)
    values (sahip, 'rota_yuruyus', 10);
  end if;
end;
$$;
revoke all on function public.rota_yurudum(uuid) from public, anon;
grant execute on function public.rota_yurudum(uuid) to authenticated;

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
  delete from public.yerel_yer_sikayetleri where yer = p_id;
  -- Puan yalnız ilk onayda ve tek kez yazılır.
  if y.durum = 'onay' then
    if y.kullanici is not null
       and not exists (
         select 1 from public.puan_hareketleri h
          where h.kullanici = y.kullanici and h.tur = 'katki'
            and h.mekan_id = 'yerel-' || p_id
       ) then
      insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
      values (y.kullanici, 'katki', 100, 'yerel-' || p_id);
    end if;
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
      select d.kullanici, 'dogrulama', 20, 'yerel-' || p_id
        from public.yerel_yer_dogrulamalari d
       where d.yer = p_id
         and not exists (
           select 1 from public.puan_hareketleri h
            where h.kullanici = d.kullanici and h.tur = 'dogrulama'
              and h.mekan_id = 'yerel-' || p_id
         );
  end if;
end;
$$;
revoke all on function public.yerel_yer_karar(bigint, boolean) from public, anon;
grant execute on function public.yerel_yer_karar(bigint, boolean) to authenticated;

create or replace function public.oneri_karar(p_id bigint, p_durum text, p_not text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  o public.oneriler%rowtype;
begin
  if not public.yonetici_mi() then
    raise exception 'Yetki yok' using errcode = '42501';
  end if;
  if p_durum not in ('yapiliyor', 'yapildi', 'yapilmayacak', 'gizli') then
    raise exception 'Geçersiz durum' using errcode = '22023';
  end if;
  select * into o from public.oneriler where id = p_id for update;
  if o.id is null then
    return;
  end if;
  update public.oneriler
     set durum = p_durum, karar_notu = nullif(btrim(coalesce(p_not, '')), '')
   where id = p_id;
  if p_durum = 'yapildi'
     and o.durum <> 'yapildi'
     and o.kullanici is not null
     and not exists (
       select 1 from public.puan_hareketleri h
        where h.kullanici = o.kullanici and h.tur = 'katki'
          and h.mekan_id = 'oneri-' || p_id
     ) then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
    values (o.kullanici, 'katki', 100, 'oneri-' || p_id);
  end if;
end;
$$;
revoke all on function public.oneri_karar(bigint, text, text) from public, anon;
grant execute on function public.oneri_karar(bigint, text, text) to authenticated;

-- Değerlendirme özetleri: bir kullanıcı son değerlendirme zamanına göre
-- yalnız tek pencerede (son30 ya da onceki) sayılır.
create or replace function public.degerlendirme_ozetleri()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with satir as (
    select d.mekan_id, d.kullanici, d.deger, d.zaman,
           d.zaman >= u.created_at + interval '7 days' as sayilir
      from public.degerlendirmeler d
      join auth.users u on u.id = d.kullanici
  ), kisi as (
    select mekan_id, kullanici,
           avg(deger) as ort,
           avg(deger) filter (where sayilir) as aski_ort,
           max(zaman) filter (where sayilir) as son_zaman
      from satir
     group by mekan_id, kullanici
  ), yer as (
    select mekan_id,
           count(*) as kisi,
           avg(ort) as ort,
           count(aski_ort) as aski_kisi,
           avg(aski_ort) as aski_ort,
           count(aski_ort) filter (
             where (now() - son_zaman) <= interval '30 days'
           ) as yeni_kisi,
           avg(aski_ort) filter (
             where (now() - son_zaman) <= interval '30 days'
           ) as yeni_ort,
           count(aski_ort) filter (
             where (now() - son_zaman) > interval '30 days'
               and (now() - son_zaman) <= interval '90 days'
           ) as onceki_kisi,
           avg(aski_ort) filter (
             where (now() - son_zaman) > interval '30 days'
               and (now() - son_zaman) <= interval '90 days'
           ) as onceki_ort
      from kisi
     group by mekan_id
  )
  select coalesce(jsonb_object_agg(mekan_id, jsonb_build_object(
    'kisi', kisi,
    'puan', round(((ort - 1) / 3 * 10)::numeric, 1),
    'aski_kisi', case when aski_kisi >= 3 then aski_kisi else 0 end,
    'aski_puan', case when aski_kisi >= 3 then round(((aski_ort - 1) / 3 * 10)::numeric, 1) end,
    'son30_kisi', case when yeni_kisi >= 3 then yeni_kisi else 0 end,
    'son30', case when yeni_kisi >= 3 then round(((yeni_ort - 1) / 3 * 10)::numeric, 1) end,
    'onceki_kisi', case when onceki_kisi >= 3 then onceki_kisi else 0 end,
    'onceki', case when onceki_kisi >= 3 then round(((onceki_ort - 1) / 3 * 10)::numeric, 1) end
  )), '{}'::jsonb)
  from yer
  where kisi >= 3;
$$;
revoke all on function public.degerlendirme_ozetleri() from public, anon;
grant execute on function public.degerlendirme_ozetleri() to authenticated;

-- Toplu sansüre karşı şikâyet ve telif bildirimlerinde hesap yaşı ağırlığı.
create or replace function public.sarki_telif_bildir(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  eski integer;
  toplam integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('sikayet:' || k::text));
  insert into public.sarki_telif_bildirimleri (sarki, kullanici) values (p_id, k)
  on conflict do nothing;
  select count(*) filter (where u.created_at <= now() - interval '3 days'),
         count(*)
    into eski, toplam
    from public.sarki_telif_bildirimleri t
    join auth.users u on u.id = t.kullanici
   where t.sarki = p_id;
  if eski >= 2 or toplam >= 4 then
    update public.sehir_sarkilari set durum = 'gizli'
     where id = p_id and durum = 'oylamada';
  end if;
end;
$$;
revoke all on function public.sarki_telif_bildir(bigint) from public, anon;
grant execute on function public.sarki_telif_bildir(bigint) to authenticated;

create or replace function public.rota_sikayet(p_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  eski integer;
  toplam integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('sikayet:' || k::text));
  insert into public.rota_sikayetleri (rota, kullanici) values (p_id, k)
  on conflict do nothing;
  select count(*) filter (where u.created_at <= now() - interval '3 days'),
         count(*)
    into eski, toplam
    from public.rota_sikayetleri s
    join auth.users u on u.id = s.kullanici
   where s.rota = p_id;
  if eski >= 3 or toplam >= 5 then
    update public.paylasilan_rotalar set gizli = true where id = p_id;
  end if;
end;
$$;
revoke all on function public.rota_sikayet(uuid) from public, anon;
grant execute on function public.rota_sikayet(uuid) to authenticated;

create or replace function public.yerel_yer_sikayet(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  eski integer;
  toplam integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('sikayet:' || k::text));
  insert into public.yerel_yer_sikayetleri (yer, kullanici) values (p_id, k)
  on conflict do nothing;
  select count(*) filter (where u.created_at <= now() - interval '3 days'),
         count(*)
    into eski, toplam
    from public.yerel_yer_sikayetleri s
    join auth.users u on u.id = s.kullanici
   where s.yer = p_id;
  if eski >= 3 or toplam >= 5 then
    update public.yerel_yerler set durum = 'gizli'
     where id = p_id and durum <> 'reddedildi';
  end if;
end;
$$;
revoke all on function public.yerel_yer_sikayet(bigint) from public, anon;
grant execute on function public.yerel_yer_sikayet(bigint) to authenticated;

create or replace function public.yuruyus_sikayet(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  eski integer;
  toplam integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('sikayet:' || k::text));
  insert into public.yuruyus_sikayetleri (yuruyus, kullanici)
  values (p_id, k) on conflict do nothing;
  select count(*) filter (where u.created_at <= now() - interval '3 days'),
         count(*)
    into eski, toplam
    from public.yuruyus_sikayetleri s
    join auth.users u on u.id = s.kullanici
   where s.yuruyus = p_id;
  if eski >= 3 or toplam >= 5 then
    update public.birlikte_yuruyusler set gizli = true where id = p_id;
  end if;
end;
$$;
revoke all on function public.yuruyus_sikayet(bigint) from public, anon;
grant execute on function public.yuruyus_sikayet(bigint) to authenticated;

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
  perform pg_advisory_xact_lock(hashtext('anlik_not:' || k::text));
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
  if (select count(*) from public.anlik_notlar n
       where n.kullanici = k
         and n.olusturma > now() - interval '1 day') >= 20 then
    raise exception 'Bugün için not sınırı doldu' using errcode = '22023';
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
  -- Aynı nota aynı anda hem teşekkür hem "doğru değil" verilemez.
  delete from public.anlik_not_tepkileri t
   where t."not" = p_not and t.kullanici = k and t.tur <> p_tur;
  insert into public.anlik_not_tepkileri ("not", kullanici, tur) values (p_not, k, p_tur);
  return true;
end;
$$;
revoke all on function public.anlik_not_tepki(bigint, text) from public, anon;
grant execute on function public.anlik_not_tepki(bigint, text) to authenticated;

-- 5. KVKK tam silme ve 7 günlük temizlik ------------------------------------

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
  -- Kullanıcının medya yollarına bağlı teşekkürler yetim kalmasın.
  delete from public.tesekkurler where hedef like k::text || '/%';
  -- Bildirimler ve onlara verilen oylar (oylar cascade ile gider).
  delete from public.geri_bildirimler where kullanici = k;
  -- Hesap silinince puanlar, ziyaretler, değerlendirmeler ve oylar
  -- "on delete cascade" ile gider.
  delete from auth.users where id = k;
end;
$$;
revoke all on function public.verilerimi_sil() from public, anon;
grant execute on function public.verilerimi_sil() to authenticated;

revoke all on public.yol_istekleri from anon, authenticated;

create or replace function public.yol_istegi_say()
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  yeni int;
begin
  if k is null then
    raise exception 'oturum yok';
  end if;
  if pg_try_advisory_xact_lock(hashtext('yol_temizligi')) then
    delete from public.yol_istekleri where gun < bugun - 7;
  end if;
  insert into public.yol_istekleri (kullanici, gun, sayi)
  values (k, bugun, 1)
  on conflict (kullanici, gun) do update set sayi = public.yol_istekleri.sayi + 1
  returning sayi into yeni;
  return yeni;
end;
$$;
revoke all on function public.yol_istegi_say() from public, anon;
grant execute on function public.yol_istegi_say() to authenticated;
