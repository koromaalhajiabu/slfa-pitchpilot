-- PitchPilot club platform schema snapshot
-- Captured from the live project on 2026-12-21.
-- This is a baseline snapshot for a NEW/EMPTY Supabase project.
-- Do not run against the already-provisioned production project.
-- Review Supabase Auth redirect URLs and SMTP separately in the Dashboard.

create schema if not exists klt_control;
revoke all on schema klt_control from public, anon, authenticated;
grant usage on schema klt_control to authenticated,service_role;

create table public.club_workspaces (
 id uuid primary key default gen_random_uuid(),
 club_name text not null check (length(trim(club_name)) between 2 and 160),
 club_slug text unique,
 country_code char(2) not null default 'SL',
 timezone text not null default 'Africa/Freetown',
 status text not null default 'active' check (status in ('active','suspended','archived')),
 created_by uuid references auth.users(id) on delete set null,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);

create table public.club_memberships (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 user_id uuid not null references auth.users(id) on delete restrict,
 role text not null check (role in ('club_owner','club_admin','coach','analyst','viewer')),
 membership_status text not null default 'active' check (membership_status in ('invited','active','suspended','revoked')),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(club_id,user_id),
 unique(club_id,id)
);

create table public.club_squads (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 squad_name text not null,
 age_group text,
 gender_category text,
 season_label text,
 is_active boolean not null default true,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(club_id,id),
 unique(club_id,squad_name,season_label)
);

create table public.club_players (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 squad_id uuid,
 full_name text not null,
 preferred_name text,
 date_of_birth date,
 shirt_number smallint check (shirt_number between 1 and 99),
 primary_position text,
 secondary_positions text[] not null default '{}',
 dominant_foot text check (dominant_foot in ('left','right','both')),
 nationality text,
 player_status text not null default 'active' check (player_status in ('active','injured','suspended','released','archived')),
 local_record_id text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(club_id,id),
 constraint club_players_club_id_squad_id_fkey foreign key(club_id,squad_id)
   references public.club_squads(club_id,id) on delete set null (squad_id)
);

create table public.club_staff (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 full_name text not null,
 role_title text not null,
 email text,
 phone text,
 staff_status text not null default 'active' check (staff_status in ('active','inactive')),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(club_id,id)
);

create table public.training_sessions (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 squad_id uuid,
 session_title text not null,
 session_type text,
 starts_at timestamptz,
 ends_at timestamptz,
 venue text,
 coach_user_id uuid references auth.users(id) on delete set null,
 notes text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(club_id,id),
 constraint training_sessions_club_id_squad_id_fkey foreign key(club_id,squad_id)
   references public.club_squads(club_id,id) on delete set null (squad_id)
);

create table public.training_attendance (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 session_id uuid not null,
 player_id uuid not null,
 attendance_status text not null check (attendance_status in ('present','late','absent','excused','injured')),
 notes text,
 recorded_by uuid references auth.users(id) on delete set null,
 recorded_at timestamptz not null default now(),
 unique(club_id,session_id,player_id),
 constraint training_attendance_club_id_session_id_fkey foreign key(club_id,session_id)
   references public.training_sessions(club_id,id) on delete cascade,
 constraint training_attendance_club_id_player_id_fkey foreign key(club_id,player_id)
   references public.club_players(club_id,id) on delete cascade
);

create table public.club_matches (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 squad_id uuid,
 opponent_name text not null,
 competition text,
 match_type text check (match_type in ('competitive','friendly','training')),
 venue text,
 kickoff_at timestamptz,
 home_away text check (home_away in ('home','away','neutral')),
 goals_for smallint check (goals_for >= 0),
 goals_against smallint check (goals_against >= 0),
 match_status text not null default 'planned' check (match_status in ('planned','in_progress','completed','postponed','cancelled')),
 notes text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(club_id,id),
 constraint club_matches_club_id_squad_id_fkey foreign key(club_id,squad_id)
   references public.club_squads(club_id,id) on delete set null (squad_id)
);

