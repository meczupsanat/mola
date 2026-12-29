-- Askıya almada sayılan değerlendirenler (Müslüm, 29 Aralık 2026:
-- "yapılması gereken her şeyi"): yerde son 7 gün içinde bulunmuş
-- (degerlendir zaten bunu ister) ve hesabı değerlendirdiği gün en az
-- 7 günlük olanlar. aski_kisi, aski_puan, son30 ve onceki yalnız
-- bunlardan hesaplanır; kisi ve puan (harita sıralaması) hepsinden.
create or replace function public.degerlendirme_ozetleri()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with satir as (
    select d.mekan_id, d.kullanici, d.deger,
           d.zaman >= u.created_at + interval '7 days' as sayilir,
           (now() - d.zaman) <= interval '30 days' as yeni,
           (now() - d.zaman) > interval '30 days'
             and (now() - d.zaman) <= interval '90 days' as onceki
      from public.degerlendirmeler d
      join auth.users u on u.id = d.kullanici
  ), yer as (
    select mekan_id,
           count(distinct kullanici) as kisi,
           avg(deger) as ort,
           count(distinct kullanici) filter (where sayilir) as aski_kisi,
           avg(deger) filter (where sayilir) as aski_ort,
           count(distinct kullanici) filter (where yeni and sayilir) as yeni_kisi,
           avg(deger) filter (where yeni and sayilir) as yeni_ort,
           count(distinct kullanici) filter (where onceki and sayilir) as onceki_kisi,
           avg(deger) filter (where onceki and sayilir) as onceki_ort
      from satir
     group by mekan_id
  )
  select coalesce(jsonb_object_agg(mekan_id, jsonb_build_object(
    'kisi', kisi,
    'puan', round(((ort - 1) / 3 * 10)::numeric, 1),
    'aski_kisi', aski_kisi,
    'aski_puan', case when aski_kisi >= 3 then round(((aski_ort - 1) / 3 * 10)::numeric, 1) end,
    'son30_kisi', yeni_kisi,
    'son30', case when yeni_kisi >= 3 then round(((yeni_ort - 1) / 3 * 10)::numeric, 1) end,
    'onceki_kisi', onceki_kisi,
    'onceki', case when onceki_kisi >= 3 then round(((onceki_ort - 1) / 3 * 10)::numeric, 1) end
  )), '{}'::jsonb)
  from yer
  where kisi >= 3;
$$;

revoke all on function public.degerlendirme_ozetleri() from public, anon;
grant execute on function public.degerlendirme_ozetleri() to authenticated;
