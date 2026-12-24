-- Bağlantıyla rota paylaşımı (Müslüm, 24 Aralık 2026). Paylaşılan rotanın
-- durak adları da saklanır; web sayfası (meczupsanat.github.io/mola/r/)
-- uygulaması olmayan biri için rotayı yalnız okunur gösterir.

alter table public.paylasilan_rotalar
  add column if not exists durak_adlari text[] not null default '{}';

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
  insert into public.paylasilan_rotalar (kullanici, sehir, ad, duraklar, durak_adlari)
  values (k, p_sehir, btrim(p_ad), p_duraklar, coalesce(p_adlar, '{}'))
  returning id into yeni;
  return yeni;
end;
$$;

revoke all on function public.rota_paylas(text, text, text[], text[]) from public, anon;
grant execute on function public.rota_paylas(text, text, text[], text[]) to authenticated;

-- Web sayfası için: gizlenmemiş tek rotanın adı, şehri, durak adları ve oyu.
-- Kimliği bilen herkes okuyabilir; paylaşanın kim olduğu gösterilmez.
create or replace function public.rota_ozeti(p_id uuid)
returns table (ad text, sehir text, durak_adlari text[], oy integer)
language sql
stable
security definer
set search_path = ''
as $$
  select r.ad, r.sehir, r.durak_adlari,
         (select count(*) from public.rota_oylari o where o.rota = r.id)::integer
    from public.paylasilan_rotalar r
   where r.id = p_id and not r.gizli;
$$;

revoke all on function public.rota_ozeti(uuid) from public;
grant execute on function public.rota_ozeti(uuid) to anon, authenticated;
