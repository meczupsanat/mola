-- Ayın kapağı (Müslüm, 25 Aralık 2026): bir yerin kapağı bir ay boyunca,
-- bir önceki ay en çok teşekkür alan gezgin fotoğrafıdır. Ay değişince
-- yeni fotoğraflar onunla yarışır. Kapak olan fotoğrafın sahibine bir kez
-- 100 puan. Kapak ilk istendiğinde o ay için yazılır (zamanlayıcı gerekmez).

create table if not exists public.kapaklar (
  mekan_id text not null check (char_length(mekan_id) <= 80),
  ay date not null,
  yol text not null references public.onayli_fotograflar (yol) on delete cascade,
  primary key (mekan_id, ay)
);
alter table public.kapaklar enable row level security;
revoke all on public.kapaklar from anon, authenticated;

alter table public.puan_hareketleri
  drop constraint if exists puan_hareketleri_tur_check;
alter table public.puan_hareketleri
  add constraint puan_hareketleri_tur_check
  check (tur in ('yuruyus', 'ugrama', 'kalkis', 'hizli_kalkis', 'kesif',
                 'aktarim', 'rota_yuruyus', 'katki', 'dogrulama', 'kapak'));

create or replace function public.mekan_kapagi(p_mekan_id text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  bu_ay date := date_trunc('month', now() at time zone 'Europe/Istanbul')::date;
  gecen date := (date_trunc('month', now() at time zone 'Europe/Istanbul')
                 - interval '1 month')::date;
  secilen text;
  sahip uuid;
  n integer;
begin
  select k.yol into secilen from public.kapaklar k
   where k.mekan_id = p_mekan_id and k.ay = bu_ay;
  if secilen is not null then
    return secilen;
  end if;
  -- Geçen ay bu yerin fotoğraflarından en çok teşekkür alan.
  select o.yol into secilen
    from public.onayli_fotograflar o
    join public.tesekkurler t on t.tur = 'foto' and t.hedef = o.yol
   where o.mekan_id = p_mekan_id
     and (t.zaman at time zone 'Europe/Istanbul') >= gecen
     and (t.zaman at time zone 'Europe/Istanbul') < bu_ay
   group by o.yol
   order by count(*) desc, min(t.zaman)
   limit 1;
  if secilen is null then
    -- Geçen ay hiç teşekkür yoksa son kapak sürer (yeni puan yok).
    select k.yol into secilen from public.kapaklar k
     where k.mekan_id = p_mekan_id order by k.ay desc limit 1;
    return secilen;
  end if;
  insert into public.kapaklar (mekan_id, ay, yol)
  values (p_mekan_id, bu_ay, secilen)
  on conflict do nothing;
  get diagnostics n = row_count;
  if n = 1 then
    select g.kullanici into sahip
      from public.onayli_fotograflar o
      join public.geri_bildirimler g on g.id = o.bildirim
     where o.yol = secilen;
    if sahip is not null then
      insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
      values (sahip, 'kapak', 100, p_mekan_id);
    end if;
  end if;
  return secilen;
end;
$$;
revoke all on function public.mekan_kapagi(text) from public;
grant execute on function public.mekan_kapagi(text) to anon, authenticated;
