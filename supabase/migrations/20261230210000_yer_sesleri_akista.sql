-- 1) Yer için kaydedilen onaylı sesler Akış'a da düşer. Dosya adresi yine
--    imzalı bağlantıyla alınır; burada yalnız yolu, süresi ve yeri döner.
create or replace function public.sehir_sesleri(p_mekanlar text[])
returns table (yol text, sure_sn integer, mekan_id text, zaman timestamptz)
language sql
stable
security definer
set search_path = ''
as $$
  select s.yol, s.sure_sn, s.mekan_id, s.zaman
    from public.yerel_sesler s
   where s.mekan_id = any(p_mekanlar) and s.durum = 'onaylandi'
   order by s.zaman desc
   limit 60;
$$;
revoke all on function public.sehir_sesleri(text[]) from public;
grant execute on function public.sehir_sesleri(text[]) to anon, authenticated;

-- 2) Günlük not sınırı denemede yok (Müslüm: "günlük sınır olmasın"); yalnız
--    "Yayın koruması" açıkken işler. Aradaki bir dakikalık bekleme kalır.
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
  if public.uygunsuz_mu(m) or public.uygunsuz_mu(y) then
    raise exception 'Notta uygunsuz söz var' using errcode = '22023';
  end if;
  if not public.nokta_gecerli(p_enlem, p_boylam) then
    raise exception 'Yer geçersiz' using errcode = '22023';
  end if;
  if exists (select 1 from public.anlik_notlar n
              where n.kullanici = k
                and n.olusturma > now() - interval '1 minute') then
    raise exception 'Biraz bekle' using errcode = '22023';
  end if;
  if public.yayinda() and (select count(*) from public.anlik_notlar n
       where n.kullanici = k
         and n.olusturma > now() - interval '1 day')
     >= (case when public.yeni_hesap_mi(k) then 6 else 20 end) then
    raise exception '%', case when public.yeni_hesap_mi(k) then 'İlk gün sınırı doldu'
      else 'Bugün için not sınırı doldu' end using errcode = '22023';
  end if;
  insert into public.anlik_notlar (kullanici, sehir, yer_adi, enlem, boylam, metin)
  values (k, p_sehir, y, p_enlem, p_boylam, m)
  returning id into yeni;
  -- Eskiler: 3 günü geçen ve bu yerdeki son 50'nin dışında kalan notlar.
  -- Yayında yer açmak için önce ilk günündeki hesapların notları gider.
  delete from public.anlik_notlar n where n.olusturma < now() - interval '3 days';
  delete from public.anlik_notlar n
   where n.sehir = p_sehir and n.yer_adi = y
     and n.id not in (
       select x.id from public.anlik_notlar x
        where x.sehir = p_sehir and x.yer_adi = y
        order by public.yeni_hesap_mi(x.kullanici), x.olusturma desc limit 50);
  return yeni;
end;
$$;
