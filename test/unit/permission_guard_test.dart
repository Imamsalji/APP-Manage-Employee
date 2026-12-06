import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/features/auth/domain/services/permission_guard.dart';

void main() {
  group('PermissionGuard matriks PRD §7', () {
    const guard = PermissionGuard();

    test('manage users/tarif hanya admin', () {
      for (final role in UserRole.values) {
        final expected = role == UserRole.admin;
        expect(guard.can(role, AppAction.manageUsers), expected, reason: role.name);
        expect(guard.can(role, AppAction.manageTariff), expected, reason: role.name);
      }
    });

    test('kelola karyawan: admin/hr penuh, finance/viewer tidak', () {
      expect(guard.can(UserRole.admin, AppAction.manageEmployees), isTrue);
      expect(guard.can(UserRole.hr, AppAction.manageEmployees), isTrue);
      expect(guard.can(UserRole.finance, AppAction.manageEmployees), isFalse);
      expect(guard.can(UserRole.viewer, AppAction.manageEmployees), isFalse);
    });

    test('lihat karyawan: semua role boleh lihat', () {
      for (final role in UserRole.values) {
        expect(guard.can(role, AppAction.viewEmployees), isTrue, reason: role.name);
      }
    });

    test('input absensi/lembur/kasbon: viewer ditolak', () {
      expect(guard.can(UserRole.admin, AppAction.inputAttendanceLoan), isTrue);
      expect(guard.can(UserRole.hr, AppAction.inputAttendanceLoan), isTrue);
      expect(guard.can(UserRole.finance, AppAction.inputAttendanceLoan), isTrue);
      expect(guard.can(UserRole.viewer, AppAction.inputAttendanceLoan), isFalse);
    });

    test('generate/approve/bayar: admin & finance saja', () {
      for (final action in [AppAction.generatePayroll, AppAction.approvePayroll, AppAction.markPayrollPaid]) {
        expect(guard.can(UserRole.admin, action), isTrue, reason: action.name);
        expect(guard.can(UserRole.finance, action), isTrue, reason: action.name);
        expect(guard.can(UserRole.hr, action), isFalse, reason: action.name);
        expect(guard.can(UserRole.viewer, action), isFalse, reason: action.name);
      }
    });

    test('batalkan approve hanya admin', () {
      expect(guard.can(UserRole.admin, AppAction.unapprovePayroll), isTrue);
      expect(guard.can(UserRole.finance, AppAction.unapprovePayroll), isFalse);
      expect(guard.can(UserRole.hr, AppAction.unapprovePayroll), isFalse);
      expect(guard.can(UserRole.viewer, AppAction.unapprovePayroll), isFalse);
    });

    test('laporan: hr/viewer boleh lihat, semua boleh lihat sesuai matriks', () {
      for (final role in UserRole.values) {
        expect(guard.can(role, AppAction.viewReports), isTrue, reason: role.name);
      }
    });

    test('audit log & backup hanya admin', () {
      for (final role in UserRole.values) {
        final expected = role == UserRole.admin;
        expect(guard.can(role, AppAction.viewAuditLog), expected, reason: role.name);
        expect(guard.can(role, AppAction.backupRestore), expected, reason: role.name);
      }
    });
  });
}
