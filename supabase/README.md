# PitchPilot Supabase backend

Production project: `pitchpilot-club-platform`  
Project ref: `bqgpdtxtgfvovsaizblp`  
Region: `eu-west-1`  
API URL: `https://bqgpdtxtgfvovsaizblp.supabase.co`

## Source layout

- `functions/pitchpilot-club-management/index.ts`: deployed club provisioning and membership-management function.
- `snapshots/20261221_pitchpilot_full_schema_baseline.sql`: point-in-time schema reconstruction captured from the hosted project on 2026-12-21.
- `AUTH_VALIDATION.md`: steps for live registration, email, invitation, recovery and browser-function validation.
- `SECURITY_TESTS.md`: recorded simulated RLS test outcomes and limitations.
- `MANUAL_TEST_CHECKLIST.md`: the human-required end-to-end checks (real emails, two real
  devices) for the cloud account, sync and role features now wired into `index.html`.

## Baseline snapshot warning

The original 13-table foundation was provisioned before its initial SQL migration was recorded in Supabase migration history. The hosted project currently records seven subsequent migrations. The SQL snapshot reconstructs the current table, constraint, index, trigger, helper-function, grant and RLS-policy structure. It is intended for a new/empty Supabase project and must NOT be run against the existing production database.

The snapshot is a recovery artifact, not proof that a clean second Supabase project has been rebuilt and tested. The repository does not yet contain the original CLI-generated migration chain. Use Supabase CLI in a controlled local environment to validate the snapshot against a disposable project before production use.

## Migration-history reconciliation

After checking out this repository and linking the intended project, use the Supabase CLI migration commands to reconcile the baseline snapshot with the hosted project's already-existing migration history. Do not run the baseline SQL against production. First inspect `supabase migration list`; then, only after reviewing the snapshot and migration versions, use `supabase migration repair` to mark the snapshot version as already applied where appropriate. The seven later migration versions are already recorded by the hosted project and must not be re-applied blindly.

## Security rules

- Never put a Supabase secret/service-role key in browser code, GitHub Pages, or client-side environment variables.
- Browser clients may use only the publishable/anon key with RLS enabled.
- Keep KLT licence data in `klt_control`; do not expose it through the browser Data API.
- Do not upload local club/player records or media until the owner explicitly approves the cloud transfer.
- Club data remains club-owned; Koroma Leone Tech owns the PitchPilot software and controls licensing/infrastructure.

## Current validation status

The hosted database was structurally inspected and the simulated two-club RLS tests are recorded in `SECURITY_TESTS.md`. Live email delivery, real-account invitation acceptance, password recovery and an authenticated browser invocation remain unverified. Do not describe these as passed.

As of 2026-12-23, `index.html` actually calls this backend (Supabase Auth, `pitchpilot-club-management` v3, direct RLS-protected table access for sync and staff data). See the "2026-12-23 update" section at the bottom of `SECURITY_TESTS.md` for what that unlocked us to re-verify automatically, and `MANUAL_TEST_CHECKLIST.md` for what still needs a human with two real accounts.
