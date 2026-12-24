-- Paylaşılan rotalar (Müslüm, 24 Aralık 2026: "insanlar rotalarını paylaşacak
-- en çok oy alan ödüllendirilecekti, bağlantıyla dışarıya paylaşımı da iyi
-- fikir"). Rota onay beklemeden yayımlanır; adı hakaret süzgecinden geçer.
-- Bir kişi bir rotaya bir oy verir. Başkası rotayı yürüyünce paylaşana
-- 10 puan yazılır (her yürüyen için bir kez). Şikâyet edilen rota gizlenir
-- ve MOLA ekibinin bakışına düşer.

alter table public.puan_hareketleri
  drop constraint if exists puan_hareketleri_tur_check;
alter table public.puan_hareketleri
  add constraint puan_hareketleri_tur_check
  check (tur in ('yuruyus', 'ugrama', 'kalkis', 'hizli_kalkis', 'kesif',
                 'aktarim', 'rota_yuruyus'));

create table public.paylasilan_rotalar (
  id uuid primary key default gen_random_uuid(),
  kullanici uuid not null references auth.users (id) on delete cascade,
  sehir text not null check (sehir in ('gaziantep', 'istanbul', 'mersin')),
  ad text not null check (char_length(ad) between 3 and 60),
  duraklar text[] not null
    check (cardinality(duraklar) between 2 and 12),
  gizli boolean not null default false,
  zaman timestamptz not null default now()
);

create table public.rota_oylari (
  rota uuid not null references public.paylasilan_rotalar (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  zaman timestamptz not null default now(),
  primary key (rota, kullanici)
);

create table public.rota_yuruyusleri (
  rota uuid not null references public.paylasilan_rotalar (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  zaman timestamptz not null default now(),
  primary key (rota, kullanici)
);

create table public.rota_sikayetleri (
  rota uuid not null references public.paylasilan_rotalar (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  zaman timestamptz not null default now(),
  primary key (rota, kullanici)
);

alter table public.paylasilan_rotalar enable row level security;
alter table public.rota_oylari enable row level security;
alter table public.rota_yuruyusleri enable row level security;
alter table public.rota_sikayetleri enable row level security;
revoke all on public.paylasilan_rotalar, public.rota_oylari,
  public.rota_yuruyusleri, public.rota_sikayetleri from anon, authenticated;

-- Basit hakaret süzgeci: kelimeler küçük harfle, sözcük olarak aranır.
create or replace function public.uygunsuz_mu(p_metin text)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select lower(coalesce(p_metin, '')) ~ '(^|[^[:alpha:]])(amk|aq|oç|orospu|piç|sik|siktir|yarrak|göt|ibne|pezevenk|kahpe|şerefsiz|fuck|shit|bitch)([^[:alpha:]]|$)';
$$;

create or replace function public.rota_paylas(
  p_sehir text, p_ad text, p_duraklar text[]
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  yeni uuid;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if public.uygunsuz_mu(p_ad) then
    raise exception 'Rota adında uygunsuz söz var' using errcode = '22023';
  end if;
  if (select count(*) from public.paylasilan_rotalar r
       where r.kullanici = k and r.zaman > now() - interval '1 day') >= 10 then
    raise exception 'Bugün için paylaşım sınırı doldu' using errcode = '22023';
  end if;
  insert into public.paylasilan_rotalar (kullanici, sehir, ad, duraklar)
  values (k, p_sehir, btrim(p_ad), p_duraklar)
  returning id into yeni;
  return yeni;
end;
$$;

-- Bir şehrin görünür rotaları, en çok oy alan önce.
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
  select r.id, r.ad, r.duraklar,
         (select count(*) from public.rota_oylari o where o.rota = r.id)::integer,
         (select count(*) from public.rota_yuruyusleri y where y.rota = r.id)::integer,
         exists (select 1 from public.rota_oylari o
                  where o.rota = r.id and o.kullanici = auth.uid()),
         r.kullanici = auth.uid(),
         r.zaman
    from public.paylasilan_rotalar r
   where r.sehir = p_sehir and not r.gizli
   order by 4 desc, r.zaman desc
   limit 100;
$$;

-- Bağlantıyla açılan tek rota (gizli olsa da sahibine görünür).
create or replace function public.rota_getir(p_id uuid)
returns table (id uuid, sehir text, ad text, duraklar text[], oy integer)
language sql
stable
security definer
set search_path = ''
as $$
  select r.id, r.sehir, r.ad, r.duraklar,
         (select count(*) from public.rota_oylari o where o.rota = r.id)::integer
    from public.paylasilan_rotalar r
   where r.id = p_id and (not r.gizli or r.kullanici = auth.uid());
$$;

create or replace function public.rota_oyla(p_id uuid, p_oy boolean)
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
    insert into public.rota_oylari (rota, kullanici)
    select r.id, k from public.paylasilan_rotalar r
     where r.id = p_id and not r.gizli and r.kullanici <> k
    on conflict do nothing;
  else
    delete from public.rota_oylari where rota = p_id and kullanici = k;
  end if;
end;
$$;

-- Rotayı yürüyen kişi bildirir; paylaşana bir kez 10 puan.
create or replace function public.rota_yurudum(p_id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  sahip uuid;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  select r.kullanici into sahip from public.paylasilan_rotalar r
   where r.id = p_id and not r.gizli;
  if sahip is null or sahip = k then
    return;
  end if;
  insert into public.rota_yuruyusleri (rota, kullanici) values (p_id, k)
  on conflict do nothing;
  if found then
    insert into public.puan_hareketleri (kullanici, tur, puan)
    values (sahip, 'rota_yuruyus', 10);
  end if;
end;
$$;

-- Şikâyet: 3 ayrı kişi şikâyet edince rota gizlenir, ekip bakar.
create or replace function public.rota_sikayet(p_id uuid)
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
  insert into public.rota_sikayetleri (rota, kullanici) values (p_id, k)
  on conflict do nothing;
  update public.paylasilan_rotalar r set gizli = true
   where r.id = p_id
     and (select count(*) from public.rota_sikayetleri s where s.rota = p_id) >= 3;
end;
$$;

create or replace function public.rota_sil(p_id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.paylasilan_rotalar where id = p_id and kullanici = auth.uid();
$$;

revoke all on function public.uygunsuz_mu(text) from public, anon;
revoke all on function public.rota_paylas(text, text, text[]) from public, anon;
revoke all on function public.sehir_rotalari(text) from public, anon;
revoke all on function public.rota_getir(uuid) from public, anon;
revoke all on function public.rota_oyla(uuid, boolean) from public, anon;
revoke all on function public.rota_yurudum(uuid) from public, anon;
revoke all on function public.rota_sikayet(uuid) from public, anon;
revoke all on function public.rota_sil(uuid) from public, anon;
grant execute on function public.rota_paylas(text, text, text[]) to authenticated;
grant execute on function public.sehir_rotalari(text) to authenticated;
grant execute on function public.rota_getir(uuid) to authenticated;
grant execute on function public.rota_oyla(uuid, boolean) to authenticated;
grant execute on function public.rota_yurudum(uuid) to authenticated;
grant execute on function public.rota_sikayet(uuid) to authenticated;
grant execute on function public.rota_sil(uuid) to authenticated;

-- MOLA ekibi için (Supabase panelinde): gizlenen rotalar ve şikâyet sayısı.
create or replace view public.gizlenen_rotalar
with (security_invoker = true) as
select r.id, r.sehir, r.ad, r.duraklar, r.zaman,
       (select count(*) from public.rota_sikayetleri s where s.rota = r.id)::integer as sikayet
  from public.paylasilan_rotalar r
 where r.gizli;
revoke all on public.gizlenen_rotalar from anon, authenticated;
