-- Supabase schema for FitBuddy MVP

create table if not exists public.clients (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.plans (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients (id) on delete cascade,
  week_start_date date not null,
  workout_plan text,
  nutrition_plan text,
  status text check (status in ('active', 'archived')) default 'active'
);

create table if not exists public.checkins (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients (id) on delete cascade,
  date date not null,
  notes text,
  compliance_score integer check (compliance_score between 0 and 100),
  pending boolean not null default true
);

create table if not exists public.workout_logs (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients (id) on delete cascade,
  plan_id uuid references public.plans (id) on delete set null,
  date date not null,
  details text,
  completed boolean not null default true
);

create table if not exists public.measurements (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients (id) on delete cascade,
  date date not null,
  weight numeric,
  bodyfat_estimate numeric,
  measurements_json jsonb
);

create table if not exists public.progress_photos (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients (id) on delete cascade,
  date date not null,
  photo_url text not null
);

-- For demo: allow RLS off or simple policies can be added later
alter table public.clients enable row level security;
alter table public.plans enable row level security;
alter table public.checkins enable row level security;
alter table public.workout_logs enable row level security;
alter table public.measurements enable row level security;
alter table public.progress_photos enable row level security;


