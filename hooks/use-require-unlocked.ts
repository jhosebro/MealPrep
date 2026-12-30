import { usePathname, useRouter } from 'expo-router';
import { useEffect } from 'react';

import { useAuthStore } from '@/stores/authStore';

/**
 * Guarda de los layouts protegidos: exige sesión y que la app se haya desbloqueado en este arranque.
 * Sin desbloqueo (p. ej. al entrar por un enlace profundo) manda a "/", que pide la huella y vuelve aquí.
 * Devuelve true cuando la pantalla puede mostrarse.
 */
export function useRequireUnlocked(): boolean {
  const { user, initialized, initialize, unlocked } = useAuthStore();
  const router = useRouter();
  const pathname = usePathname();

  useEffect(() => {
    if (!initialized) initialize();
  }, [initialized]);

  useEffect(() => {
    if (!initialized) return;
    if (!user) router.replace('/(unauthenticated)/login');
    else if (!unlocked) router.replace({ pathname: '/', params: { next: pathname } });
  }, [initialized, user, unlocked]);

  return initialized && !!user && unlocked;
}
