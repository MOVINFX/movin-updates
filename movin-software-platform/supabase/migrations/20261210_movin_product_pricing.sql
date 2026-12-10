create table if not exists public.movin_product_pricing (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null unique references public.movin_products(id) on delete cascade,
  monthly_price numeric(10,2),
  yearly_price numeric(10,2),
  lifetime_price numeric(10,2),
  currency text not null default 'USD' check (currency = 'USD'),
  pricing_status text not null default 'informational' check (pricing_status in ('informational','coming_soon','unavailable')),
  updated_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  constraint movin_product_pricing_nonnegative check (
    (monthly_price is null or monthly_price >= 0) and
    (yearly_price is null or yearly_price >= 0) and
    (lifetime_price is null or lifetime_price >= 0)
  )
);

alter table public.movin_product_pricing enable row level security;
drop policy if exists "Public can read published product pricing" on public.movin_product_pricing;
create policy "Public can read published product pricing"
  on public.movin_product_pricing for select to anon, authenticated
  using (
    pricing_status <> 'unavailable'
    and exists (
      select 1 from public.movin_products p
      where p.id = product_id and p.is_public = true and p.is_software = true
    )
  );
drop policy if exists "Admins manage product pricing" on public.movin_product_pricing;
create policy "Admins manage product pricing"
  on public.movin_product_pricing for all to authenticated
  using ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin')
  with check ((auth.jwt() -> 'app_metadata' ->> 'role') = 'admin');
insert into public.movin_product_pricing (product_id)
select id from public.movin_products
where is_public = true and is_software = true
on conflict (product_id) do nothing;
