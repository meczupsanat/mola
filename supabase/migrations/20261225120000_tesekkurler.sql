-- Teşekkür (Müslüm, 25 Aralık 2026: sosyal önerilerin hepsi onaylandı).
-- "Beğen" yerine "Teşekkürler": onaylı fotoğraflara ve yerel anlatıcı
-- seslerine bir dokunuşla teşekkür. Rotalarda teşekkür rota_oylari'dır.
-- Kimin kaç teşekkür aldığı sıralanmaz; paylaşan kişiye yalnız haber gider.
-- Fotoğraf teşekkürleri "Ayın kapağı"nı da belirler.

create table if not exists public.tesekkurler (
  tur text not null check (tur in ('foto', 'ses')),
  hedef text not null check (char_length(hedef) <= 200),
  kullanici uuid not null references auth.users (id) on delete cascade,
  zaman timestamptz not null default now(),
  primary key (tur, hedef, kullanici)
);
create index if not exists tesekkurler_zaman on public.tesekkurler (tur, hedef, zaman);
alter table public.tesekkurler enable row level security;
revoke all on public.tesekkurler from anon, authenticated;

-- Paylaşılan bir içeriğin sahibi (yoksa null).
create or replace function public.icerik_sahibi(p_tur text, p_hedef text)
returns uuid
language sql
stable
security definer
set search_path = ''
as $$
  select case p_tur
    when 'foto' then (
      select g.kullanici from public.onayli_fotograflar o
        join public.geri_bildirimler g on g.id = o.bildirim
       where o.yol = p_hedef)
    when 'ses' then (
      select s.kullanici from public.yerel_sesler s
       where s.yol = p_hedef and s.durum = 'onaylandi')
  end;
$$;
revoke all on function public.icerik_sahibi(text, text) from public, anon, authenticated;

create or replace function public.tesekkur_et(p_tur text, p_hedef text, p_ver boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  var boolean;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if not p_ver then
    delete from public.tesekkurler t
     where t.tur = p_tur and t.hedef = p_hedef and t.kullanici = k;
    return;
  end if;
  var := case p_tur
    when 'foto' then exists (select 1 from public.onayli_fotograflar o where o.yol = p_hedef)
    when 'ses' then exists (select 1 from public.yerel_sesler s
                             where s.yol = p_hedef and s.durum = 'onaylandi')
    else false end;
  if not var then
    raise exception 'Bulunamadı' using errcode = 'P0002';
  end if;
  -- Kişi kendi paylaşımına teşekkür edemez.
  if public.icerik_sahibi(p_tur, p_hedef) = k then
    return;
  end if;
  insert into public.tesekkurler (tur, hedef, kullanici)
  values (p_tur, p_hedef, k)
  on conflict do nothing;
end;
$$;
revoke all on function public.tesekkur_et(text, text, boolean) from public, anon;
grant execute on function public.tesekkur_et(text, text, boolean) to authenticated;

-- Verilen içeriklerin teşekkür sayıları ve bu hesabın teşekkür edip etmediği.
create or replace function public.tesekkur_sayilari(p_tur text, p_hedefler text[])
returns table (hedef text, sayi integer, benim boolean)
language sql
stable
security definer
set search_path = ''
as $$
  select h,
         (select count(*) from public.tesekkurler t
           where t.tur = p_tur and t.hedef = h)::integer,
         exists (select 1 from public.tesekkurler t
                  where t.tur = p_tur and t.hedef = h and t.kullanici = auth.uid())
    from unnest(coalesce(p_hedefler, '{}')) h
   limit 60;
$$;
revoke all on function public.tesekkur_sayilari(text, text[]) from public;
grant execute on function public.tesekkur_sayilari(text, text[]) to anon, authenticated;

-- Bu hesabın paylaşımlarına verilen yeni teşekkürlerin sayısı (rotalar,
-- fotoğraflar, sesler). Uygulama "Paylaşımların için 3 gezgin teşekkür
-- etti" haberini buradan verir.
create or replace function public.yeni_tesekkurler(p_son timestamptz)
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select (
    (select count(*) from public.rota_oylari o
       join public.paylasilan_rotalar r on r.id = o.rota
      where r.kullanici = auth.uid() and o.kullanici <> auth.uid()
        and o.zaman > p_son)
    +
    (select count(*) from public.tesekkurler t
       join public.onayli_fotograflar f on t.tur = 'foto' and f.yol = t.hedef
       join public.geri_bildirimler g on g.id = f.bildirim
      where g.kullanici = auth.uid() and t.kullanici <> auth.uid()
        and t.zaman > p_son)
    +
    (select count(*) from public.tesekkurler t
       join public.yerel_sesler s on t.tur = 'ses' and s.yol = t.hedef
      where s.kullanici = auth.uid() and t.kullanici <> auth.uid()
        and t.zaman > p_son)
  )::integer;
$$;
revoke all on function public.yeni_tesekkurler(timestamptz) from public, anon;
grant execute on function public.yeni_tesekkurler(timestamptz) to authenticated;
