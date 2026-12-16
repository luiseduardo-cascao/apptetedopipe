-- Tetê do Pipe: rode isto uma vez no Supabase (SQL Editor > New query > Run)
create table if not exists public.events (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.state (
  k text primary key,
  v jsonb,
  updated_at timestamptz not null default now()
);

-- Só usuários logados (vocês dois) leem e escrevem
alter table public.events enable row level security;
alter table public.state enable row level security;
drop policy if exists "familia" on public.events;
drop policy if exists "familia" on public.state;
create policy "familia" on public.events for all to authenticated using (true) with check (true);
create policy "familia" on public.state  for all to authenticated using (true) with check (true);

-- Sincronização ao vivo entre os celulares
alter publication supabase_realtime add table public.events, public.state;
