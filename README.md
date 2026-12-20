# PitchPilot Club Edition 4.1

PitchPilot is a **device-first football club management workspace**. Each club keeps its records on its own device. It does not use Supabase, a hosted club database or automatic cloud synchronisation.

## 4.1 data protection milestone

- IndexedDB is the primary store for club/team records, with automatic migration from the 4.0 local browser store.
- Each club workspace can be encrypted at rest using a club-managed passphrase (AES-GCM-256; PBKDF2-SHA-256 key derivation).
- Up to five automatic local recovery snapshots are retained per workspace.
- Device exports are encrypted before download and require a separate backup passphrase.
- Storage health reports browser usage/quota and persistent-storage status where supported.
- Existing workspace IDs and local records are preserved through the migration.

## How clubs should use it

Open **Club & Device** to manage club identity, teams, season and device storage. Enable workspace encryption for each club and keep the passphrase safe. Create an encrypted backup regularly, storing the backup file and passphrase separately. To move records to another phone or computer, restore the encrypted backup on that device.

## Important limitations

- There is no automatic synchronisation between different phones/computers.
- A forgotten workspace or backup passphrase cannot be recovered by PitchPilot.
- Workspace names and basic selectors are not encrypted.
- Local snapshots remain on the same device and cannot replace off-device backups.
- Browser storage can still be cleared or lost. Requesting persistent storage is subject to browser approval and is not a guarantee.
- Multiple workspaces in one browser profile do not provide separate login permissions. Use a dedicated device or browser profile for each club.
- Legacy version-1 JSON backups can still be imported, but new exports are encrypted.
- Large-scale photo/video media storage has not been implemented as a separate IndexedDB media library.

See [DEVICE_STORAGE.md](./DEVICE_STORAGE.md) for the storage and recovery guide.
