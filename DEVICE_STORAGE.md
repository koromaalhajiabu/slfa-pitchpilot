# PitchPilot Club Edition 4.0 — device-first storage

PitchPilot is designed for each football club to keep its own club records on its own device.

## Storage model

- No Supabase or other hosted application database is used.
- No cloud account is required to use the local club workspace.
- Each club/team workspace on a device has a separate local storage namespace in that browser.
- Squad, player profiles, tactics, training drills, match information, match events, scouting notes and reports remain in that browser's device storage.
- Different clubs using different devices have separate, independent data.
- There is no automatic sync or shared real-time access between devices.

## Multiple workspaces on one device

Use **Club & Device** to create and switch between local club/team workspaces on the same browser. Each workspace has its own data namespace. For maximum privacy, each club should use its own dedicated device or browser profile and keep the device locked.

## Backup and transfer

Use **Export all club data from this device** to create a JSON backup. Keep the file in a secure location. On another device, install/open PitchPilot and use **Restore PitchPilot device backup**.

Restoring a backup replaces existing PitchPilot workspaces on that browser. Export a backup of the destination device first if it contains records that must be retained.

## Important limitations

- Browser storage is not encrypted by PitchPilot. Protect the device with a screen lock and restrict access to its browser profile.
- Clearing site data, uninstalling/resetting the browser or losing the device may delete local records.
- Keep regular backups on encrypted or otherwise secure storage.
- Data does not automatically move between a coach's phone, a club office computer or a player's phone. A manual backup/restore is required.
- Very large photos and media may exceed browser local-storage limits; bulk media storage needs a separate device-local IndexedDB implementation.

## Existing PitchPilot data

On first load after this upgrade, existing PitchPilot records in the current browser are moved into a default local workspace called **My Club**. Update its club and team details in the **Club & Device** section. No external database migration is performed.
