-- Akış'taki "En yeni" sırası (Müslüm, 30 Aralık 2026: "Başla"). Yürüyüş ve
-- yerel anlatım kartlarının ne zaman paylaşıldığı dönmüyordu, bu kartlar
-- listenin sonuna diziliyordu. İki işlev artık "olusturma" anını da döndürür;
-- yürüyüşün "zaman" alanı eskisi gibi buluşma saatidir. Kimlerin neyi göreceği,
-- sıra ve sayı sınırı değişmedi. Eski uygulama fazladan alanı okumaz, çalışmaya
-- devam eder.
--
-- Dönen sütunlar değiştiği için işlevler silinip yeniden kurulur; bu yüzden
-- izinleri de burada yeniden verilir.

drop function if exists public.sehir_yerel_yerleri(text);
create function public.sehir_yerel_yerleri(p_sehir text)
returns table (
  id bigint, ad text, anlatim text, enlem numeric, boylam numeric,
  durum text, dogrulama integer, benim boolean, dogruladim boolean,
  olusturma timestamptz
)
language sql
stable
security definer
set search_path = ''
as $$
  select y.id, y.ad, y.anlatim, y.enlem, y.boylam, y.durum,
         (select count(*) from public.yerel_yer_dogrulamalari d
            join auth.users u on u.id = d.kullanici
           where d.yer = y.id
             and (u.created_at <= (select public.oy_siniri())
                  or d.kullanici = auth.uid()))::integer,
         y.kullanici = auth.uid(),
         exists (select 1 from public.yerel_yer_dogrulamalari d
                  where d.yer = y.id and d.kullanici = auth.uid()),
         y.zaman
    from public.yerel_yerler y
   where y.sehir = p_sehir and y.durum in ('dogrulama', 'onay', 'onaylandi')
   order by (y.durum = 'onaylandi') desc,
            (y.kullanici is not distinct from auth.uid()) desc,
            public.yeni_hesap_mi(y.kullanici), y.zaman desc
   limit 100;
$$;
revoke all on function public.sehir_yerel_yerleri(text) from public, anon;
grant execute on function public.sehir_yerel_yerleri(text) to authenticated;

drop function if exists public.sehir_yuruyusleri(text);
create function public.sehir_yuruyusleri(p_sehir text)
returns table (
  id bigint, mekan_id text, mekan_adi text, rota uuid, rota_adi text,
  zaman timestamptz, "not" text, katilimci integer, katildim boolean,
  benim boolean, olusturma timestamptz
)
language sql
stable
security definer
set search_path = ''
as $$
  select q.* from (
    select y.id, y.mekan_id, y.mekan_adi, y.rota,
           case when r.gizli then null else r.ad end, y.zaman, y."not",
           (select count(*) from public.yuruyus_katilimlari k
              join auth.users u on u.id = k.kullanici
             where k.yuruyus = y.id
               and (u.created_at <= (select public.yeni_siniri())
                    or k.kullanici in (y.kullanici, auth.uid())))::integer,
           exists (select 1 from public.yuruyus_katilimlari k
                    where k.yuruyus = y.id and k.kullanici = auth.uid()),
           y.kullanici = auth.uid(), y.olusturma
      from public.birlikte_yuruyusler y
      left join public.paylasilan_rotalar r on r.id = y.rota
     where y.sehir = p_sehir and not y.iptal and not y.gizli
       and y.zaman > now() - interval '1 hour'
     order by (exists (select 1 from public.yuruyus_katilimlari k
                        where k.yuruyus = y.id and k.kullanici = auth.uid())) desc,
              public.yeni_hesap_mi(y.kullanici), y.zaman
     limit 30
  ) q (id, mekan_id, mekan_adi, rota, rota_adi, zaman, "not", katilimci, katildim, benim,
       olusturma)
  order by q.zaman;
$$;
revoke all on function public.sehir_yuruyusleri(text) from public;
grant execute on function public.sehir_yuruyusleri(text) to anon, authenticated;
