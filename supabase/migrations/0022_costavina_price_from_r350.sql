-- House of Costavina's event is RSVP-booked (Google Form), not checked out
-- through the site, but the displayed "From R..." price on the event card
-- was left at R0 when the event was first added with no price on the poster.
-- The organiser has since confirmed entry starts at R350.
update ticket_types
set price_cents = 35000,
    name = 'Standard Entry',
    description = 'From R350 • RSVP required to confirm your spot.'
where event_id = 'when-the-sun-sets-in-polokwane' and slug = 'standard';
