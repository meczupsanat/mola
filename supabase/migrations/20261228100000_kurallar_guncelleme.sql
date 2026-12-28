-- Puan, değerlendirme, ziyaret, oy ve bildirim fotoğrafı kuralları
-- güncellendi (28 Aralık 2026). Her işlev aynı hesaptan aynı anda gelen
-- isteklerde sırayla çalışır; sınırlar ve kimlikler daha sıkı denetlenir.

-- Puan ekleme ----------------------------------------------------------------

create or replace function public.puan_ekle(
  p_tur text,
  p_mekan_id text default null,
  p_metre numeric default null,
  p_puan integer default null
)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  verilen integer := 0;
  metre numeric := null;
  gunluk numeric;
  sayi integer;
  sayi2 integer;
  son timestamptz;
  olusturma timestamptz;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  -- Aynı hesabın istekleri sırayla: günlük sınırlar birlikte aşılamaz.
  perform pg_advisory_xact_lock(hashtext('puan:' || k::text));

  if p_mekan_id is not null and p_mekan_id !~ '^[A-Za-z0-9:_.-]{1,80}$' then
    raise exception 'Yer kimliği geçersiz' using errcode = '22023';
  end if;

  if p_tur = 'yuruyus' then
    if p_metre is null or p_metre = 'NaN'::numeric or p_metre <= 0 then
      return public.puan_toplam();
    end if;
    select coalesce(sum(h.metre), 0) into gunluk
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'yuruyus';
    metre := least(p_metre, 5000, greatest(0, 40000 - gunluk));
    verilen := floor(metre / 10);

  elsif p_tur = 'ugrama' then
    if p_mekan_id is null then
      raise exception 'Yer kimliği gerekli' using errcode = '22023';
    end if;
    -- Günde en çok 30 yeni yer.
    select count(*) into sayi
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'ugrama';
    if sayi < 30 then
      verilen := 50;
    end if;

  elsif p_tur = 'kalkis' then
    select count(*), max(h.zaman) into sayi, son
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'kalkis';
    if sayi < 9 and (son is null or now() - son >= interval '20 minutes') then
      verilen := case when p_puan = 150 then 150 else 100 end;
    end if;

  elsif p_tur = 'hizli_kalkis' then
    select count(*) filter (where h.tur = 'kalkis'),
           count(*) filter (where h.tur = 'hizli_kalkis')
      into sayi, sayi2
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun;
    if sayi2 < sayi then
      verilen := 50;
    end if;

  elsif p_tur = 'kesif' then
    if p_mekan_id is null then
      raise exception 'Yer kimliği gerekli' using errcode = '22023';
    end if;
    select count(*) into sayi
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'kesif';
    if sayi < 10 then
      verilen := 300;
    end if;

  elsif p_tur = 'damga_seti' then
    if p_mekan_id is null then
      raise exception 'Set gerekli' using errcode = '22023';
    end if;
    if not exists (select 1 from public.puan_hareketleri h
                    where h.kullanici = k and h.tur = 'damga_seti'
                      and h.mekan_id = p_mekan_id)
       and (select count(*) from public.puan_hareketleri h
             where h.kullanici = k and h.tur = 'ugrama') >= 3
       and (select count(*) from public.puan_hareketleri h
             where h.kullanici = k and h.gun = bugun and h.tur = 'damga_seti') < 5 then
      verilen := 200;
    end if;

  elsif p_tur = 'aktarim' then
    -- Telefonda sunucudan önce biriken puanlar: yalnız hesabın ilk iki
    -- gününde ve en çok 5.000.
    select u.olusturma into olusturma
      from public.kullanicilar u where u.id = k;
    if olusturma is not null and now() - olusturma <= interval '2 days' then
      verilen := least(greatest(coalesce(p_puan, 0), 0), 5000);
    end if;

  else
    raise exception 'Bilinmeyen puan türü: %', p_tur using errcode = '22023';
  end if;

  if verilen > 0 then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id, metre, gun)
    values (k, p_tur, verilen, p_mekan_id, metre, bugun)
    on conflict do nothing;
  end if;

  return public.puan_toplam();
