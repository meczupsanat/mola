-- Test dönemi ödülleri (Müslüm, 24 Aralık 2026: "test aşamasında ödüller
-- verilsin, zaten şu an için bir karşılığı yok"). Kâşif puanını bir deneme
-- ödülüne harcar; uygulama 6 haneli bir kod gösterir, kasada okutulacak
-- gerçek QR'ın provası. Kodun bir işletmede karşılığı yoktur; ekranda
-- "deneme" diye yazar. Kazanılan toplam puan değişmez, bakiye düşer.

create table public.oduller (
  id text primary key,
  ad text not null,
  ad_en text not null,
  puan integer not null check (puan > 0),
  deneme boolean not null default true,
  acik boolean not null default true
);

insert into public.oduller (id, ad, ad_en, puan) values
  ('deneme-ikram', 'Deneme: MOLA dostu yerde bir çay ikramı',
   'Trial: a glass of tea at a MOLA dostu place', 500),
  ('deneme-indirim', 'Deneme: MOLA dostu yerde %10 indirim',
   'Trial: 10% off at a MOLA dostu place', 1500),
  ('deneme-muze', 'Deneme: müze girişinde küçük bir hediye',
   'Trial: a small gift at a museum entrance', 3000);

create table public.odul_alimlari (
  id bigint generated always as identity primary key,
  kullanici uuid not null references auth.users (id) on delete cascade,
  odul text not null references public.oduller (id),
  puan integer not null check (puan > 0),
  kod text not null,
  zaman timestamptz not null default now()
);

alter table public.oduller enable row level security;
alter table public.odul_alimlari enable row level security;
revoke all on public.oduller, public.odul_alimlari from anon, authenticated;

create or replace function public.puan_bakiye()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select (select coalesce(sum(h.puan), 0) from public.puan_hareketleri h
           where h.kullanici = auth.uid())
       - (select coalesce(sum(a.puan), 0) from public.odul_alimlari a
           where a.kullanici = auth.uid());
$$;

create or replace function public.odul_listesi()
returns table (id text, ad text, ad_en text, puan integer, deneme boolean)
language sql
stable
security definer
set search_path = ''
as $$
  select o.id, o.ad, o.ad_en, o.puan, o.deneme
    from public.oduller o where o.acik order by o.puan;
$$;

create or replace function public.odullerim()
returns table (odul text, ad text, kod text, zaman timestamptz)
language sql
stable
security definer
set search_path = ''
as $$
  select a.odul, o.ad, a.kod, a.zaman
    from public.odul_alimlari a join public.oduller o on o.id = a.odul
   where a.kullanici = auth.uid()
   order by a.zaman desc
   limit 20;
$$;

-- Ödülü alır, kodu döner. Bakiye yetmezse reddeder.
create or replace function public.odul_al(p_odul text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bedel integer;
  yeni text;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  select o.puan into bedel from public.oduller o where o.id = p_odul and o.acik;
  if bedel is null then
    raise exception 'Ödül yok' using errcode = '22023';
  end if;
  perform pg_advisory_xact_lock(hashtext(k::text));
  if public.puan_bakiye() < bedel then
    raise exception 'Puan yetmiyor' using errcode = '22023';
  end if;
  yeni := lpad((floor(random() * 1000000))::integer::text, 6, '0');
  insert into public.odul_alimlari (kullanici, odul, puan, kod)
  values (k, p_odul, bedel, yeni);
  return yeni;
end;
$$;

revoke all on function public.puan_bakiye() from public, anon;
revoke all on function public.odul_listesi() from public, anon;
revoke all on function public.odullerim() from public, anon;
revoke all on function public.odul_al(text) from public, anon;
grant execute on function public.puan_bakiye() to authenticated;
grant execute on function public.odul_listesi() to authenticated;
grant execute on function public.odullerim() to authenticated;
grant execute on function public.odul_al(text) to authenticated;
