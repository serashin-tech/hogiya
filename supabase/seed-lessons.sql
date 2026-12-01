-- 가상 수업 기록 6줄. users의 email로 교사를 찾아 teacher_id와 grade를 채운다.
-- 이메일은 실습 1 가상 사용자 시드와 같아야 한다. SQL Editor(postgres 역할)에서 실행한다.
insert into public.lessons (teacher_id, grade, title, taught_on) select id, grade, '1학년 국어: 받침 있는 글자 읽기', date '2026-12-01' from public.users where email = 'g1-a@example.kr';
insert into public.lessons (teacher_id, grade, title, taught_on) select id, grade, '1학년 수학: 10까지의 수 모으기', date '2026-12-01' from public.users where email = 'g1-b@example.kr';
insert into public.lessons (teacher_id, grade, title, taught_on) select id, grade, '1학년 통합: 우리 학교 둘러보기', date '2026-12-01' from public.users where email = 'g1-c@example.kr';
insert into public.lessons (teacher_id, grade, title, taught_on) select id, grade, '2학년 국어: 인물의 마음 짐작하기', date '2026-11-30' from public.users where email = 'g2-a@example.kr';
insert into public.lessons (teacher_id, grade, title, taught_on) select id, grade, '2학년 수학: 세 자리 수 비교', date '2026-12-01' from public.users where email = 'g2-a@example.kr';
insert into public.lessons (teacher_id, grade, title, taught_on) select id, grade, '2학년 통합: 겨울 놀이 계획', date '2026-12-02' from public.users where email = 'g2-a@example.kr';
