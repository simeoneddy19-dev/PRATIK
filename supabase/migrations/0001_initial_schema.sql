-- PRATIK initial schema. Apply in a dedicated Supabase project after review.
create extension if not exists pgcrypto;
create type public.app_role as enum ('student','teacher','admin');
create type public.course_status as enum ('draft','pending_review','published','suspended');
create type public.payment_status as enum ('pending','approved','rejected','more_info');
create type public.question_type as enum ('multiple_choice','true_false','short_text','numeric','fill_blank','matching','ordering','accounting_table','manual');
create table public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null,
 avatar_url text,
 locale text not null default 'fr' check (locale in ('fr','ht','en')),
 role public.app_role not null default 'student',
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table public.subjects (
 id uuid primary key default gen_random_uuid(),
 name text not null unique,
 slug text not null unique,
 created_at timestamptz not null default now()
);
create table public.courses (
 id uuid primary key default gen_random_uuid(),
 teacher_id uuid not null references public.profiles(id),
 subject_id uuid references public.subjects(id),
 title text not null,
 slug text not null unique,
 description text not null default '',
 banner_path text,
 price numeric(12,2) not null default 0 check (price >= 0),
 currency char(3) not null default 'HTG',
 status public.course_status not null default 'draft',
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table public.chapters (
 id uuid primary key default gen_random_uuid(),
 course_id uuid not null references public.courses(id) on delete cascade,
 title text not null,
 position int not null default 0,
 content jsonb not null default '{}'::jsonb
);
create table public.activities (
 id uuid primary key default gen_random_uuid(),
 chapter_id uuid not null references public.chapters(id) on delete cascade,
 title text not null,
 kind text not null check(kind in ('practice','quiz','exam','challenge')),
 duration_seconds int check(duration_seconds is null or duration_seconds > 0),
 published boolean not null default false
);
create table public.questions (
 id uuid primary key default gen_random_uuid(),
 activity_id uuid not null references public.activities(id) on delete cascade,
 question_type public.question_type not null,
 prompt jsonb not null,
 answer_key jsonb,
 grading_options jsonb not null default '{}'::jsonb,
 points numeric(8,2) not null default 1 check(points >= 0),
 position int not null default 0
);
create table public.attempts (
 id uuid primary key default gen_random_uuid(),
 activity_id uuid not null references public.activities(id),
 student_id uuid not null references public.profiles(id),
 responses jsonb not null default '{}'::jsonb,
 score numeric(10,2),
 max_score numeric(10,2),
 submitted_at timestamptz,
 graded_at timestamptz,
 created_at timestamptz not null default now()
);
create table public.payment_requests (
 id uuid primary key default gen_random_uuid(),
 student_id uuid not null references public.profiles(id),
 course_id uuid not null references public.courses(id),
 amount numeric(12,2) not null check(amount > 0),
 currency char(3) not null default 'HTG',
 transaction_reference text not null,
 proof_path text,
 status public.payment_status not null default 'pending',
 reviewed_by uuid references public.profiles(id),
 reviewed_at timestamptz,
 reviewer_note text,
 created_at timestamptz not null default now()
);
create table public.entitlements (
 id uuid primary key default gen_random_uuid(),
 student_id uuid not null references public.profiles(id),
 course_id uuid not null references public.courses(id),
 payment_request_id uuid unique references public.payment_requests(id),
 starts_at timestamptz not null default now(),
 expires_at timestamptz not null,
 revoked_at timestamptz,
 created_at timestamptz not null default now(),
 check(expires_at > starts_at)
);
create table public.teacher_commissions (
 id uuid primary key default gen_random_uuid(),
 teacher_id uuid not null references public.profiles(id),
 rate numeric(5,4) not null check(rate >= 0 and rate <= 1),
 effective_from timestamptz not null default now(),
 effective_until timestamptz
);
create table public.points_transactions (
 id uuid primary key default gen_random_uuid(),
 student_id uuid not null references public.profiles(id),
 points int not null,
 reason text not null,
 source_id uuid,
 created_at timestamptz not null default now()
);
create table public.badges (
 id uuid primary key default gen_random_uuid(),
 name text not null unique,
 description text not null,
 icon_key text
);
create table public.student_badges (
 student_id uuid not null references public.profiles(id),
 badge_id uuid not null references public.badges(id),
 awarded_at timestamptz not null default now(),
 primary key(student_id,badge_id)
);
create table public.competitions (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 subject_id uuid references public.subjects(id),
 starts_at timestamptz not null,
 ends_at timestamptz not null,
 status text not null default 'draft' check(status in ('draft','open','live','closed')),
 created_by uuid references public.profiles(id),
 check(ends_at > starts_at)
);
create table public.competition_participants (
 competition_id uuid not null references public.competitions(id) on delete cascade,
 student_id uuid not null references public.profiles(id),
 score numeric(10,2) not null default 0,
 submitted_at timestamptz,
 primary key(competition_id,student_id)
);
create table public.duels (
 id uuid primary key default gen_random_uuid(),
 status text not null default 'invited' check(status in ('invited','accepted','running','completed','cancelled')),
 created_at timestamptz not null default now()
);
create table public.duel_participants (
 duel_id uuid not null references public.duels(id) on delete cascade,
 student_id uuid not null references public.profiles(id),
 status text not null default 'invited',
 score numeric(10,2),
 primary key(duel_id,student_id)
);
create table public.notifications (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references public.profiles(id),
 title text not null,
 body text not null,
 read_at timestamptz,
 created_at timestamptz not null default now()
);
create table public.audit_logs (
 id uuid primary key default gen_random_uuid(),
 actor_id uuid references public.profiles(id),
 action text not null,
 entity_type text not null,
 entity_id uuid,
 details jsonb not null default '{}'::jsonb,
 created_at timestamptz not null default now()
);
create index courses_status_subject_idx on public.courses(status,subject_id);
create index courses_teacher_idx on public.courses(teacher_id);
create index attempts_student_idx on public.attempts(student_id,created_at desc);
create index payments_status_idx on public.payment_requests(status,created_at);
create index entitlements_student_course_idx on public.entitlements(student_id,course_id,expires_at);
create index notifications_user_idx on public.notifications(user_id,created_at desc);

-- Role helper uses the profile table. Role changes should only be made by a trusted admin workflow.
create or replace function public.current_role() returns public.app_role
language sql stable security definer set search_path=public
as $$ select role from public.profiles where id=auth.uid() $$;
alter table public.profiles enable row level security;
alter table public.subjects enable row level security;
alter table public.courses enable row level security;
alter table public.chapters enable row level security;
alter table public.activities enable row level security;
alter table public.questions enable row level security;
alter table public.attempts enable row level security;
alter table public.payment_requests enable row level security;
alter table public.entitlements enable row level security;
alter table public.teacher_commissions enable row level security;
alter table public.points_transactions enable row level security;
alter table public.badges enable row level security;
alter table public.student_badges enable row level security;
alter table public.competitions enable row level security;
alter table public.competition_participants enable row level security;
alter table public.duels enable row level security;
alter table public.duel_participants enable row level security;
alter table public.notifications enable row level security;
alter table public.audit_logs enable row level security;

create policy "profiles select own or admin" on public.profiles for select using (id=auth.uid() or public.current_role()='admin');
create policy "profiles update own" on public.profiles for update using (id=auth.uid()) with check (id=auth.uid());
create policy "subjects readable" on public.subjects for select using (true);
create policy "subjects admin write" on public.subjects for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "published courses public, owners/admin all" on public.courses for select using (status='published' or teacher_id=auth.uid() or public.current_role()='admin');
create policy "teacher insert own course" on public.courses for insert with check (teacher_id=auth.uid() and public.current_role()='teacher');
create policy "teacher update own draft" on public.courses for update using (teacher_id=auth.uid() and public.current_role()='teacher' and status in ('draft','pending_review')) with check (teacher_id=auth.uid());
create policy "admin manage courses" on public.courses for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "chapters course owner/admin/read enrolled" on public.chapters for select using (
 exists(select 1 from public.courses c where c.id=course_id and (c.teacher_id=auth.uid() or c.status='published' and exists(select 1 from public.entitlements e where e.student_id=auth.uid() and e.course_id=c.id and e.revoked_at is null and e.expires_at>now()) or public.current_role()='admin'))
);
create policy "chapter teacher owner manage" on public.chapters for all using (exists(select 1 from public.courses c where c.id=course_id and c.teacher_id=auth.uid()) and public.current_role()='teacher') with check (exists(select 1 from public.courses c where c.id=course_id and c.teacher_id=auth.uid()) and public.current_role()='teacher');
create policy "activities readable by owner/admin/enrolled" on public.activities for select using (exists(select 1 from public.chapters ch join public.courses c on c.id=ch.course_id where ch.id=chapter_id and (c.teacher_id=auth.uid() or public.current_role()='admin' or exists(select 1 from public.entitlements e where e.student_id=auth.uid() and e.course_id=c.id and e.revoked_at is null and e.expires_at>now()))));
create policy "activity teacher owner manage" on public.activities for all using (exists(select 1 from public.chapters ch join public.courses c on c.id=ch.course_id where ch.id=chapter_id and c.teacher_id=auth.uid()) and public.current_role()='teacher') with check (exists(select 1 from public.chapters ch join public.courses c on c.id=ch.course_id where ch.id=chapter_id and c.teacher_id=auth.uid()) and public.current_role()='teacher');
create policy "questions readable for authorized activity" on public.questions for select using (exists(select 1 from public.activities a join public.chapters ch on ch.id=a.chapter_id join public.courses c on c.id=ch.course_id where a.id=activity_id and (c.teacher_id=auth.uid() or public.current_role()='admin' or exists(select 1 from public.entitlements e where e.student_id=auth.uid() and e.course_id=c.id and e.revoked_at is null and e.expires_at>now()))));
create policy "question teacher owner manage" on public.questions for all using (exists(select 1 from public.activities a join public.chapters ch on ch.id=a.chapter_id join public.courses c on c.id=ch.course_id where a.id=activity_id and c.teacher_id=auth.uid()) and public.current_role()='teacher') with check (exists(select 1 from public.activities a join public.chapters ch on ch.id=a.chapter_id join public.courses c on c.id=ch.course_id where a.id=activity_id and c.teacher_id=auth.uid()) and public.current_role()='teacher');
create policy "attempts own or teacher/admin" on public.attempts for select using (student_id=auth.uid() or public.current_role()='admin' or exists(select 1 from public.activities a join public.chapters ch on ch.id=a.chapter_id join public.courses c on c.id=ch.course_id where a.id=activity_id and c.teacher_id=auth.uid()));
create policy "attempt student insert own" on public.attempts for insert with check (student_id=auth.uid() and public.current_role()='student');
create policy "attempt student update own pending" on public.attempts for update using (student_id=auth.uid() and submitted_at is null) with check (student_id=auth.uid());
create policy "payments own read/insert" on public.payment_requests for select using (student_id=auth.uid() or public.current_role()='admin');
create policy "student payment request own" on public.payment_requests for insert with check (student_id=auth.uid() and public.current_role()='student');
create policy "admin payment review" on public.payment_requests for update using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "entitlements own/admin read" on public.entitlements for select using (student_id=auth.uid() or public.current_role()='admin');
create policy "entitlement admin only" on public.entitlements for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "commission teacher/admin read" on public.teacher_commissions for select using (teacher_id=auth.uid() or public.current_role()='admin');
create policy "commission admin manage" on public.teacher_commissions for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "points own/admin read" on public.points_transactions for select using (student_id=auth.uid() or public.current_role()='admin');
create policy "points admin write" on public.points_transactions for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "badges readable" on public.badges for select using (true);
create policy "badges admin manage" on public.badges for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "student badges own/admin" on public.student_badges for select using (student_id=auth.uid() or public.current_role()='admin');
create policy "student badges admin award" on public.student_badges for insert with check (public.current_role()='admin');
create policy "competition public read" on public.competitions for select using (status in ('open','live','closed') or created_by=auth.uid() or public.current_role()='admin');
create policy "competition admin manage" on public.competitions for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "competition participant read" on public.competition_participants for select using (student_id=auth.uid() or public.current_role()='admin');
create policy "competition student join" on public.competition_participants for insert with check (student_id=auth.uid() and public.current_role()='student');
create policy "duel participant access" on public.duel_participants for select using (student_id=auth.uid() or public.current_role()='admin');
create policy "duel own invite insert" on public.duel_participants for insert with check (student_id=auth.uid());
create policy "duels admin manage" on public.duels for all using (public.current_role()='admin') with check (public.current_role()='admin');
create policy "notifications own" on public.notifications for select using (user_id=auth.uid());
create policy "notifications own update" on public.notifications for update using (user_id=auth.uid()) with check (user_id=auth.uid());
create policy "audit admin read" on public.audit_logs for select using (public.current_role()='admin');
-- Important: payment approval, access grants, points issuance and role elevation must be implemented as trusted server-side functions.
-- Do not deploy this migration to production before an independent RLS/security review.
