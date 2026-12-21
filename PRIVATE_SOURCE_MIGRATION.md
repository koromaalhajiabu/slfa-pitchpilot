# PitchPilot 5.1 — Private Canonical Source and Controlled Production Deployment

**Purpose:** move development history and release authority into a private repository while preserving the existing public Pages URL:
https://koromaalhajiabu.github.io/slfa-pitchpilot/

## Important distinction

This migration is staged but is **not yet activated**. The connected GitHub tools available in this session can read and write repository files and branches, but they do not expose repository creation, secret creation or Pages-setting changes. Those GitHub account operations must be completed by the repository owner.

A private repository protects the canonical working source, history, internal planning and release controls. It cannot make application logic secret when that logic must execute in a visitor's browser. The production build therefore compiles JSX and minifies the client bundle to reduce casual readability, but a capable user can still inspect or reconstruct client-side code. Do not put secrets, licence-signing keys or sensitive business rules in the browser.

## Target layout

- **Private canonical source:** `koromaalhajiabu/slfa-pitchpilot-source` (private)
- **Public production delivery:** `koromaalhajiabu/slfa-pitchpilot` (public, Pages target only after migration)
- **Production publishing branch:** `gh-pages` in the public repository
- **Public app address:** unchanged: `https://koromaalhajiabu.github.io/slfa-pitchpilot/`
- **Club information:** remains in the existing local IndexedDB/workspace storage. No Supabase, hosted club database or automatic cloud sync is introduced.

## Phase A — Create the private canonical repository

1. Sign in to GitHub as `koromaalhajiabu`.
2. Open [GitHub Import Repository](https://github.com/new/import).
3. Use this source URL: `https://github.com/koromaalhajiabu/slfa-pitchpilot`.
4. Set the destination owner to `koromaalhajiabu`.
5. Set the new repository name to `slfa-pitchpilot-source`.
6. Select **Private** visibility, then begin the import.
7. Wait for GitHub Importer to report that the import is complete. Confirm the new private repository contains the complete `main` branch and latest 5.0 commit before proceeding.

GitHub Importer copies Git source and commit history; it does not turn the original public repository private or erase its existing public history. The original repository remains the live Pages host during the migration. Keep the two repositories distinct.

## Phase B — Add the production deployment workflow to the private repository

1. In the new private repository, open `.github/workflows/`.
2. Open the imported file `.github/workflows/private-source-deploy.yml.template`.
3. Copy its complete contents into a new file named `.github/workflows/deploy-production.yml`.
4. Commit the new workflow on the private repository's `main` branch.

The template has a non-workflow file extension in the public repository, so it will not execute there. It becomes active only after it is copied into the private repository with the `.yml` extension.

The workflow:
- validates the inline JSX;
- scans the current source tree for common credential patterns;
- compiles JSX and minifies the application JavaScript;
- removes the Babel Standalone runtime dependency from the production page;
- publishes only `index.html`, `manifest.webmanifest`, `service-worker.js`, `icon-192.png`, `icon-512.png` and `.nojekyll` to the public `gh-pages` branch.

Documentation, source scripts, repository workflows and developer files are not copied to the Pages branch.

## Phase C — Create the least-privilege deployment credential

Create a **fine-grained personal access token** in GitHub. Do not paste the token into ChatGPT, source files, commit messages or logs.

Configure it as follows:
- Resource owner: `koromaalhajiabu`.
- Repository access: **Only select repositories** → `slfa-pitchpilot`.
- Repository permission: **Contents — Read and write**.
- No organisation-wide access and no additional permissions unless GitHub explicitly requires them.

In the **private** `slfa-pitchpilot-source` repository:
1. Open **Settings → Secrets and variables → Actions**.
2. Create a repository secret named exactly `PITCHPILOT_PAGES_DEPLOY_TOKEN`.
3. Paste the fine-grained token into GitHub's secret form and save it.

GitHub encrypts Actions secrets and makes them available only to workflows that explicitly reference them. Do not reveal or share the token. Set an expiry and calendar reminder to rotate it before expiry.

## Phase D — First production deployment

1. In the private repository, open **Actions**.
2. Run **Deploy PitchPilot private source to production Pages** using **Run workflow** on `main`.
3. Confirm every validation/build step succeeds.
4. Confirm that the public repository now has a `gh-pages` branch containing only the six production delivery files.
5. Do not change Pages settings until this branch exists and its contents have been checked.

If deployment fails, leave the existing Pages source unchanged. Review the private workflow logs and fix the missing secret/permission or build issue before attempting another run.

## Phase E — Switch GitHub Pages to the delivery branch

In the public `slfa-pitchpilot` repository:
1. Open **Settings → Pages**.
2. Under **Build and deployment → Source**, select **Deploy from a branch**.
3. Set the branch to `gh-pages` and the folder to `/(root)`.
4. Save.
5. Wait for the Pages build/deployment run to complete successfully.
6. Verify the existing live URL and test the installed PWA on an actual device.

This changes only the publishing source; it must not change the public repository name or Pages URL. Since browser storage is origin-scoped, keep the existing hostname and path unchanged to avoid unnecessary storage migration risk.

## Phase F — Protect the private source repository

After confirming the deployment works:
- enable two-factor authentication/passkey on the owner account;
- remove unnecessary collaborators and connected apps;
- add the existing `.github/CODEOWNERS` file;
- configure a branch ruleset for `main` to block force-pushes/deletion and require the production build, source validation and security scan checks;
- require a pull request before merging. For a single-owner workflow, avoid a required approval count that prevents the owner from merging their own changes;
- retain an encrypted backup of the private source and record known-good release commits.

## Phase G — Reduce exposure from the old public source history

The original public repository currently contains readable application source and its public commit history. Importing it privately does **not** remove that copy.

Only after Phases A–E are complete and the live app is verified:
- replace the public repository's default `main` branch content with a clean distribution-only README (or another non-source landing file) using a carefully reviewed orphan-branch migration;
- remove obsolete public branches and tags that expose the old source history;
- retain the production `gh-pages` branch as the published bundle.

Do not perform this history rewrite until the private import is independently verified and the `gh-pages` deployment is working. A history rewrite can disrupt clones and is not a guaranteed erasure of cached Git objects or copies already made by others. A determined person may also inspect the minified browser bundle. Moving genuinely sensitive logic out of the browser is the only robust way to keep that logic server-side.

## Rollback

If a new private-source release fails, redeploy the previous successful production commit from the private repository or restore the previous known-good `gh-pages` deployment. Do not delete local club records or change the app's storage keys to roll back a frontend release.
