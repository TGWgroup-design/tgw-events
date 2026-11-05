-- One-off cleanup: removes the test orders placed while verifying the
-- new deposit/payment-plan checkout flow for SAMU's December event.
delete from orders
where attendee_first_name in ('Deposit', 'DateFix', 'DateFix2') and attendee_last_name = 'Test';
