-- 복성초등학교 가상 사용자 7명. 이름은 모두 가명이고 이메일은 @example.kr만 쓴다.
-- 실행: Supabase 대시보드 > SQL Editor > New query에 전체를 붙여 넣고 Run.
-- id, user_code, created_at은 표의 기본값이 채우므로 넣지 않는다.
-- auth_id는 실습 2에서 테스트 계정과 이을 때 채운다.
insert into public.users (name, email, role, position, grade) values
  ('박하늘', 'principal@example.kr', 'teacher',  '교장', null),
  ('김나래', 'g1-head@example.kr',   'teacher',  '주임', 1),
  ('이도윤', 'g1-a@example.kr',      'teacher',  '교사', 1),
  ('최서진', 'g1-b@example.kr',      'teacher',  '교사', 1),
  ('정우주', 'g1-c@example.kr',      'teacher',  '교사', 1),
  ('한가람', 'g2-a@example.kr',      'teacher',  '교사', 2),
  ('윤보미', 'it-admin@example.kr',  'it_admin', null,   null);
