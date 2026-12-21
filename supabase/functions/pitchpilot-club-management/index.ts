import { withSupabase } from "npm:@supabase/server";

const allowedOrigins = new Set([
  "https://koromaalhajiabu.github.io",
  "http://localhost:3000",
  "http://localhost:5173",
]);

function corsHeaders(origin: string | null) {
  const allowedOrigin = origin && allowedOrigins.has(origin) ? origin : "https://koromaalhajiabu.github.io";
  return {
    "Access-Control-Allow-Origin": allowedOrigin,
    "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
    "Access-Control-Allow-Methods": "POST, OPTIONS",
    "Vary": "Origin",
  };
}

function reply(body: unknown, status = 200, origin: string | null = null) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders(origin), "Content-Type": "application/json" },
  });
}

const allowedRoles = new Set(["club_admin", "coach", "analyst", "viewer"]);

export default {
  fetch: withSupabase({ auth: "user" }, async (req, ctx) => {
    const origin = req.headers.get("Origin");
    if (origin && !allowedOrigins.has(origin)) return reply({ error: "Origin not allowed." }, 403, origin);
    if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders(origin) });
    if (req.method !== "POST") return reply({ error: "Method not allowed" }, 405, origin);

    try {
      const actorId = ctx.userClaims?.id;
      if (!actorId) return reply({ error: "Authentication required" }, 401, origin);

      const body = await req.json();
      const action = body?.action;
      const clubId = typeof body.club_id === "string" ? body.club_id : "";

      if (action === "provision_club") {
        const clubName = typeof body.club_name === "string" ? body.club_name.trim() : "";
        if (clubName.length < 2 || clubName.length > 160) {
          return reply({ error: "Club name must be between 2 and 160 characters." }, 400, origin);
        }

        const { data, error } = await ctx.supabaseAdmin
          .rpc("pitchpilot_provision_club", { p_owner_id: actorId, p_club_name: clubName })
          .single();

        if (error) {
          console.error("club provisioning failed", error.message);
          return reply({ error: "Club workspace could not be created." }, 500, origin);
        }

        return reply({ ok: true, club_id: data.club_id, membership_id: data.membership_id }, 200, origin);
      }

      if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(clubId)) {
        return reply({ error: "A valid club_id is required." }, 400, origin);
      }

      if (action === "accept_invitation") {
        const { data: pending, error: pendingError } = await ctx.supabaseAdmin
          .from("club_memberships")
          .select("id,role,membership_status")
          .eq("club_id", clubId)
          .eq("user_id", actorId)
          .maybeSingle();

        if (pendingError || !pending || pending.membership_status !== "invited") {
          return reply({ error: "No pending invitation was found for this account and club." }, 404, origin);
        }

        const { error: acceptError } = await ctx.supabaseAdmin
          .from("club_memberships")
          .update({ membership_status: "active" })
          .eq("id", pending.id)
          .eq("membership_status", "invited");

        if (acceptError) return reply({ error: "Invitation could not be accepted." }, 500, origin);

        await ctx.supabaseAdmin.from("club_admin_audit_log").insert({
          club_id: clubId,
          actor_user_id: actorId,
          subject_user_id: actorId,
          event_type: "member_activated",
          details: { role: pending.role },
        });

        return reply({ ok: true, club_id: clubId, role: pending.role }, 200, origin);
      }

      const { data: membership, error: membershipError } = await ctx.supabase
        .from("club_memberships")
        .select("role,membership_status")
        .eq("club_id", clubId)
        .eq("user_id", actorId)
        .maybeSingle();

      if (membershipError || !membership || membership.membership_status !== "active" ||
          !["club_owner", "club_admin"].includes(membership.role)) {
        return reply({ error: "You do not have permission to administer this club." }, 403, origin);
      }

      if (action === "invite_member") {
        const email = typeof body.email === "string" ? body.email.trim().toLowerCase() : "";
        const role = typeof body.role === "string" ? body.role : "";
        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
          return reply({ error: "A valid invitation email is required." }, 400, origin);
        }
        if (!allowedRoles.has(role)) return reply({ error: "This role cannot be assigned through invitations." }, 400, origin);
        if (membership.role !== "club_owner" && role === "club_admin") {
          return reply({ error: "Only the club owner can invite another administrator." }, 403, origin);
        }

        const { data: invitation, error: inviteError } =
          await ctx.supabaseAdmin.auth.admin.inviteUserByEmail(email);

        if (inviteError || !invitation.user) {
          console.error("member invitation failed", inviteError?.message);
          return reply({ error: "Invitation could not be sent. The address may already have an account or an invitation." }, 409, origin);
        }

        const { error: insertError } = await ctx.supabaseAdmin.from("club_memberships").insert({
          club_id: clubId,
          user_id: invitation.user.id,
          role,
          membership_status: "invited",
        });

        if (insertError) {
          console.error("membership insert failed", insertError.message);
          return reply({ error: "Invitation was sent, but membership registration failed. Contact platform support." }, 500, origin);
        }

        await ctx.supabaseAdmin.from("club_admin_audit_log").insert({
          club_id: clubId,
          actor_user_id: actorId,
          subject_user_id: invitation.user.id,
          event_type: "member_invited",
          details: { role },
        });

        return reply({ ok: true, invited_email: email, role }, 200, origin);
      }

      if (action === "revoke_member") {
        const memberUserId = typeof body.user_id === "string" ? body.user_id : "";
        if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i.test(memberUserId)) {
          return reply({ error: "A valid user_id is required." }, 400, origin);
        }

        const { data: target, error: targetError } = await ctx.supabaseAdmin
          .from("club_memberships")
          .select("role,membership_status")
          .eq("club_id", clubId)
          .eq("user_id", memberUserId)
          .maybeSingle();

        if (targetError || !target) return reply({ error: "Club membership not found." }, 404, origin);
        if (target.role === "club_owner") return reply({ error: "The club owner cannot be revoked through this endpoint." }, 403, origin);
        if (membership.role !== "club_owner" && target.role === "club_admin") {
          return reply({ error: "Only the club owner can revoke another administrator." }, 403, origin);
        }

        const { error: revokeError } = await ctx.supabaseAdmin
          .from("club_memberships")
          .update({ membership_status: "revoked" })
          .eq("club_id", clubId)
          .eq("user_id", memberUserId);

        if (revokeError) return reply({ error: "Membership could not be revoked." }, 500, origin);

        await ctx.supabaseAdmin.from("club_admin_audit_log").insert({
          club_id: clubId,
          actor_user_id: actorId,
          subject_user_id: memberUserId,
          event_type: "member_revoked",
          details: { previous_role: target.role },
        });

        return reply({ ok: true, revoked_user_id: memberUserId }, 200, origin);
      }

      return reply({ error: "Unsupported action." }, 400, origin);
    } catch (error) {
      console.error("club management request failed", error);
      return reply({ error: "Request could not be processed." }, 400, origin);
    }
  }),
};
