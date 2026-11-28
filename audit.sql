-- Audit en lecture seule : examiner les résultats avant publication.
SELECT c.relname, c.relrowsecurity FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace WHERE n.nspname='public' AND c.relkind='r';
SELECT tablename, policyname, roles, cmd, qual, with_check FROM pg_policies WHERE schemaname='public';
SELECT c.relname, has_table_privilege('anon',c.oid,'SELECT') AS anon_read, has_table_privilege('authenticated',c.oid,'INSERT,UPDATE,DELETE') AS authenticated_write FROM pg_class c JOIN pg_namespace n ON n.oid=c.relnamespace WHERE n.nspname='public' AND c.relkind IN ('r','v');
SELECT p.oid::regprocedure AS function_name, p.prosecdef AS security_definer, has_function_privilege('anon',p.oid,'EXECUTE') AS anon_execute, has_function_privilege('authenticated',p.oid,'EXECUTE') AS authenticated_execute FROM pg_proc p JOIN pg_namespace n ON n.oid=p.pronamespace WHERE n.nspname='public';
