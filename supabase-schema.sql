-- Run this in Supabase Dashboard > SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price numeric(12,2) not null check (price >= 0),
  description text default '',
  sizes text[] not null default '{}',
  colours text[] not null default '{}',
  image_url text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references public.products(id) on delete set null,
  product_name text not null,
  unit_price numeric(12,2) not null,
  quantity integer not null check (quantity between 1 and 20),
  size text not null,
  colour text not null,
  customer_name text not null,
  phone text not null,
  address text not null,
  notes text default '',
  payment_method text not null default 'COD',
  status text not null default 'pending' check (status in ('pending','confirmed','packed','shipped','delivered','cancelled')),
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.orders enable row level security;

-- Public visitors can only view active products.
create policy "Public can view active products" on public.products
for select to anon, authenticated using (is_active = true);

-- Authenticated admin can manage products. Create only your own admin user.
create policy "Admin can manage products" on public.products
for all to authenticated using (true) with check (true);

-- Customers can submit orders; only authenticated admin can view/update them.
create policy "Visitors can place orders" on public.orders
for insert to anon, authenticated with check (true);
create policy "Admin can view orders" on public.orders
for select to authenticated using (true);
create policy "Admin can update orders" on public.orders
for update to authenticated using (true) with check (true);

-- Storage: create a PUBLIC bucket named product-images in Storage UI.
-- Only authenticated users may upload, update or delete images.
create policy "Public can view product images" on storage.objects
for select to anon, authenticated using (bucket_id = 'product-images');
create policy "Admin can upload product images" on storage.objects
for insert to authenticated with check (bucket_id = 'product-images');
create policy "Admin can update product images" on storage.objects
for update to authenticated using (bucket_id = 'product-images') with check (bucket_id = 'product-images');
create policy "Admin can delete product images" on storage.objects
for delete to authenticated using (bucket_id = 'product-images');