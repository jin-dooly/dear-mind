-- 무료 플랜 일시정지 방지용 함수: keep-alive 워크플로가 매일 호출함
-- 현재 시각만 돌려주고 테이블은 읽지 않으므로, 익명 사용자에게 열어도 기록 데이터는 노출되지 않음
create function public.keep_alive()
returns timestamptz
language sql
stable
security invoker
set search_path = ''
as $$
  select now();
$$;

revoke all on function public.keep_alive() from public, authenticated;
grant execute on function public.keep_alive() to anon;
