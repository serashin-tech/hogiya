-- 학교 권한: 수업 기록 표, 내 정보 함수, 읽기 정책
-- 전제: 실습 1의 public.users(id, auth_id, user_code, name, email, role, position, grade, created_at)

-- 1. 수업 기록 표
create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  teacher_id uuid not null references public.users(id),
  grade int not null,
  title text not null,
  taught_on date not null,
  created_at timestamptz not null default now()
);

-- 2. RLS 켜기 (users는 실습 1에서 빠졌어도 여기서 켜짐)
alter table public.users enable row level security;
alter table public.lessons enable row level security;

-- 3. 지금 로그인한 사람의 정보. 정책 안에서 users를 직접 조회하면 재귀 오류가 날 수 있어 함수로 뺀다.
create or replace function public.my_user_id()
returns uuid
language sql
stable
security definer
set search_path = ''
as $$
  select u.id from public.users u where u.auth_id = auth.uid()
$$;

create or replace function public.my_role()
returns text
language sql
stable
security definer
set search_path = ''
as $$
  select u.role from public.users u where u.auth_id = auth.uid()
$$;

create or replace function public.my_position()
returns text
language sql
stable
security definer
set search_path = ''
as $$
  select u.position from public.users u where u.auth_id = auth.uid()
$$;

create or replace function public.my_grade()
returns int
language sql
stable
security definer
set search_path = ''
as $$
  select u.grade from public.users u where u.auth_id = auth.uid()
$$;

grant execute on function public.my_user_id(), public.my_role(), public.my_position(), public.my_grade() to authenticated;

-- 4. 읽기 정책
-- 역할(Profile): 사용자 표는 IT 관리자만
create policy "users_select_it_admin" on public.users
  for select to authenticated
  using (public.my_role() = 'it_admin');

-- 위계(Hierarchy): 본인 줄, 같은 학년 주임, 교장. IT 관리자는 어느 조건에도 맞지 않아 0줄(최소 권한)
create policy "lessons_select_scope" on public.lessons
  for select to authenticated
  using (
    teacher_id = public.my_user_id()
    or (public.my_position() = '주임' and grade = public.my_grade())
    or public.my_position() = '교장'
  );