create table public.tactical_boards (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 squad_id uuid,
 match_id uuid,
 board_name text not null,
 formation text,
 board_payload jsonb not null default '{}',
 version integer not null default 1 check (version > 0),
 created_by uuid references auth.users(id) on delete set null,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 unique(club_id,id),
 constraint tactical_boards_club_id_squad_id_fkey foreign key(club_id,squad_id)
   references public.club_squads(club_id,id) on delete set null (squad_id),
 constraint tactical_boards_club_id_match_id_fkey foreign key(club_id,match_id)
   references public.club_matches(club_id,id) on delete set null (match_id)
);

create table public.club_media_metadata (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 player_id uuid,
 object_path text not null,
 media_kind text not null check (media_kind in ('player_photo','club_crest','document','video','other')),
 content_type text,
 byte_size bigint check (byte_size is null or byte_size >= 0),
 uploaded_by uuid references auth.users(id) on delete set null,
 created_at timestamptz not null default now(),
 unique(club_id,id),
 unique(club_id,object_path),
 constraint club_media_metadata_club_id_player_id_fkey foreign key(club_id,player_id)
   references public.club_players(club_id,id) on delete set null (player_id)
);

create table public.club_sync_devices (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 user_id uuid not null references auth.users(id) on delete restrict,
 device_label text,
 device_fingerprint_hash text,
 last_seen_at timestamptz,
 device_status text not null default 'active' check (device_status in ('active','revoked')),
 created_at timestamptz not null default now(),
 unique(club_id,id)
);

create table public.club_sync_events (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 entity_table text not null,
 entity_id uuid not null,
 operation text not null check (operation in ('insert','update','delete')),
 base_version integer,
 resulting_version integer,
 actor_user_id uuid references auth.users(id) on delete set null,
 device_id uuid,
 event_payload jsonb not null default '{}',
 created_at timestamptz not null default now(),
 constraint club_sync_events_club_id_device_id_fkey foreign key(club_id,device_id)
   references public.club_sync_devices(club_id,id) on delete set null (device_id)
);

create table public.club_admin_audit_log (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null references public.club_workspaces(id) on delete restrict,
 actor_user_id uuid references auth.users(id) on delete set null,
 event_type text not null check (event_type in ('member_invited','member_activated','member_role_changed','member_revoked','member_reactivated','workspace_status_changed')),
 subject_user_id uuid references auth.users(id) on delete set null,
 details jsonb not null default '{}',
 created_at timestamptz not null default now()
);

create table klt_control.club_licences (
 id uuid primary key default gen_random_uuid(),
 club_id uuid not null unique references public.club_workspaces(id) on delete restrict,
 licence_code_hash text unique,
 plan_code text not null,
 licence_status text not null default 'trial' check (licence_status in ('trial','active','expired','suspended','cancelled')),
 starts_at timestamptz,
 expires_at timestamptz,
 feature_entitlements jsonb not null default '{}',
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);

create index idx_club_admin_audit_club_created on public.club_admin_audit_log(club_id,created_at desc);
create index idx_matches_club_kickoff on public.club_matches(club_id,kickoff_at);
create index idx_media_club_player on public.club_media_metadata(club_id,player_id);
create index idx_memberships_user_status on public.club_memberships(user_id,membership_status);
create index idx_players_club_squad on public.club_players(club_id,squad_id);
create index idx_squads_club on public.club_squads(club_id);
create index idx_staff_club on public.club_staff(club_id);
create index idx_sync_devices_club_user on public.club_sync_devices(club_id,user_id);
create index idx_sync_events_club_created on public.club_sync_events(club_id,created_at desc);
create index idx_tactics_club_updated on public.tactical_boards(club_id,updated_at desc);
create index idx_attendance_club_session on public.training_attendance(club_id,session_id);
create index idx_training_club_start on public.training_sessions(club_id,starts_at);

