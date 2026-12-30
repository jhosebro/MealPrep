-- Migration 007: Retención de cuentas inactivas (ISO 27701 7.4.7, issue #4)
-- Política: se borran las cuentas sin actividad durante 24 meses.
-- Idempotente: se puede ejecutar varias veces. Requiere la extensión pg_cron (Supabase: Database → Extensions).

-- 1. Lógica de borrado compartida. Solo la llaman otras funciones: nadie tiene EXECUTE.
CREATE OR REPLACE FUNCTION public.delete_user_data(uid uuid)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
  DELETE FROM public.budget_sessions WHERE user_id = uid; -- arrastra budget_purchases (ON DELETE CASCADE)
  DELETE FROM public.saved_recipes  WHERE user_id = uid;
  DELETE FROM public.fridge_items   WHERE user_id = uid;
  DELETE FROM auth.users            WHERE id = uid;
END;
$$;

REVOKE ALL ON FUNCTION public.delete_user_data(uuid) FROM PUBLIC, anon, authenticated;

-- 2. delete_my_account() (migración 006) reutiliza la lógica compartida.
CREATE OR REPLACE FUNCTION public.delete_my_account()
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  uid uuid := auth.uid();
BEGIN
  IF uid IS NULL THEN
    RAISE EXCEPTION 'not authenticated';
  END IF;
  PERFORM public.delete_user_data(uid);
END;
$$;

REVOKE ALL ON FUNCTION public.delete_my_account() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.delete_my_account() TO authenticated;

-- 3. Cuentas inactivas: última actividad = el más reciente de alta, último login o último refresco de sesión
--    (una sesión que se refresca sola no actualiza last_sign_in_at).
CREATE OR REPLACE FUNCTION public.inactive_accounts(older_than interval DEFAULT interval '24 months')
RETURNS TABLE (id uuid, email text, last_activity timestamptz)
LANGUAGE sql
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT u.id, u.email::text, a.last_activity
  FROM auth.users u
  CROSS JOIN LATERAL (
    SELECT GREATEST(
      u.created_at,
      u.last_sign_in_at,
      (SELECT max(COALESCE(s.refreshed_at, s.updated_at, s.created_at)) FROM auth.sessions s WHERE s.user_id = u.id)
    ) AS last_activity
  ) a
  WHERE a.last_activity < now() - older_than;
$$;

REVOKE ALL ON FUNCTION public.inactive_accounts(interval) FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public.purge_inactive_accounts()
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
  r record;
  n integer := 0;
BEGIN
  FOR r IN SELECT id FROM public.inactive_accounts() LOOP
    PERFORM public.delete_user_data(r.id);
    n := n + 1;
  END LOOP;
  RETURN n;
END;
$$;

REVOKE ALL ON FUNCTION public.purge_inactive_accounts() FROM PUBLIC, anon, authenticated;

-- 4. Ejecución diaria a las 03:00 UTC. cron.schedule con el mismo nombre reemplaza el job.
CREATE EXTENSION IF NOT EXISTS pg_cron;
SELECT cron.schedule('purge-inactive-accounts', '0 3 * * *', $$SELECT public.purge_inactive_accounts()$$);

-- Pendiente (issue #4): avisar por email antes de borrar. Requiere un proveedor de correo (Edge Function + Resend/SMTP)
-- que consulte public.inactive_accounts(interval '23 months') y envíe el aviso un mes antes.

-- Verificación (a mano):
--   SELECT * FROM public.inactive_accounts();                 -- quién se borraría hoy
--   SELECT jobname, schedule, command FROM cron.job;          -- job programado
--   SELECT * FROM cron.job_run_details ORDER BY start_time DESC LIMIT 5;
