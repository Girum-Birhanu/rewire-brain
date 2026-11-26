import 'dart:convert';
import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

/// Manages the local AES-256 SQLCipher passphrase inside Android Keystore / iOS Keychain
/// and wraps OS biometric authentication.
class SecurityManager {
  SecurityManager({
    FlutterSecureStorage? secureStorage,
    LocalAuthentication? localAuth,
  })  : _storage = secureStorage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
              iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock_this_device),
            ),
        _localAuth = localAuth ?? LocalAuthentication();

  static const String _dbKeySlot = 'north_star_sqlcipher_aes256_key_v1';

  final FlutterSecureStorage _storage;
  final LocalAuthentication _localAuth;

  /// Returns the existing 32-byte hex passphrase or generates and persists a new one.
  Future<String> getOrCreateDatabaseKey() async {
    final existing = await _storage.read(key: _dbKeySlot);
    if (existing != null && existing.isNotEmpty) {
      return existing;
    }
    final random = Random.secure();
    final bytes = List<int>.generate(32, (_) => random.nextInt(256));
    final key = base64UrlEncode(bytes);
    await _storage.write(key: _dbKeySlot, value: key);
    return key;
  }

  /// Attempts OS biometric or device-credential unlock.
  Future<bool> authenticateUser() async {
    try {
      final supported = await _localAuth.isDeviceSupported();
      if (!supported) return true; // Fallback gracefully on emulators without biometrics
      return await _localAuth.authenticate(
        localizedReason: 'Unlock your private local journal',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}
