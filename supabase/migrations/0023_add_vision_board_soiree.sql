-- Adds "Vision Board Soirée" (7 March 2026) as a past event, per the
-- user's request to add a previous event. event_date is before today, so
-- the site's past-event logic (client-side isPastEvent() and the
-- create-order server guard) already blocks checkout for it -- it only
-- ever shows as a past event card with no "buy tickets" flow. EFT only,
-- no SnapScan offered on the poster.
insert into events (
  id, title, organiser, presents, date_display, event_date, time,
  venue_name, venue_address, age_restriction, dress_code, description, includes,
  accepts_snapscan,
  bank_account_holder, bank_name, bank_account_number, bank_account_type, bank_branch_code
) values (
  'vision-board-soiree',
  'Vision Board Soirée',
  'The Glee Wholeness x Econda Events',
  'The Glee Wholeness x Econda Events presents',
  'Saturday, 7 March 2026',
  '2026-03-07',
  'Arrive 09:45 for a 10:00 start',
  'River Lodge',
  '54 River Lodge, Mokopane',
  null,
  'Soft neutrals, earthy tones & effortless elegance',
  'A curated morning of food, connection, creativity, and slow joy, designed to help you intentionally plan for the year ahead. A day of dreaming, creating, and manifesting your best year yet.',
  '["Delicious food & drinks", "Fun games & activities", "All vision board materials"]'::jsonb,
  false,
  'The Glee Wholeness',
  'FNB',
  '63094836683',
  'Cheque',
  '254005'
);

insert into ticket_types (event_id, slug, name, price_cents, description) values (
  'vision-board-soiree',
  'standard',
  'Standard entry',
  75000,
  'Includes food & drinks, games & activities, and all vision board materials.'
);
