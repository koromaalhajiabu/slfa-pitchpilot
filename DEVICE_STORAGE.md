# PitchPilot Club Edition 4.1 — secure device-first storage

PitchPilot is a device-first football club management workspace. Club records are stored in the browser's local IndexedDB database on the club's device. It does not use Supabase, a hosted application database, or automatic cloud synchronisation.

## Storage engine and migration

- IndexedDB is the primary store for club and team records.
- The small active-workspace selector and workspace directory remain in browser local storage.
- On first launch of 4.1, existing PitchPilot local records are migrated into IndexedDB. The old copies are removed only after the IndexedDB migration transaction succeeds.
- If IndexedDB is unavailable, PitchPilot attempts to use the older local browser store. Encryption and encrypted backup export require IndexedDB.
- Browser storage is still subject to browser/device policies. PitchPilot cannot guarantee that a browser will retain data indefinitely.

## Workspace encryption

- Each workspace can be protected independently with a club-managed passphrase.
- Records are encrypted in IndexedDB using AES-GCM-256. The encryption key is derived from the passphrase with PBKDF2-HMAC-SHA-256 and a random salt.
- The passphrase is not stored by PitchPilot. The app asks for it when an encrypted workspace is opened after a reload or lock.
- Workspace labels and basic selectors remain visible in the local workspace directory.
- A forgotten passphrase cannot be reset by PitchPilot. Keep the passphrase in a secure password manager and retain an encrypted backup.
- Turning encryption on removes pre-encryption automatic snapshots for that workspace so older plaintext recovery copies are not left behind.

## Automatic recovery points

PitchPilot creates a local recovery snapshot after saved changes, with up to five recent snapshots per workspace. Snapshots are stored in the local IndexedDB database. They are not cloud backups and do not protect against loss of the device, browser profile or all local site data.

Encrypted workspaces have encrypted record data in their snapshots. Snapshots created before workspace encryption are deleted when encryption is enabled.

## Encrypted backup and transfer

- Export creates an encrypted device backup file. A separate backup passphrase of at least 12 characters is required.
- The backup file uses AES-GCM-256 with a PBKDF2-HMAC-SHA-256 derived key and a random salt/nonce.
- Use the backup passphrase when restoring on another device. Store the backup file and passphrase separately.
- Workspace passphrases and backup passphrases are separate.
- Legacy unencrypted version-1 backups remain importable.
- Restoring replaces all existing PitchPilot records and local recovery snapshots on the destination browser. Export the destination's existing data first when it must be retained.

## Storage health and limits

The Club & Device area reports browser-reported storage usage/quota and persistent-storage status when those APIs are available. The user can request persistent storage, but the browser decides whether to grant it; this is not a guarantee against device loss or deliberate clearing.

## Device separation and privacy

Each club workspace is local to its browser profile. There is no cloud account, online club administrator, multi-device sync, or central recovery service. Multiple workspaces in one browser profile are not access-isolated from a person who can use that profile. For practical separation, use a dedicated device or browser profile for each club and lock the device.

## Recovery checklist

1. Create an encrypted backup after important squad, match or scouting updates.
2. Store the backup file and its passphrase separately.
3. Keep the device OS/browser updated and protect the device with a screen lock.
4. Do not clear PitchPilot site data unless a current backup is available.
5. Test restoring a backup on a separate device before relying on it as the only recovery copy.