create or replace function public.pitchpilot_set_updated_at()
returns trigger language plpgsql set search_path=''
as $$ begin new.updated_at=now(); return new; end; $$;

do $$
declare t text;
begin
 foreach t in array array['club_workspaces','club_memberships','club_squads','club_players','club_staff','training_sessions','club_matches','tactical_boards','club_licences'] loop
  if t='club_licences' then
   execute 'create trigger set_updated_at before update on klt_control.club_licences for each row execute function public.pitchpilot_set_updated_at()';
  else
   execute format('create trigger set_updated_at before update on public.%I for each row execute function public.pitchpilot_set_updated_at()',t);
  end if;
 end loop;
end $$;

revoke all on function public.pitchpilot_set_updated_at() from public,anon,authenticated;

create or replace function klt_control.has_active_membership(p_club_id uuid)
returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.club_memberships m join public.club_workspaces w on w.id=m.club_id where m.club_id=p_club_id and m.user_id=(select auth.uid()) and m.membership_status='active' and w.status='active'); $$;

create or replace function klt_control.has_active_role(p_club_id uuid,p_roles text[])
returns boolean language sql stable security definer set search_path=''
as $$ select exists(select 1 from public.club_memberships m join public.club_workspaces w on w.id=m.club_id where m.club_id=p_club_id and m.user_id=(select auth.uid()) and m.membership_status='active' and m.role=any(p_roles) and w.status='active'); $$;

create or replace function public.pitchpilot_provision_club(p_owner_id uuid,p_club_name text)
returns table(club_id uuid,membership_id uuid)
language plpgsql security definer set search_path=''
as $$
declare v_club_id uuid; v_membership_id uuid;
begin
 if p_owner_id is null or length(trim(coalesce(p_club_name,'')))<2 or length(trim(p_club_name))>160 then
  raise exception 'Invalid owner or club name' using errcode='22023';
 end if;
 insert into public.club_workspaces(club_name,created_by) values(trim(p_club_name),p_owner_id) returning id into v_club_id;
 insert into public.club_memberships(club_id,user_id,role,membership_status) values(v_club_id,p_owner_id,'club_owner','active') returning id into v_membership_id;
 return query select v_club_id,v_membership_id;
end; $$;
revoke all on function public.pitchpilot_provision_club(uuid,text) from public,anon,authenticated;
grant execute on function public.pitchpilot_provision_club(uuid,text) to service_role;

create or replace function klt_control.provision_club(p_owner_id uuid,p_club_name text)
returns table(club_id uuid,membership_id uuid)
language plpgsql security definer set search_path=''
as $$
declare v_club_id uuid; v_membership_id uuid;
begin
 if p_owner_id is null or length(trim(coalesce(p_club_name,'')))<2 or length(trim(p_club_name))>160 then
  raise exception 'Invalid owner or club name' using errcode='22023';
 end if;
 insert into public.club_workspaces(club_name,created_by) values(trim(p_club_name),p_owner_id) returning id into v_club_id;
 insert into public.club_memberships(club_id,user_id,role,membership_status) values(v_club_id,p_owner_id,'club_owner','active') returning id into v_membership_id;
 return query select v_club_id,v_membership_id;
end; $$;
revoke all on function klt_control.provision_club(uuid,text) from public,anon,authenticated;
grant execute on function klt_control.provision_club(uuid,text) to service_role;

alter table public.club_workspaces enable row level security;
alter table public.club_memberships enable row level security;
alter table public.club_squads enable row level security;
alter table public.club_players enable row level security;
alter table public.club_staff enable row level security;
alter table public.training_sessions enable row level security;
alter table public.training_attendance enable row level security;
alter table public.club_matches enable row level security;
alter table public.tactical_boards enable row level security;
alter table public.club_media_metadata enable row level security;
alter table public.club_sync_devices enable row level security;
alter table public.club_sync_events enable row level security;
alter table public.club_admin_audit_log enable row level security;
alter table klt_control.club_licences enable row level security;

