-- Ziyaretçi değerlendirmeleri. MOLA'nın kültür puanı başlangıç puanıdır;
-- yeri gerçekten ziyaret edenler birkaç başlıkta Kötü (1), İdare eder (2),
-- İyi (3) ya da Çok iyi (4) der ve puan zamanla onlarla şekillenir.
-- Değerlendirme yalnız son 7 gün içinde o yerde ziyaret kaydı olan hesaptan
-- alınır (ziyaretler tablosu 7 gün tutulur). Kimin ne dediği gösterilmez;
-- bir yerin özeti yalnız en az 3 kişi değerlendirdiyse verilir.

create table public.degerlendirmeler (
  kullanici uuid not null references auth.users (id) on delete cascade,
  mekan_id text not null check (char_length(mekan_id) between 1 and 80),
  baslik text not null
    check (baslik in ('kultur', 'deneyim', 'erisilebilirlik', 'fiyat', 'lezzet')),
  deger smallint not null check (deger between 1 and 4),
  zaman timestamptz not null default now(),
  primary key (mekan_id, kullanici, baslik)
);

comment on table public.degerlendirmeler is
  'Ziyaretçilerin başlık başlık değerlendirmesi (1-4). Yalnız özeti paylaşılır.';

alter table public.degerlendirmeler enable row level security;
revoke all on public.degerlendirmeler from anon, authenticated;

-- p_puanlar: {"kultur": 4, "deneyim": 3, ...}. Verilmeyen başlık değişmez;
-- 0 verilen başlık silinir. Dönen değer: kaydedilen başlık sayısı.
create or replace function public.degerlendir(p_mekan_id text, p_puanlar jsonb)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  b text;
  d integer;
  n integer := 0;
  bugun_sayi integer;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if p_mekan_id is null or char_length(p_mekan_id) not between 1 and 80 then
    raise exception 'Yer kimliği gerekli' using errcode = '22023';
  end if;
  if p_puanlar is null or jsonb_typeof(p_puanlar) <> 'object' then
    raise exception 'Puanlar gerekli' using errcode = '22023';
  end if;
  if not exists (
    select 1 from public.ziyaretler z
     where z.kullanici = k and z.mekan_id = p_mekan_id
  ) then
    raise exception 'Önce ziyaret gerekli' using errcode = 'P0001';
  end if;
  -- Bir hesap günde en çok 50 yeri değerlendirebilir.
  select count(distinct mekan_id) into bugun_sayi
    from public.degerlendirmeler
   where kullanici = k and zaman > now() - interval '1 day'
     and mekan_id <> p_mekan_id;
  if bugun_sayi >= 50 then
    raise exception 'Bugünlük sınır doldu' using errcode = 'P0001';
  end if;
  for b, d in
    select key, (value #>> '{}')::integer from jsonb_each(p_puanlar)
  loop
    if b not in ('kultur', 'deneyim', 'erisilebilirlik', 'fiyat', 'lezzet') then
      continue;
    end if;
    if d = 0 then
      delete from public.degerlendirmeler
       where mekan_id = p_mekan_id and kullanici = k and baslik = b;
    elsif d between 1 and 4 then
      insert into public.degerlendirmeler (kullanici, mekan_id, baslik, deger)
      values (k, p_mekan_id, b, d)
      on conflict (mekan_id, kullanici, baslik)
      do update set deger = excluded.deger, zaman = now();
      n := n + 1;
    end if;
  end loop;
  return n;
end;
$$;

-- Bir yerin özeti: {"kisi": 5, "basliklar": {"kultur": 3.4, ...},
-- "benim": {"kultur": 4}}. 3 kişiden azsa kisi 0 ve başlıklar boş döner;
-- hesabın kendi değerlendirmesi her zaman döner.
create or replace function public.degerlendirme_ozeti(p_mekan_id text)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  with kisi as (
    select count(distinct kullanici)::integer as c
      from public.degerlendirmeler where mekan_id = p_mekan_id
  ), ort as (
    select baslik, round(avg(deger)::numeric, 2) as o, count(*) as c
      from public.degerlendirmeler where mekan_id = p_mekan_id
     group by baslik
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

revoke all on function public.degerlendir(text, jsonb) from public, anon;
revoke all on function public.degerlendirme_ozeti(text) from public, anon;
grant execute on function public.degerlendir(text, jsonb) to authenticated;
grant execute on function public.degerlendirme_ozeti(text) to authenticated;
