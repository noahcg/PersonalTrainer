-- Nick Glushien Training Supabase schema
-- Run in the Supabase SQL editor or with `supabase db push`.

create extension if not exists "pgcrypto";

create type app_role as enum ('trainer', 'client');
create type client_status as enum ('active', 'needs_attention', 'paused', 'archived');
create type client_session_status as enum ('active', 'completed', 'cancelled');
create type trainer_appointment_status as enum ('scheduled', 'completed', 'cancelled');
create type difficulty_level as enum ('beginner', 'intermediate', 'advanced');
create type message_kind as enum ('message', 'coaching_note', 'reminder');
create type training_package_kind as enum ('one_on_one', 'partner_training');
create type training_package_status as enum ('pending', 'active', 'paused', 'completed', 'cancelled');
create type package_appointment_status as enum ('completed', 'cancelled');
create type package_attendance_status as enum ('attending', 'absent', 'late_cancelled', 'excused');
create type package_debit_policy as enum ('charged', 'not_charged', 'converted_to_one_on_one');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role app_role not null,
  full_name text not null,
  email text not null unique,
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.trainers (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null unique references public.profiles(id) on delete cascade,
  business_name text,
  coaching_bio text,
  created_at timestamptz not null default now()
);

create table public.clients (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  profile_id uuid unique references public.profiles(id) on delete set null,
  full_name text not null,
  email text not null,
  profile_photo_url text,
  goals text,
  fitness_level text,
  injuries_limitations text,
  notes text,
  preferred_training_style text,
  availability text,
  intake_completed_at timestamptz,
  pricing_tier text,
  package_session_limit int check (package_session_limit is null or package_session_limit >= 0),
  invite_sent_at timestamptz,
  start_date date,
  status client_status not null default 'active',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.exercises (
  -- Apply exercise-classification-migration.sql after this schema to install validation.
  classification jsonb,
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid references public.trainers(id) on delete cascade,
  name text not null,
  category text not null,
  muscle_groups text[] not null default '{}',
  equipment text[] not null default '{}',
  movement_pattern text,
  difficulty difficulty_level not null default 'beginner',
  instructions text,
  coaching_cues text[] not null default '{}',
  mistakes_to_avoid text[] not null default '{}',
  substitutions text[] not null default '{}',
  regressions text[] not null default '{}',
  progressions text[] not null default '{}',
  prescription_type text not null default 'strength' check (prescription_type in ('strength', 'duration', 'distance', 'intervals', 'stretch')),
  demo_url text,
  is_global boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.exercise_tags (
  id uuid primary key default gen_random_uuid(),
  exercise_id uuid not null references public.exercises(id) on delete cascade,
  tag text not null,
  unique (exercise_id, tag)
);

create table public.training_plans (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  title text not null,
  description text,
  duration_weeks int,
  goal text,
  weekly_structure text,
  notes text,
  is_template boolean not null default false,
  status text not null default 'draft',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.workouts (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  training_plan_id uuid references public.training_plans(id) on delete set null,
  name text not null,
  phase_label text,
  scheduled_day int,
  warmup text,
  cooldown text,
  coach_notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.workout_blocks (
  id uuid primary key default gen_random_uuid(),
  workout_id uuid not null references public.workouts(id) on delete cascade,
  label text not null,
  intent text,
  position int not null default 0
);

create table public.workout_exercises (
  id uuid primary key default gen_random_uuid(),
  workout_block_id uuid not null references public.workout_blocks(id) on delete cascade,
  exercise_id uuid not null references public.exercises(id) on delete restrict,
  position int not null default 0,
  sets int,
  reps text,
  tempo text,
  rest_time text,
  rpe_target text,
  load_guidance text,
  distance text,
  duration text,
  prescription_type text not null default 'strength' check (prescription_type in ('strength', 'duration', 'distance', 'intervals', 'stretch')),
  notes text,
  grouping_key text,
  grouping_type text check (grouping_type in ('superset', 'circuit') or grouping_type is null)
);

create table public.plan_assignments (
  id uuid primary key default gen_random_uuid(),
  training_plan_id uuid not null references public.training_plans(id) on delete cascade,
  client_id uuid not null references public.clients(id) on delete cascade,
  starts_on date not null,
  ends_on date,
  status text not null default 'active',
  assigned_at timestamptz not null default now(),
  unique (training_plan_id, client_id, starts_on)
);

create table public.workout_assignments (
  id uuid primary key default gen_random_uuid(),
  workout_id uuid not null references public.workouts(id) on delete cascade,
  client_id uuid not null references public.clients(id) on delete cascade,
  assigned_by_trainer_id uuid not null references public.trainers(id) on delete cascade,
  assigned_on date not null default current_date,
  scheduled_for date,
  due_on date,
  assignment_notes text,
  ends_on date,
  status text not null default 'active',
  assigned_at timestamptz not null default now(),
  unique (workout_id, client_id, assigned_on)
);

create table public.workout_logs (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients(id) on delete cascade,
  workout_id uuid not null references public.workouts(id) on delete cascade,
  plan_assignment_id uuid references public.plan_assignments(id) on delete set null,
  started_at timestamptz,
  completed_at timestamptz,
  status text not null default 'planned',
  feedback text,
  perceived_effort int check (perceived_effort between 1 and 10),
  created_at timestamptz not null default now()
);

create table public.client_sessions (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients(id) on delete cascade,
  started_at timestamptz not null default now(),
  completed_at timestamptz,
  status client_session_status not null default 'active',
  location text,
  notes text,
  duration_minutes int check (duration_minutes is null or duration_minutes >= 0),
  created_by app_role not null default 'trainer',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.trainer_appointments (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  client_id uuid references public.clients(id) on delete set null,
  title text not null,
  starts_at timestamptz not null,
  time_zone text not null default 'America/Los_Angeles',
  duration_minutes int not null default 60 check (duration_minutes > 0),
  location text,
  notes text,
  reminder_offsets_minutes int[] not null default '{}'::int[],
  status trainer_appointment_status not null default 'scheduled',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.trainer_push_subscriptions (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  endpoint text not null unique,
  p256dh_key text not null,
  auth_key text not null,
  user_agent text,
  disabled_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.trainer_push_reminder_deliveries (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  appointment_id uuid not null references public.trainer_appointments(id) on delete cascade,
  reminder_offset_minutes int not null check (reminder_offset_minutes >= 0),
  sent_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  unique (appointment_id, reminder_offset_minutes)
);

create table public.training_packages (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  kind training_package_kind not null default 'one_on_one',
  title text not null,
  total_sessions int check (total_sessions is null or total_sessions >= 0),
  status training_package_status not null default 'pending',
  price_cents int check (price_cents is null or price_cents >= 0),
  currency text not null default 'USD',
  billing_terms text,
  shared_location text,
  shared_schedule text,
  policy_notes text,
  internal_notes text,
  started_on date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.training_package_types (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  kind training_package_kind not null default 'one_on_one',
  name text not null,
  session_count int check (session_count is null or session_count >= 0),
  price_cents int check (price_cents is null or price_cents >= 0),
  currency text not null default 'USD',
  billing_terms text,
  policy_notes text,
  internal_notes text,
  default_location text,
  default_schedule text,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.training_package_members (
  id uuid primary key default gen_random_uuid(),
  training_package_id uuid not null references public.training_packages(id) on delete cascade,
  client_id uuid not null references public.clients(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique (training_package_id, client_id)
);

create table public.package_appointments (
  id uuid primary key default gen_random_uuid(),
  training_package_id uuid not null references public.training_packages(id) on delete cascade,
  status package_appointment_status not null default 'completed',
  started_at timestamptz not null default now(),
  completed_at timestamptz,
  location text,
  notes text,
  debit_policy package_debit_policy not null default 'charged',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.package_appointment_attendance (
  id uuid primary key default gen_random_uuid(),
  package_appointment_id uuid not null references public.package_appointments(id) on delete cascade,
  client_id uuid not null references public.clients(id) on delete cascade,
  status package_attendance_status not null default 'attending',
  created_at timestamptz not null default now(),
  unique (package_appointment_id, client_id)
);

create table public.client_intakes (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null unique references public.clients(id) on delete cascade,
  emergency_contact jsonb not null default '{}',
  goals jsonb not null default '{}',
  training jsonb not null default '{}',
  readiness jsonb not null default '{}',
  lifestyle jsonb not null default '{}',
  metrics jsonb not null default '{}',
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.set_logs (
  id uuid primary key default gen_random_uuid(),
  workout_log_id uuid not null references public.workout_logs(id) on delete cascade,
  workout_exercise_id uuid not null references public.workout_exercises(id) on delete cascade,
  set_number int not null,
  reps numeric,
  weight numeric,
  duration_seconds int,
  distance numeric,
  tempo text,
  rpe numeric,
  notes text,
  completed boolean not null default false
);

create table public.progress_entries (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients(id) on delete cascade,
  entry_date date not null,
  body_weight numeric,
  measurements jsonb not null default '{}',
  personal_records jsonb not null default '[]',
  progress_photos jsonb not null default '[]',
  adherence_percent numeric,
  milestone_notes text,
  created_at timestamptz not null default now()
);

create table public.check_ins (
  id uuid primary key default gen_random_uuid(),
  client_id uuid not null references public.clients(id) on delete cascade,
  submitted_at timestamptz not null default now(),
  energy int check (energy between 1 and 10),
  soreness int check (soreness between 1 and 10),
  sleep int check (sleep between 1 and 10),
  stress int check (stress between 1 and 10),
  motivation int check (motivation between 1 and 10),
  mood text,
  notes text,
  reviewed_at timestamptz,
  trainer_response text
);

create table public.messages (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  client_id uuid not null references public.clients(id) on delete cascade,
  sender_profile_id uuid references public.profiles(id) on delete set null,
  kind message_kind not null default 'message',
  body text not null,
  read_at timestamptz,
  created_at timestamptz not null default now()
);

create table public.resources (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  title text not null,
  description text,
  resource_type text not null,
  url text,
  content text,
  tags text[] not null default '{}',
  audience text not null default 'all',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.bulletin_posts (
  id uuid primary key default gen_random_uuid(),
  trainer_id uuid not null references public.trainers(id) on delete cascade,
  title text not null,
  body text not null,
  pinned boolean not null default false,
  status text not null default 'active' check (status in ('active', 'archived')),
  post_type text not null default 'announcement' check (post_type in ('announcement', 'session')),
  requires_rsvp boolean not null default false,
  session_starts_at timestamptz,
  session_location text,
  session_location_details jsonb,
  session_capacity int check (session_capacity is null or session_capacity > 0),
  reminder_enabled boolean not null default false,
  reminder_minutes_before int check (reminder_minutes_before is null or reminder_minutes_before > 0),
  reminder_audience text not null default 'attending' check (reminder_audience in ('attending', 'all')),
  reminder_trainer_enabled boolean not null default true,
  published_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.bulletin_rsvps (
  id uuid primary key default gen_random_uuid(),
  bulletin_post_id uuid not null references public.bulletin_posts(id) on delete cascade,
  client_id uuid not null references public.clients(id) on delete cascade,
  status text not null check (status in ('attending', 'not_attending')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (bulletin_post_id, client_id)
);

create table public.bulletin_reminder_dismissals (
  id uuid primary key default gen_random_uuid(),
  bulletin_post_id uuid not null references public.bulletin_posts(id) on delete cascade,
  profile_id uuid not null references public.profiles(id) on delete cascade,
  role app_role not null,
  reminder_key text not null,
  dismissed_at timestamptz not null default now(),
  unique (bulletin_post_id, profile_id, reminder_key)
);

create index clients_trainer_idx on public.clients(trainer_id, status);
create index exercises_trainer_idx on public.exercises(trainer_id, is_global);
create index workouts_plan_idx on public.workouts(training_plan_id);
create index plan_assignments_client_idx on public.plan_assignments(client_id, status);
create index workout_assignments_client_idx on public.workout_assignments(client_id, status);
create index workout_assignments_workout_idx on public.workout_assignments(workout_id, status);
create index workout_logs_client_idx on public.workout_logs(client_id, status);
create index client_sessions_client_idx on public.client_sessions(client_id, status, started_at desc);
create index trainer_appointments_trainer_idx on public.trainer_appointments(trainer_id, starts_at);
create index trainer_push_subscriptions_trainer_idx on public.trainer_push_subscriptions(trainer_id) where disabled_at is null;
create index trainer_push_reminder_deliveries_trainer_idx on public.trainer_push_reminder_deliveries(trainer_id, sent_at desc);
create index training_packages_trainer_idx on public.training_packages(trainer_id, status, created_at desc);
create index training_package_types_trainer_idx on public.training_package_types(trainer_id, active, created_at desc);
create index package_members_client_idx on public.training_package_members(client_id);
create index package_appointments_package_idx on public.package_appointments(training_package_id, started_at desc);
create index client_intakes_client_idx on public.client_intakes(client_id, completed_at desc);
create index check_ins_client_idx on public.check_ins(client_id, submitted_at desc);
create index messages_thread_idx on public.messages(trainer_id, client_id, created_at desc);

alter table public.profiles enable row level security;
alter table public.trainers enable row level security;
alter table public.clients enable row level security;
alter table public.exercises enable row level security;
alter table public.exercise_tags enable row level security;
alter table public.training_plans enable row level security;
alter table public.workouts enable row level security;
alter table public.workout_blocks enable row level security;
alter table public.workout_exercises enable row level security;
alter table public.plan_assignments enable row level security;
alter table public.workout_assignments enable row level security;
alter table public.workout_logs enable row level security;
alter table public.client_sessions enable row level security;
alter table public.trainer_appointments enable row level security;
alter table public.trainer_push_subscriptions enable row level security;
alter table public.trainer_push_reminder_deliveries enable row level security;
alter table public.training_packages enable row level security;
alter table public.training_package_types enable row level security;
alter table public.training_package_members enable row level security;
alter table public.package_appointments enable row level security;
alter table public.package_appointment_attendance enable row level security;
alter table public.client_intakes enable row level security;
alter table public.set_logs enable row level security;
alter table public.progress_entries enable row level security;
alter table public.check_ins enable row level security;
alter table public.messages enable row level security;
alter table public.resources enable row level security;
alter table public.bulletin_posts enable row level security;
alter table public.bulletin_rsvps enable row level security;
alter table public.bulletin_reminder_dismissals enable row level security;

create or replace function public.current_trainer_id()
returns uuid
language sql stable security definer
set search_path = public
as $$
  select id from public.trainers where profile_id = auth.uid()
$$;

create or replace function public.current_client_id()
returns uuid
language sql stable security definer
set search_path = public
as $$
  select id from public.clients where profile_id = auth.uid()
$$;

create policy "profiles self" on public.profiles for select using (id = auth.uid());
create policy "trainers own row" on public.trainers for all using (profile_id = auth.uid()) with check (profile_id = auth.uid());
create policy "clients trainer or self" on public.clients for select using (trainer_id = public.current_trainer_id() or id = public.current_client_id());
create policy "clients trainer writes" on public.clients for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "exercises trainer or global" on public.exercises for select using (is_global or trainer_id = public.current_trainer_id());
create policy "exercises trainer writes" on public.exercises for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "exercise tags visible" on public.exercise_tags for select using (exists (select 1 from public.exercises e where e.id = exercise_id and (e.is_global or e.trainer_id = public.current_trainer_id())));
create policy "exercise tags trainer writes" on public.exercise_tags for all using (exists (select 1 from public.exercises e where e.id = exercise_id and e.trainer_id = public.current_trainer_id())) with check (exists (select 1 from public.exercises e where e.id = exercise_id and e.trainer_id = public.current_trainer_id()));
create policy "plans trainer select" on public.training_plans for select using (trainer_id = public.current_trainer_id() or id in (select training_plan_id from public.plan_assignments where client_id = public.current_client_id()));
create policy "plans trainer writes" on public.training_plans for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "workouts visible" on public.workouts for select using (trainer_id = public.current_trainer_id() or training_plan_id in (select training_plan_id from public.plan_assignments where client_id = public.current_client_id()) or id in (select workout_id from public.workout_assignments where client_id = public.current_client_id() and status = 'active'));
create policy "workouts trainer writes" on public.workouts for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "blocks visible" on public.workout_blocks for select using (exists (select 1 from public.workouts w where w.id = workout_id and (w.trainer_id = public.current_trainer_id() or w.training_plan_id in (select training_plan_id from public.plan_assignments where client_id = public.current_client_id()) or w.id in (select workout_id from public.workout_assignments where client_id = public.current_client_id() and status = 'active'))));
create policy "blocks trainer writes" on public.workout_blocks for all using (exists (select 1 from public.workouts w where w.id = workout_id and w.trainer_id = public.current_trainer_id())) with check (exists (select 1 from public.workouts w where w.id = workout_id and w.trainer_id = public.current_trainer_id()));
create policy "workout exercises visible" on public.workout_exercises for select using (exists (select 1 from public.workout_blocks b join public.workouts w on w.id = b.workout_id where b.id = workout_block_id and (w.trainer_id = public.current_trainer_id() or w.training_plan_id in (select training_plan_id from public.plan_assignments where client_id = public.current_client_id()) or w.id in (select workout_id from public.workout_assignments where client_id = public.current_client_id() and status = 'active'))));
create policy "workout exercises trainer writes" on public.workout_exercises for all using (exists (select 1 from public.workout_blocks b join public.workouts w on w.id = b.workout_id where b.id = workout_block_id and w.trainer_id = public.current_trainer_id())) with check (exists (select 1 from public.workout_blocks b join public.workouts w on w.id = b.workout_id where b.id = workout_block_id and w.trainer_id = public.current_trainer_id()));
create policy "assignments visible" on public.plan_assignments for select using (client_id = public.current_client_id() or exists (select 1 from public.training_plans p where p.id = training_plan_id and p.trainer_id = public.current_trainer_id()));
create policy "workout assignments visible" on public.workout_assignments for select using (client_id = public.current_client_id() or exists (select 1 from public.workouts w where w.id = workout_id and w.trainer_id = public.current_trainer_id()));
create policy "workout assignments trainer writes" on public.workout_assignments for all using (exists (select 1 from public.workouts w where w.id = workout_id and w.trainer_id = public.current_trainer_id())) with check (assigned_by_trainer_id = public.current_trainer_id() and exists (select 1 from public.workouts w where w.id = workout_id and w.trainer_id = public.current_trainer_id()) and exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id()));
create policy "logs client trainer visible" on public.workout_logs for select using (client_id = public.current_client_id() or exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id()));
create policy "logs client writes own" on public.workout_logs for all using (client_id = public.current_client_id()) with check (client_id = public.current_client_id());
create policy "client sessions visible" on public.client_sessions for select using (client_id = public.current_client_id() or exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id()));
create policy "client sessions trainer writes" on public.client_sessions for all using (exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id())) with check (exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id()));
create policy "client sessions client starts own" on public.client_sessions for insert with check (client_id = public.current_client_id() and created_by = 'client');
create policy "trainer appointments visible" on public.trainer_appointments for select using (trainer_id = public.current_trainer_id() or client_id = public.current_client_id());
create policy "trainer appointments trainer writes" on public.trainer_appointments for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "trainer push subscriptions own row" on public.trainer_push_subscriptions for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "trainer push deliveries own row" on public.trainer_push_reminder_deliveries for select using (trainer_id = public.current_trainer_id());

create or replace function public.package_belongs_to_current_trainer(package_id uuid)
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (select 1 from public.training_packages tp where tp.id = package_id and tp.trainer_id = public.current_trainer_id())
$$;

create or replace function public.package_visible_to_current_client(package_id uuid)
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (select 1 from public.training_package_members tpm where tpm.training_package_id = package_id and tpm.client_id = public.current_client_id())
$$;

create or replace function public.package_appointment_visible_to_current_user(appointment_id uuid)
returns boolean
language sql stable security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.package_appointments pa
    join public.training_packages tp on tp.id = pa.training_package_id
    where pa.id = appointment_id
      and (
        tp.trainer_id = public.current_trainer_id()
        or exists (select 1 from public.training_package_members tpm where tpm.training_package_id = tp.id and tpm.client_id = public.current_client_id())
      )
  )
$$;

create policy "training packages visible" on public.training_packages for select using (trainer_id = public.current_trainer_id() or public.package_visible_to_current_client(id));
create policy "training packages trainer writes" on public.training_packages for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "training package types visible" on public.training_package_types for select using (trainer_id = public.current_trainer_id());
create policy "training package types trainer writes" on public.training_package_types for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "package members visible" on public.training_package_members for select using (public.package_belongs_to_current_trainer(training_package_id) or client_id = public.current_client_id());
create policy "package members trainer writes" on public.training_package_members for all using (public.package_belongs_to_current_trainer(training_package_id)) with check (public.package_belongs_to_current_trainer(training_package_id));
create policy "package appointments visible" on public.package_appointments for select using (public.package_belongs_to_current_trainer(training_package_id) or public.package_visible_to_current_client(training_package_id));
create policy "package appointments trainer writes" on public.package_appointments for all using (public.package_belongs_to_current_trainer(training_package_id)) with check (public.package_belongs_to_current_trainer(training_package_id));
create policy "package attendance visible" on public.package_appointment_attendance for select using (public.package_appointment_visible_to_current_user(package_appointment_id));
create policy "package attendance trainer writes" on public.package_appointment_attendance for all using (exists (select 1 from public.package_appointments pa where pa.id = package_appointment_id and public.package_belongs_to_current_trainer(pa.training_package_id))) with check (exists (select 1 from public.package_appointments pa where pa.id = package_appointment_id and public.package_belongs_to_current_trainer(pa.training_package_id)));
create policy "client intakes visible" on public.client_intakes for select using (client_id = public.current_client_id() or exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id()));
create policy "client intakes client writes own" on public.client_intakes for all using (client_id = public.current_client_id()) with check (client_id = public.current_client_id());
create policy "set logs visible" on public.set_logs for select using (exists (select 1 from public.workout_logs wl where wl.id = workout_log_id and (wl.client_id = public.current_client_id() or exists (select 1 from public.clients c where c.id = wl.client_id and c.trainer_id = public.current_trainer_id()))));
create policy "set logs client writes" on public.set_logs for all using (exists (select 1 from public.workout_logs wl where wl.id = workout_log_id and wl.client_id = public.current_client_id())) with check (exists (select 1 from public.workout_logs wl where wl.id = workout_log_id and wl.client_id = public.current_client_id()));
create policy "progress visible" on public.progress_entries for select using (client_id = public.current_client_id() or exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id()));
create policy "checkins visible" on public.check_ins for select using (client_id = public.current_client_id() or exists (select 1 from public.clients c where c.id = client_id and c.trainer_id = public.current_trainer_id()));
create policy "checkins client insert" on public.check_ins for insert with check (client_id = public.current_client_id());
create policy "messages visible" on public.messages for select using (client_id = public.current_client_id() or trainer_id = public.current_trainer_id());
create policy "messages participants write" on public.messages for insert with check (client_id = public.current_client_id() or trainer_id = public.current_trainer_id());
create policy "messages clients mark trainer messages read" on public.messages for update using (client_id = public.current_client_id() and kind = 'message' and sender_profile_id is distinct from auth.uid()) with check (client_id = public.current_client_id() and kind = 'message' and sender_profile_id is distinct from auth.uid());
create policy "messages trainers mark client messages read" on public.messages for update using (trainer_id = public.current_trainer_id() and kind = 'message' and sender_profile_id is distinct from auth.uid()) with check (trainer_id = public.current_trainer_id() and kind = 'message' and sender_profile_id is distinct from auth.uid());
create policy "resources visible" on public.resources for select using (trainer_id = public.current_trainer_id() or exists (select 1 from public.clients c where c.trainer_id = resources.trainer_id and c.id = public.current_client_id()));
create policy "resources trainer writes" on public.resources for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "bulletins visible" on public.bulletin_posts for select using (trainer_id = public.current_trainer_id() or exists (select 1 from public.clients c where c.trainer_id = bulletin_posts.trainer_id and c.id = public.current_client_id()));
create policy "bulletins trainer writes" on public.bulletin_posts for all using (trainer_id = public.current_trainer_id()) with check (trainer_id = public.current_trainer_id());
create policy "bulletin rsvps visible" on public.bulletin_rsvps for select using (
  client_id = public.current_client_id()
  or exists (
    select 1
    from public.bulletin_posts bp
    where bp.id = bulletin_post_id
      and bp.trainer_id = public.current_trainer_id()
  )
);
create policy "bulletin rsvps client writes" on public.bulletin_rsvps for all using (client_id = public.current_client_id()) with check (client_id = public.current_client_id());
create policy "bulletin reminder dismissals visible" on public.bulletin_reminder_dismissals for select using (profile_id = auth.uid());
create policy "bulletin reminder dismissals write own" on public.bulletin_reminder_dismissals for all using (profile_id = auth.uid()) with check (profile_id = auth.uid());

-- Demo domain seed with deterministic ids for local Supabase projects.
insert into public.exercises (id, name, category, muscle_groups, equipment, movement_pattern, difficulty, instructions, coaching_cues, mistakes_to_avoid, substitutions, demo_url, is_global)
values
  ('00000000-0000-0000-0000-000000000101', 'Goblet Squat', 'Strength', array['Quads','Glutes','Core'], array['Dumbbell','Kettlebell'], 'Squat', 'beginner', 'Hold the weight high against the chest, sit between the hips, and drive the floor away.', array['Ribs stacked over pelvis','Knees track over mid-foot'], array['Collapsing knees','Rushing the bottom'], array['Box squat','Front squat'], 'https://images.unsplash.com/photo-1532029837206-abbe2b7620e3', true),
  ('00000000-0000-0000-0000-000000000102', 'Romanian Deadlift', 'Strength', array['Hamstrings','Glutes','Back'], array['Barbell','Dumbbells'], 'Hinge', 'intermediate', 'Soften your knees, push your hips back, keep the load close, and squeeze your glutes as you stand tall.', array['Reach hips to the wall','Armpits tight'], array['Squatting the hinge','Load drifting forward'], array['Kickstand RDL','Hip thrust'], 'https://images.unsplash.com/photo-1605296867304-46d5465a13f1', true),
  ('00000000-0000-0000-0000-000000000201', 'World''s Greatest Stretch', 'Warm Up', array['Hips','Hamstrings','T-Spine'], array['Mat'], 'Mobility', 'beginner', 'Step into a long lunge, place both hands inside the front foot, rotate the chest toward the front leg, then switch sides.', array['Long spine','Back leg active','Rotate through the upper back'], array['Rushing the rotation','Letting the front knee collapse','Holding breath'], array['Half-kneeling hip flexor stretch','Runner lunge reach','T-spine open book'], 'https://images.unsplash.com/photo-1518611012118-696072aa579a', true),
  ('00000000-0000-0000-0000-000000000202', 'Glute Bridge March', 'Warm Up', array['Glutes','Hamstrings','Core'], array['Mat'], 'Activation', 'beginner', 'Hold a bridge position, keep your ribs down, and alternate lifting one knee without letting your pelvis shift.', array['Level hips','Push through the heel','Quiet ribs'], array['Overarching the back','Dropping the hips','Moving too fast'], array['Glute bridge hold','Mini-band bridge','Dead bug'], 'https://images.unsplash.com/photo-1518611012118-696072aa579a', true),
  ('00000000-0000-0000-0000-000000000203', 'Cat-Cow to T-Spine Reach', 'Warm Up', array['T-Spine','Shoulders','Core'], array['Mat'], 'Mobility', 'beginner', 'Move through a controlled cat-cow, then thread one arm under the body and rotate open toward the ceiling.', array['Move segment by segment','Exhale into the reach','Keep hips stacked over knees'], array['Forcing range','Shrugging','Shifting hips side to side'], array['Open book rotation','Quadruped reach','Child''s pose reach'], 'https://images.unsplash.com/photo-1518611012118-696072aa579a', true),
  ('00000000-0000-0000-0000-000000000204', 'Couch Stretch Breathing', 'Cool Down', array['Hip Flexors','Quads'], array['Bench','Wall'], 'Stretch', 'beginner', 'Set the back knee near a wall or bench, tuck the pelvis gently, and breathe slowly while keeping the ribs stacked.', array['Glute lightly on','Slow nasal inhale','Long exhale'], array['Arching the low back','Forcing the knee angle','Holding breath'], array['Half-kneeling hip flexor stretch','Side-lying quad stretch','90/90 hip switch'], 'https://images.unsplash.com/photo-1518611012118-696072aa579a', true),
  ('00000000-0000-0000-0000-000000000205', 'Child''s Pose Lat Reach', 'Cool Down', array['Lats','T-Spine','Shoulders'], array['Mat'], 'Stretch', 'beginner', 'Sit your hips back, walk both hands to one side, and breathe into your outer ribs before switching sides.', array['Heavy hips','Reach long','Breathe into the side body'], array['Shrugging','Collapsing through the shoulders','Rushing the hold'], array['Bench lat stretch','Open book rotation','Thread the needle'], 'https://images.unsplash.com/photo-1518611012118-696072aa579a', true),
  ('00000000-0000-0000-0000-000000000206', 'Supine Hamstring Floss', 'Cool Down', array['Hamstrings','Calves'], array['Strap','Mat'], 'Mobility', 'beginner', 'Lie on your back, hold one leg with a strap or hands, and slowly bend and straighten the knee through a comfortable range.', array['Keep pelvis heavy','Move smoothly','Stop before nerve tension'], array['Pulling aggressively','Locking the knee hard','Lifting the hips'], array['Wall hamstring stretch','Calf stretch','90/90 breathing'], 'https://images.unsplash.com/photo-1518611012118-696072aa579a', true)
on conflict (id) do nothing;