revoke all on all tables in schema public from public,anon;
revoke all on all tables in schema klt_control from public,anon,authenticated;

grant select on public.club_workspaces,public.club_memberships,public.club_squads,public.club_players,public.club_staff,public.training_sessions,public.training_attendance,public.club_matches,public.tactical_boards,public.club_media_metadata,public.club_sync_devices,public.club_sync_events,public.club_admin_audit_log to authenticated;
grant insert,update,delete on public.club_squads,public.club_players,public.club_staff,public.training_sessions,public.training_attendance,public.club_matches,public.tactical_boards,public.club_media_metadata to authenticated;
grant insert,update on public.club_sync_devices to authenticated;
grant insert on public.club_sync_events to authenticated;
revoke all on public.club_admin_audit_log from public,anon;
grant select on public.club_admin_audit_log to authenticated;
revoke all on klt_control.club_licences from public,anon,authenticated;

create policy "Active members can read their club workspace" on public.club_workspaces for select to authenticated using ((select klt_control.has_active_membership(id)));
create policy "Members can read memberships in their active club" on public.club_memberships for select to authenticated using (user_id=(select auth.uid()) or (select klt_control.has_active_role(club_id,array['club_owner','club_admin'])));
create policy "Active club members can read squads" on public.club_squads for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Active club members can read players" on public.club_players for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Active club members can read staff" on public.club_staff for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Active club members can read training sessions" on public.training_sessions for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Active club members can read attendance" on public.training_attendance for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Active club members can read matches" on public.club_matches for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Active club members can read tactical boards" on public.tactical_boards for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Active club members can read media metadata" on public.club_media_metadata for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Users can read own sync devices" on public.club_sync_devices for select to authenticated using (user_id=(select auth.uid()) and (select klt_control.has_active_membership(club_id)));
create policy "Users can register own sync devices" on public.club_sync_devices for insert to authenticated with check (user_id=(select auth.uid()) and (select klt_control.has_active_membership(club_id)));
create policy "Users can update own sync devices" on public.club_sync_devices for update to authenticated using (user_id=(select auth.uid()) and (select klt_control.has_active_membership(club_id))) with check (user_id=(select auth.uid()) and (select klt_control.has_active_membership(club_id)));
create policy "Active club members can read sync events" on public.club_sync_events for select to authenticated using ((select klt_control.has_active_membership(club_id)));
create policy "Users can append own sync events" on public.club_sync_events for insert to authenticated with check (actor_user_id=(select auth.uid()) and (select klt_control.has_active_membership(club_id)));
create policy "Club managers can read administrative audit log" on public.club_admin_audit_log for select to authenticated using ((select klt_control.has_active_role(club_id,array['club_owner','club_admin'])));

do $$
declare t text;
declare roles text[];
begin
 foreach t in array array['club_squads','club_players','training_sessions','training_attendance','club_matches','tactical_boards','club_media_metadata','club_staff'] loop
  roles := case when t='club_staff' then array['club_owner','club_admin'] else array['club_owner','club_admin','coach'] end;
  execute format('create policy %I on public.%I for insert to authenticated with check ((select klt_control.has_active_role(club_id,%L::text[])))','Club write insert',t,roles);
  execute format('create policy %I on public.%I for update to authenticated using ((select klt_control.has_active_role(club_id,%L::text[]))) with check ((select klt_control.has_active_role(club_id,%L::text[])))','Club write update',t,roles,roles);
  execute format('create policy %I on public.%I for delete to authenticated using ((select klt_control.has_active_role(club_id,%L::text[])))','Club write delete',t,roles);
 end loop;
end $$;

grant execute on function klt_control.has_active_membership(uuid) to authenticated;
grant execute on function klt_control.has_active_role(uuid,text[]) to authenticated;
revoke all on function klt_control.has_active_membership(uuid) from public,anon;
revoke all on function klt_control.has_active_role(uuid,text[]) from public,anon;
