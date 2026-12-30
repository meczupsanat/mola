-- Müslüm, 31 Aralık 2026: "En çok oy alan şarkı şehrin şarkısı olur ama süre
-- belirtmemiş ... yarışmanın bir anlamı olduğunu bilmeli insanlar" ve "kaşif
-- olarak kişinin adının geçeceği yazmıyor".
--
-- 1) Şehrin şarkısı da Ayın kapağı gibi aylık olur: bir ay boyunca en çok oy
--    alan şarkı, sonraki ay boyunca şehrin şarkısıdır. Oylar her ay baştan
--    sayılır; geçen ayın oyları silinmez.
-- 2) Ses, fotoğraf ve yerel anlatım gönderen, isterse görünecek adını yazar.
--
-- Eski uygulama çalışmaya devam eder: var olan işlevlerin adı, girdisi ve
-- döndürdüğü sütunlar değişmez.

-- 1. Ayın şarkısı ------------------------------------------------------------

create or replace function public.istanbul_ayi(p_an timestamptz default now())
returns date
language sql
stable
set search_path = ''
as $$
  select date_trunc('month', p_an at time zone 'Europe/Istanbul')::date;
$$;
revoke all on function public.istanbul_ayi(timestamptz) from public, anon, authenticated;

-- Şimdiye kadarki oylar kurulduğu ayın oyu sayılır.
alter table public.sarki_oylari
  add column if not exists ay date not null default public.istanbul_ayi(),
  add column if not exists zaman timestamptz not null default now();
alter table public.sarki_oylari drop constraint if exists sarki_oylari_pkey;
alter table public.sarki_oylari
  add constraint sarki_oylari_pkey primary key (sarki, kullanici, ay);

create table if not exists public.sehir_sarki_aylari (
  sehir text not null check (char_length(sehir) <= 40),
  ay date not null,
  sarki bigint not null references public.sehir_sarkilari (id) on delete cascade,
  primary key (sehir, ay)
);
alter table public.sehir_sarki_aylari enable row level security;
revoke all on public.sehir_sarki_aylari from anon, authenticated;

