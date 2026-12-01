-- 호기 사용자 표 (lab-supabase-tables 정답)
-- id는 시스템용 번호(uuid), user_code는 분석·표시용 가명 번호(U0000001 형식)다.
-- name, email은 실명 칸이라 분석에 넘기지 않는다.

create sequence if not exists public.user_code_seq;

create table public.users (
  id uuid primary key default gen_random_uuid(),
  auth_id uuid unique references auth.users (id),
  user_code text unique not null default 'U' || lpad(nextval('public.user_code_seq')::text, 7, '0'),
  name text not null,
  email text unique not null,
  role text not null check (role in ('teacher', 'student', 'it_admin')),
  position text check (position in ('교장', '주임', '교사')),
  grade int,
  created_at timestamptz not null default now()
);

-- SQL로 만든 표는 RLS가 꺼진 채 생긴다. 정책은 실습 2에서 만든다.
alter table public.users enable row level security;
