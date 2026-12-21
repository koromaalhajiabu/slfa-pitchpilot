# Security Policy

## Supported release

Security fixes are intended for the latest deployed PitchPilot Club Edition release on the `main` branch.

## Reporting a vulnerability

Please do not publish exploitable vulnerability details, access tokens, private keys, club records, player photographs or personal information in a public issue.

Where GitHub private vulnerability reporting is available for this repository, use the repository's **Security** tab and **Report a vulnerability** option. If private reporting is not available, contact the maintainer through the verified GitHub profile and provide only the minimum technical detail needed to reproduce the issue.

Please include the affected release, browser/device context, a concise description, reproducible steps using fictional data, and the potential impact. Do not attach real club or player records.

## Data and privacy boundaries

PitchPilot is designed to keep club records on the club's device. Do not send club backups, encryption passwords, player photographs, match footage or personal data when reporting a security issue. The application does not require a user to disclose those records to the maintainer for a vulnerability report.

## Current automated check

The repository includes a GitHub Actions working-tree scan for several common private-key and credential formats. It is a baseline safeguard, not a complete security audit. It does not prove that the full Git history is clean, detect every secret format, test browser dependencies for supply-chain compromise, or replace code review and credential rotation.

If a credential is ever committed, treat it as exposed: revoke or rotate it at the issuing provider first, then remove it from active code and arrange a separate history-cleanup review. Deleting a visible string from the latest commit does not invalidate an exposed credential.
