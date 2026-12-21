# PitchPilot Club Edition 5.0 — Ownership, Security & Release Governance


## 5.0 — Ownership, security & release governance

PitchPilot is proprietary software owned and controlled by **Koroma Leone Tech**. The SLFA may be authorised as an institutional partner under a separate written agreement; that relationship does not transfer source-code ownership. Participating clubs operate their own workspaces, coaches receive club-assigned access, and each club retains control of its locally stored records.

This milestone adds ownership notices, a proprietary-use statement, a security reporting policy, repository owner-review routing and an automated scan for common exposed-secret patterns. It does **not** add a remote licence server, central SLFA portal, remote device suspension, private source mirror or cloud storage for club records.

**Repository and hosting disclosure:** the GitHub repository that currently publishes the live GitHub Pages application remains public so the hosted application is not disrupted. Its source can be viewed and forked. The public repository is not an open-source licence, but the code delivered to browsers remains inspectable. A separate private canonical development repository and a controlled public deployment pipeline are still required for stronger source-history protection.

See [COPYRIGHT.md](COPYRIGHT.md), [SECURITY.md](SECURITY.md) and [DEVELOPER_CONTROL.md](DEVELOPER_CONTROL.md) for the ownership notice, reporting process, current limitations and required administrative setup.


PitchPilot is a **device-first football club management workspace**. Each club keeps its records on its own device. It does not use Supabase, a hosted club database or automatic cloud synchronisation.

## 4.14 — Elite Player Performance & Development Intelligence Studio

- Record coach assessments for each squad player across technical execution, tactical understanding, physical contribution, focus/decision-making, and teamwork/communication. The overall score is the average of these five coach-entered dimensions.
- Link assessments to existing player-specific match footage evidence. Footage Review can assign a player to a tagged event, tactical annotation or written observation; the development studio shows those timestamp references.
- Build an individual development plan with an objective, focus area, practical exercise, priority, responsible coach and target review date.
- Send a development objective to the existing Training Planner as an individual session. The attendance register limits that session to the target player.
- Review assessment history, score movement and development-goal status; generate an individual player report.
- Assessments and plans are saved separately in the club workspace. Existing player IDs, photographs, profile fields, match records and earlier development notes remain intact.

## 4.14 — Attendance register improvements

- Quick actions to mark remaining unmarked players present, mark everyone present/absent or clear a session. Bulk overwrites require confirmation.
- Optional notes for lateness, absence reasons and coach observations.
- Search by player name/shirt number and filter by attendance status.
- Session summaries for Present, Late, Absent, Excused and Unmarked. Attendance rate = (Present + Late) / (Present + Late + Absent); Excused and Unmarked are excluded.
- Player-by-player participation history across recorded sessions.
- Export registers as CSV or print/save as PDF. Individual development sessions show only the linked player.
- Existing attendance records remain compatible; notes are optional additions.

New development and attendance data stays in the active club's encrypted device workspace. No cloud database, sync or remote player tracking is introduced.
## 4.13 — Elite Match Footage Analysis & Tactical Review Studio

Coaches can import match footage from the current device and create a timestamp-linked review project.

- Select video from the Android gallery/file picker or computer. The source file is opened as a browser-local object URL and is not uploaded or copied into the club database.
- Playback supports 0.25×, 0.5×, 0.75×, normal, 1.25×, 1.5× and 2× speed, timeline seeking and approximate 1/30-second frame stepping.
- Draw directional arrows, passing lanes, player runs, pressing directions and space/zone boxes over paused frames. Drawings are attached to timestamps.
- Tag goals, missed chances, saves, defensive errors, successful pressing, counterattacks, set pieces, build-up patterns, ball recoveries and other key moments.
- Save timestamped coaching observations and record short microphone commentary clips.
- Capture team-shape snapshots and compare a saved shape against the current tactical board. Applying a snapshot preserves player profile records and original photographs.
- Generate a printable report with the source reference, event timeline, tactical annotations, coaching notes, voice-note descriptions and team-shape snapshots.
- Review data uses the active club workspace's existing local encrypted storage and backup flow.

**Source-video boundary:** the original match video is not stored in IndexedDB, local storage, an app cache or a cloud service. Only its file name and size reference are saved. Re-select the original video when reopening a saved review. Video decoding and overlays run locally; no remote video analysis or cloud processing is provided.

