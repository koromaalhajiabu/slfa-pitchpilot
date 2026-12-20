# PitchPilot Club Management — deployment notes

This folder contains the dedicated database foundation for PitchPilot's multi-club product.

## Deployment status

The SQL file has been prepared and committed, but it has **not** been applied to any Supabase project. The Supabase organisation currently has two active Free-plan projects, so the platform rejected creation of another project. PitchPilot must have its own database; do not apply this SQL to the SLFA League App or Koroma Leone Tech projects.

The quoted cost for creating another project was $0/month, but the organisation's active Free-project limit prevented creation. The next infrastructure step is to free an active project slot or upgrade the organisation plan, then create a dedicated project named **PitchPilot Club Management** in **eu-west-1**.

## Schema included

- Club workspaces and multi-club memberships.
- Roles for owner, admin, coach, team manager, analyst, scout, medical staff, player and viewer.
- Teams and squads.
- Player profiles and season statistics.
- Club staff directory.
- Fixtures and results.
- Match events.
- Saved tactical boards.
- Training sessions.
- Scouting reports.
- Club activity history.
- Club-scoped Row Level Security (RLS) on every exposed table.
- Transactional create_club RPC so the creator becomes the first owner.
- Restricted membership RPCs; users cannot grant themselves roles with direct table writes.

## Security model

The browser will use only a Supabase publishable key after the dedicated project exists. A service-role / secret key must never be put into GitHub Pages or browser JavaScript. All club rows are isolated by RLS policies that verify active membership and, for writes, the required club role. Authorization is stored in club_memberships, not user-editable metadata.

Before production use, the schema must be applied to the dedicated project and tested with at least two separate users in two separate clubs. Confirm that users cannot read, update or delete another club's records. The database setup is not complete until those tests and Supabase security checks pass.

## Current boundary

The existing PitchPilot tactical board and Elite features continue to run with local browser storage. They are not yet synchronised between club members or devices. The multi-club database foundation is prepared but is not active until the dedicated project is provisioned and the browser client is configured with that project's URL and publishable key.
