-- PatoTech Systems database setup
-- Run this script in Supabase SQL Editor. Create admin users through Supabase Auth.
create extension if not exists pgcrypto;
create table if not exists public.enquiries (
 id uuid primary key default gen_random_uuid(), name text not null, phone text not null,
 email text, service text, message text not null, status text not null default 'new',
 created_at timestamptz not null default now()
);
create table if not exists public.repair_requests (
 id uuid primary key default gen_random_uuid(), name text not null, phone text not null,
 device text not null, issue text not null, status text not null default 'received',
 created_at timestamptz not null default now()
);
create table if not exists public.products (
 id uuid primary key default gen_random_uuid(), name text not null, category text,
 description text, price numeric(12,2), image_url text, stock integer not null default 0,
 active boolean not null default true, created_at timestamptz not null default now()
);
create table if not exists public.customers (
 id uuid primary key default gen_random_uuid(), name text not null, phone text not null,
 email text, notes text, created_at timestamptz not null default now()
);
create table if not exists public.repair_jobs (
 id uuid primary key default gen_random_uuid(), customer_id uuid references public.customers(id),
 device text not null, fault_description text not null, diagnosis text, status text not null default 'received',
 estimated_cost numeric(12,2), final_cost numeric(12,2), created_at timestamptz not null default now()
);
create table if not exists public.quotes (
 id uuid primary key default gen_random_uuid(), quote_number text unique not null,
 customer_name text not null, customer_phone text, items jsonb not null default '[]',
 subtotal numeric(12,2) not null default 0, total numeric(12,2) not null default 0,
 status text not null default 'draft', created_at timestamptz not null default now()
);
create table if not exists public.sales (
 id uuid primary key default gen_random_uuid(), receipt_number text unique not null,
 customer_name text, items jsonb not null default '[]', subtotal numeric(12,2) not null default 0,
 total numeric(12,2) not null default 0, payment_method text, created_at timestamptz not null default now()
);
alter table public.enquiries enable row level security;
alter table public.repair_requests enable row level security;
alter table public.products enable row level security;
alter table public.customers enable row level security;
alter table public.repair_jobs enable row level security;
alter table public.quotes enable row level security;
alter table public.sales enable row level security;
-- Public website may submit enquiries and repair requests only.
drop policy if exists "public submit enquiries" on public.enquiries;
create policy "public submit enquiries" on public.enquiries for insert to anon, authenticated
 with check (char_length(name) between 2 and 120 and char_length(phone) between 7 and 30 and char_length(message) between 2 and 3000);
drop policy if exists "public submit repair requests" on public.repair_requests;
create policy "public submit repair requests" on public.repair_requests for insert to anon, authenticated
 with check (char_length(name) between 2 and 120 and char_length(phone) between 7 and 30 and char_length(issue) between 2 and 3000);
-- Authenticated business users may manage operational data. In production, restrict admin
-- accounts further with an app_metadata role and a dedicated is_admin() SQL function.
drop policy if exists "authenticated read enquiries" on public.enquiries;
create policy "authenticated read enquiries" on public.enquiries for select to authenticated using (auth.uid() is not null);
drop policy if exists "authenticated manage repairs" on public.repair_requests;
create policy "authenticated manage repairs" on public.repair_requests for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
drop policy if exists "authenticated manage products" on public.products;
create policy "authenticated manage products" on public.products for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
drop policy if exists "authenticated manage customers" on public.customers;
create policy "authenticated manage customers" on public.customers for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
drop policy if exists "authenticated manage repair jobs" on public.repair_jobs;
create policy "authenticated manage repair jobs" on public.repair_jobs for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
drop policy if exists "authenticated manage quotes" on public.quotes;
create policy "authenticated manage quotes" on public.quotes for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
drop policy if exists "authenticated manage sales" on public.sales;
create policy "authenticated manage sales" on public.sales for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
-- Do not expose customer records, internal sales, or stock data to anonymous visitors.