**Mobile constraints:** supported formats and smooth playback depend on the browser and device decoder. High-resolution footage uses device memory and battery. Frame stepping is approximate. Commentary is limited to 30 seconds and 4 MB per clip, with up to 20 clips per project.
## 4.12 — Tactical Video Studio

The Drill Animation Studio can now export the saved tactical sequence as a narrated video file directly on the club's device.

- **Video renderer:** an HD 1280×720 tactical pitch composition includes player markers, available original player photographs, opposition, ball position, possession, directional arrows, captions, club/team title and frame timing.
- **Coach voice soundtrack:** saved microphone clips are decoded locally and mixed into the video's audio track. Frame timing holds long enough for its voice instruction to finish.
- **Video formats:** Automatic chooses a format reported by the browser; WebM is recommended for Chrome. MP4 is offered only where the browser reports support.
- **Quality presets:** Compact, Balanced and High definition change the video recording bitrate.
- **Preview and download:** review the rendered file in the browser and download a local copy.
- **Processing boundary:** video is rendered on the current device using canvas capture, Web Audio and MediaRecorder. No video or audio is sent to a remote service.
- **Practical limits:** exports are capped at 8 minutes per sequence. Device memory, available storage and browser codec support affect the maximum reliable output size. Exported files are downloaded by the browser and are not retained as cloud files.

## 4.11 — Coach voice narration

Drill frames can now carry the coach's own spoken instruction.

- Record narration from the device microphone before saving each new tactical frame. The microphone is used only after the coach selects the voice-record button and grants browser permission.
- A saved frame stores its audio clip beside the player positions, ball, possession and tactical routes. New frames cannot be saved without a recorded voice clip.
- During drill playback, PitchPilot plays the frame's recorded voice and waits for the narration to finish before advancing to the next frame.
- Older imported frames without a recorded clip use the device's speech voice to read the saved frame note when available.
- Voice playback can be muted with the local playback setting. Audio clips are limited to 45 seconds and 4 MB each.
- Audio data is part of the existing locally encrypted animation-step record and is included in tactical JSON export/import. It is not uploaded or synchronised.

## 4.10 — Ball-aware coach movement & tactical arrows

The tactical board now supports possession-aware movement and touch-friendly coach instruction tools.

- **Ball possession:** assign the ball to a selected on-pitch player, show the carrier on the board, or release possession.
- **Dribbling route:** select a player and draw their intended route; the player and ball move together using the active movement profile.
- **Player-run route:** draw a directional run for the selected player. If that player has possession, the ball follows.
- **Passing lane:** draw a pass from the current ball position. Select a teammate near the route destination to complete the pass to that receiver.
- **Coach direction:** add a free directional arrow to explain movement, space or the next action without changing player positions.
- **Device-local drill playback:** route arrows, ball position, possession and player positions are captured in saved drill frames and included in tactical JSON export/import.
- **Touch input:** coach drawing tools use pointer events for mouse, pen and touchscreen input.
- **Player records:** tactical movement changes positions only; original player photos and profile details remain intact.

## 4.9 — Dynamic tactical movement

The tactical board now interpolates player and opponent positions between saved drill frames instead of snapping instantly to each saved coordinate.

- **Broadcast smooth:** a fluid, broadcast-style movement curve for general tactical demonstrations.
- **Tactical deliberate:** a slower transition profile for reviewing shape changes and coordinated movements.
- **Quick transitions:** a shorter movement profile for faster drill playback.
- **Coordinated team movement:** small per-player stagger offsets add visual separation when a full unit changes shape.
- **Ball movement:** the ball travels smoothly between recorded positions.
- **Drag-first controls:** moving a player or the ball by hand temporarily disables transitions and pauses drill playback so the board stays responsive.
- **Local preference:** the selected movement style is saved with the active device workspace. No cloud database or synchronisation is used.
- **Accessibility:** reduced-motion device settings disable positional transition effects.

## 4.2 — Club operations, season planning and player identity

The club operations modules include:

