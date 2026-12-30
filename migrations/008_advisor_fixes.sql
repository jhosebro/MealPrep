-- Migration 008: correcciones del Security Advisor de Supabase (issue #1). Idempotente.

-- 0011 function_search_path_mutable: fija el search_path (now() vive en pg_catalog, que siempre se resuelve).
ALTER FUNCTION public.update_updated_at() SET search_path = '';

-- 0028/0029: rls_auto_enable() es la función del event trigger ensure_rls. Ningún cliente debe llamarla por /rpc.
-- El event trigger sigue disparándose: los permisos de EXECUTE no aplican a funciones de trigger.
REVOKE ALL ON FUNCTION public.rls_auto_enable() FROM PUBLIC, anon, authenticated;

-- delete_my_account() sigue ejecutable por authenticated a propósito (migración 006): borra solo la cuenta de auth.uid().
