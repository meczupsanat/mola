-- Topluluk yer önerilerine oylama. Kâşifler yakınlarındaki bekleyen eksik
-- yer önerilerine "olmalı" ya da "olmamalı" der. Oylar karar vermez: öneri
-- haritaya yalnız MOLA ekibi onaylarsa girer. Önerinin notu ve öneren
-- gösterilmez; yalnız yerin adı, yaklaşık konumu ve oy sayıları.

create table public.oneri_oylari (
  oneri bigint not null references public.geri_bildirimler (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  deger smallint not null check (deger in (-1, 1)),
  zaman timestamptz not null default now(),
  primary key (oneri, kullanici)
);

alter table public.oneri_oylari enable row level security;
revoke all on public.oneri_oylari from anon, authenticated;

-- MOLA ekibi için: bekleyen öneriler ve oyları (Supabase panelinde).
create or replace view public.oneri_ozeti
with (security_invoker = true) as
select g.id, g.mekan_adi, g."not", g.enlem, g.boylam, g.zaman, g.durum,
       count(o.*) filter (where o.deger = 1)::integer as evet,
       count(o.*) filter (where o.deger = -1)::integer as hayir
  from public.geri_bildirimler g
  left join public.oneri_oylari o on o.oneri = g.id
 where g.tur = 'eksikYer'
 group by g.id;

revoke all on public.oneri_ozeti from anon, authenticated;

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
         (select count(*) from public.oneri_oylari o where o.oneri = g.id and o.deger = 1)::integer,
         (select count(*) from public.oneri_oylari o where o.oneri = g.id and o.deger = -1)::integer,
         (select o.deger from public.oneri_oylari o where o.oneri = g.id and o.kullanici = auth.uid()),
         g.kullanici = auth.uid()
    from public.geri_bildirimler g
   where g.tur = 'eksikYer'
     and g.durum = 'bekliyor'
     and g.enlem is not null and g.boylam is not null
     and g.zaman > now() - interval '90 days'
     and abs(g.enlem - p_enlem) < 0.09
     and abs(g.boylam - p_boylam) < 0.12
   order by g.zaman desc
   limit 50;
$$;

create or replace function public.oneri_oyla(p_oneri bigint, p_deger integer)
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
  if p_deger not in (-1, 1) then
    raise exception 'Oy 1 ya da -1 olmalı' using errcode = '22023';
  end if;
  if not exists (
    select 1 from public.geri_bildirimler g
     where g.id = p_oneri and g.tur = 'eksikYer' and g.durum = 'bekliyor'
       and g.kullanici is distinct from k
  ) then
    return;
  end if;
  insert into public.oneri_oylari (oneri, kullanici, deger)
  values (p_oneri, k, p_deger)
  on conflict (oneri, kullanici) do update set deger = excluded.deger, zaman = now();
end;
$$;

revoke all on function public.yakin_oneriler(numeric, numeric) from public, anon;
revoke all on function public.oneri_oyla(bigint, integer) from public, anon;
grant execute on function public.yakin_oneriler(numeric, numeric) to authenticated;
grant execute on function public.oneri_oyla(bigint, integer) to authenticated;
