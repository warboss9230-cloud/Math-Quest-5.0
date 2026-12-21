-- Math Quest 5.0 starter schema
-- Run in Supabase SQL Editor on a new project.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null default 'Player',
 selected_level text not null default 'Nursery',
 avatar text not null default '🐼',
 created_at timestamptz not null default now()
);
create table if not exists public.game_progress (
 user_id uuid primary key references auth.users(id) on delete cascade,
 xp integer not null default 0 check (xp >= 0),
 coins integer not null default 100 check (coins >= 0),
 trophies integer not null default 0 check (trophies >= 0),
 best_score integer not null default 0 check (best_score >= 0),
 matches integer not null default 0 check (matches >= 0),
 updated_at timestamptz not null default now()
);
create table if not exists public.questions (
 id bigint generated always as identity primary key,
 class_level text not null,
 question text not null,
 options jsonb not null,
 correct_answer text not null,
 explanation text not null default '',
 active boolean not null default true
);
create table if not exists public.study_books (
 id bigint generated always as identity primary key,
 class_level text not null,
 title text not null,
 description text not null default '',
 cover_url text not null default '',
 published boolean not null default false
);
create table if not exists public.book_chapters (
 id bigint generated always as identity primary key,
 book_id bigint not null references public.study_books(id) on delete cascade,
 chapter_number integer not null,
 title text not null,
 content jsonb not null default '{}'::jsonb,
 unique(book_id,chapter_number)
);
create table if not exists public.lesson_progress (
 user_id uuid not null references auth.users(id) on delete cascade,
 chapter_id bigint not null references public.book_chapters(id) on delete cascade,
 completed boolean not null default false,
 updated_at timestamptz not null default now(),
 primary key(user_id,chapter_id)
);
create table if not exists public.leaderboard (
 user_id uuid primary key references auth.users(id) on delete cascade,
 display_name text not null default 'Player',
 total_xp integer not null default 0,
 best_score integer not null default 0,
 updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.game_progress enable row level security;
alter table public.questions enable row level security;
alter table public.study_books enable row level security;
alter table public.book_chapters enable row level security;
alter table public.lesson_progress enable row level security;
alter table public.leaderboard enable row level security;
create policy "Users read own profile" on public.profiles for select to authenticated using (id = (select auth.uid()));
create policy "Users update own profile" on public.profiles for update to authenticated using (id = (select auth.uid())) with check (id = (select auth.uid()));
create policy "Users read own progress" on public.game_progress for select to authenticated using (user_id = (select auth.uid()));
create policy "Users update own progress" on public.game_progress for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "Users insert own progress" on public.game_progress for insert to authenticated with check (user_id = (select auth.uid()));
create policy "Read active questions" on public.questions for select to authenticated using (active = true);
create policy "Read published books" on public.study_books for select to authenticated using (published = true);
create policy "Read chapters of published books" on public.book_chapters for select to authenticated using (exists(select 1 from public.study_books b where b.id=book_id and b.published=true));
create policy "Users manage own lesson progress" on public.lesson_progress for all to authenticated using (user_id=(select auth.uid())) with check (user_id=(select auth.uid()));
create policy "Read leaderboard" on public.leaderboard for select to authenticated using (true);
-- IMPORTANT: Admin write policies, secure score RPCs and parent-child permissions
-- should be added only after setting up a trusted admin role and server-side validation.
