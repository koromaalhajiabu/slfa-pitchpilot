# PitchPilot Club Edition 4.0

PitchPilot is a **device-first football club management workspace**. Each club keeps its club and team records in the local browser storage of its own device.

## No cloud database

PitchPilot does not use Supabase, another hosted database, or a cloud account for club records. It does not automatically synchronise data between a coach's phone, a club office computer or another team device.

## Club workspaces on a device

Open **Club & Device** to set the club name, team name, category, season and location. You can create more than one separate team workspace in the same browser. Each workspace has its own local data namespace for its squad, players, tactics, match analysis, events, scouting and drills.

For the clearest separation, each club should use its own dedicated device or browser profile.

## Backup and restore

Use **Export all club data from this device** to save the device's PitchPilot workspaces and records in a JSON file. To transfer records to another device, restore that backup on the other device.

Restoring replaces the PitchPilot data currently stored in that browser. Export the destination's current data first if it must be retained.

## Important limitations

- Browser storage is not encrypted by PitchPilot. Use a device screen lock and restrict access to the browser profile.
- Clearing site data, resetting/uninstalling the browser or losing the device can remove local records.
- Keep regular backups in a secure location. Backup files also contain club data and should be protected.
- There is no central club administrator, online account login, multi-device synchronisation or cloud recovery.
- Large photos and media may exceed browser local-storage limits and require a separate device-local media storage implementation.

## Existing device data

On the first load after Club Edition 4.0, existing PitchPilot records in that browser are moved into a default workspace named **My Club**. Update the club details in **Club & Device**. No external database migration takes place.
