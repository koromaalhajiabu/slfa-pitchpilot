# PitchPilot 5.0 — Developer Ownership and Control Framework

**Platform owner:** Koroma Leone Tech  
**Product developer:** Alhaji Abu Koroma  
**Effective date:** 21 December 2026

## 1. Governance model

- **Koroma Leone Tech — Platform Owner:** owns and controls the PitchPilot product, intellectual property, canonical development source, commercial licensing, release decisions and developer administration.
- **SLFA — Potential Institutional Partner:** may receive explicitly delegated institutional permissions under a signed agreement. Partnership does not transfer ownership of the source code or product.
- **Participating Clubs:** each club receives a separately authorised workspace and controls its own football records.
- **Coaches and club staff:** receive permissions from their club and operate the football tools within that club's workspace.
- **Club information:** remains under the respective club's control and is stored locally on the club's devices. No central player database or automatic cloud synchronisation is introduced by this milestone.

## 2. Current technical position — read before making promises

The live application uses browser-local storage (including IndexedDB) and the existing device-workspace encryption/backup flow. The active club workspace is isolated on the device. The app does not currently provide a central account service, an online licence authority, an SLFA administrator portal, remote device revocation or centralised club monitoring.

The GitHub repository used to publish the application is currently **public** and GitHub reports that forking is enabled. This is deliberate for the existing GitHub Pages hosting arrangement; do not change its visibility without first arranging and testing an alternative deployment route. The live frontend must send executable code to browsers, so that delivered code can be inspected even after a separate private source repository is introduced.

This 5.0 milestone adds repository governance files, ownership notices and a basic credential-pattern scan. It does not claim that the repository is private, that branch protection is active, or that a commercial licence system is already operational.

## 3. Permission boundaries

| Authority | Intended responsibility |
|---|---|
| KLT Developer Owner | Source ownership, developer settings, release approval, licence policy and platform security |
| SLFA Institutional Administrator | Only the institution-wide administration expressly delegated in a signed agreement |
| Club Administrator | Club workspace, staff roles, squad records, club exports and local backups |
| Coach | Assigned coaching, tactics, attendance, match and player-development functions |

Institutional access must not provide access to the private development repository. Club-level access must not allow one club to view another club's local records. No administrator role should imply ownership of club data.

## 4. Source-code protection and repository administration

### Immediate account controls

1. Enable two-factor authentication or a passkey on the GitHub account that owns the repository. Store recovery codes offline in a secure location.
2. Review repository collaborators and organisation/app grants. Remove people and integrations that no longer need access.
3. Use fine-grained, least-privilege access tokens. Do not place personal access tokens, signing keys, licence secrets or database credentials in HTML, JavaScript, documentation or the public repository.
4. Keep an encrypted offline mirror/backup of the canonical source and important release tags.
5. Review GitHub Actions permissions and keep workflow permissions to the minimum required.

### Public delivery repository versus private source

Do not switch this Pages repository to private as a shortcut. First create a separate private canonical source repository on a plan that supports the required private-repository workflow. Keep the existing repository as the public delivery target if needed. Build and validation must run from the private source; only the browser-ready deployment output should be published to the public Pages target. Use a narrowly scoped deployment credential stored as a GitHub Actions secret, never in source code.

Even this arrangement protects the canonical source history and development process, not the JavaScript required by the browser. Client-side code remains inspectable. Keep genuinely sensitive logic and signing secrets out of the browser.

### Main-branch protections to configure in GitHub

In repository **Settings → Branches** (or **Rules → Rulesets**), create a rule targeting `main`:

- Require pull requests before merging.
- Require the successful status checks for the application JSX validation and release security scan.
- Block force pushes and branch deletion.
- Require conversation resolution.
- Include administrators in the rule where available.
- Require code-owner review only when a second trusted reviewer is available. A GitHub user cannot approve their own pull request, so a single-owner project should not enable a rule that makes the owner's changes impossible to merge.

The `.github/CODEOWNERS` file routes review requests to the repository owner, but it does not enforce branch protection by itself. Select the exact status-check names from GitHub's check picker after the workflows have run at least once.

## 5. Future licence and device-control design

A reliable commercial licence system must not rely only on hidden JavaScript switches. Any critical entitlement decision must be verified by a trusted server-side authority.

Recommended design:

- KLT issues a separate licence to each participating club.
- A club licence specifies the club identity, permitted modules, device allowance, start date, renewal date and status.
- A server signs short-lived licence assertions using a private signing key that never enters the browser or public repository.
- The app verifies signed assertions using a public verification key. Offline operation uses a defined, limited grace period; expiry or revocation must be communicated honestly.
- Licence suspension blocks future authorised use after the agreed validation/grace period. It must never silently erase, encrypt-lock or remotely wipe club records.
- Clubs can export their own records and backups. Licence status and data retention are separate concerns.
- SLFA institutional permissions are delegated and auditable; they do not expose source-code administration.

The licence server, signed-token verification, device activation, module entitlements, audit events and SLFA portal are future implementation work. Do not advertise these as available until they are built and tested.

## 6. Release controls

Before a production release:

1. Make changes in a reviewable commit or pull request.
2. Confirm the JSX validation and security scan pass.
3. Review the changed files and ensure no credentials, personal data or club backup files are included.
4. Update the service-worker cache version whenever the app shell changes.
5. Publish one release commit and verify its GitHub Actions deployment.
6. Keep the previous known-good commit available for rollback.
7. Test the deployed application on a real supported device before describing the release as device-tested.

## 7. Non-negotiable safeguards

- Never introduce Supabase or another hosted club database into PitchPilot without a separately approved architecture change.
- Never merge club records or player photographs into a central SLFA/KLT database by default.
- Never place private licence-signing keys or administrative credentials in client-side JavaScript.
- Never use a software suspension to delete or hold a club's locally stored records hostage.
- Never claim SLFA approval, endorsement or official status without written authorisation.
- Never describe the public Pages source as confidential or inaccessible.


## 8. Private canonical source and production deployment — staged 21 December 2026

The private-source deployment package is prepared in [PRIVATE_SOURCE_MIGRATION.md](PRIVATE_SOURCE_MIGRATION.md). The production compiler is `.github/scripts/build-production.mjs`, the active public-source build check is `.github/workflows/production-build-check.yml`, and the private-repository workflow template is `.github/workflows/private-source-deploy.yml.template`.

The migration is not active until the owner imports `slfa-pitchpilot-source` as a private repository, creates the least-privilege deployment token, stores it as `PITCHPILOT_PAGES_DEPLOY_TOKEN` in the private repository, runs the deployment, and changes the public Pages source to the verified `gh-pages` branch. Do not switch Pages to the new branch before the first successful deployment.

A private source mirror does not make client-side logic secret. The production build compiles/minifies the browser app for reduced casual readability. The public distribution branch necessarily contains code required by browsers. The existing public repository's historical source remains accessible until a separately reviewed history cleanup is completed.
