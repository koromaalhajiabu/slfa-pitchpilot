# PitchPilot cloud features — manual test checklist

This covers the parts of Phases 1–4 that only a human with real email addresses and real
devices can verify. Nothing here can be exercised from an automated sandbox (it has no network
path to this project's own API host), so treat this list as open until someone actually runs it.

Do this on the live site: `https://koromaalhajiabu.github.io/slfa-pitchpilot/` → **Club & Device**
tab → **Cloud account & multi-device sync** section.

## 1. Sign-up and sign-in

- [ ] Create a cloud account with a real email address you control, password 8+ characters.
- [ ] Confirm the "check your email to confirm it" message appears.
- [ ] Open the confirmation email and follow the link.
- [ ] Come back and sign in with that email/password — confirm you land signed-in with "Get
      started" showing (no club yet).

## 2. Create a club and invite a second person

- [ ] Create a cloud club (e.g. "Test FC"). Confirm it appears as the active club, and your role
      shows as `club_owner` wherever it's displayed.
- [ ] Under **Invite staff**, invite a *second real email address you also control* (a second
      Gmail/Outlook account, or a `+alias` on the same address — e.g. `you+coach@gmail.com`)
      with role `coach`.
- [ ] Check that inbox for the invitation email. Note how long it takes to arrive.
- [ ] Follow the invitation link, set a password if asked, and sign in on a **different browser
      or device** (a phone, a different browser profile, or a private window — anything that
      doesn't share the first account's session).
- [ ] On that second account, confirm the club shows up under **pending invitations** and that
      clicking **Accept** moves it into the active club list with role `coach`.

## 3. Staff management

- [ ] Back on the owner account, open **Staff & access** and confirm the coach now appears with
      the right email and status.
- [ ] Change their role to `analyst`, confirm the change is reflected after a refresh.
- [ ] Click **Revoke**, confirm they disappear from editable club content (see role test below)
      and from the active-club selector on their own device.
- [ ] Open **View activity log** and confirm the invite, accept, role-change and revoke all show
      up with correct timestamps, newest first.

## 4. Role gating

For each role, sign in as that role's account (re-invite as needed after the revoke test above)
and confirm:
- [ ] `viewer`: every tab outside Club & Device shows the "View-only" banner and nothing is
      clickable (squad, tactics board, fixtures, etc. — try clicking a button on each).
- [ ] `analyst`: Analysis/Performance/Scouting/Player Development/Footage Review/Reports are
      editable; every other tab (Squad, Fixtures, Training, Matchday, Live Match, etc.) is locked.
- [ ] `coach` / `club_admin`: full edit access everywhere except **Staff & access** stays hidden
      for `coach` (only `club_admin`/`club_owner` should see it).

## 5. Multi-device sync

- [ ] On device A (signed in, cloud club active), turn on sync. Confirm the one-time confirmation
      dialog appears and explains what it's about to do.
- [ ] Add a player on device A, wait for "Sync now" to say "uploaded local changes."
- [ ] On device B (same cloud club, sync turned on), click **Sync now** and confirm the new
      player appears.
- [ ] Edit the *same* player's details independently on both devices without syncing in between,
      then sync both. Confirm the sync log reports a conflict and that one consistent version
      wins on both devices (not a merge, not data loss silently — it should say so in the log).
- [ ] Turn sync off on device A. Confirm existing local data is untouched and no further pushes
      happen (check the activity/sync log stays quiet).

## 6. Account recovery

- [ ] Use "forgot password" (if/when added to the UI — currently not built; note this as a gap
      if you need it before launch) or Supabase's hosted recovery flow directly, and confirm a
      session can be regained without support intervention.

## Recording results

Append outcomes to `supabase/SECURITY_TESTS.md` under a new dated section once this checklist has
been run, the same way earlier rounds were recorded. Don't mark anything above as passed until
it's actually been clicked through by a person.
