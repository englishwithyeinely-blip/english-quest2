-- English Quest student progress storage
-- Run this in Supabase SQL Editor after creating your project.
-- Row Level Security ensures each signed-in student can access only their own record.

create table if not exists public.student_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  course_progress jsonb not null default '{}'::jsonb,
  game_progress jsonb not null default '{}'::jsonb,
  total_points integer not null default 0 check (total_points >= 0),
  best_score integer not null default 0 check (best_score >= 0),
  updated_at timestamptz not null default now()
);

alter table public.student_progress enable row level security;

drop policy if exists "Students can read their own progress" on public.student_progress;
create policy "Students can read their own progress"
  on public.student_progress for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Students can create their own progress" on public.student_progress;
create policy "Students can create their own progress"
  on public.student_progress for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Students can update their own progress" on public.student_progress;
create policy "Students can update their own progress"
  on public.student_progress for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create or replace function public.set_student_progress_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists student_progress_updated_at on public.student_progress;
create trigger student_progress_updated_at
before update on public.student_progress
for each row execute function public.set_student_progress_updated_at();

grant select, insert, update on public.student_progress to authenticated;
