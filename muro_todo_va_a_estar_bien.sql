-- ═══════════════════════════════════════════════════════════════
-- NUMED · Muro "Todo va a estar bien"
-- Opcional. Sin esta tabla el muro funciona igual en la misma
-- computadora (estación + pantalla grande como segunda ventana).
-- Con esta tabla, el muro también se llena desde otras computadoras.
-- Se puede ejecutar más de una vez sin problema.
-- ═══════════════════════════════════════════════════════════════
create table if not exists public.numed_muro (
  id          bigint generated always as identity primary key,
  client_id   text unique,
  nombre      text,
  texto       text not null check (char_length(texto) between 1 and 80),
  icono       text,
  created_at  timestamptz not null default now()
);

alter table public.numed_muro enable row level security;

-- Solo el personal NUMED activo (sesión iniciada en la estación) puede escribir.
drop policy if exists "muro_insert_staff" on public.numed_muro;
create policy "muro_insert_staff" on public.numed_muro
  for insert to authenticated
  with check (exists (select 1 from public.numed_staff s where s.user_id = auth.uid() and s.active));

-- La pantalla grande lee sin iniciar sesión: solo primer nombre y el compromiso.
drop policy if exists "muro_select_publico" on public.numed_muro;
create policy "muro_select_publico" on public.numed_muro
  for select to anon, authenticated
  using (true);

-- El personal puede borrar un mensaje desde el panel de Supabase si hace falta.
drop policy if exists "muro_delete_staff" on public.numed_muro;
create policy "muro_delete_staff" on public.numed_muro
  for delete to authenticated
  using (exists (select 1 from public.numed_staff s where s.user_id = auth.uid() and s.active));

grant select on public.numed_muro to anon, authenticated;
grant insert, delete on public.numed_muro to authenticated;
