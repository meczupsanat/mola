-- Günlük temizlik (Müslüm, 30 Aralık 2026). Süresi geçen kayıtlar bugüne
-- kadar yalnız biri yeni kayıt yazınca siliniyordu; gizlilik metni ise süre
-- veriyor. Artık her gün 04.17'de (İstanbul) kendiliğinden silinir:
-- anlık notlar 3 gün, uğrama kayıtları ve yol tarifi sayaçları 7 gün.

create extension if not exists pg_cron;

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
end;
$$;
-- Yalnız zamanlayıcı çalıştırır.
revoke all on function public.gunluk_temizlik() from public, anon, authenticated;

-- Aynı adla yeniden kurulursa eskisinin yerine geçer. Saat UTC'dir.
select cron.schedule('gunluk_temizlik', '17 1 * * *', 'select public.gunluk_temizlik()');
