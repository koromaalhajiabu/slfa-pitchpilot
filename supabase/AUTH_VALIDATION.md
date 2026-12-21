# PitchPilot 6.0.2 — live authentication validation

This checklist must be completed with real, controlled test accounts before the PitchPilot browser UI is connected to the cloud backend.

## Supabase Auth dashboard settings

In the PitchPilot Supabase project, inspect Authentication > URL Configuration.

Recommended initial values:
- Site URL: `https://koromaalhajiabu.github.io/slfa-pitchpilot/`
- Allowed redirect URLs: the exact PitchPilot Pages URL and any exact callback paths used by the app.
- Add localhost callback URLs only for active local development.
- Do not add broad wildcard redirect patterns unless there is a documented need.

Inspect Authentication > SMTP settings. Confirm the sender domain, sender name, SMTP credentials, rate limits and delivery status. Do not place SMTP credentials in this repository or in browser code.

The current project settings could not be read through the available project-management interface, so these values are recommendations to verify—not claims about the live settings.

## Real-account test sequence

Use two controlled email addresses: one club-owner account and one invited staff account. Do not use real player data.

1. Register the owner through the eventual PitchPilot registration screen.
2. Confirm the email arrives and the confirmation link returns to the PitchPilot site.
3. Sign in and invoke the Edge Function action `provision_club` with a test club name.
4. Confirm exactly one workspace and one active `club_owner` membership are created.
5. From the owner account, invite the second address with the `coach` role.
6. Confirm the invitation email arrives and its link returns to PitchPilot.
7. Sign in as the invited user and invoke `accept_invitation` for the club ID from the invitation.
8. Confirm the user can access only that club and can perform coach-authorised football operations.
9. Test password reset; confirm the email link returns to the correct site and a new password permits sign-in.
10. Revoke the coach membership from the owner account and confirm the coach's next protected request is denied.
11. Sign out, sign back in and repeat the denial check to confirm membership status is checked server-side rather than trusted from stale UI state.

## Edge Function request examples

Endpoint:
`https://bqgpdtxtgfvovsaizblp.supabase.co/functions/v1/pitchpilot-club-management`

Every request requires a valid Supabase user access token in the Authorization header and the project publishable key in the apikey header. The publishable key is public application configuration; never substitute a secret/service-role key in the browser.

Provision:
```http
POST /functions/v1/pitchpilot-club-management
Authorization: Bearer <user_access_token>
apikey: <publishable_key>
Content-Type: application/json

{"action":"provision_club","club_name":"PitchPilot QA Club"}
```

Invite:
```json
{"action":"invite_member","club_id":"<club_id>","email":"<controlled_test_email>","role":"coach"}
```

Accept:
```json
{"action":"accept_invitation","club_id":"<club_id>"}
```

Revoke:
```json
{"action":"revoke_member","club_id":"<club_id>","user_id":"<invited_user_id>"}
```

## Pass criteria

- Email confirmation and password reset messages arrive and their links resolve to the correct site.
- A user cannot provision a club for a different user or assign themselves a privileged role through client input.
- The owner can invite only permitted roles; only the owner can invite/revoke another administrator.
- The invited user cannot access club data until invitation acceptance.
- Revoked users lose access on their next authenticated database/function request.
- An unauthenticated request is rejected; a signed-in non-manager cannot administer a club.
- The app never exposes a service-role/secret key.

## Current status

This document is a test plan. No real-account emails were sent and no real account was created as part of the 6.0.2 preparation. The Edge Function is deployed with JWT verification enabled, but the authenticated browser workflow has not yet been exercised end-to-end.