create or replace function public.sehir_sarkilari_listesi(p_sehir text)
returns table (
  id bigint, eser_adi text, gorunen_ad text, tur text, yol text,
  oy integer, oyladim boolean, benim boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select s.id, s.eser_adi, s.gorunen_ad, s.tur, s.yol,
         (select count(*) from public.sarki_oylari o
            join auth.users u on u.id = o.kullanici
           where o.sarki = s.id and o.ay = public.istanbul_ayi()
             and (u.created_at <= (select public.oy_siniri())
                  or o.kullanici = auth.uid()))::integer as oy,
         exists (select 1 from public.sarki_oylari o
                  where o.sarki = s.id and o.kullanici = auth.uid()
                    and o.ay = public.istanbul_ayi()),
         s.kullanici = auth.uid()
    from public.sehir_sarkilari s
   where s.sehir = p_sehir and s.durum = 'oylamada'
   order by oy desc, s.zaman
   limit 30;
$$;

create or replace function public.sarki_oyla(p_id bigint, p_oy boolean)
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
  if p_oy then
    if exists (select 1 from public.sehir_sarkilari s
                where s.id = p_id and s.durum = 'oylamada' and s.kullanici is distinct from k) then
      insert into public.sarki_oylari (sarki, kullanici) values (p_id, k)
      on conflict do nothing;
    end if;
  else
    -- Yalnız bu ayın oyu geri alınır; biten ayın sonucu değişmez.
    delete from public.sarki_oylari
     where sarki = p_id and kullanici = k and ay = public.istanbul_ayi();
  end if;
end;
$$;

-- Bu ayın şarkısı: geçen ay en çok oy alan. Zamanlayıcı gerekmez; ayın ilk
-- isteğinde yazılır. Geçen ay hiç oy yoksa son şarkı sürer (yeni puan yok).
-- Gizlenen ya da silinen şarkı gösterilmez.
create or replace function public.sehrin_sarkisi(p_sehir text)
returns table (id bigint, eser_adi text, gorunen_ad text, tur text, yol text, benim boolean)
language plpgsql
security definer
set search_path = ''
as $$
declare
  bu_ay date := public.istanbul_ayi();
  gecen date := (public.istanbul_ayi() - interval '1 month')::date;
  secilen bigint;
  sahip uuid;
  n integer;
begin
  if not public.sehir_gecerli(p_sehir) then
    return;
  end if;
  if not exists (select 1 from public.sehir_sarki_aylari a
                  where a.sehir = p_sehir and a.ay = bu_ay) then
    select s.id into secilen
      from public.sehir_sarkilari s
      join public.sarki_oylari o on o.sarki = s.id and o.ay = gecen
      join auth.users u on u.id = o.kullanici
     where s.sehir = p_sehir and s.durum = 'oylamada'
       and u.created_at <= public.oy_siniri()
     group by s.id
     order by count(*) desc, min(o.zaman), s.id
     limit 1;
    if secilen is not null then
      insert into public.sehir_sarki_aylari (sehir, ay, sarki)
      values (p_sehir, bu_ay, secilen)
      on conflict do nothing;
      get diagnostics n = row_count;
      if n = 1 then
        select s.kullanici into sahip from public.sehir_sarkilari s where s.id = secilen;
        if sahip is not null then
          insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
          values (sahip, 'kapak', 100, 'sarki-' || secilen);
        end if;
      end if;
    end if;
  end if;
  return query
    select s.id, s.eser_adi, s.gorunen_ad, s.tur, s.yol,
           coalesce(s.kullanici = auth.uid(), false)
      from public.sehir_sarki_aylari a
      join public.sehir_sarkilari s on s.id = a.sarki
     where a.sehir = p_sehir and s.durum = 'oylamada'
     order by a.ay desc
     limit 1;
end;
$$;
revoke all on function public.sehrin_sarkisi(text) from public, anon;
grant execute on function public.sehrin_sarkisi(text) to authenticated;

-- 2. Kâşifin görünen adı -----------------------------------------------------
-- Ayrı tabloda durur: hesap silinince ad da silinir, onaylı katkı kalsa bile
-- adsız kalır.

create table if not exists public.kasif_adlari (
  tur text not null check (tur in ('foto', 'ses', 'yer')),
  hedef text not null check (char_length(hedef) <= 200),
  kullanici uuid not null references auth.users (id) on delete cascade,
  ad text not null check (char_length(ad) between 2 and 40),
  primary key (tur, hedef)
);
create index if not exists kasif_adlari_kullanici on public.kasif_adlari (kullanici);
alter table public.kasif_adlari enable row level security;
revoke all on public.kasif_adlari from anon, authenticated;

-- Yalnız kendi gönderdiğinin altına ad yazılır. Boş ad, yazılanı siler.
-- Onaylanan katkının adı sonradan değiştirilemez (incelenen ad görünür),
-- ama silinebilir.
create or replace function public.kasif_adi_yaz(p_tur text, p_hedefler text[], p_ad text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  a text := btrim(regexp_replace(coalesce(p_ad, ''), '\s+', ' ', 'g'));
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if p_tur not in ('foto', 'ses', 'yer') or coalesce(array_length(p_hedefler, 1), 0) not between 1 and 5 then
    raise exception 'Geçersiz kayıt' using errcode = '22023';
  end if;
  if a = '' then
    delete from public.kasif_adlari x
     where x.kullanici = k and x.tur = p_tur and x.hedef = any (p_hedefler);
    return;
  end if;
  if char_length(a) not between 2 and 40 or a ~ '[[:cntrl:]<>@/]' or a ~* 'www\.|https?:' then
    raise exception 'Ad geçersiz' using errcode = '22023';
  end if;
  if public.uygunsuz_mu(a) then
    raise exception 'Uygunsuz söz var' using errcode = '22023';
  end if;
  insert into public.kasif_adlari (tur, hedef, kullanici, ad)
  select p_tur, h, k, a
    from unnest(p_hedefler) h
   where case p_tur
           when 'foto' then exists (select 1 from public.geri_bildirimler g
                                     where g.kullanici = k and h = any (g.fotograflar)
                                       and g.foto_izni and g.foto_durum = 'bekliyor')
           when 'ses' then exists (select 1 from public.yerel_sesler s
                                    where s.kullanici = k and s.yol = h and s.durum = 'bekliyor')
           else exists (select 1 from public.yerel_yerler y
                         where y.kullanici = k and y.id::text = h
                           and y.durum in ('dogrulama', 'onay'))
         end
  on conflict (tur, hedef) do update set ad = excluded.ad
    where public.kasif_adlari.kullanici = k;
end;
$$;
revoke all on function public.kasif_adi_yaz(text, text[], text) from public, anon;
grant execute on function public.kasif_adi_yaz(text, text[], text) to authenticated;

-- Yayındaki katkıların adları; yönetici bekleyenlerinkini de görür.
create or replace function public.kasif_adlari_getir(p_tur text, p_hedefler text[])
returns table (hedef text, ad text)
language sql
stable
security definer
set search_path = ''
as $$
  select x.hedef, x.ad
    from public.kasif_adlari x
   where x.tur = p_tur
     and x.hedef = any (p_hedefler[1:100])
     and (x.kullanici = auth.uid()
          or public.yonetici_mi()
          or case x.tur
               when 'foto' then exists (select 1 from public.onayli_fotograflar o where o.yol = x.hedef)
               when 'ses' then exists (select 1 from public.yerel_sesler s
                                        where s.yol = x.hedef and s.durum = 'onaylandi')
               else exists (select 1 from public.yerel_yerler y
                             where y.id::text = x.hedef and y.durum = 'onaylandi')
             end);
$$;
revoke all on function public.kasif_adlari_getir(text, text[]) from public;
grant execute on function public.kasif_adlari_getir(text, text[]) to anon, authenticated;

-- "Verilerimi sil"in ilk adımı adları da kaldırır.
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
  delete from public.kasif_adlari where kullanici = k;
  delete from public.tesekkurler where hedef like k::text || '/%';
  delete from public.geri_bildirimler where kullanici = k;
  delete from public.yerel_sesler where kullanici = k;
  delete from public.sehir_sarkilari where kullanici = k;
end;
$$;
