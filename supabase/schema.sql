-- poswallet: tabela de comércios (leads) com RLS para usuários autenticados
create table if not exists public.leads (
  id text primary key default gen_random_uuid()::text,
  nome text not null,
  categoria text,
  regiao text,
  endereco text,
  telefone text not null,
  wa boolean not null default false,
  perfil text not null default 'Volume',
  status text not null default 'Novo',
  notas text not null default '',
  fonte text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  updated_by uuid default auth.uid()
);

alter table public.leads enable row level security;

drop policy if exists "leads_select_auth" on public.leads;
drop policy if exists "leads_insert_auth" on public.leads;
drop policy if exists "leads_update_auth" on public.leads;
drop policy if exists "leads_delete_auth" on public.leads;
create policy "leads_select_auth" on public.leads for select to authenticated using (true);
create policy "leads_insert_auth" on public.leads for insert to authenticated with check (true);
create policy "leads_update_auth" on public.leads for update to authenticated using (true) with check (true);
create policy "leads_delete_auth" on public.leads for delete to authenticated using (true);

create or replace function public.leads_touch() returns trigger language plpgsql as $$
begin
  new.updated_at := now();
  new.updated_by := auth.uid();
  return new;
end $$;

drop trigger if exists leads_touch on public.leads;
create trigger leads_touch before update on public.leads
for each row execute function public.leads_touch();

-- dados iniciais ficam fora do repositório (seed_leads.sql, não versionado)

-- tempo real (atualiza o painel quando outro usuário muda um status)
do $$ begin
  alter publication supabase_realtime add table public.leads;
exception when duplicate_object then null; end $$;
