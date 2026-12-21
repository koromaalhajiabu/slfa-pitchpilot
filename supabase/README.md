# PitchPilot Supabase backend

Project: `pitchpilot-club-platform`  
Region: `eu-west-1`  
Project ref: `bqgpdtxtgfvovsaizblp`

This directory contains the deployed club-management Edge Function source. The function requires a valid Supabase Auth user JWT and uses the server-provided privileged client only inside the Edge Function.

## Club management actions

- `provision_club`: creates a club workspace and its first owner membership in one database transaction.
- `invite_member`: sends an Auth invitation and creates a pending club membership. Supported invite roles: `club_admin`, `coach`, `analyst`, `viewer`. Only the club owner can invite another administrator.
- `accept_invitation`: activates the authenticated invitee's pending membership.
- `revoke_member`: revokes a non-owner membership. Only the owner can revoke another administrator.

## Security

- Never place Supabase secret/service-role keys in browser code.
- Public tables use RLS; club membership checks are performed through narrow private-schema helper functions.
- Club records are isolated by `club_id` and composite foreign keys.
- Licence records live in the separate `klt_control` schema.
- The function's allowed browser origins currently include the PitchPilot GitHub Pages origin and localhost development origins.

## Database migrations applied to the hosted project

- `pitchpilot_auth_provisioning_and_access_hardening`
- `pitchpilot_club_admin_audit_log`
- `pitchpilot_secure_club_provisioning_rpc`
- `pitchpilot_rls_membership_helper_hardening`
- `pitchpilot_invitation_acceptance_audit_event`
- `pitchpilot_sync_event_workspace_guard`
- `pitchpilot_rls_policy_performance_cleanup`

The hosted database currently has 14 application tables across `public` and `klt_control`. Keep the migration SQL in version control before promoting this backend to a production integration. Do not connect the PitchPilot UI or upload local club/player data until the integration and migration review is complete.
