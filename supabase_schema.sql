-- Supabase schema sugerido para transformar o projeto em sistema real

create table if not exists categories (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text unique not null,
  created_at timestamp with time zone default now()
);

create table if not exists products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text,
  category_id uuid references categories(id) on delete set null,
  price numeric(10,2) not null,
  image_url text,
  is_available boolean default true,
  created_at timestamp with time zone default now(),
  updated_at timestamp with time zone default now()
);

create table if not exists orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text,
  customer_phone text,
  items jsonb not null,
  total_price numeric(10,2),
  order_type text default 'whatsapp',
  status text default 'novo',
  created_at timestamp with time zone default now()
);

create table if not exists admin_profiles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid unique not null,
  name text,
  role text default 'admin',
  created_at timestamp with time zone default now()
);

-- RLS
alter table categories enable row level security;
alter table products enable row level security;
alter table orders enable row level security;
alter table admin_profiles enable row level security;

-- Produtos públicos disponíveis
create policy "visitantes veem produtos disponiveis"
on products for select
using (is_available = true);

-- Categorias públicas
create policy "visitantes veem categorias"
on categories for select
using (true);

-- Admin gerencia produtos
create policy "admin gerencia produtos"
on products for all
to authenticated
using (
  exists (
    select 1 from admin_profiles
    where admin_profiles.user_id = auth.uid()
    and admin_profiles.role = 'admin'
  )
)
with check (
  exists (
    select 1 from admin_profiles
    where admin_profiles.user_id = auth.uid()
    and admin_profiles.role = 'admin'
  )
);

-- Pedidos podem ser criados pelo público
create policy "publico cria pedidos"
on orders for insert
with check (true);

-- Admin vê pedidos
create policy "admin ve pedidos"
on orders for select
to authenticated
using (
  exists (
    select 1 from admin_profiles
    where admin_profiles.user_id = auth.uid()
    and admin_profiles.role = 'admin'
  )
);

-- Storage sugerido:
-- Bucket público: product-images
-- Upload: apenas admin
-- Leitura: pública
