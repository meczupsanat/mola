-- Bütün yerlerin değerlendirme özetleri tek istekte: harita sıralaması
-- ve işletmelerin askıya alınması için (Müslüm, 19 ve 23 Aralık 2026).
--
-- Dönen: {"mekan-id": {"kisi": 12, "puan": 7.4, "son30": 6.1,
--          "onceki": 7.9, "son30_kisi": 4, "onceki_kisi": 8}, ...}
-- puan, başlık ortalamalarının ortalamasının 10 üzerinden değeridir.
-- Yalnız en az 3 farklı kişinin değerlendirdiği yerler döner; kimin ne
-- verdiği dönmez.
create or replace function public.degerlendirme_ozetleri()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with satir as (
    select mekan_id, kullanici, deger,
           (now() - zaman) <= interval '30 days' as yeni,
           (now() - zaman) > interval '30 days'
             and (now() - zaman) <= interval '90 days' as onceki
      from public.degerlendirmeler
  ), yer as (
    select mekan_id,
           count(distinct kullanici) as kisi,
           avg(deger) as ort,
           count(distinct kullanici) filter (where yeni) as yeni_kisi,
           avg(deger) filter (where yeni) as yeni_ort,
           count(distinct kullanici) filter (where onceki) as onceki_kisi,
           avg(deger) filter (where onceki) as onceki_ort
      from satir
     group by mekan_id
  )
  select coalesce(jsonb_object_agg(mekan_id, jsonb_build_object(
    'kisi', kisi,
    'puan', round(((ort - 1) / 3 * 10)::numeric, 1),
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
