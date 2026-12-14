-- InvoiceDey: persist customer-facing invoice copy in the cloud.
-- Safe to apply to existing installations; existing invoices remain valid.
alter table public.invoices
  add column if not exists title text,
  add column if not exists note text,
  add column if not exists terms text;

comment on column public.invoices.title is 'Optional customer-facing invoice title.';
comment on column public.invoices.note is 'Optional note displayed on the public invoice.';
comment on column public.invoices.terms is 'Optional payment instructions displayed on the public invoice.';
