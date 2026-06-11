-- Run this ONCE in Supabase SQL Editor (your project → SQL Editor → New query)
-- https://supabase.com/dashboard/project/ooybwahkwriyndyrscyq/sql

create table if not exists orders (
  id          text primary key,
  data        jsonb not null,
  created_at  timestamptz default now()
);

-- Allow anyone to INSERT new orders (customers checking out)
alter table orders enable row level security;
create policy "anyone can insert" on orders for insert with check (true);

-- Allow anyone to SELECT orders (portal reads them)
create policy "anyone can select" on orders for select using (true);

-- Allow anyone to UPDATE orders (portal changes status/priority)
create policy "anyone can update" on orders for update using (true);

-- Allow anyone to DELETE orders (portal delete button)
create policy "anyone can delete" on orders for delete using (true);
