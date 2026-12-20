# PitchPilot Club Edition 4.7 — device storage and club operations

PitchPilot is a device-first football club management workspace. It does not use Supabase, another hosted application database, or automatic cloud synchronisation.

## Storage model

Club records are stored in the local IndexedDB database for the club's browser profile. Workspace metadata and the active-workspace selector remain in browser local storage. The local migration from earlier builds preserves existing records before old copies are removed.

Club data includes squads, player profiles and photographs, tactics, training sessions, fixture calendars, availability, attendance, matchday settings, match events, scouting, analysis and reports.

## Original player photos

- The player profile uploader accepts JPG, PNG and WebP images up to 4 MB.
- The selected original image is stored without cropping, resizing or recompression.
- A photo remains part of the player record when other profile fields change.
- Formation changes and tactical drill playback preserve existing player profile data.
- Photos are shown in the squad list, on the pitch and in printable matchday sheets.
- Photos are part of the IndexedDB record and therefore included in encrypted device backups. When workspace encryption is enabled, photo data is encrypted together with the player record.
- Images increase local database and encrypted backup size. Use only images the club has permission to store.

## Club operations

- Fixtures are entered and maintained manually. Results are recorded from the club's perspective.
- Training sessions record date, time, theme, duration, venue, coach and objectives.
- Attendance is linked to a training session and player, with Present, Late, Absent, Excused or Unmarked states.
- Availability is a club-recorded selection status, not a medical diagnosis.
- Matchday team sheets are generated from the players selected on the pitch. They include player photographs, squad numbers, roles, captain and entered match staff.
- The season dashboard calculates summaries from club-entered fixtures and events. It is not an official league table or live competition feed.


## Matchday Command Centre

Matchday official appointments, team staff assignments and the ten-point operational readiness checklist are saved in the active device workspace. The existing matchday team selection and player availability records remain the source for the selection validation indicators. New matchday data is stored through the same device-scoped persistence and encrypted workspace/backup process. No hosted database or cloud sync is used.

Official names and appointments are entered by club staff and are not checked against an association or competition appointment system. Checklist completion is an operational aid, not a certification that a fixture is compliant with competition rules.

## Match preparation and opposition analysis

Opposition profiles, pre-match objectives and tactical instructions, player-specific assignments, set-piece plans and printable match dossiers are stored through the active workspace's device-scoped storage layer. They are included in the same IndexedDB persistence, workspace encryption and encrypted backup process as the other club records. They are not uploaded or synchronised.

Scouting information is entered by club staff and should be checked against recent footage and reliable match observations. The app does not provide automated video analysis, opponent-data feeds or verified player intelligence. The print dossier is generated locally by the browser's print function.

## Advanced tactical intelligence

The Tactical Studio adds visual positional adjustments for attacking phases, defensive blocks, high pressing, compactness, counter-attacks and wide transitions. It includes high-press, mid-block and low-block selections; quick-counter, possession and direct transition strategies; and full-back overlap, inside-forward and midfield-overload movement patterns. Coaches can compare the active XI's line counts with another standard formation and store a tactical brief locally. These are coaching templates, not automated performance analysis or a guarantee of tactical effectiveness. Coaches must review and adjust the board for their players and match context. All settings remain in the encrypted device workspace; no cloud sync is used.

## Tactical formation library

The tactical board provides 17 official preset shapes and a local custom-formation library. Selecting a preset arranges the starting goalkeeper and ten outfield positions while retaining matching player profile details and original photographs. Coaches can then reposition players manually. Custom formations are stored within the active device workspace and are included in workspace data backups. No network service is used for formation storage.

## Club identity and player intelligence

Club workspace identity fields include the crest image, short name, founding year, registration/affiliation reference, brand colours, motto and official contact details. The crest is kept with the workspace metadata and included in the full device backup.

Player profiles support registration references and status, contract category and dates, club eligibility/clearance administration, development focus, coach assessment and dated development-history entries. The player's original photograph remains in the same player record when these fields are updated. Player photographs and player record fields are included in encrypted workspace/device backups.

The registration, contract and clearance fields are internal club administration only. PitchPilot does not establish legal validity, verify federation registration, issue contracts or make medical decisions. Do not store passport scans, identity numbers, medical diagnoses or other sensitive documents in free-text notes.

## Workspace encryption and recovery

Each workspace can be protected with a club-managed passphrase. Records are encrypted in IndexedDB using AES-GCM-256 with PBKDF2-HMAC-SHA-256 key derivation. A forgotten passphrase cannot be reset by PitchPilot.

PitchPilot creates up to five recent local recovery snapshots per workspace. They remain on the same device and do not replace encrypted off-device backups. Device exports are encrypted with a separate backup passphrase. Store backup files and passphrases separately.

## Limitations

- There is no automatic sync between devices, central club administrator, hosted account or cloud recovery.
- Multiple workspaces in one browser profile are not access-isolated from a person who can use that profile.
- Workspace names and basic selectors remain visible in browser local storage.
- Browser storage can be cleared or lost. Persistent-storage permission is decided by the browser, not guaranteed by PitchPilot.
- The current player photo uploader limits each photo to 4 MB.
- Official competition fixtures, standings and referee assignments are not fetched or verified by PitchPilot.

For club privacy, use a dedicated locked device or browser profile per club and create encrypted backups regularly.
