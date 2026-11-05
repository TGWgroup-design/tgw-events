import { handleOptions, jsonResponse } from "../_shared/cors.ts";
import { getAdminClient, requireStaff } from "../_shared/supabaseAdmin.ts";

Deno.serve(async (req: Request) => {
  const preflight = handleOptions(req);
  if (preflight) return preflight;

  const staffId = await requireStaff(req);
  if (!staffId) return jsonResponse({ error: "unauthorized" }, 401);

  try {
    const { orderId } = await req.json();
    if (typeof orderId !== "string" || !orderId) {
      return jsonResponse({ error: "invalid_request" }, 400);
    }

    const admin = getAdminClient();

    const { data: updated, error } = await admin
      .from("orders")
      .update({ balance_paid: true, balance_paid_at: new Date().toISOString() })
      .eq("id", orderId)
      .eq("status", "confirmed")
      .eq("payment_plan", "deposit")
      .eq("balance_paid", false)
      .select()
      .limit(1);

    if (error) {
      return jsonResponse({ success: false, error: error.message }, 500);
    }
    if (!updated || updated.length === 0) {
      return jsonResponse({ success: false, error: "order_not_found_or_already_paid" }, 409);
    }

    return jsonResponse({ success: true });
  } catch (_err) {
    return jsonResponse({ success: false, error: "unexpected_error" }, 500);
  }
});
