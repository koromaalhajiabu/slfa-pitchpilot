# PitchPilot 6.0.1 security test record

Date: 2026-12-21  
Supabase project: `pitchpilot-club-platform` (`bqgpdtxtgfvovsaizblp`)

## Automated database checks

| Test | Expected | Observed |
|---|---|---|
| Club A reads its own player row | 1 row | 1 row |
| Club A reads Club B's player row | 0 rows | 0 rows |
| Club A updates Club B's player row | 0 rows changed | 0 rows changed |
| Club A deletes Club B's player row | 0 rows deleted | 0 rows deleted |
| Viewer reads an authorised player row | 1 row | 1 row |
| Viewer updates an authorised player row | 0 rows changed | 0 rows changed |
| Coach updates an authorised player row | 1 row changed | 1 row changed |

Test fixtures were inserted only for the test and removed afterward. The final cleanup query confirmed zero remaining test clubs.

## Platform checks

- All 14 application tables have RLS enabled.
- Anonymous table-level SELECT access is revoked.
- Supabase security issue scan: no reported issues.
- Supabase performance issue scan: no reported issues.
- Edge Function `pitchpilot-club-management`: ACTIVE, version 2, JWT verification enabled.
- Database migration history contains seven named migrations for the 6.0.1 changes.

## Not yet verified end-to-end

- Actual Auth invitation email delivery and redirect URL configuration.
- Acceptance of an invitation by a real second user account.
- Live invocation of the Edge Function from the browser.
- Account recovery and session revocation behavior.
- Physical-device testing.

Do not treat these unverified items as passed. Do not connect or migrate existing local player data until they are tested. The full SQL migration source still needs to be captured and committed as a reproducible migration set before production release.

## 2026-12-23 update: frontend wired up (app Phases 1–4)

The app (`index.html`) now actually uses this backend: Supabase Auth sign-up/sign-in, club
provisioning, staff invites/accept/revoke, a hybrid local↔cloud sync layer over
`club_sync_events`/`club_sync_devices`, a staff/role-management screen, and role-gated editing
(viewer/analyst/coach/admin/owner). The edge function was redeployed as version 3, adding
`list_members` and `update_role` (same owner-only-touches-admins rule as the existing
invite/revoke actions). A migration (`pitchpilot_fk_index_hardening`) added 15 missing
covering indexes the performance advisor flagged; the migration history now has 8 recorded
migrations (see `supabase/README.md`).

**Verified this round (static/automated, no live auth required):**
- `get_advisors` (security): clean except the expected `klt_control.club_licences` info-level
  note (that table is intentionally never exposed to the browser Data API).
- `get_advisors` (performance): clean after the index migration; the only remaining notes are
  "unused index" infos, expected because every application table has 0 rows in production.
- RLS policy text reviewed directly against `pg_policies` for `club_sync_devices` and
  `club_sync_events` (not just assumed from the schema): both correctly scope insert/select to
  the acting user plus active club membership, with no update/delete path on
  `club_sync_events` (it's meant to be an append-only log).
- The frontend was exercised end-to-end against a local static build (no live network) with a
  headless browser across all 18 workspace tabs plus the new Cloud Account / Staff & Access /
  Sync panels: zero console or runtime errors, including with the read-only role lock forced on.
- Deterministic per-collection sync IDs (used so every device computes the same row identity for
  "this club's squad data" etc. without a server round-trip) were unit-tested for stability and
  valid UUID formatting.

**Still not verified (needs a human with two real accounts/devices — this cannot be done from
an automated sandbox, which has no network path to this project's own API host):**
- Real sign-up, a real invitation email actually arriving, and a second real person accepting it.
- Two real devices syncing the same cloud club and seeing each other's changes.
- The conflict-resolution path (editing the same collection on two devices before syncing) with
  real wall-clock timestamps and real network latency between them.
- Role gating experienced by an actual second account logged in as `viewer` or `analyst`.
- The one-time "turn on cloud sync" confirmation dialog, as seen by a real person.

See `supabase/MANUAL_TEST_CHECKLIST.md` for the exact steps to run these.
