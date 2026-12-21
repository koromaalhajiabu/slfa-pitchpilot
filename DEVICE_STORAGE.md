# PitchPilot Club Edition 4.14 — device storage and club operations

PitchPilot is a device-first football club management workspace. It does not use Supabase, another hosted application database, or automatic cloud synchronisation.

## Player Performance & Development Intelligence Studio

Structured player assessments and individual development plans are saved in the active club workspace under `pitchpilot_player_performance_assessments` and `pitchpilot_player_development_goals`. Records reference existing player IDs without rewriting player identity, photograph, registration or contract details. Each assessment stores its date, five coach-entered 1–10 dimensions, calculated mean, optional observation and optional reference to player-linked footage. These ratings are subjective coaching assessments, not automatic tracking or verified match statistics.

Development plans store the target player ID, objective, focus area, exercise, priority, responsible coach, review date, status and optional training-session link. Sending an objective to the Training Planner creates a targeted individual session; the attendance register then shows only that player for the session. Deleting the training session clears the session link but keeps the development objective.

Player-linked video evidence references existing footage review project IDs and timestamps. Video files remain device-selected and are not copied into development records. Reopen the associated Footage Review project and select its original video again after a page reload.

## Attendance register enhancements

Attendance entries retain the existing session/player/status structure and can additionally store an optional note. Bulk status changes require confirmation and only update players assigned to the selected session. Individual development sessions are restricted to the target player. Session summaries count Present, Late, Absent, Excused and Unmarked separately. Attendance rate is (Present + Late) / (Present + Late + Absent); excused and unmarked entries are excluded. Player-history summaries use recorded entries only and never infer that an unmarked session is an absence.

Session registers can be exported locally as CSV or opened in the browser print dialog to save as PDF. New assessments, development plans and attendance notes use the existing local workspace storage, encryption and encrypted backup flow. No attendance or player data is uploaded or synchronised.
## Elite Match Footage Analysis & Tactical Review Studio

Match-footage review projects are workspace-scoped records in the active club's existing local storage path. Projects can contain a title, source filename/size reference, timestamped event tags, normalized frame annotations, written coach notes, team-shape snapshots and short voice commentary clips. When workspace encryption is enabled, saved metadata and audio data use the same encryption and local backup flow.

**The original match video is not stored.** Selecting a video creates a temporary browser object URL for the current page session. The file remains in the location chosen by the coach. PitchPilot does not copy video to IndexedDB or local storage, include it in an app cache, send it to a remote service, or upload it to a cloud database. After closing or reloading the page, select the original video again to relink it. A different file requires confirmation; existing timestamps and annotations are retained, so verify the replacement is the same recording and timeline.

Playback uses the browser's native video element and local decoder. Speed settings include slow motion and faster review rates. Frame stepping advances approximately 1/30 second, so the exact source frame may differ for other frame rates. Annotations use normalized coordinates and timestamps. Event tags, notes, drawings and shape snapshots remain attached to the timeline.

Microphone access is requested only after the coach presses Record coach commentary. Clips are capped at 30 seconds and 4 MB each; the latest 20 clips are retained per project. Audio clips are stored in the locally encrypted workspace record and are not sent to a transcription service or remote host.

The printable report is generated in the browser and includes event and annotation timelines, coach notes, voice-note descriptions and tactical shape snapshots. It does not embed the match video or recorded audio. Use the browser print dialog to save as PDF.
## Tactical Video Studio export

The video exporter renders saved animation frames to a 1280×720 canvas at 30 frames per second. It interpolates player, opponent and ball positions between frames, draws pitch markings and tactical arrows, and uses locally available player photographs and club crest imagery. Existing recorded coach voice clips are decoded into audio buffers and scheduled into a Web Audio media-stream destination, then recorded together with the canvas stream using the browser MediaRecorder API.

Video export is a local browser operation. The only inputs are the club's already saved local animation frames, image data and voice clips. PitchPilot does not upload audio/video, call a server-side encoder, or store a video in Supabase or another cloud database. After preview, the coach downloads the generated WebM or supported MP4 file to the device. The temporary preview URL is released when replaced or when the page closes; coaches should download files they want to keep.

The video renderer supports 1280×720 output, 30 fps, Compact/Balanced/High bitrate presets, and an export duration limit of 8 minutes. Browser codec support, available memory, battery state and free storage can limit successful rendering on mobile devices. WebM is the preferred format for Android Chrome; MP4 is available only when the browser reports that it can record it. Coach voice recordings are mixed into the file's audio track and remain at their original recorded pace; the video movement speed setting affects the visual transition timing.

