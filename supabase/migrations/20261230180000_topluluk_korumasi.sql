-- Topluluk koruması (Müslüm, 30 Aralık 2026: "Önemli olan yayına çıkınca
-- yaşamamak bunları").
-- 1. Yayın koruması anahtarı. Deneme döneminde kapalıdır: yeni hesapların
--    oyu, puanı ve paylaşımı kısıtlanmaz. Yayına çıkarken yönetici Onay
--    ekranından açar; hesap sayısı artarsa kendiliğinden açılır.
-- 2. Şikâyetler. Her şikâyet yöneticinin önüne ilk andan düşer; içerik ancak
--    güvenilir hesapların şikâyetiyle kendiliğinden gizlenir. Yöneticinin
--    "kalsın" kararı kalıcıdır, asılsız şikâyet eden hesabın sözü geçmez olur.
-- 3. Yönetici girişi. Uzun kodda bir hesabın yanlış denemesi başkasını
--    etkilemez.
-- 4. Depo ve yol tarifi için herkesin ortak kullandığı sınırların korunması.
-- 5. Gönderilen kimlik, ad ve noktaların denetlenmesi.
-- 1. bölümdeki anahtar yalnız "yayında" yazan kuralları etkiler; 2-5 her
-- zaman açıktır. Hiçbir mevcut kayıt silinmez.

-- 1. Yayın koruması ----------------------------------------------------------

create table if not exists public.koruma_ayari (
  tek boolean primary key default true check (tek),
  yayinda boolean not null default false,
  -- Yönetici anahtarı elle kapattıysa kendiliğinden açılmaz.
  elle_kapatildi boolean not null default false,
  otomatik_hesap integer not null default 200 check (otomatik_hesap > 0),
  depo_mb integer not null default 900 check (depo_mb > 0),
  depo_acik_mb integer not null default 600 check (depo_acik_mb > 0),
  yol_gunluk integer not null default 1900 check (yol_gunluk > 0),
  yol_yeni_gunluk integer not null default 1000 check (yol_yeni_gunluk > 0),
  zaman timestamptz not null default now()
);
comment on table public.koruma_ayari is
  'Yayın koruması anahtarı ve herkesin paylaştığı sınırlar. Tek satır.';
insert into public.koruma_ayari (tek) values (true) on conflict do nothing;
alter table public.koruma_ayari enable row level security;
revoke all on public.koruma_ayari from anon, authenticated;

create or replace function public.yayinda()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce((select a.yayinda from public.koruma_ayari a where a.tek), false);
$$;
revoke all on function public.yayinda() from public, anon, authenticated;

-- Oyu ve değerlendirmesi başkalarına sayılan hesapların en geç açılış anı.
-- Deneme döneminde herkes sayılır.
create or replace function public.oy_siniri()
returns timestamptz
language sql
stable
security definer
set search_path = ''
as $$
  select case when public.yayinda() then now() - interval '3 days'
              else 'infinity'::timestamptz end;
$$;
revoke all on function public.oy_siniri() from public, anon, authenticated;

-- İlk günündeki hesapların açılış sınırı (paylaşım ve yükleme sayıları).
create or replace function public.yeni_siniri()
returns timestamptz
language sql
stable
security definer
set search_path = ''
as $$
  select case when public.yayinda() then now() - interval '1 day'
              else 'infinity'::timestamptz end;
$$;
revoke all on function public.yeni_siniri() from public, anon, authenticated;

create or replace function public.yeni_hesap_mi(p_kullanici uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select not exists (
    select 1 from auth.users u
     where u.id = p_kullanici and u.created_at <= public.yeni_siniri()
  );
$$;
revoke all on function public.yeni_hesap_mi(uuid) from public, anon, authenticated;

create or replace function public.koruma_durumu()
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return jsonb_build_object(
    'yayinda', public.yayinda(),
    'kod_uzun', coalesce((select y.uzun from public.yonetim_ayari y where y.tek), false),
    'yanlis_deneme', (select count(*) from public.yonetici_denemeleri d
                       where d.zaman > now() - interval '1 day')
  );
end;
$$;

create or replace function public.koruma_ayarla(p_acik boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  update public.koruma_ayari
     set yayinda = coalesce(p_acik, true),
         elle_kapatildi = not coalesce(p_acik, true),
         zaman = now()
   where tek;
end;
$$;
revoke all on function public.koruma_durumu() from public, anon;
revoke all on function public.koruma_ayarla(boolean) from public, anon;
grant execute on function public.koruma_durumu() to authenticated;
grant execute on function public.koruma_ayarla(boolean) to authenticated;

-- 2. Şikâyetler --------------------------------------------------------------

alter table public.rota_sikayetleri
  add column if not exists sayilir boolean not null default false,
  add column if not exists sonuc text check (sonuc in ('hakli', 'asilsiz'));
alter table public.yerel_yer_sikayetleri
  add column if not exists zaman timestamptz not null default now(),
  add column if not exists sayilir boolean not null default false,
  add column if not exists sonuc text check (sonuc in ('hakli', 'asilsiz'));
alter table public.yuruyus_sikayetleri
  add column if not exists zaman timestamptz not null default now(),
  add column if not exists sayilir boolean not null default false,
  add column if not exists sonuc text check (sonuc in ('hakli', 'asilsiz'));
alter table public.sarki_telif_bildirimleri
  add column if not exists zaman timestamptz not null default now(),
  add column if not exists sayilir boolean not null default false,
  add column if not exists sonuc text check (sonuc in ('hakli', 'asilsiz'));

create index if not exists rota_sikayetleri_kullanici
  on public.rota_sikayetleri (kullanici, zaman);
create index if not exists yerel_yer_sikayetleri_kullanici
  on public.yerel_yer_sikayetleri (kullanici, zaman);
create index if not exists yuruyus_sikayetleri_kullanici
  on public.yuruyus_sikayetleri (kullanici, zaman);
create index if not exists sarki_telif_bildirimleri_kullanici
  on public.sarki_telif_bildirimleri (kullanici, zaman);

-- Yöneticinin şikâyet üzerine baktığı an; doluysa kendiliğinden gizlenmez.
alter table public.paylasilan_rotalar add column if not exists incelendi timestamptz;
alter table public.yerel_yerler add column if not exists incelendi timestamptz;
alter table public.birlikte_yuruyusler add column if not exists incelendi timestamptz;
alter table public.sehir_sarkilari add column if not exists incelendi timestamptz;
alter table public.anlik_notlar add column if not exists incelendi timestamptz;

-- Bir hesabın bütün şikâyetleri.
create or replace view public.butun_sikayetler
with (security_invoker = true) as
  select kullanici, zaman, sayilir, sonuc from public.rota_sikayetleri
  union all
  select kullanici, zaman, sayilir, sonuc from public.yerel_yer_sikayetleri
  union all
  select kullanici, zaman, sayilir, sonuc from public.yuruyus_sikayetleri
  union all
  select kullanici, zaman, sayilir, sonuc from public.sarki_telif_bildirimleri;
revoke all on public.butun_sikayetler from anon, authenticated;

-- Şikâyetten önce çağrılır: günlük sınırı denetler ve bu şikâyetin içeriği
-- kendiliğinden gizlemeye sayılıp sayılmayacağını söyler. Sayılmayan şikâyet
-- de kaydedilir ve yöneticinin önüne düşer.
create or replace function public.sikayet_hazirla(p_kullanici uuid)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  bugunku integer;
  sayilan integer;
  asilsiz integer;
begin
  if p_kullanici is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('sikayet:' || p_kullanici::text));
  select count(*), count(*) filter (where s.sayilir)
    into bugunku, sayilan
    from public.butun_sikayetler s
   where s.kullanici = p_kullanici and s.zaman > now() - interval '1 day';
  if bugunku >= 20 then
    raise exception 'Bugün için şikâyet sınırı doldu' using errcode = '22023';
  end if;
  select count(*) into asilsiz
    from public.butun_sikayetler s
   where s.kullanici = p_kullanici and s.sonuc = 'asilsiz'
     and s.zaman > now() - interval '180 days';
  return sayilan < 5
     and asilsiz < 3
     and exists (select 1 from auth.users u
                  where u.id = p_kullanici
                    and u.created_at <= now() - interval '3 days')
     and (select count(distinct h.gun) from public.puan_hareketleri h
           where h.kullanici = p_kullanici and h.tur <> 'aktarim') >= 2;
end;
$$;
revoke all on function public.sikayet_hazirla(uuid) from public, anon, authenticated;

create or replace function public.rota_sikayet(p_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  s boolean := public.sikayet_hazirla(k);
begin
  insert into public.rota_sikayetleri (rota, kullanici, sayilir)
  select r.id, k, s from public.paylasilan_rotalar r
   where r.id = p_id and r.kullanici <> k
  on conflict do nothing;
  update public.paylasilan_rotalar r set gizli = true
   where r.id = p_id and r.incelendi is null
     and (select count(*) from public.rota_sikayetleri x
           where x.rota = p_id and x.sayilir and x.sonuc is null) >= 3;
end;
$$;

create or replace function public.yerel_yer_sikayet(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  s boolean := public.sikayet_hazirla(k);
begin
  insert into public.yerel_yer_sikayetleri (yer, kullanici, sayilir)
  select y.id, k, s from public.yerel_yerler y
   where y.id = p_id and y.kullanici is distinct from k
  on conflict do nothing;
  update public.yerel_yerler y set durum = 'gizli'
   where y.id = p_id and y.durum <> 'reddedildi' and y.incelendi is null
     and (select count(*) from public.yerel_yer_sikayetleri x
           where x.yer = p_id and x.sayilir and x.sonuc is null) >= 3;
end;
$$;

create or replace function public.yuruyus_sikayet(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  s boolean := public.sikayet_hazirla(k);
begin
  insert into public.yuruyus_sikayetleri (yuruyus, kullanici, sayilir)
  select y.id, k, s from public.birlikte_yuruyusler y
   where y.id = p_id and y.kullanici <> k
  on conflict do nothing;
  update public.birlikte_yuruyusler y set gizli = true
   where y.id = p_id and y.incelendi is null
     and (select count(*) from public.yuruyus_sikayetleri x
           where x.yuruyus = p_id and x.sayilir and x.sonuc is null) >= 3;
end;
$$;

create or replace function public.sarki_telif_bildir(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  s boolean := public.sikayet_hazirla(k);
begin
  insert into public.sarki_telif_bildirimleri (sarki, kullanici, sayilir)
  select x.id, k, s from public.sehir_sarkilari x
   where x.id = p_id and x.kullanici is distinct from k
  on conflict do nothing;
  update public.sehir_sarkilari x set durum = 'gizli'
   where x.id = p_id and x.durum = 'oylamada' and x.incelendi is null
     and (select count(*) from public.sarki_telif_bildirimleri t
           where t.sarki = p_id and t.sayilir and t.sonuc is null) >= 2;
end;
$$;

-- Yöneticinin göreceği şikâyetler: açık şikâyeti olan her içerik, ilk
-- şikâyetten başlayarak. Gizlenen yerel yer ve şarkılar kendi listelerinde.
create or replace function public.sikayet_kuyrugu()
returns table (
  tur text, id text, sehir text, baslik text, metin text,
  sikayet integer, sayilan integer, gizli boolean, zaman timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return query
  select * from (
    select 'rota'::text, r.id::text, r.sehir, r.ad,
           array_to_string(r.durak_adlari, ', '),
           count(*)::integer, (count(*) filter (where s.sayilir))::integer,
           r.gizli, max(s.zaman)
      from public.paylasilan_rotalar r
      join public.rota_sikayetleri s on s.rota = r.id and s.sonuc is null
     group by r.id
    union all
    select 'yuruyus', y.id::text, y.sehir, y.mekan_adi,
           to_char(y.zaman at time zone 'Europe/Istanbul', 'DD.MM.YYYY HH24.MI')
             || case when y."not" = '' then '' else ' · ' || y."not" end,
           count(*)::integer, (count(*) filter (where s.sayilir))::integer,
           y.gizli, max(s.zaman)
      from public.birlikte_yuruyusler y
      join public.yuruyus_sikayetleri s on s.yuruyus = y.id and s.sonuc is null
     where not y.iptal and y.zaman > now() - interval '1 day'
     group by y.id
    union all
    select 'yer', y.id::text, y.sehir, y.ad, y.anlatim,
           count(*)::integer, (count(*) filter (where s.sayilir))::integer,
           false, max(s.zaman)
      from public.yerel_yerler y
      join public.yerel_yer_sikayetleri s on s.yer = y.id and s.sonuc is null
     where y.durum in ('dogrulama', 'onay', 'onaylandi')
     group by y.id
    union all
    select 'sarki', x.id::text, x.sehir, x.eser_adi, x.gorunen_ad,
           count(*)::integer, (count(*) filter (where s.sayilir))::integer,
           false, max(s.zaman)
      from public.sehir_sarkilari x
      join public.sarki_telif_bildirimleri s on s.sarki = x.id and s.sonuc is null
     where x.durum = 'oylamada'
     group by x.id
    union all
    select 'not', n.id::text, n.sehir, n.yer_adi, n.metin,
           count(*)::integer, 0, false, n.olusturma
      from public.anlik_notlar n
      join public.anlik_not_tepkileri t on t."not" = n.id and t.tur = 'yanlis'
     where n.incelendi is null and n.olusturma > now() - interval '3 days'
     group by n.id
    having count(*) >= 2
  ) q (tur, id, sehir, baslik, metin, sikayet, sayilan, gizli, zaman)
  order by q.gizli desc, q.sayilan desc, q.sikayet desc, q.zaman desc
  limit 50;
end;
$$;

-- Yöneticinin kararı. Kalsın: içerik görünür kalır (gizlendiyse geri gelir)
-- ve bir daha kendiliğinden gizlenmez. Kaldır: içerik gizlenir, anlık not
-- silinir.
create or replace function public.sikayet_karar(p_tur text, p_id text, p_kalsin boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  karar text := case when p_kalsin then 'asilsiz' else 'hakli' end;
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  if p_kalsin is null then
    raise exception 'Karar gerekli' using errcode = '22023';
  end if;
  if p_tur = 'rota' then
    update public.paylasilan_rotalar r
       set gizli = not p_kalsin, incelendi = now() where r.id = p_id::uuid;
    update public.rota_sikayetleri s set sonuc = karar
     where s.rota = p_id::uuid and s.sonuc is null;
  elsif p_tur = 'yuruyus' then
    update public.birlikte_yuruyusler y
       set gizli = not p_kalsin, incelendi = now() where y.id = p_id::bigint;
    update public.yuruyus_sikayetleri s set sonuc = karar
     where s.yuruyus = p_id::bigint and s.sonuc is null;
  elsif p_tur = 'yer' then
    update public.yerel_yerler y
       set durum = case when p_kalsin then y.durum else 'reddedildi' end,
           incelendi = now()
     where y.id = p_id::bigint and y.durum in ('dogrulama', 'onay', 'onaylandi');
    update public.yerel_yer_sikayetleri s set sonuc = karar
     where s.yer = p_id::bigint and s.sonuc is null;
  elsif p_tur = 'sarki' then
    update public.sehir_sarkilari x
       set durum = case when p_kalsin then x.durum else 'reddedildi' end,
           incelendi = now()
     where x.id = p_id::bigint and x.durum = 'oylamada';
    update public.sarki_telif_bildirimleri s set sonuc = karar
     where s.sarki = p_id::bigint and s.sonuc is null;
  elsif p_tur = 'not' then
    if p_kalsin then
      update public.anlik_notlar n set incelendi = now() where n.id = p_id::bigint;
    else
      delete from public.anlik_notlar n where n.id = p_id::bigint;
    end if;
  else
    raise exception 'Bilinmeyen tür' using errcode = '22023';
  end if;
end;
$$;
revoke all on function public.sikayet_kuyrugu() from public, anon;
revoke all on function public.sikayet_karar(text, text, boolean) from public, anon;
grant execute on function public.sikayet_kuyrugu() to authenticated;
grant execute on function public.sikayet_karar(text, text, boolean) to authenticated;

-- Gizlenen yerel yer ve şarkının kararı da şikâyetleri silmez, sonuçlandırır.
create or replace function public.yerel_yer_karar(p_id bigint, p_onay boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  y public.yerel_yerler%rowtype;
  sikayetli boolean;
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  select * into y from public.yerel_yerler where id = p_id for update;
  if y.id is null or y.durum not in ('onay', 'gizli') then
    return;
  end if;
  update public.yerel_yer_sikayetleri
     set sonuc = case when p_onay then 'asilsiz' else 'hakli' end
   where yer = p_id and sonuc is null;
  sikayetli := found;
  if not p_onay then
    update public.yerel_yerler set durum = 'reddedildi' where id = p_id;
    return;
  end if;
  update public.yerel_yerler
     set durum = 'onaylandi',
         incelendi = case when sikayetli or y.durum = 'gizli' then now() else incelendi end
   where id = p_id;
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

create or replace function public.sarki_karar(p_id bigint, p_onay boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  s public.sehir_sarkilari%rowtype;
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  select * into s from public.sehir_sarkilari where id = p_id for update;
  if s.id is null or s.durum not in ('bekliyor', 'gizli') then
    return;
  end if;
  update public.sarki_telif_bildirimleri
     set sonuc = case when p_onay then 'asilsiz' else 'hakli' end
   where sarki = p_id and sonuc is null;
  if not p_onay then
    update public.sehir_sarkilari set durum = 'reddedildi' where id = p_id;
    return;
  end if;
  update public.sehir_sarkilari
     set durum = 'oylamada',
         incelendi = case when s.durum = 'gizli' then now() else incelendi end
   where id = p_id;
  -- Puan yalnız ilk onayda.
  if s.durum = 'bekliyor' and s.kullanici is not null then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
    values (s.kullanici, 'katki', 100, 'sarki-' || p_id);
  end if;
end;
$$;

-- Onay listeleri: ilk günündeki hesapların gönderdikleri sonra gelir; şikâyet
-- sayısı yalnız sonuçlanmamış olanlar.
create or replace function public.onay_bekleyen_fotograflar()
returns table (
  id bigint, tur text, mekan_id text, mekan_adi text, "not" text,
  fotograflar text[], zaman timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return query
    select g.id, g.tur, g.mekan_id, g.mekan_adi, g."not", g.fotograflar, g.zaman
      from public.geri_bildirimler g
     where g.foto_izni and g.foto_durum = 'bekliyor'
       and coalesce(array_length(g.fotograflar, 1), 0) > 0
     order by public.yeni_hesap_mi(g.kullanici), g.zaman
     limit 50;
end;
$$;

create or replace function public.onay_bekleyen_sesler()
returns table (id bigint, mekan_id text, mekan_adi text, yol text, sure_sn integer, zaman timestamptz)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return query
    select s.id, s.mekan_id, s.mekan_adi, s.yol, s.sure_sn, s.zaman
      from public.yerel_sesler s where s.durum = 'bekliyor'
     order by public.yeni_hesap_mi(s.kullanici), s.zaman limit 50;
end;
$$;

create or replace function public.onay_bekleyen_sarkilar()
returns table (
  id bigint, sehir text, eser_adi text, gorunen_ad text, tur text, yol text,
  durum text, telif integer
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return query
    select s.id, s.sehir, s.eser_adi, s.gorunen_ad, s.tur, s.yol, s.durum,
           (select count(*) from public.sarki_telif_bildirimleri t
             where t.sarki = s.id and t.sonuc is null)::integer
      from public.sehir_sarkilari s
     where s.durum in ('bekliyor', 'gizli')
     order by (s.durum = 'gizli') desc, public.yeni_hesap_mi(s.kullanici), s.zaman
     limit 50;
end;
$$;

create or replace function public.onay_bekleyen_yerel_yerler()
returns table (
  id bigint, sehir text, ad text, anlatim text, enlem numeric, boylam numeric,
  durum text, dogrulama integer, sikayet integer, zaman timestamptz
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return query
    select y.id, y.sehir, y.ad, y.anlatim, y.enlem, y.boylam, y.durum,
           (select count(*) from public.yerel_yer_dogrulamalari d where d.yer = y.id)::integer,
           (select count(*) from public.yerel_yer_sikayetleri s
             where s.yer = y.id and s.sonuc is null)::integer,
           y.zaman
      from public.yerel_yerler y
     where y.durum in ('onay', 'gizli')
     order by (y.durum = 'gizli') desc, y.zaman
     limit 50;
end;
$$;

-- 3. Yönetici girişi ---------------------------------------------------------

alter table public.yonetim_ayari
  add column if not exists uzun boolean not null default false;

-- Deneme kaydı, hesap silinince de sayılır.
alter table public.yonetici_denemeleri alter column kullanici drop not null;
alter table public.yonetici_denemeleri
  drop constraint if exists yonetici_denemeleri_kullanici_fkey;
alter table public.yonetici_denemeleri
  add constraint yonetici_denemeleri_kullanici_fkey
  foreign key (kullanici) references auth.users (id) on delete set null;
create index if not exists yonetici_denemeleri_zaman
  on public.yonetici_denemeleri (zaman);

-- Yalnız sunucu iş akışı çağırır (Actions > Sunucu (Supabase)). Kod aynıysa
-- yöneticiler yerinde kalır, yalnız bekleyen deneme sınırı sıfırlanır.
create or replace function public.yonetici_kodu_ayarla(p_kod text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  eski text;
  u boolean := char_length(coalesce(p_kod, '')) >= 16;
begin
  if char_length(coalesce(p_kod, '')) < 8 then
    raise exception 'Yönetici kodu en az 8 karakter olmalı';
  end if;
  delete from public.yonetici_denemeleri where true;
  select a.kod_ozeti into eski from public.yonetim_ayari a where a.tek;
  if eski is not null and extensions.crypt(p_kod, eski) = eski then
    update public.yonetim_ayari set uzun = u where tek;
    return;
  end if;
  insert into public.yonetim_ayari (tek, kod_ozeti, uzun)
  values (true, extensions.crypt(p_kod, extensions.gen_salt('bf', 10)), u)
  on conflict (tek) do update
    set kod_ozeti = excluded.kod_ozeti, uzun = excluded.uzun;
  -- Kod değiştiğinde eski yönetici yetkileri kaldırılır.
  delete from public.yoneticiler where true;
end;
$$;

-- Bir hesap saatte 5, günde 15 kez deneyebilir. Kod en az 16 karakterse
-- başkalarının denemesi kimseyi beklemeye almaz; kısa kodda ortak saatlik
-- sınır sürer (iş akışı yeniden çalıştırılınca sıfırlanır).
create or replace function public.yonetici_ol(p_kod text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  a public.yonetim_ayari%rowtype;
  saatlik integer;
  gunluk integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if public.yonetici_mi() then
    return true;
  end if;
  perform pg_advisory_xact_lock(hashtext('yonetici_ol:' || k::text));
  delete from public.yonetici_denemeleri where zaman < now() - interval '1 day';
  select count(*) filter (where d.zaman > now() - interval '1 hour'), count(*)
    into saatlik, gunluk
    from public.yonetici_denemeleri d where d.kullanici = k;
  if saatlik >= 5 or gunluk >= 15 then
    raise exception 'Çok fazla deneme; bir saat sonra yeniden dene' using errcode = '22023';
  end if;
  select * into a from public.yonetim_ayari y where y.tek;
  if not coalesce(a.uzun, false) then
    perform pg_advisory_xact_lock(hashtext('yonetici_ol_global'));
    if (select count(*) from public.yonetici_denemeleri d
         where d.zaman > now() - interval '1 hour') >= 20 then
      raise exception 'Çok fazla deneme; bir saat sonra yeniden dene' using errcode = '22023';
    end if;
  end if;
  if a.kod_ozeti is null
     or char_length(coalesce(p_kod, '')) > 200
     or extensions.crypt(coalesce(p_kod, ''), a.kod_ozeti) <> a.kod_ozeti then
    insert into public.yonetici_denemeleri (kullanici) values (k);
    return false;
  end if;
  insert into public.yoneticiler (kullanici) values (k) on conflict do nothing;
  delete from public.yonetici_denemeleri d where d.kullanici = k;
  return true;
end;
$$;

-- 4. Oylar ve sayılar --------------------------------------------------------
-- Yayında, son 3 günde açılmış hesabın oyu kendisine hemen, başkalarına
-- hesabı 3 günlük olunca görünür (oy_siniri). Oy silinmez, kendiliğinden
-- sayılmaya başlar.

create or replace function public.sehir_rotalari(p_sehir text)
returns table (
  id uuid, ad text, duraklar text[], oy integer, yuruyen integer,
  oyum boolean, benim boolean, zaman timestamptz
)
language sql
stable
security definer
set search_path = ''
as $$
  with sinir as materialized (
    select public.oy_siniri() as oy, public.yeni_siniri() as yeni
  )
  select r.id, r.ad, r.duraklar,
         (select count(*) from public.rota_oylari o
            join auth.users u on u.id = o.kullanici
           where o.rota = r.id
             and (u.created_at <= sinir.oy or o.kullanici = auth.uid()))::integer,
         (select count(*) from public.rota_yuruyusleri y
            join auth.users u on u.id = y.kullanici
           where y.rota = r.id
             and (u.created_at <= sinir.oy or y.kullanici = auth.uid()))::integer,
         exists (select 1 from public.rota_oylari o
                  where o.rota = r.id and o.kullanici = auth.uid()),
         r.kullanici = auth.uid(),
         r.zaman
    from public.paylasilan_rotalar r
    join auth.users s on s.id = r.kullanici
    cross join sinir
   where r.sehir = p_sehir and not r.gizli
   order by 4 desc,
            (s.created_at <= sinir.yeni or r.kullanici = auth.uid()) desc,
            r.zaman desc
   limit 100;
$$;

create or replace function public.rota_getir(p_id uuid)
returns table (id uuid, sehir text, ad text, duraklar text[], oy integer)
language sql
stable
security definer
set search_path = ''
as $$
  select r.id, r.sehir, r.ad, r.duraklar,
         (select count(*) from public.rota_oylari o
            join auth.users u on u.id = o.kullanici
           where o.rota = r.id
             and (u.created_at <= (select public.oy_siniri())
                  or o.kullanici = auth.uid()))::integer
    from public.paylasilan_rotalar r
   where r.id = p_id and (not r.gizli or r.kullanici = auth.uid());
$$;

create or replace function public.rota_ozeti(p_id uuid)
returns table (ad text, sehir text, durak_adlari text[], oy integer)
language sql
stable
security definer
set search_path = ''
as $$
  select r.ad, r.sehir, r.durak_adlari,
         (select count(*) from public.rota_oylari o
            join auth.users u on u.id = o.kullanici
           where o.rota = r.id
             and u.created_at <= (select public.oy_siniri()))::integer
    from public.paylasilan_rotalar r
   where r.id = p_id and not r.gizli;
$$;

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
           where o.sarki = s.id
             and (u.created_at <= (select public.oy_siniri())
                  or o.kullanici = auth.uid()))::integer as oy,
         exists (select 1 from public.sarki_oylari o
                  where o.sarki = s.id and o.kullanici = auth.uid()),
         s.kullanici = auth.uid()
    from public.sehir_sarkilari s
   where s.sehir = p_sehir and s.durum = 'oylamada'
   order by oy desc, s.zaman
   limit 30;
$$;

create or replace function public.tesekkur_sayilari(p_tur text, p_hedefler text[])
returns table (hedef text, sayi integer, benim boolean)
language sql
stable
security definer
set search_path = ''
as $$
  select h,
         (select count(*) from public.tesekkurler t
            join auth.users u on u.id = t.kullanici
           where t.tur = p_tur and t.hedef = h
             and (u.created_at <= (select public.oy_siniri())
                  or t.kullanici = auth.uid()))::integer,
         exists (select 1 from public.tesekkurler t
                  where t.tur = p_tur and t.hedef = h and t.kullanici = auth.uid())
    from unnest(coalesce(p_hedefler, '{}')) h
   limit 60;
$$;

create or replace function public.mekan_kapagi(p_mekan_id text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  bu_ay date := date_trunc('month', now() at time zone 'Europe/Istanbul')::date;
  gecen date := (date_trunc('month', now() at time zone 'Europe/Istanbul')
                 - interval '1 month')::date;
  secilen text;
  sahip uuid;
  n integer;
begin
  select k.yol into secilen from public.kapaklar k
   where k.mekan_id = p_mekan_id and k.ay = bu_ay;
  if secilen is not null then
    return secilen;
  end if;
  -- Geçen ay bu yerin fotoğraflarından en çok teşekkür alan.
  select o.yol into secilen
    from public.onayli_fotograflar o
    join public.tesekkurler t on t.tur = 'foto' and t.hedef = o.yol
    join auth.users u on u.id = t.kullanici
   where o.mekan_id = p_mekan_id
     and u.created_at <= public.oy_siniri()
     and (t.zaman at time zone 'Europe/Istanbul') >= gecen
     and (t.zaman at time zone 'Europe/Istanbul') < bu_ay
   group by o.yol
   order by count(*) desc, min(t.zaman)
   limit 1;
  if secilen is null then
    -- Geçen ay hiç teşekkür yoksa son kapak sürer (yeni puan yok).
    select k.yol into secilen from public.kapaklar k
     where k.mekan_id = p_mekan_id order by k.ay desc limit 1;
    return secilen;
  end if;
  insert into public.kapaklar (mekan_id, ay, yol)
  values (p_mekan_id, bu_ay, secilen)
  on conflict do nothing;
  get diagnostics n = row_count;
  if n = 1 then
    select g.kullanici into sahip
      from public.onayli_fotograflar o
      join public.geri_bildirimler g on g.id = o.bildirim
     where o.yol = secilen;
    if sahip is not null then
      insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
      values (sahip, 'kapak', 100, p_mekan_id);
    end if;
  end if;
  return secilen;
end;
$$;

-- Yakındaki yer önerileri; adı uygunsuz olan gösterilmez.
create or replace function public.yakin_oneriler(p_enlem numeric, p_boylam numeric)
returns table (
  id bigint, ad text, enlem numeric, boylam numeric,
  evet integer, hayir integer, oyum smallint, benim boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select g.id,
         coalesce(nullif(g.mekan_adi, ''), 'Adsız yer'),
         round(g.enlem, 3), round(g.boylam, 3),
         (select count(*) from public.oneri_oylari o
            join auth.users u on u.id = o.kullanici
           where o.oneri = g.id and o.deger = 1
             and (u.created_at <= (select public.oy_siniri())
                  or o.kullanici = auth.uid()))::integer,
         (select count(*) from public.oneri_oylari o
            join auth.users u on u.id = o.kullanici
           where o.oneri = g.id and o.deger = -1
             and (u.created_at <= (select public.oy_siniri())
                  or o.kullanici = auth.uid()))::integer,
         (select o.deger from public.oneri_oylari o where o.oneri = g.id and o.kullanici = auth.uid()),
         g.kullanici = auth.uid()
    from public.geri_bildirimler g
   where g.tur = 'eksikYer'
     and g.durum = 'bekliyor'
     and g.enlem is not null and g.boylam is not null
     and g.zaman > now() - interval '90 days'
     and abs(g.enlem - p_enlem) < 0.09
     and abs(g.boylam - p_boylam) < 0.12
     and not public.uygunsuz_mu(g.mekan_adi)
   order by (g.kullanici is not distinct from auth.uid()) desc,
            public.yeni_hesap_mi(g.kullanici), g.zaman desc
   limit 50;
$$;

-- Bir yerin özeti: yayında son 3 günde açılmış hesapların değerlendirmesi
-- yalnız kendilerine görünür.
create or replace function public.degerlendirme_ozeti(p_mekan_id text)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with sayilan as (
    select d.kullanici, d.baslik, d.deger
      from public.degerlendirmeler d
      join auth.users u on u.id = d.kullanici
     where d.mekan_id = p_mekan_id
       and u.created_at <= (select public.oy_siniri())
  ), kisi as (
    select count(distinct kullanici)::integer as c from sayilan
  ), ort as (
    select baslik, round(avg(deger)::numeric, 2) as o, count(*) as c
      from sayilan group by baslik
  )
  select jsonb_build_object(
    'kisi', case when (select c from kisi) >= 3 then (select c from kisi) else 0 end,
    'basliklar', case when (select c from kisi) >= 3 then coalesce(
      (select jsonb_object_agg(baslik, o) from ort where c >= 3), '{}'::jsonb)
      else '{}'::jsonb end,
    'benim', coalesce(
      (select jsonb_object_agg(baslik, deger) from public.degerlendirmeler
        where mekan_id = p_mekan_id and kullanici = auth.uid()), '{}'::jsonb)
  );
$$;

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
     where u.created_at <= (select public.oy_siniri())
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

-- Öneri kutusu: eşik ve sonuç da yalnız sayılan oylardan.
create or replace function public.aktif_kullanici_sayisi()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select count(distinct p.kullanici)::integer
    from public.puan_hareketleri p
    join auth.users u on u.id = p.kullanici
   where p.zaman > now() - interval '30 days'
     and u.created_at <= (select public.oy_siniri());
$$;

create or replace function public.oneri_sonuclari_isle()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_esik integer;
begin
  if not exists (select 1 from public.oneriler o
                  where o.durum = 'oylamada' and o.oylama_bitis <= now()) then
    return;
  end if;
  v_esik := public.oneri_esigi();
  update public.oneriler o
     set esik = v_esik,
         durum = case when s.toplam >= v_esik and 3 * s.evet >= 2 * s.toplam
                      then 'gecti' else 'gecmedi' end
    from (
      select x.id,
             count(v.kullanici) filter (where u.id is not null) as toplam,
             count(v.kullanici) filter (where u.id is not null and v.deger = 1) as evet
        from public.oneriler x
        left join public.oneri_kutusu_oylari v on v.oneri = x.id
        left join auth.users u on u.id = v.kullanici
             and u.created_at <= public.oy_siniri()
       where x.durum = 'oylamada' and x.oylama_bitis <= now()
       group by x.id
    ) s
   where o.id = s.id;
end;
$$;

create or replace function public.oneri_kutusu()
returns table (
  id bigint, baslik text, aciklama text, durum text, oylama_bitis timestamptz,
  evet integer, hayir integer, esik integer, oyum smallint, benim boolean,
  karar_notu text
)
language plpgsql
security definer
set search_path = ''
as $$
declare
  guncel integer;
  sinir timestamptz := public.oy_siniri();
begin
  perform public.oneri_sonuclari_isle();
  guncel := public.oneri_esigi();
  return query
  select o.id, o.baslik, o.aciklama, o.durum, o.oylama_bitis,
         (select count(*) from public.oneri_kutusu_oylari v
            join auth.users u on u.id = v.kullanici
           where v.oneri = o.id and v.deger = 1
             and (u.created_at <= sinir or v.kullanici = auth.uid()))::integer,
         (select count(*) from public.oneri_kutusu_oylari v
            join auth.users u on u.id = v.kullanici
           where v.oneri = o.id and v.deger = -1
             and (u.created_at <= sinir or v.kullanici = auth.uid()))::integer,
         coalesce(o.esik, guncel),
         (select v.deger from public.oneri_kutusu_oylari v where v.oneri = o.id and v.kullanici = auth.uid()),
         o.kullanici = auth.uid(),
         o.karar_notu
    from public.oneriler o
   where o.durum <> 'gizli'
   order by (o.durum = 'oylamada') desc,
            (o.kullanici is not distinct from auth.uid()) desc,
            public.yeni_hesap_mi(o.kullanici), o.zaman desc
   limit 200;
end;
$$;

-- "Burayı biliyorum" ve bilgenin iki sayılan oyu.
create or replace function public.yerel_dogrulama_sayisi(p_yer bigint)
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(sum(case when public.bilge_mi(d.kullanici) then 2 else 1 end), 0)::integer
    from public.yerel_yer_dogrulamalari d
    join auth.users u on u.id = d.kullanici
   where d.yer = p_yer and u.created_at <= (select public.oy_siniri());
$$;
revoke all on function public.yerel_dogrulama_sayisi(bigint) from public, anon, authenticated;

create or replace function public.yerel_yer_dogrula(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  y public.yerel_yerler%rowtype;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  select * into y from public.yerel_yerler where id = p_id for update;
  if y.id is null or y.durum <> 'dogrulama' or y.kullanici = k then
    return;
  end if;
  insert into public.yerel_yer_dogrulamalari (yer, kullanici) values (p_id, k)
  on conflict do nothing;
  if public.yerel_dogrulama_sayisi(p_id) >= 3 then
    update public.yerel_yerler set durum = 'onay' where id = p_id;
  end if;
end;
$$;

create or replace function public.sehir_yerel_yerleri(p_sehir text)
returns table (
  id bigint, ad text, anlatim text, enlem numeric, boylam numeric,
  durum text, dogrulama integer, benim boolean, dogruladim boolean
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
                  where d.yer = y.id and d.kullanici = auth.uid())
    from public.yerel_yerler y
   where y.sehir = p_sehir and y.durum in ('dogrulama', 'onay', 'onaylandi')
   order by (y.durum = 'onaylandi') desc,
            (y.kullanici is not distinct from auth.uid()) desc,
            public.yeni_hesap_mi(y.kullanici), y.zaman desc
   limit 100;
$$;

create or replace function public.sehir_yuruyusleri(p_sehir text)
returns table (
  id bigint, mekan_id text, mekan_adi text, rota uuid, rota_adi text,
  zaman timestamptz, "not" text, katilimci integer, katildim boolean,
  benim boolean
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
           y.kullanici = auth.uid()
      from public.birlikte_yuruyusler y
      left join public.paylasilan_rotalar r on r.id = y.rota
     where y.sehir = p_sehir and not y.iptal and not y.gizli
       and y.zaman > now() - interval '1 hour'
     order by (exists (select 1 from public.yuruyus_katilimlari k
                        where k.yuruyus = y.id and k.kullanici = auth.uid())) desc,
              public.yeni_hesap_mi(y.kullanici), y.zaman
     limit 30
  ) q (id, mekan_id, mekan_adi, rota, rota_adi, zaman, "not", katilimci, katildim, benim)
  order by q.zaman;
$$;

create or replace function public.anlik_notlar(p_sehir text)
returns table (
  id bigint, yer_adi text, enlem double precision, boylam double precision,
  metin text, olusturma timestamptz, tesekkur int, yanlis int,
  benim_tesekkur boolean, benim_yanlis boolean, benim boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  with gorunen as (
    select n.*,
           -- Yayında ilk günündeki hesapların toplamı en çok 50 not.
           case when u.created_at <= (select public.yeni_siniri()) then 0
                else row_number() over (
                  partition by (u.created_at <= (select public.yeni_siniri()))
                  order by n.olusturma desc)
           end as yeni_sira
      from public.anlik_notlar n
      join auth.users u on u.id = n.kullanici
     where n.sehir = p_sehir
       and n.olusturma > now() - interval '3 days'
  )
  select n.id, n.yer_adi, n.enlem, n.boylam, n.metin, n.olusturma,
         (select count(*) from public.anlik_not_tepkileri t
            join auth.users u on u.id = t.kullanici
           where t."not" = n.id and t.tur = 'tesekkur'
             and (u.created_at <= (select public.oy_siniri())
                  or t.kullanici = auth.uid()))::int,
         (select count(*) from public.anlik_not_tepkileri t
            join auth.users u on u.id = t.kullanici
           where t."not" = n.id and t.tur = 'yanlis'
             and (u.created_at <= (select public.oy_siniri())
                  or t.kullanici = auth.uid()))::int,
         exists (select 1 from public.anlik_not_tepkileri t
                  where t."not" = n.id and t.kullanici = auth.uid()
                    and t.tur = 'tesekkur'),
         exists (select 1 from public.anlik_not_tepkileri t
                  where t."not" = n.id and t.kullanici = auth.uid()
                    and t.tur = 'yanlis'),
         n.kullanici = auth.uid()
    from gorunen n
   where n.yeni_sira <= 50 or n.kullanici = auth.uid()
   order by n.olusturma desc
   limit 150;
$$;

-- 5. Gönderilenlerin denetimi ve ilk gün sınırları ---------------------------

create or replace function public.sehir_gecerli(p_sehir text)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select coalesce(p_sehir in ('gaziantep', 'istanbul', 'mersin'), false);
$$;
create or replace function public.yer_kimligi_gecerli(p_id text)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select coalesce(p_id ~ '^[A-Za-z0-9:_.-]{1,80}$', false);
$$;
-- MOLA yalnız Türkiye'de çalışır.
create or replace function public.nokta_gecerli(p_enlem double precision, p_boylam double precision)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select coalesce(p_enlem between 35 and 43 and p_boylam between 25 and 46, false);
$$;
revoke all on function public.sehir_gecerli(text) from public, anon, authenticated;
revoke all on function public.yer_kimligi_gecerli(text) from public, anon, authenticated;
revoke all on function public.nokta_gecerli(double precision, double precision)
  from public, anon, authenticated;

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
  if cardinality(coalesce(p_duraklar, '{}')) > 12
     or exists (select 1 from unnest(p_duraklar) d
                 where not public.yer_kimligi_gecerli(d)) then
    raise exception 'Durak geçersiz' using errcode = '22023';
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
       where r.kullanici = k and r.zaman > now() - interval '1 day')
     >= (case when public.yeni_hesap_mi(k) then 3 else 10 end) then
    raise exception '%', case when public.yeni_hesap_mi(k) then 'İlk gün sınırı doldu'
      else 'Bugün için paylaşım sınırı doldu' end using errcode = '22023';
  end if;
  insert into public.paylasilan_rotalar (kullanici, sehir, ad, duraklar, durak_adlari)
  values (k, p_sehir, btrim(p_ad), p_duraklar, adlar)
  returning id into yeni;
  return yeni;
end;
$$;

create or replace function public.yerel_yer_oner(
  p_sehir text, p_ad text, p_anlatim text, p_enlem numeric, p_boylam numeric
)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  yeni bigint;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('yerel_yer:' || k::text));
  if public.uygunsuz_mu(p_ad) or public.uygunsuz_mu(p_anlatim) then
    raise exception 'Uygunsuz söz var' using errcode = '22023';
  end if;
  if not public.sehir_gecerli(p_sehir)
     or not public.nokta_gecerli(p_enlem::double precision, p_boylam::double precision) then
    raise exception 'Yer geçersiz' using errcode = '22023';
  end if;
  if (select count(*) from public.yerel_yerler y
       where y.kullanici = k and y.zaman > now() - interval '1 day')
     >= (case when public.yeni_hesap_mi(k) then 2 else 5 end) then
    raise exception '%', case when public.yeni_hesap_mi(k) then 'İlk gün sınırı doldu'
      else 'Bugün için sınır doldu' end using errcode = '22023';
  end if;
  insert into public.yerel_yerler (kullanici, sehir, ad, anlatim, enlem, boylam)
  values (k, p_sehir, btrim(p_ad), btrim(p_anlatim), p_enlem, p_boylam)
  returning id into yeni;
  return yeni;
end;
$$;

create or replace function public.oneri_yaz(p_baslik text, p_aciklama text)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  yeni bigint;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('oneri_yaz:' || k::text));
  if public.uygunsuz_mu(p_baslik) or public.uygunsuz_mu(p_aciklama) then
    raise exception 'Öneride uygunsuz söz var' using errcode = '22023';
  end if;
  -- Kişi başı 30 günde en çok 3 öneri; yayında hesabın ilk gününde 1.
  if (select count(*) from public.oneriler o
       where o.kullanici = k and o.zaman > now() - interval '30 days')
     >= (case when public.yeni_hesap_mi(k) then 1 else 3 end) then
    raise exception '%', case when public.yeni_hesap_mi(k) then 'İlk gün sınırı doldu'
      else 'Öneri sınırı' end using errcode = '22023';
  end if;
  insert into public.oneriler (kullanici, baslik, aciklama)
  values (k, btrim(p_baslik), btrim(coalesce(p_aciklama, '')))
  returning id into yeni;
  return yeni;
end;
$$;

create or replace function public.yuruyus_ac(
  p_sehir text, p_mekan_id text, p_mekan_adi text, p_rota uuid,
  p_zaman timestamptz, p_not text
)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  yeni bigint;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  perform pg_advisory_xact_lock(hashtext('yuruyus_ac:' || k::text));
  if p_zaman is null
     or p_zaman < now() + interval '1 hour' or p_zaman > now() + interval '30 days' then
    raise exception 'Saat uygun değil' using errcode = '22023';
  end if;
  if not public.yer_kimligi_gecerli(p_mekan_id)
     or char_length(btrim(coalesce(p_mekan_adi, ''))) not between 1 and 120 then
    raise exception 'Yer geçersiz' using errcode = '22023';
  end if;
  if public.uygunsuz_mu(p_not) or public.uygunsuz_mu(p_mekan_adi) then
    raise exception 'Notta uygunsuz söz var' using errcode = '22023';
  end if;
  if (select count(*) from public.birlikte_yuruyusler y
       where y.kullanici = k and not y.iptal and y.zaman > now())
     >= (case when public.yeni_hesap_mi(k) then 1 else 3 end)
     or (select count(*) from public.birlikte_yuruyusler y
          where y.kullanici = k and y.olusturma > now() - interval '1 day') >= 6 then
    raise exception '%', case when public.yeni_hesap_mi(k) then 'İlk gün sınırı doldu'
      else 'Yürüyüş sınırı' end using errcode = '22023';
  end if;
  insert into public.birlikte_yuruyusler
    (kullanici, sehir, mekan_id, mekan_adi, rota, zaman, "not")
  values (k, p_sehir, p_mekan_id, btrim(p_mekan_adi),
          (select r.id from public.paylasilan_rotalar r
            where r.id = p_rota and not r.gizli),
          p_zaman, btrim(coalesce(p_not, '')))
  returning id into yeni;
  insert into public.yuruyus_katilimlari (yuruyus, kullanici) values (yeni, k);
  return yeni;
end;
$$;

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
  if (select count(*) from public.anlik_notlar n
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

create or replace function public.ses_gonder(
  p_mekan_id text, p_mekan_adi text, p_yol text, p_sure_sn integer, p_izin boolean
)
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
  perform pg_advisory_xact_lock(hashtext('ses_gonder:' || k::text));
  if not coalesce(p_izin, false) then
    raise exception 'İzin gerekli' using errcode = '22023';
  end if;
  if not public.yer_kimligi_gecerli(p_mekan_id)
     or coalesce(p_yol, '') !~ ('^' || k::text || '/[A-Za-z0-9_-]{1,80}\.m4a$')
     or not exists (select 1 from storage.objects o
                     where o.bucket_id = 'yerel-sesler' and o.name = p_yol) then
    raise exception 'Geçersiz kayıt' using errcode = '22023';
  end if;
  if (select count(*) from public.yerel_sesler s
       where s.kullanici = k and s.zaman > now() - interval '1 day') >= 5 then
    raise exception 'Bugün için sınır doldu' using errcode = '22023';
  end if;
  insert into public.yerel_sesler (kullanici, mekan_id, mekan_adi, yol, sure_sn)
  values (k, p_mekan_id, left(p_mekan_adi, 200), p_yol, p_sure_sn);
end;
$$;

create or replace function public.sarki_gonder(
  p_sehir text, p_eser_adi text, p_gorunen_ad text, p_tur text,
  p_yol text, p_beyan boolean, p_izin boolean
)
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
  perform pg_advisory_xact_lock(hashtext('sarki_gonder:' || k::text));
  if not (coalesce(p_beyan, false) and coalesce(p_izin, false)) then
    raise exception 'Beyan ve izin gerekli' using errcode = '22023';
  end if;
  if not public.sehir_gecerli(p_sehir)
     or coalesce(p_yol, '') !~ ('^' || k::text || '/[A-Za-z0-9_-]{1,80}\.(mp3|m4a)$')
     or not exists (select 1 from storage.objects o
                     where o.bucket_id = 'sehir-sarkilari' and o.name = p_yol) then
    raise exception 'Geçersiz kayıt' using errcode = '22023';
  end if;
  if public.uygunsuz_mu(p_eser_adi) or public.uygunsuz_mu(p_gorunen_ad) then
    raise exception 'Uygunsuz söz var' using errcode = '22023';
  end if;
  if (select count(*) from public.sehir_sarkilari s
       where s.kullanici = k and s.zaman > now() - interval '7 days') >= 3 then
    raise exception 'Bu hafta için sınır doldu' using errcode = '22023';
  end if;
  insert into public.sehir_sarkilari (kullanici, sehir, eser_adi, gorunen_ad, tur, yol)
  values (k, p_sehir, btrim(p_eser_adi), btrim(p_gorunen_ad), p_tur, p_yol);
end;
$$;

-- Ödüller: deneme döneminde serbest. Yayında ve gerçek ödülde hesap en az
-- 7 günlük olmalı ve haftada en çok 3 ödül alınır.
create or replace function public.odul_al(p_odul text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  o public.oduller%rowtype;
  yeni text;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  select * into o from public.oduller x where x.id = p_odul and x.acik;
  if o.id is null then
    raise exception 'Ödül yok' using errcode = '22023';
  end if;
  perform pg_advisory_xact_lock(hashtext(k::text));
  if (public.yayinda() or not o.deneme) and (
       not exists (select 1 from auth.users u
                    where u.id = k and u.created_at <= now() - interval '7 days')
       or (select count(*) from public.odul_alimlari a
            where a.kullanici = k and a.zaman > now() - interval '7 days') >= 3) then
    raise exception 'Ödül için hesap uygun değil' using errcode = '22023';
  end if;
  if public.puan_bakiye() < o.puan then
    raise exception 'Puan yetmiyor' using errcode = '22023';
  end if;
  yeni := lpad((('x' || encode(extensions.gen_random_bytes(4), 'hex'))::bit(32)::bigint
                % 1000000)::text, 6, '0');
  insert into public.odul_alimlari (kullanici, odul, puan, kod)
  values (k, p_odul, o.puan, yeni);
  return yeni;
end;
$$;

-- 6. Depo --------------------------------------------------------------------
-- Üç depo aynı alanı paylaşır. Alanın son bölümü daha önce onaylı katkısı
-- olan hesaplara ayrılır; onaylanmamış dosyaların hesap başına toplamı da
-- sınırlıdır.
create or replace function public.depo_yeri_var()
returns boolean
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  a public.koruma_ayari%rowtype;
  toplam numeric;
  benim numeric;
begin
  if k is null then
    return false;
  end if;
  select * into a from public.koruma_ayari x where x.tek;
  select coalesce(sum(b), 0),
         coalesce(sum(b) filter (
           where (storage.foldername(name))[1] = k::text
             and not public.yayinda_medya_mi(bucket_id, name)), 0)
    into toplam, benim
    from (select o.bucket_id, o.name,
                 coalesce((o.metadata ->> 'size')::numeric, 0) / 1048576 as b
            from storage.objects o
           where o.bucket_id in ('bildirim-fotograflari', 'yerel-sesler', 'sehir-sarkilari')) d;
  return benim < 60
     and toplam < coalesce(a.depo_mb, 900)
     and (toplam < coalesce(a.depo_acik_mb, 600) or public.onayli_katki(k) > 0);
end;
$$;
revoke all on function public.depo_yeri_var() from public, anon;
grant execute on function public.depo_yeri_var() to authenticated;

create or replace function public.yukleme_siniri(p_depo text)
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select case when public.yeni_hesap_mi(auth.uid())
    then case p_depo when 'bildirim-fotograflari' then 9 when 'yerel-sesler' then 3 else 2 end
    else case p_depo when 'bildirim-fotograflari' then 30 when 'yerel-sesler' then 10 else 5 end
  end;
$$;
revoke all on function public.yukleme_siniri(text) from public, anon;
grant execute on function public.yukleme_siniri(text) to authenticated;

drop policy if exists "bildirim fotografi yukle" on storage.objects;
create policy "bildirim fotografi yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'bildirim-fotograflari'
    and name ~ ('^' || auth.uid()::text || '/[A-Za-z0-9_-]{1,80}\.jpg$')
    and public.bildirim_foto_sayisi() < public.yukleme_siniri('bildirim-fotograflari')
    and not public.kayitli_medya_yolu_mu('bildirim-fotograflari', name)
    and public.depo_yeri_var()
  );

drop policy if exists "yerel ses yukle" on storage.objects;
create policy "yerel ses yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'yerel-sesler'
    and name ~ ('^' || auth.uid()::text || '/[A-Za-z0-9_-]{1,80}\.m4a$')
    and public.yerel_ses_yukleme_sayisi() < public.yukleme_siniri('yerel-sesler')
    and not public.kayitli_medya_yolu_mu('yerel-sesler', name)
    and public.depo_yeri_var()
  );

drop policy if exists "sarki yukle" on storage.objects;
create policy "sarki yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'sehir-sarkilari'
    and name ~ ('^' || auth.uid()::text || '/[A-Za-z0-9_-]{1,80}\.(mp3|m4a)$')
    and public.sarki_yukleme_sayisi() < public.yukleme_siniri('sehir-sarkilari')
    and not public.kayitli_medya_yolu_mu('sehir-sarkilari', name)
    and public.depo_yeri_var()
  );

-- 7. Yol tarifi --------------------------------------------------------------
-- Yol servisinin günlük hakkı bütün MOLA'nın ortak malıdır. Sayaç kişisel
-- bilgi taşımaz. Hak dolunca uygulama yedek yürüyüş yolunu kullanır.
create table if not exists public.gunluk_sayaclar (
  ad text not null,
  gun date not null,
  sayi integer not null default 0,
  primary key (ad, gun)
);
alter table public.gunluk_sayaclar enable row level security;
revoke all on public.gunluk_sayaclar from anon, authenticated;

alter table public.yol_istekleri
  add column if not exists dakika timestamptz,
  add column if not exists dakika_sayi integer not null default 0;

-- Dönen sayı 300'ü geçerse geçit isteği geri çevirir.
create or replace function public.yol_istegi_say()
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  a public.koruma_ayari%rowtype;
  s public.yol_istekleri%rowtype;
  yeni boolean;
  toplam integer;
  yeni_toplam integer;
  red constant integer := 1000000;
begin
  if k is null then
    raise exception 'oturum yok';
  end if;
  select * into a from public.koruma_ayari x where x.tek;
  yeni := public.yeni_hesap_mi(k);
  insert into public.yol_istekleri as y (kullanici, gun, sayi, dakika, dakika_sayi)
  values (k, bugun, 1, date_trunc('minute', now()), 1)
  on conflict (kullanici, gun) do update
    set sayi = y.sayi + 1,
        dakika = excluded.dakika,
        dakika_sayi = case when y.dakika = excluded.dakika then y.dakika_sayi + 1 else 1 end
  returning * into s;
  if s.sayi > (case when yeni then 100 else 300 end) or s.dakika_sayi > 25 then
    return red;
  end if;
  select coalesce(sum(g.sayi) filter (where g.ad = 'yol'), 0),
         coalesce(sum(g.sayi) filter (where g.ad = 'yol_yeni'), 0)
    into toplam, yeni_toplam
    from public.gunluk_sayaclar g where g.gun = bugun;
  if toplam >= coalesce(a.yol_gunluk, 1900)
     or (yeni and yeni_toplam >= coalesce(a.yol_yeni_gunluk, 1000)) then
    return red;
  end if;
  insert into public.gunluk_sayaclar as g (ad, gun, sayi) values ('yol', bugun, 1)
  on conflict (ad, gun) do update set sayi = g.sayi + 1;
  if yeni then
    insert into public.gunluk_sayaclar as g (ad, gun, sayi) values ('yol_yeni', bugun, 1)
    on conflict (ad, gun) do update set sayi = g.sayi + 1;
  end if;
  return s.sayi;
end;
$$;

-- 8. Günlük iş ---------------------------------------------------------------
-- Eski sayaçlar silinir; yayın koruması unutulursa açılır.
create or replace function public.gunluk_temizlik()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
begin
  delete from public.anlik_notlar where olusturma < now() - interval '3 days';
  delete from public.ziyaretler where gun < bugun - 7;
  delete from public.yol_istekleri where gun < bugun - 7;
  delete from public.gunluk_sayaclar where gun < bugun - 7;
  delete from public.yonetici_denemeleri where zaman < now() - interval '1 day';
  update public.koruma_ayari a
     set yayinda = true, zaman = now()
   where a.tek and not a.yayinda and not a.elle_kapatildi
     and (select count(*) from public.kullanicilar) >= a.otomatik_hesap;
end;
$$;

-- Uygulama tablolara doğrudan yazamaz; boşaltma izni de kalmasın.
revoke truncate, references, trigger on public.kullanicilar, public.puan_hareketleri
  from anon, authenticated;
