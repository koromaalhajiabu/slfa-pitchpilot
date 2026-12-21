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
