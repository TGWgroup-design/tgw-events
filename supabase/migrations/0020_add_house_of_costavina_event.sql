-- Adds House of Costavina's "When the Sun Sets in Polokwane: With Rock
-- the North" (20 Dec 2026) -- a free, RSVP-only event (no price given on
-- the poster, RSVP via a Google Form instead of ticket purchase).
insert into events (
  id, title, organiser, presents, date_display, event_date, time,
  venue_name, venue_address, age_restriction, dress_code, description, includes,
  accepts_snapscan, contact_link, contact_label
) values (
  'when-the-sun-sets-in-polokwane',
  'When the Sun Sets in Polokwane: With Rock the North',
  'House of Costavina',
  'House of Costavina presents',
  'Sunday, 20 December 2026',
  '2026-12-20',
  '15:00 - 22:00',
  '11 Plein Street, Polokwane',
  '11 Plein Street, Polokwane',
  null,
  null,
  'An afternoon-into-evening celebration of live music, poetry, fashion, and art, presented by House of Costavina in collaboration with Rock the North.',
  '["Live music", "Poetry", "Fashion", "Art"]'::jsonb,
  false,
  'https://forms.gle/qRgTDHvZXSpYonjA8',
  'RSVP Now'
);

insert into ticket_types (event_id, slug, name, price_cents, description) values (
  'when-the-sun-sets-in-polokwane',
  'standard',
  'Free RSVP',
  0,
  'Free entry — RSVP required.'
);
