-- Per-product storefront display controls. Existing product records remain unchanged.
alter table public.products
  add column if not exists show_in_new_collection boolean not null default false,
  add column if not exists show_purity boolean not null default true;

create index if not exists products_new_collection_active_idx
  on public.products (sort_order, created_at desc)
  where show_in_new_collection = true and is_active = true;
