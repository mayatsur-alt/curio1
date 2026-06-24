create extension if not exists "pgcrypto";

create table if not exists items (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  source_url text not null,
  source_platform text,
  kind text not null check (kind in ('place','recipe','idea','other')),
  title text not null,
  summary text,
  folder_path text[] not null default '{}',
  location_name text,
  location_address text,
  latitude double precision,
  longitude double precision,
  cuisine text,
  price_level text,
  what_to_order text,
  good_for text,
  ingredients text[],
  instructions text[],
  servings int,
  time_minutes int,
  difficulty text,
  materials text[],
  steps text[],
  tools text[],
  products jsonb,
  slides jsonb,
  tags text[] not null default '{}',
  language text,
  notes text
);

create index if not exists items_created_at_idx on items (created_at desc);
create index if not exists items_kind_idx on items (kind);
create index if not exists items_folder_path_idx on items using gin (folder_path);

alter table items enable row level security;
create policy "public read" on items for select using (true);
create policy "public insert" on items for insert with check (true);

create table if not exists collections (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  path text[] not null unique
);

alter table collections enable row level security;
create policy "public read collections" on collections for select using (true);
create policy "public insert collections" on collections for insert with check (true);

create table if not exists grocery_entries (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  source_item_id uuid not null,
  source_title text not null,
  source_folder_path text[] not null default '{}',
  kind text not null check (kind in ('supermarket','hardware','shopping','note')),
  name text not null,
  completed boolean not null default false
);

create index if not exists grocery_source_idx on grocery_entries (source_item_id);
create index if not exists grocery_kind_idx on grocery_entries (kind);

alter table grocery_entries enable row level security;
create policy "public read grocery" on grocery_entries for select using (true);
create policy "public insert grocery" on grocery_entries for insert with check (true);
create policy "public update grocery" on grocery_entries for update using (true);
create policy "public delete grocery" on grocery_entries for delete using (true);

create table if not exists plans (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  title text not null,
  date date,
  notes text
);

alter table plans enable row level security;
create policy "public read plans" on plans for select using (true);
create policy "public insert plans" on plans for insert with check (true);
create policy "public update plans" on plans for update using (true);
create policy "public delete plans" on plans for delete using (true);

create table if not exists plan_entries (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  plan_id uuid not null references plans(id) on delete cascade,
  item_id uuid not null,
  notes text
);

create index if not exists plan_entries_plan_idx on plan_entries (plan_id);
alter table plan_entries enable row level security;
create policy "public read plan_entries" on plan_entries for select using (true);
create policy "public insert plan_entries" on plan_entries for insert with check (true);
create policy "public update plan_entries" on plan_entries for update using (true);
create policy "public delete plan_entries" on plan_entries for delete using (true);