## Coach voice narration and microphone data

A coach can record an individual spoken instruction for each new tactical frame. Microphone access is requested only when the coach presses Record coach voice. PitchPilot records audio in the browser with MediaRecorder and attaches the resulting audio data URL to the frame when it is saved. New frames require a captured voice clip; each clip is limited to 45 seconds and 4 MB.

The audio clip is saved in the existing `pitchpilot_elite_animation_steps` record together with the frame's players, opponents, ball, possession and tactical routes. The existing local storage writer applies workspace encryption when the club has enabled encryption. Voice clips are included in the tactical JSON export/import because they are stored in the animation-step data. There is no microphone streaming to a remote service, no server-side audio storage, no Supabase, and no cloud synchronisation.

During playback, PitchPilot plays the recorded coach voice for each frame and waits for it to finish before moving to the next frame. Older frames without an audio clip can use the device's speech synthesis to read the saved frame note when supported. Coaches can turn voice playback off in the Drill Animation Studio.

## Ball possession and coach movement data

The tactical board keeps ball possession, the ball position and coach route instructions inside the active local club workspace. The ball carrier is referenced by the local player ID. Selecting a dribble route updates the selected player's tactical position and moves the ball with that player; a normal player-run route moves the player and also carries the ball when that player is already the carrier. Pass routes move the ball and can assign possession to a selected teammate positioned at the route destination.

Coach arrows are stored as tactical line records with their route type and endpoints. Saved drill frames include player and opponent positions, ball position, ball-carrier ID, coach arrows and the frame note. The JSON tactical export/import includes the ball and carrier state as well as route records and saved frames.

Relevant local workspace keys include `pitchpilot_ball_carrier_id`, `pitchpilot_elite_ball_position`, `pitchpilot_elite_tactical_lines` and `pitchpilot_elite_animation_steps`. These values are written through PitchPilot's existing local encrypted workspace storage. No server-side storage, Supabase, cloud database or cross-device sync is added.

## Tactical movement preferences

The tactical board's movement style (Broadcast smooth, Tactical deliberate or Quick transitions) is stored in the active local device workspace. Drill frames continue to store positions and tactical notes locally. Player photos and core player profiles are not rewritten by movement playback. There is no remote motion service, cloud database or synchronisation. Direct dragging pauses playback and temporarily disables easing so the player marker follows the pointer immediately.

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


## Live Match Operations & Performance Centre

Live match sessions are stored as workspace-scoped records in the existing local storage layer. Each fixture has its own session, including clock state, first-half duration, starting XI snapshot, match status, player ratings, man-of-the-match selection and post-match notes. The session clock uses a locally stored start timestamp and elapsed time so a live session can resume after the page is reloaded.

The live match event log is stored separately and linked to a fixture ID. Events include goals, own goals, penalty outcomes, shots, corners, fouls, offsides, saves, disciplinary cards, substitutions, tactical changes and coach-entered notes. Event minutes may be entered manually or taken from the local match clock. Substitutions are applied to a derived matchday lineup from the saved starting XI and event sequence; they do not overwrite the underlying squad player profile or original photograph.

At full-time, PitchPilot calculates the club and opposition score from the goal, penalty and own-goal events and saves that result to the existing fixture record. The season dashboard reads that one fixture result; it does not separately count each goal event as another result. If a goal event is corrected or removed after full-time, the associated fixture score is recalculated from the remaining event records.

Player ratings, man-of-the-match selection and post-match notes are held against the fixture session. The print report is generated locally by the browser and includes fixture details, score, event timeline, player ratings and coaching notes.
Goal and assist events from completed Live Match Centre fixtures are summarised in a separate season contribution list. These totals are not merged into the older Match Intelligence log; clubs should avoid recording the same action in both systems when comparing their separate figures.

All live match data uses `readPitchPilotStorage` / `writePitchPilotStorage` and the same active workspace scope, IndexedDB persistence, AES-GCM workspace encryption and encrypted backup flow as the rest of PitchPilot. No Supabase, hosted database, external match feed or automatic cloud synchronisation is used.

The match clock and statistics are local recording aids. Statistics are based on events entered by club staff; the clock is not an official referee timekeeper, and match records are not checked against competition or association systems. Verify all information before submitting an official match report.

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
