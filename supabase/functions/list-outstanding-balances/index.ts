import { handleOptions, jsonResponse } from "../_shared/cors.ts";
import { getAdminClient, requireStaff } from "../_shared/supabaseAdmin.ts";

// Confirmed orders on a deposit plan whose remaining balance hasn't been
// marked paid yet -- staff follow up manually ahead of balance_due_date.
Deno.serve(async (req: Request) => {
  const preflight = handleOptions(req);
  if (preflight) return preflight;

  const staffId = await requireStaff(req);
  if (!staffId) return jsonResponse({ error: "unauthorized" }, 401);

  try {
    const admin = getAdminClient();

    const { data: orders, error } = await admin
      .from("orders")
      .select("id, order_ref, event_id, attendee_first_name, attendee_last_name, attendee_email, attendee_phone, pay_method, total_cents, deposit_cents, balance_cents, balance_due_date, confirmed_at, events(title)")
      .eq("status", "confirmed")
      .eq("payment_plan", "deposit")
      .eq("balance_paid", false)
      .order("balance_due_date", { ascending: true });

    if (error || !orders) {
      return jsonResponse({ error: "orders_lookup_failed" }, 500);
    }

    return jsonResponse({
      orders: orders.map((o) => ({
        id: o.id,
        orderRef: o.order_ref,
        eventTitle: (o as any).events?.title ?? o.event_id,
        attendeeName: `${o.attendee_first_name} ${o.attendee_last_name}`,
        attendeeEmail: o.attendee_email,
        attendeePhone: o.attendee_phone,
        payMethod: o.pay_method,
        totalCents: o.total_cents,
        depositCents: o.deposit_cents,
        balanceCents: o.balance_cents,
        balanceDueDate: o.balance_due_date,
        confirmedAt: o.confirmed_at,
      })),
    });
  } catch (_err) {
    return jsonResponse({ error: "unexpected_error" }, 500);
  }
});
