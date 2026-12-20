-- PitchPilot Club Management — independent multi-club foundation
-- Target: a dedicated Supabase project for PitchPilot only.
-- PREPARED ONLY: this script has not been applied to any database.
-- Never run it in the SLFA League App or Koroma Leone Tech project.

create extension if not exists pgcrypto;

create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated;

create table if not exists public.clubs (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(trim(name)) between 2 and 120),
  short_name text check (short_name is null or char_length(short_name) <= 24),
  slug text not null unique check (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  crest_url text,
  primary_colour text not null default '#087847',
  secondary_colour text not null default '#ffffff',
  country text not null default 'Sierra Leone',
  city text,
  founded_year integer check (founded_year is null or founded_year between 1850 and 2100),
  created_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.club_memberships (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null check (role in ('owner','admin','coach','team_manager','analyst','scout','medical_staff','player','viewer')),
  status text not null default 'active' check (status in ('active','suspended')),
  created_at timestamptz not null default now(),
  unique (club_id, user_id)
);

create table if not exists public.club_teams (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 2 and 100),
  category text not null default 'first_team' check (category in ('first_team','reserve','youth','academy','women','futsal','other')),
  age_group text,
  season text,
  is_active boolean not null default true,
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (club_id, name, season)
);
create unique index if not exists club_teams_id_club_id_uidx on public.club_teams(id, club_id);

create table if not exists public.club_players (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  team_id uuid,
  linked_user_id uuid references auth.users(id) on delete set null,
  first_name text not null check (char_length(trim(first_name)) between 1 and 80),
  last_name text,
  display_name text,
  shirt_number integer check (shirt_number is null or shirt_number between 1 and 99),
  primary_position text,
  secondary_positions text[] not null default '{}',
  date_of_birth date,
  nationality text,
  preferred_foot text check (preferred_foot is null or preferred_foot in ('right','left','both')),
  height_cm integer check (height_cm is null or height_cm between 100 and 250),
  profile_photo_path text,
  registration_status text not null default 'active' check (registration_status in ('active','trialist','loan','suspended','released')),
  appearances integer not null default 0 check (appearances >= 0),
  goals integer not null default 0 check (goals >= 0),
  assists integer not null default 0 check (assists >= 0),
  joined_on date,
  notes text,
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint club_players_team_same_club foreign key (team_id, club_id)
    references public.club_teams(id, club_id) on delete no action deferrable initially deferred
);
create unique index if not exists club_players_id_club_id_uidx on public.club_players(id, club_id);
create unique index if not exists club_players_team_shirt_uidx on public.club_players(club_id, team_id, shirt_number) where team_id is not null and shirt_number is not null;
create unique index if not exists club_players_club_shirt_uidx on public.club_players(club_id, shirt_number) where team_id is null and shirt_number is not null;

