-- Şehrin nabzındaki Fotoğraflar sekmesi: verilen yerlerin onaylı gezgin
-- fotoğrafları, en yeni önce (Müslüm, 27 Aralık 2026: fotoğraf oylaması).
create or replace function public.sehir_fotograflari(p_mekanlar text[])
returns table (yol text, mekan_id text)
language sql
stable
security definer
set search_path = ''
as $$
  select o.yol, o.mekan_id
    from public.onayli_fotograflar o
   where o.mekan_id = any(p_mekanlar)
   order by o.zaman desc
   limit 60;
$$;
revoke all on function public.sehir_fotograflari(text[]) from public;
grant execute on function public.sehir_fotograflari(text[]) to anon, authenticated;
