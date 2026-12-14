-- Execute este script no SQL Editor do seu projeto no Supabase
-- (Dashboard do Supabase -> SQL Editor -> New query -> Cole e clique em Run)

create table if not exists public.finance_states (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Ativa Row Level Security (isolamento total: cada usuário só vê e edita os próprios dados)
alter table public.finance_states enable row level security;

-- Remove policies antigas se re-executar o script
drop policy if exists "Users can view own finance state" on public.finance_states;
drop policy if exists "Users can insert own finance state" on public.finance_states;
drop policy if exists "Users can update own finance state" on public.finance_states;
drop policy if exists "Users can delete own finance state" on public.finance_states;

-- Cada usuário autenticado só acessa a linha onde user_id = auth.uid()
create policy "Users can view own finance state"
  on public.finance_states for select
  using (auth.uid() = user_id);

create policy "Users can insert own finance state"
  on public.finance_states for insert
  with check (auth.uid() = user_id);

create policy "Users can update own finance state"
  on public.finance_states for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "Users can delete own finance state"
  on public.finance_states for delete
  using (auth.uid() = user_id);