create table if not exists public.club_staff (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  linked_user_id uuid references auth.users(id) on delete set null,
  full_name text not null check (char_length(trim(full_name)) between 2 and 120),
  job_title text not null,
  email text,
  phone text,
  status text not null default 'active' check (status in ('active','inactive')),
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.club_fixtures (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  team_id uuid,
  competition text,
  opponent_name text not null,
  venue text,
  home_away text not null default 'home' check (home_away in ('home','away','neutral')),
  kickoff_at timestamptz,
  status text not null default 'scheduled' check (status in ('scheduled','live','completed','postponed','cancelled')),
  home_score integer check (home_score is null or home_score >= 0),
  away_score integer check (away_score is null or away_score >= 0),
  match_report text,
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint club_fixtures_team_same_club foreign key (team_id, club_id)
    references public.club_teams(id, club_id) on delete no action deferrable initially deferred
);
create unique index if not exists club_fixtures_id_club_id_uidx on public.club_fixtures(id, club_id);

create table if not exists public.club_match_events (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  fixture_id uuid not null,
  player_id uuid,
  minute integer check (minute is null or minute between 0 and 130),
  event_type text not null check (event_type in (
    'goal','own_goal','assist','shot_on_target','shot_off_target','key_pass','chance_created',
    'successful_pass','tackle','interception','clearance','ball_recovery','save',
    'yellow_card','red_card','foul','offside','corner_won','substitution_in','substitution_out'
  )),
  notes text,
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  constraint club_match_events_fixture_same_club foreign key (fixture_id, club_id)
    references public.club_fixtures(id, club_id) on delete cascade,
  constraint club_match_events_player_same_club foreign key (player_id, club_id)
    references public.club_players(id, club_id) on delete restrict
);

create table if not exists public.club_tactics (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  team_id uuid,
  title text not null,
  formation text,
  opponent_name text,
  board_state jsonb not null default '{}'::jsonb,
  coaching_notes text,
  is_template boolean not null default false,
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint club_tactics_team_same_club foreign key (team_id, club_id)
    references public.club_teams(id, club_id) on delete no action deferrable initially deferred
);

create table if not exists public.club_training_sessions (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  team_id uuid,
  title text not null,
  session_date timestamptz,
  location text,
  focus_area text,
  session_plan jsonb not null default '{}'::jsonb,
  attendance_count integer check (attendance_count is null or attendance_count >= 0),
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint club_training_team_same_club foreign key (team_id, club_id)
    references public.club_teams(id, club_id) on delete no action deferrable initially deferred
);

create table if not exists public.club_scouting_reports (
  id uuid primary key default gen_random_uuid(),
  club_id uuid not null references public.clubs(id) on delete cascade,
  candidate_name text not null,
  current_club text,
  age integer check (age is null or age between 14 and 60),
  position text,
  current_rating integer check (current_rating is null or current_rating between 1 and 10),
  potential_rating integer check (potential_rating is null or potential_rating between 1 and 10),
  recommendation text not null default 'monitor' check (recommendation in ('shortlist','trial','monitor','pass')),
  strengths text,
  development_areas text,
  observation_notes text,
  observed_on date,
  created_by uuid not null default auth.uid() references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.club_activity_log (
  id bigint generated always as identity primary key,
  club_id uuid not null references public.clubs(id) on delete cascade,
  actor_user_id uuid references auth.users(id) on delete set null,
  action text not null,
  entity_type text,
  entity_id uuid,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists club_memberships_user_status_idx on public.club_memberships(user_id, status);
create index if not exists club_memberships_club_role_idx on public.club_memberships(club_id, role, status);
create index if not exists club_teams_club_idx on public.club_teams(club_id);
create index if not exists club_players_club_team_idx on public.club_players(club_id, team_id);
create index if not exists club_players_linked_user_idx on public.club_players(linked_user_id);
create index if not exists club_staff_club_idx on public.club_staff(club_id);
create index if not exists club_fixtures_club_kickoff_idx on public.club_fixtures(club_id, kickoff_at desc);
create index if not exists club_match_events_club_fixture_minute_idx on public.club_match_events(club_id, fixture_id, minute);
create index if not exists club_tactics_club_team_idx on public.club_tactics(club_id, team_id);
create index if not exists club_training_club_date_idx on public.club_training_sessions(club_id, session_date desc);
create index if not exists club_scouting_club_recommendation_idx on public.club_scouting_reports(club_id, recommendation);
create index if not exists club_activity_log_club_created_idx on public.club_activity_log(club_id, created_at desc);

create or replace function private.is_club_member(p_club_id uuid)
returns boolean language sql stable security definer set search_path = ''
as $$
  select auth.uid() is not null and exists (
    select 1 from public.club_memberships m
    where m.club_id = p_club_id and m.user_id = (select auth.uid()) and m.status = 'active'
  );
$$;

create or replace function private.has_club_role(p_club_id uuid, p_roles text[])
returns boolean language sql stable security definer set search_path = ''
as $$
  select auth.uid() is not null and exists (
    select 1 from public.club_memberships m
    where m.club_id = p_club_id and m.user_id = (select auth.uid())
      and m.status = 'active' and m.role = any(p_roles)
  );
$$;

revoke all on function private.is_club_member(uuid) from public, anon;
revoke all on function private.has_club_role(uuid, text[]) from public, anon;
grant execute on function private.is_club_member(uuid) to authenticated;
grant execute on function private.has_club_role(uuid, text[]) to authenticated;

create or replace function private.set_updated_at()
returns trigger language plpgsql set search_path = ''
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;
revoke all on function private.set_updated_at() from public, anon;
grant execute on function private.set_updated_at() to authenticated;

do $$
declare t text;
begin
  foreach t in array array[
    'clubs','club_teams','club_players','club_staff','club_fixtures',
    'club_tactics','club_training_sessions','club_scouting_reports'
  ] loop
    execute format('drop trigger if exists set_updated_at on public.%I', t);
    execute format('create trigger set_updated_at before update on public.%I for each row execute function private.set_updated_at()', t);
  end loop;
end;
$$;

-- The creator becomes the first club owner in the same transaction.
create or replace function public.create_club(
  p_name text, p_slug text, p_short_name text default null,
  p_country text default 'Sierra Leone', p_city text default null
)
returns uuid language plpgsql security definer set search_path = ''
as $$
declare v_user_id uuid := auth.uid(); v_club_id uuid;
begin
  if v_user_id is null then raise exception 'Authentication required'; end if;
  if p_name is null or char_length(trim(p_name)) < 2 or char_length(trim(p_name)) > 120 then
    raise exception 'Club name must contain 2 to 120 characters';
  end if;
  if p_slug is null or p_slug !~ '^[a-z0-9]+(-[a-z0-9]+)*$' then
    raise exception 'Club slug must use lowercase letters, numbers and hyphens';
  end if;

  insert into public.clubs(name, short_name, slug, country, city, created_by)
  values (trim(p_name), nullif(trim(p_short_name), ''), p_slug,
    coalesce(nullif(trim(p_country), ''), 'Sierra Leone'), nullif(trim(p_city), ''), v_user_id)
  returning id into v_club_id;

  insert into public.club_memberships(club_id, user_id, role)
  values (v_club_id, v_user_id, 'owner');

  insert into public.club_activity_log(club_id, actor_user_id, action, entity_type, entity_id)
  values (v_club_id, v_user_id, 'club_created', 'club', v_club_id);
  return v_club_id;
end;
$$;

-- Admins add already-registered Auth users. Only an owner can appoint another owner.
create or replace function public.add_club_member(p_club_id uuid, p_user_id uuid, p_role text default 'viewer')
returns uuid language plpgsql security definer set search_path = ''
as $$
declare v_membership_id uuid;
begin
  if auth.uid() is null then raise exception 'Authentication required'; end if;
  if not private.has_club_role(p_club_id, array['owner','admin']) then
    raise exception 'Club administrator permission required';
  end if;
  if p_role not in ('owner','admin','coach','team_manager','analyst','scout','medical_staff','player','viewer') then
    raise exception 'Invalid club role';
  end if;
  if p_role = 'owner' and not private.has_club_role(p_club_id, array['owner']) then
    raise exception 'Only an owner can appoint another owner';
  end if;

  insert into public.club_memberships(club_id, user_id, role, status)
  values (p_club_id, p_user_id, p_role, 'active')
  on conflict (club_id, user_id) do update set role = excluded.role, status = 'active'
  returning id into v_membership_id;

  insert into public.club_activity_log(club_id, actor_user_id, action, entity_type, entity_id, details)
  values (p_club_id, auth.uid(), 'member_added_or_updated', 'membership', v_membership_id, jsonb_build_object('role', p_role));
  return v_membership_id;
end;
$$;

create or replace function public.suspend_club_member(p_club_id uuid, p_membership_id uuid)
returns boolean language plpgsql security definer set search_path = ''
as $$
declare v_target public.club_memberships%rowtype; v_owner_count integer;
begin
  if auth.uid() is null then raise exception 'Authentication required'; end if;
  if not private.has_club_role(p_club_id, array['owner','admin']) then
    raise exception 'Club administrator permission required';
  end if;

  select * into v_target from public.club_memberships
  where id = p_membership_id and club_id = p_club_id for update;
  if not found then return false; end if;
  if v_target.role = 'owner' and not private.has_club_role(p_club_id, array['owner']) then
    raise exception 'Only an owner can suspend an owner';
  end if;
  if v_target.role = 'owner' then
    select count(*) into v_owner_count from public.club_memberships
    where club_id = p_club_id and role = 'owner' and status = 'active';
    if v_owner_count <= 1 then raise exception 'A club must retain at least one active owner'; end if;
  end if;

  update public.club_memberships set status = 'suspended' where id = p_membership_id;
  insert into public.club_activity_log(club_id, actor_user_id, action, entity_type, entity_id)
  values (p_club_id, auth.uid(), 'member_suspended', 'membership', p_membership_id);
  return true;
end;
$$;

revoke all on function public.create_club(text,text,text,text,text) from public, anon;
revoke all on function public.add_club_member(uuid,uuid,text) from public, anon;
revoke all on function public.suspend_club_member(uuid,uuid) from public, anon;
grant execute on function public.create_club(text,text,text,text,text) to authenticated;
grant execute on function public.add_club_member(uuid,uuid,text) to authenticated;
grant execute on function public.suspend_club_member(uuid,uuid) to authenticated;

-- Enable RLS on every table in the exposed public schema.
alter table public.clubs enable row level security;
alter table public.club_memberships enable row level security;
alter table public.club_teams enable row level security;
alter table public.club_players enable row level security;
alter table public.club_staff enable row level security;
alter table public.club_fixtures enable row level security;
alter table public.club_match_events enable row level security;
alter table public.club_tactics enable row level security;
alter table public.club_training_sessions enable row level security;
alter table public.club_scouting_reports enable row level security;
alter table public.club_activity_log enable row level security;

drop policy if exists clubs_select_member on public.clubs;
create policy clubs_select_member on public.clubs
for select to authenticated using (private.is_club_member(id));
drop policy if exists clubs_update_admin on public.clubs;
create policy clubs_update_admin on public.clubs
for update to authenticated using (private.has_club_role(id, array['owner','admin']))
with check (private.has_club_role(id, array['owner','admin']));
-- Club deletion is intentionally disabled; archive/deletion workflows need a separate audited process.

drop policy if exists memberships_select_self_or_admin on public.club_memberships;
create policy memberships_select_self_or_admin on public.club_memberships
for select to authenticated
using (user_id = (select auth.uid()) or private.has_club_role(club_id, array['owner','admin']));

drop policy if exists teams_select_member on public.club_teams;
create policy teams_select_member on public.club_teams
for select to authenticated using (private.is_club_member(club_id));
drop policy if exists teams_write_manager on public.club_teams;
create policy teams_write_manager on public.club_teams
for all to authenticated using (private.has_club_role(club_id, array['owner','admin','team_manager','coach']))
with check (private.has_club_role(club_id, array['owner','admin','team_manager','coach']));

drop policy if exists players_select_member on public.club_players;
create policy players_select_member on public.club_players
for select to authenticated using (
  private.has_club_role(club_id, array['owner','admin','coach','team_manager','analyst','scout','medical_staff','viewer'])
  or linked_user_id = (select auth.uid())
);
drop policy if exists players_write_manager on public.club_players;
create policy players_write_manager on public.club_players
for all to authenticated using (private.has_club_role(club_id, array['owner','admin','team_manager','coach']))
with check (private.has_club_role(club_id, array['owner','admin','team_manager','coach']));

drop policy if exists staff_select_member on public.club_staff;
create policy staff_select_member on public.club_staff
for select to authenticated using (private.has_club_role(club_id, array['owner','admin','team_manager']));
drop policy if exists staff_write_admin on public.club_staff;
create policy staff_write_admin on public.club_staff
for all to authenticated using (private.has_club_role(club_id, array['owner','admin']))
with check (private.has_club_role(club_id, array['owner','admin']));

drop policy if exists fixtures_select_member on public.club_fixtures;
create policy fixtures_select_member on public.club_fixtures
for select to authenticated using (private.is_club_member(club_id));
drop policy if exists fixtures_write_staff on public.club_fixtures;
create policy fixtures_write_staff on public.club_fixtures
for all to authenticated using (private.has_club_role(club_id, array['owner','admin','team_manager','coach','analyst']))
with check (private.has_club_role(club_id, array['owner','admin','team_manager','coach','analyst']));

drop policy if exists match_events_select_member on public.club_match_events;
create policy match_events_select_member on public.club_match_events
for select to authenticated using (private.is_club_member(club_id));
drop policy if exists match_events_write_staff on public.club_match_events;
create policy match_events_write_staff on public.club_match_events
for all to authenticated using (private.has_club_role(club_id, array['owner','admin','team_manager','coach','analyst']))
with check (private.has_club_role(club_id, array['owner','admin','team_manager','coach','analyst']));

drop policy if exists tactics_select_member on public.club_tactics;
create policy tactics_select_member on public.club_tactics
for select to authenticated using (private.is_club_member(club_id));
drop policy if exists tactics_write_staff on public.club_tactics;
create policy tactics_write_staff on public.club_tactics
for all to authenticated using (private.has_club_role(club_id, array['owner','admin','coach','analyst']))
with check (private.has_club_role(club_id, array['owner','admin','coach','analyst']));

drop policy if exists training_select_member on public.club_training_sessions;
create policy training_select_member on public.club_training_sessions
for select to authenticated using (private.is_club_member(club_id));
drop policy if exists training_write_staff on public.club_training_sessions;
create policy training_write_staff on public.club_training_sessions
for all to authenticated using (private.has_club_role(club_id, array['owner','admin','coach','team_manager']))
with check (private.has_club_role(club_id, array['owner','admin','coach','team_manager']));

drop policy if exists scouting_select_staff on public.club_scouting_reports;
create policy scouting_select_staff on public.club_scouting_reports
for select to authenticated using (private.has_club_role(club_id, array['owner','admin','coach','scout']));
drop policy if exists scouting_write_staff on public.club_scouting_reports;
create policy scouting_write_staff on public.club_scouting_reports
for all to authenticated using (private.has_club_role(club_id, array['owner','admin','coach','scout']))
with check (private.has_club_role(club_id, array['owner','admin','coach','scout']));

drop policy if exists activity_select_admin on public.club_activity_log;
create policy activity_select_admin on public.club_activity_log
for select to authenticated using (private.has_club_role(club_id, array['owner','admin']));
-- Activity entries are written only by trusted database functions, not direct client inserts.

-- Explicit API grants; no anonymous access is permitted.
revoke all on public.clubs, public.club_memberships, public.club_teams, public.club_players,
  public.club_staff, public.club_fixtures, public.club_match_events, public.club_tactics,
  public.club_training_sessions, public.club_scouting_reports, public.club_activity_log
from anon;

grant select, update on public.clubs to authenticated;
grant select on public.club_memberships to authenticated;
grant select, insert, update, delete on public.club_teams, public.club_players, public.club_staff,
  public.club_fixtures, public.club_match_events, public.club_tactics, public.club_training_sessions,
  public.club_scouting_reports to authenticated;
grant select on public.club_activity_log to authenticated;

-- Membership administration must use the trusted RPC functions above.
revoke insert, update, delete on public.club_memberships from anon, authenticated;
grant usage, select on all sequences in schema public to authenticated;

comment on schema private is 'Non-exposed helper functions for PitchPilot club-scoped RLS.';
comment on table public.clubs is 'A football club has an isolated workspace.';
comment on table public.club_memberships is 'A user may belong to several clubs, each with a separate role.';
comment on table public.club_players is 'Player roster and profile records scoped to a club and optional team.';
comment on table public.club_tactics is 'Saved tactical boards and formation snapshots scoped to a club.';
comment on table public.club_match_events is 'Coach-entered match events for a club fixture and player.';
comment on table public.club_scouting_reports is 'Club-private scouting observations and recruitment decisions.';