- **Fixtures:** plan league, cup and friendly matches, venues, kick-off times, statuses and club-perspective results.
- **Training planner:** schedule sessions, set coaching themes and objectives, assign coaches, and track session completion.
- **Player availability:** maintain selection statuses such as available, doubtful, unavailable, suspended or injured, with club notes.
- **Training attendance:** record present, late, absent and excused against each planned session.
- **Matchday management:** choose the starting XI and substitutes, assign a captain and record matchday staff details, then print a club team sheet.
- **Season dashboard:** calculate wins, draws, losses, points, goals for/against, training completion, attendance and leading goal contributors from records entered by the club.

## Original player photographs

Upload a player's original JPG, PNG or WebP file (up to 4 MB) in Player Customization. PitchPilot stores the image data in the player's local profile without resizing, cropping or changing the image. It appears in the squad list, on the tactical pitch and on printable matchday team sheets.

Changing a player's name, shirt number, position, availability or statistics preserves their photo. Formation changes and tactical drill playback also preserve the latest player profile data. Photos are included in the device's encrypted backups and are protected by workspace encryption when enabled.

Use photographs only where the club has the appropriate permission. Images remain on the local device and may increase storage usage.


## 4.8 — Live Match Operations & Performance Centre

- Each fixture can have its own live match session, with a resumable clock, first-half / second-half state and start, pause, half-time and full-time controls.
- The live event timeline records goals, own goals, penalties, shots, corners, fouls, offsides, saves, cards, substitutions, tactical changes and other coach-entered events. Event minutes can be entered manually or taken from the match clock.
- Substitutions are recorded against the fixture. PitchPilot derives the live match XI from the saved starting XI and the substitution timeline, so correcting or removing a substitution does not overwrite the club's underlying player profiles or original photographs.
- Live score and event totals are calculated from the fixture's event timeline. At full-time, the event-derived result is saved once to the existing fixture record using the club's perspective (club goals / opponent goals).
- The season dashboard continues to count the fixture record once. Goal events do not create an additional played fixture or independently increment the season result.
- Player ratings (1–10), man-of-the-match selection and post-match coaching notes are saved separately for each fixture.
- Goal and assist events from completed Live Match Centre fixtures appear in a separate season contribution list. They remain distinct from the legacy Match Intelligence event log rather than being silently merged.
- A print-ready post-match report combines the score, fixture details, event timeline, player ratings and coach notes. Events can be corrected or removed after full-time; the saved fixture score is recalculated from the remaining goal events.
- All live match sessions, events, ratings and notes use the active encrypted device workspace. No Supabase, hosted database or automatic cross-device sync is introduced.

Live statistics are derived from events that club staff actually record. The clock and report are local operational tools, not an official match clock, referee record, automated tracking system or competition data feed. Clubs should verify scores and events before submitting official reports.

## 4.7 — Matchday Command Centre

- Central matchday readiness panel brings team selection, player availability, captain confirmation, officials and operational tasks together.
- Official appointment fields include referee, assistant referees, fourth official, match commissioner and venue delegate. These are club-entered details, not verified appointments.
- Staff responsibilities can be assigned to the team manager, assistant coach, kit/equipment manager, player welfare lead and media/communications officer.
- A ten-point pre-match checklist tracks squad confirmation, availability review, leadership, kits, equipment, transport, venue, staff briefing, officials and documents.
- Readiness indicators summarise checklist completion and flag selection issues such as an incomplete XI, unavailable starters or a captain outside the starting XI.
- The printable club team sheet now includes additional officials and staff details.
- All new information is stored locally through the active encrypted device workspace. No cloud database or synchronisation is introduced.

## 4.6 — Professional match preparation and opposition analysis

- Opposition scouting profiles record the observed formation, build-up approach, defensive line, strengths, weaknesses and key threats.
- Pre-match plans capture the primary objective, opening 15-minute approach, in-possession and out-of-possession instructions, transition cues and contingency plan.
- Player-specific assignments provide a coach-entered space for marking tasks, roles and communication cues by player or shirt number.
- Set-piece planning covers attacking and defensive corners, attacking and defensive free kicks, penalty takers and throw-ins.
- A print-ready match dossier combines fixture details, opponent observations, the match plan, player assignments and set-piece instructions.
- All match-preparation fields use the active device workspace storage path and are included in the existing local encrypted workspace/backup flow. No cloud database or synchronisation is introduced.
- Scouting observations are manually entered by club staff. PitchPilot does not independently verify opponent data, analyse video or automatically assign players.

## 4.5 — Advanced tactical intelligence

