import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/features/auth/domain/services/password_hasher.dart';

void main() {
  group('PasswordHasher', () {
    const hasher = PasswordHasher();

    test('hash berbeda untuk salt berbeda', () {
      final h1 = hasher.hash('secret', 'salt-a');
      final h2 = hasher.hash('secret', 'salt-b');
      expect(h1, isNot(equals(h2)));
    });

    test('verify berhasil untuk password benar', () {
      final salt = hasher.generateSalt();
      final hash = hasher.hash('pin1234', salt);
      expect(hasher.verify(password: 'pin1234', salt: salt, hashValue: hash), isTrue);
      expect(hasher.verify(password: 'salah', salt: salt, hashValue: hash), isFalse);
    });
  });
}