end;
$$;

revoke all on function public.puan_ekle(text, text, numeric, integer) from public, anon;
grant execute on function public.puan_ekle(text, text, numeric, integer) to authenticated;

-- Değerlendirme --------------------------------------------------------------

create or replace function public.degerlendir(p_mekan_id text, p_puanlar jsonb)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  b text;
  v jsonb;
  d numeric;
  n integer := 0;
  bugun_sayi integer;
  yeni_var boolean := false;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('degerlendir:' || k::text));
  if p_mekan_id is null or char_length(p_mekan_id) not between 1 and 80 then
    raise exception 'Yer kimliği gerekli' using errcode = '22023';
  end if;
  if p_puanlar is null or jsonb_typeof(p_puanlar) <> 'object' then
    raise exception 'Puanlar gerekli' using errcode = '22023';
  end if;
  -- Ziyaret son 7 gün içinde olmalı.
  if not exists (
    select 1 from public.ziyaretler z
     where z.kullanici = k and z.mekan_id = p_mekan_id
       and z.gun >= bugun - 7
  ) then
    raise exception 'Önce ziyaret gerekli' using errcode = 'P0001';
  end if;
  -- Günlük sınır yalnız yeni puan verirken; silmek her zaman serbest.
  select exists (
    select 1 from jsonb_each(p_puanlar) e
     where jsonb_typeof(e.value) = 'number' and (e.value #>> '{}')::numeric <> 0
  ) into yeni_var;
  if yeni_var then
    select count(distinct mekan_id) into bugun_sayi
      from public.degerlendirmeler
     where kullanici = k and zaman > now() - interval '1 day'
       and mekan_id <> p_mekan_id;
    if bugun_sayi >= 50 then
      raise exception 'Bugünlük sınır doldu' using errcode = 'P0001';
    end if;
  end if;
  for b, v in select key, value from jsonb_each(p_puanlar)
  loop
    if b not in ('kultur', 'deneyim', 'erisilebilirlik', 'fiyat', 'lezzet') then
      continue;
    end if;
    -- Sayı olmayan ya da kesirli değer yok sayılır.
    if jsonb_typeof(v) <> 'number' then
      continue;
    end if;
    d := (v #>> '{}')::numeric;
    if d <> trunc(d) then
      continue;
    end if;
    if d = 0 then
      delete from public.degerlendirmeler
       where mekan_id = p_mekan_id and kullanici = k and baslik = b;
    elsif d between 1 and 4 then
      insert into public.degerlendirmeler (kullanici, mekan_id, baslik, deger)
      values (k, p_mekan_id, b, d::smallint)
      on conflict (mekan_id, kullanici, baslik)
      do update set deger = excluded.deger, zaman = now();
      n := n + 1;
    end if;
  end loop;
  return n;
end;
$$;

revoke all on function public.degerlendir(text, jsonb) from public, anon;
grant execute on function public.degerlendir(text, jsonb) to authenticated;

-- Değerlendirme özetleri: önce her kişinin kendi ortalaması, sonra kişilerin
-- ortalaması; çok başlık puanlayan kişinin oyu fazla sayılmaz. 3 kişiden az
-- olan dönemlerin kişi sayısı da gösterilmez.
create or replace function public.degerlendirme_ozetleri()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with kisi as (
    select mekan_id, kullanici,
           avg(deger) as ort,
           avg(deger) filter (where (now() - zaman) <= interval '30 days') as yeni_ort,
           avg(deger) filter (where (now() - zaman) > interval '30 days'
                                and (now() - zaman) <= interval '90 days') as onceki_ort
      from public.degerlendirmeler
     group by mekan_id, kullanici
  ), yer as (
    select mekan_id,
           count(*) as kisi,
           avg(ort) as ort,
           count(yeni_ort) as yeni_kisi,
           avg(yeni_ort) as yeni_ort,
           count(onceki_ort) as onceki_kisi,
           avg(onceki_ort) as onceki_ort
      from kisi
     group by mekan_id
  )
  select coalesce(jsonb_object_agg(mekan_id, jsonb_build_object(
    'kisi', kisi,
    'puan', round(((ort - 1) / 3 * 10)::numeric, 1),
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

create index if not exists degerlendirmeler_kullanici_zaman
  on public.degerlendirmeler (kullanici, zaman);

-- Ziyaret -------------------------------------------------------------------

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
  if p_mekan_id is null or p_mekan_id !~ '^[A-Za-z0-9:_.-]{1,80}$' then
    raise exception 'Yer kimliği gerekli' using errcode = '22023';
  end if;
  perform pg_advisory_xact_lock(hashtext('ziyaret:' || k::text));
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
  -- 7 günden eski kayıtları aynı anda yalnız bir istek siler.
  if pg_try_advisory_xact_lock(hashtext('ziyaret_temizligi')) then
    delete from public.ziyaretler z where z.gun < bugun - 7;
  end if;
end;
$$;

revoke all on function public.ziyaret_et(text) from public, anon;
grant execute on function public.ziyaret_et(text) to authenticated;

-- Öneri oyu -----------------------------------------------------------------

create or replace function public.oneri_oyla(p_oneri bigint, p_deger integer)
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
  if p_deger not in (-1, 1) then
    raise exception 'Oy 1 ya da -1 olmalı' using errcode = '22023';
  end if;
  perform pg_advisory_xact_lock(hashtext('oy:' || k::text));
  -- Günde en çok 200 oy.
  select count(*) into sayi
    from public.oneri_oylari o
   where o.kullanici = k and o.zaman > now() - interval '1 day';
  if sayi >= 200 then
    return;
  end if;
  -- Yalnız son 90 gündeki, bekleyen ve başkasının önerisine.
  if not exists (
    select 1 from public.geri_bildirimler g
     where g.id = p_oneri and g.tur = 'eksikYer' and g.durum = 'bekliyor'
       and g.zaman > now() - interval '90 days'
       and g.kullanici is distinct from k
  ) then
    return;
  end if;
  insert into public.oneri_oylari (oneri, kullanici, deger)
  values (p_oneri, k, p_deger)
  on conflict (oneri, kullanici) do update set deger = excluded.deger, zaman = now();
end;
$$;

revoke all on function public.oneri_oyla(bigint, integer) from public, anon;
grant execute on function public.oneri_oyla(bigint, integer) to authenticated;

-- Bildirim fotoğrafları -------------------------------------------------------

-- Bir hesabın son 24 saatte yüklediği bildirim fotoğrafı sayısı.
create or replace function public.bildirim_foto_sayisi()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select count(*)::integer
    from storage.objects o
   where o.bucket_id = 'bildirim-fotograflari'
     and (storage.foldername(o.name))[1] = auth.uid()::text
     and o.created_at > now() - interval '1 day';
$$;

revoke all on function public.bildirim_foto_sayisi() from public, anon;
grant execute on function public.bildirim_foto_sayisi() to authenticated;

-- Yalnız kendi klasörüne, düz adlı bir JPEG ve günde en çok 30 fotoğraf.
drop policy if exists "bildirim fotografi yukle" on storage.objects;
create policy "bildirim fotografi yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'bildirim-fotograflari'
    and name ~ ('^' || auth.uid()::text || '/[A-Za-z0-9_-]{1,80}\.jpg$')
    and public.bildirim_foto_sayisi() < 30
  );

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
  perform pg_advisory_xact_lock(hashtext('bildirim:' || k::text));
  -- Bir hesap günde en çok 30 bildirim gönderebilir.
  select count(*) into sayi
    from public.geri_bildirimler g
   where g.kullanici = k and g.zaman > now() - interval '1 day';
  if sayi >= 30 then
    return;
  end if;
  -- Yalnız kendi klasöründe gerçekten yüklenmiş fotoğraflar; en çok 3.
  select coalesce(array_agg(f), '{}') into fotolar
    from (
      select distinct f from unnest(coalesce(p_fotograflar, '{}')) as f
       where f ~ ('^' || k::text || '/[A-Za-z0-9_-]{1,80}\.jpg$')
         and exists (
           select 1 from storage.objects o
            where o.bucket_id = 'bildirim-fotograflari' and o.name = f
         )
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
