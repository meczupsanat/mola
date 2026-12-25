-- Şehir bilgeleri (Müslüm, 25 Aralık 2026). Onaylanmış katkı yaptıkça unvan:
-- Gezgin, Kâşif (5 onaylı katkı), Şehir bilgesi (20 onaylı katkı). Rozet yok.
-- Reddedilen katkı onaylıyı düşürür; kural çiğneyenin unvanı da düşer.
-- Bilgenin yerel anlatım doğrulaması iki kişi sayılır; son karar yine
-- yöneticide (onay ekranı).

create or replace function public.onayli_katki(p_kullanici uuid)
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select greatest(0,
    (select count(*) from public.geri_bildirimler g
      where g.kullanici = p_kullanici and g.foto_durum = 'onaylandi')
  + (select count(*) from public.yerel_sesler s
      where s.kullanici = p_kullanici and s.durum = 'onaylandi')
  + (select count(*) from public.yerel_yerler y
      where y.kullanici = p_kullanici and y.durum = 'onaylandi')
  + (select count(*) from public.sehir_sarkilari k
      where k.kullanici = p_kullanici and k.durum = 'oylamada')
  + (select count(*) from public.yerel_yer_dogrulamalari d
       join public.yerel_yerler y on y.id = d.yer
      where d.kullanici = p_kullanici and y.durum = 'onaylandi')
  - (select count(*) from public.geri_bildirimler g
      where g.kullanici = p_kullanici and g.foto_durum = 'reddedildi')
  - (select count(*) from public.yerel_sesler s
      where s.kullanici = p_kullanici and s.durum = 'reddedildi')
  - (select count(*) from public.yerel_yerler y
      where y.kullanici = p_kullanici and y.durum in ('reddedildi', 'gizli'))
  - (select count(*) from public.sehir_sarkilari k
      where k.kullanici = p_kullanici and k.durum in ('reddedildi', 'gizli'))
  )::integer;
$$;
revoke all on function public.onayli_katki(uuid) from public, anon, authenticated;

create or replace function public.bilge_mi(p_kullanici uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select public.onayli_katki(p_kullanici) >= 20;
$$;
revoke all on function public.bilge_mi(uuid) from public, anon, authenticated;

-- Bu hesabın onaylı katkı sayısı; unvanı uygulama hesaplar.
create or replace function public.onayli_katkim()
returns integer
language sql
stable
security definer
set search_path = ''
as $$
  select case when auth.uid() is null then 0
              else public.onayli_katki(auth.uid()) end;
$$;
revoke all on function public.onayli_katkim() from public, anon;
grant execute on function public.onayli_katkim() to authenticated;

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
  -- Bilgenin doğrulaması iki kişi sayılır.
  if (select coalesce(sum(case when public.bilge_mi(d.kullanici) then 2 else 1 end), 0)
        from public.yerel_yer_dogrulamalari d where d.yer = p_id) >= 3 then
    update public.yerel_yerler set durum = 'onay' where id = p_id;
  end if;
end;
$$;
revoke all on function public.yerel_yer_dogrula(bigint) from public, anon;
grant execute on function public.yerel_yer_dogrula(bigint) to authenticated;
