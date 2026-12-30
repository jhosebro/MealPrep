import * as LocalAuthentication from 'expo-local-authentication';
import AsyncStorage from '@react-native-async-storage/async-storage';
import * as SecureStore from 'expo-secure-store';
import { Platform } from 'react-native';

const BIOMETRIC_KEY = 'biometric_enabled';

export const biometricService = {
  async isAvailable(): Promise<boolean> {
    try {
      const hasHardware = await LocalAuthentication.hasHardwareAsync();
      if (!hasHardware) return false;
      const enrolled = await LocalAuthentication.isEnrolledAsync();
      return enrolled;
    } catch {
      return false;
    }
  },

  // El indicador vive en SecureStore (Keychain/Keystore): en AsyncStorage se podía borrar para saltar el bloqueo.
  async isEnabled(): Promise<boolean> {
    if (Platform.OS === 'web') return false;
    try {
      if ((await SecureStore.getItemAsync(BIOMETRIC_KEY)) === 'true') return true;
      // Migración única desde AsyncStorage.
      if ((await AsyncStorage.getItem(BIOMETRIC_KEY)) === 'true') {
        await SecureStore.setItemAsync(BIOMETRIC_KEY, 'true');
        await AsyncStorage.removeItem(BIOMETRIC_KEY);
        return true;
      }
      return false;
    } catch {
      return false;
    }
  },

  async setEnabled(enabled: boolean): Promise<void> {
    if (Platform.OS === 'web') return;
    if (enabled) {
      await SecureStore.setItemAsync(BIOMETRIC_KEY, 'true');
    } else {
      await SecureStore.deleteItemAsync(BIOMETRIC_KEY);
    }
    await AsyncStorage.removeItem(BIOMETRIC_KEY);
  },

  async authenticate(): Promise<boolean> {
    try {
      const available = await this.isAvailable();
      if (!available) return false;
      const result = await LocalAuthentication.authenticateAsync({
        promptMessage: 'Inicia sesión con tu huella',
        fallbackLabel: 'Usar contraseña',
        cancelLabel: 'Cancelar',
      });
      return result.success;
    } catch {
      return false;
    }
  },
};
