-- Lets an event offer a 50%-now / 50%-due-7-days-before-event payment plan
-- alongside paying in full. Starting with SAMU's December event.
alter table events add column if not exists allows_payment_plan boolean not null default false;

update events set allows_payment_plan = true
where id = 'the-art-of-dining-at-samu';

alter table orders add column if not exists payment_plan text not null default 'full'
  check (payment_plan in ('full', 'deposit'));
alter table orders add column if not exists deposit_cents integer;
alter table orders add column if not exists balance_cents integer;
alter table orders add column if not exists balance_due_date date;
alter table orders add column if not exists balance_paid boolean not null default false;
alter table orders add column if not exists balance_paid_at timestamptz;
