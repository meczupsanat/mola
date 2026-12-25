-- Birlikte yürüyüş (Müslüm, 25 Aralık 2026). Bir gezgin bir saat ve bir
-- buluşma yeri seçip yürüyüş açar, isteyen katılır. Buluşma yeri yalnız bir
-- MOLA yeri olabilir (herkese açık bir yer; ev adresi olmaz). Canlı konum
-- paylaşılmaz; katılanlar yalnız saati, buluşma yerini ve katılımcı sayısını
-- görür. Kim olduğu gösterilmez. Üç şikâyette yürüyüş gizlenir.

create table if not exists public.birlikte_yuruyusler (
  id bigint generated always as identity primary key,
  kullanici uuid not null references auth.users (id) on delete cascade,
  sehir text not null check (sehir in ('gaziantep', 'istanbul', 'mersin')),
  mekan_id text not null check (char_length(mekan_id) <= 80),
  mekan_adi text not null check (char_length(mekan_adi) <= 200),
  rota uuid references public.paylasilan_rotalar (id) on delete set null,
  zaman timestamptz not null,
  "not" text not null default '' check (char_length("not") <= 200),
  iptal boolean not null default false,
  gizli boolean not null default false,
  olusturma timestamptz not null default now()
);
create index if not exists birlikte_yuruyusler_sehir on public.birlikte_yuruyusler (sehir, zaman);
alter table public.birlikte_yuruyusler enable row level security;
revoke all on public.birlikte_yuruyusler from anon, authenticated;

create table if not exists public.yuruyus_katilimlari (
  yuruyus bigint not null references public.birlikte_yuruyusler (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  primary key (yuruyus, kullanici)
);
alter table public.yuruyus_katilimlari enable row level security;
revoke all on public.yuruyus_katilimlari from anon, authenticated;

create table if not exists public.yuruyus_sikayetleri (
  yuruyus bigint not null references public.birlikte_yuruyusler (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  primary key (yuruyus, kullanici)
);
alter table public.yuruyus_sikayetleri enable row level security;
revoke all on public.yuruyus_sikayetleri from anon, authenticated;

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
  if p_zaman < now() + interval '1 hour' or p_zaman > now() + interval '30 days' then
    raise exception 'Saat uygun değil' using errcode = '22023';
  end if;
  if public.uygunsuz_mu(p_not) then
    raise exception 'Notta uygunsuz söz var' using errcode = '22023';
  end if;
  if (select count(*) from public.birlikte_yuruyusler y
       where y.kullanici = k and not y.iptal and y.zaman > now()) >= 3 then
    raise exception 'Yürüyüş sınırı' using errcode = '22023';
  end if;
  insert into public.birlikte_yuruyusler
    (kullanici, sehir, mekan_id, mekan_adi, rota, zaman, "not")
  values (k, p_sehir, p_mekan_id, p_mekan_adi, p_rota, p_zaman,
          btrim(coalesce(p_not, '')))
  returning id into yeni;
  insert into public.yuruyus_katilimlari (yuruyus, kullanici) values (yeni, k);
  return yeni;
end;
$$;
revoke all on function public.yuruyus_ac(text, text, text, uuid, timestamptz, text) from public, anon;
grant execute on function public.yuruyus_ac(text, text, text, uuid, timestamptz, text) to authenticated;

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
  select y.id, y.mekan_id, y.mekan_adi, y.rota, r.ad, y.zaman, y."not",
         (select count(*) from public.yuruyus_katilimlari k where k.yuruyus = y.id)::integer,
         exists (select 1 from public.yuruyus_katilimlari k
                  where k.yuruyus = y.id and k.kullanici = auth.uid()),
         y.kullanici = auth.uid()
    from public.birlikte_yuruyusler y
    left join public.paylasilan_rotalar r on r.id = y.rota
   where y.sehir = p_sehir and not y.iptal and not y.gizli
     and y.zaman > now() - interval '1 hour'
   order by y.zaman
   limit 30;
$$;
revoke all on function public.sehir_yuruyusleri(text) from public;
grant execute on function public.sehir_yuruyusleri(text) to anon, authenticated;

create or replace function public.yuruyuse_katil(p_id bigint, p_katil boolean)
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
  if p_katil then
    if exists (select 1 from public.birlikte_yuruyusler y
                where y.id = p_id and not y.iptal and not y.gizli
                  and y.zaman > now()) then
      insert into public.yuruyus_katilimlari (yuruyus, kullanici)
      values (p_id, k) on conflict do nothing;
    end if;
  else
    delete from public.yuruyus_katilimlari
     where yuruyus = p_id and kullanici = k
       and not exists (select 1 from public.birlikte_yuruyusler y
                        where y.id = p_id and y.kullanici = k);
  end if;
end;
$$;
revoke all on function public.yuruyuse_katil(bigint, boolean) from public, anon;
grant execute on function public.yuruyuse_katil(bigint, boolean) to authenticated;

create or replace function public.yuruyus_iptal(p_id bigint)
returns void
language sql
security definer
set search_path = ''
as $$
  update public.birlikte_yuruyusler set iptal = true
   where id = p_id and kullanici = auth.uid();
$$;
revoke all on function public.yuruyus_iptal(bigint) from public, anon;
grant execute on function public.yuruyus_iptal(bigint) to authenticated;

create or replace function public.yuruyus_sikayet(p_id bigint)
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
  insert into public.yuruyus_sikayetleri (yuruyus, kullanici)
  values (p_id, k) on conflict do nothing;
  if (select count(*) from public.yuruyus_sikayetleri s where s.yuruyus = p_id) >= 3 then
    update public.birlikte_yuruyusler set gizli = true where id = p_id;
  end if;
end;
$$;
revoke all on function public.yuruyus_sikayet(bigint) from public, anon;
grant execute on function public.yuruyus_sikayet(bigint) to authenticated;
