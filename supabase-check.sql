-- 在 Supabase SQL Editor 中运行，用于核对现有设置（只读检查）
select
  schemaname, tablename, rowsecurity
from pg_tables
where schemaname = 'public'
  and tablename in ('questions', 'episodes');

select
  tablename, policyname, roles, cmd, qual, with_check
from pg_policies
where schemaname = 'public'
  and tablename in ('questions', 'episodes')
order by tablename, policyname;
