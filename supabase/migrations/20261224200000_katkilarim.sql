-- "Katkılarım" (Müslüm, 24 Aralık 2026; paylaşım kararları): kullanıcının
-- kendi gönderdikleri ve ne durumda oldukları, Puanlarım ekranında.

create or replace function public.katkilarim()
returns table (tur text, baslik text, durum text, zaman timestamptz)
language sql
stable
security definer
set search_path = ''
as $$
  select * from (
    select 'foto'::text, coalesce(g.mekan_adi, ''), g.foto_durum, g.zaman
      from public.geri_bildirimler g
     where g.kullanici = auth.uid() and g.foto_izni
       and coalesce(array_length(g.fotograflar, 1), 0) > 0
    union all
    select 'ses', coalesce(s.mekan_adi, s.mekan_id), s.durum, s.zaman
      from public.yerel_sesler s where s.kullanici = auth.uid()
    union all
    select 'yer', y.ad, y.durum, y.zaman
      from public.yerel_yerler y where y.kullanici = auth.uid()
    union all
    select 'sarki', k.eser_adi, k.durum, k.zaman
      from public.sehir_sarkilari k where k.kullanici = auth.uid()
    union all
    select 'rota', r.ad, case when r.gizli then 'gizli' else 'yayinda' end, r.zaman
      from public.paylasilan_rotalar r where r.kullanici = auth.uid()
  ) t
  order by 4 desc
  limit 100;
$$;
revoke all on function public.katkilarim() from public, anon;
grant execute on function public.katkilarim() to authenticated;