- Tactical Studio provides attacking, defensive, high-press, compact-block, counter-attacking and wide-shape positional adjustments for the active starting XI.
- Pressing systems include high press, mid-block and low block. Transition strategies include quick counter, possession build-up and direct/wide transition.
- Positional patterns include full-back overlap, inside forwards and midfield overload. These are visual coaching templates; coaches should review role suitability and spacing before match use.
- Formation comparison displays the active XI's defender, midfielder and forward counts against a selected standard formation, with tactical descriptions.
- Coach's tactical brief is saved locally in the active device workspace. A reset action reapplies the selected base formation.
- Tactical controls and notes are device-only and use the existing encrypted workspace storage path. No cloud database or synchronisation is introduced.

## 4.4 — Official formation library and custom tactics

- Tactical board includes 17 official formation presets: 4-3-3, 4-4-2, 4-2-3-1, 4-1-4-1, 4-4-1-1, 4-1-2-1-2 diamond, 4-2-2-2, 4-3-2-1, 3-4-3, 3-5-2, 3-4-2-1, 3-4-1-2, 3-2-4-1, 3-1-4-2, 5-3-2, 5-4-1 and 5-2-3.
- Each preset lays out a goalkeeper and ten outfield positions. Coaches can move players after applying a preset.
- Formation Guide displays tactical summaries and allows one-click selection.
- Save Formation stores a custom 11-player shape in the current device workspace. Saved custom formations can be selected or deleted locally.
- Formation changes preserve player profile information and original player photos by matching existing squad records.

## 4.3 — Professional club identity and player intelligence

- Club identity profiles support an official crest, short name, founding year, club registration/affiliation reference, brand colours, motto and official contact details.
- Player records include club registration references, registration status, contract category and dates, eligibility/clearance administration, development focus, coach assessment and a dated development history.
- Original player photographs remain attached to the same player profile when administrative or development records are edited, and are included in encrypted backups.
- Club crest images are stored in the device workspace registry and included in device backups. Keep crest images modest in size because workspace metadata is held in browser local storage.

These fields are club-maintained records. PitchPilot does not verify legal registration, football association affiliation, contracts or player eligibility, and it is not a medical-record system. Do not store sensitive identity documents or medical details in free-text fields.

## 4.1 data protection

- IndexedDB is the primary store for club/team records, with automatic migration from the 4.0 local browser store.
- Each club workspace can be encrypted at rest using a club-managed passphrase (AES-GCM-256; PBKDF2-SHA-256 key derivation).
- Up to five automatic local recovery snapshots are retained per workspace.
- Device exports are encrypted before download and require a separate backup passphrase.
- Storage health reports browser usage/quota and persistent-storage status where supported.

## How clubs should use it

Open **Club & Device** to manage club identity and data protection. Create fixtures and training sessions, update player availability, mark attendance, and prepare matchday selections. Enable workspace encryption and create regular encrypted backups, storing the passphrases separately.

## Important limitations

- There is no automatic synchronisation between different phones/computers.
- A forgotten workspace or backup passphrase cannot be recovered by PitchPilot.
- Workspace names and basic selectors are not encrypted.
- Local snapshots remain on the same device and cannot replace off-device backups.
- Browser storage can still be cleared or lost. Requesting persistent storage is subject to browser approval and is not a guarantee.
- Multiple workspaces in one browser profile do not provide separate login permissions. Use a dedicated device or browser profile for each club.
- League standings and season statistics are calculated from information entered by the club; PitchPilot does not connect to official competition feeds.
- Player photos are limited to 4 MB each in the current profile uploader.

See [DEVICE_STORAGE.md](./DEVICE_STORAGE.md) for the storage and recovery guide.


## 5.1 — Private source and controlled production deployment (staged)

The production build and private-source migration plan are prepared in `PRIVATE_SOURCE_MIGRATION.md`. The production bundler compiles JSX and minifies browser code; the deployment workflow template publishes only allow-listed application files to the existing Pages repository's `gh-pages` branch.

**Activation is pending owner actions:** create/import the private `slfa-pitchpilot-source` repository, add the `PITCHPILOT_PAGES_DEPLOY_TOKEN` Actions secret, run the deployment workflow and switch Pages to `gh-pages` only after the branch is verified. The current public repository remains the live host until those steps are complete.
