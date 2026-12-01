-- Preserve current storefront behavior for existing products while allowing per-product control.
alter table public.products
  add column if not exists show_purity boolean not null default true;
