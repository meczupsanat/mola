-- 29 Aralık 12.00 sürümünün düzeltmesi: o sürüm 28 Aralık'taki iki kuralı
-- geri almıştı. Burada üçü birlikte:
-- 1. Önce her kişinin kendi ortalaması, sonra kişilerin ortalaması; çok
--    başlık puanlayanın oyu fazla sayılmaz.
-- 2. 3 kişiden az olan dönemlerin kişi sayısı da gösterilmez.
-- 3. Askıya almada (aski_*, son30, onceki) yalnız hesabı değerlendirdiği
--    gün en az 7 günlük olanların değerlendirmesi sayılır; yerde son 7 gün
--    içinde bulunmuş olmak degerlendir() tarafından zaten istenir.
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
           avg(deger) filter (where sayilir
                                and (now() - zaman) <= interval '30 days') as yeni_ort,
           avg(deger) filter (where sayilir
                                and (now() - zaman) > interval '30 days'
                                and (now() - zaman) <= interval '90 days') as onceki_ort
      from satir
     group by mekan_id, kullanici
  ), yer as (
    select mekan_id,
           count(*) as kisi,
           avg(ort) as ort,
           count(aski_ort) as aski_kisi,
           avg(aski_ort) as aski_ort,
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
