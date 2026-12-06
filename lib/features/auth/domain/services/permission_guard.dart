import '../../../../core/constants/enums.dart';

enum AppAction {
  manageUsers,
  manageTariff,
  manageEmployees,
  viewEmployees,
  inputAttendanceLoan,
  generatePayroll,
  approvePayroll,
  markPayrollPaid,
  unapprovePayroll,
  viewReports,
  viewAuditLog,
  backupRestore,
}

/// Matriks hak akses sesuai PRD §7.
class PermissionGuard {
  const PermissionGuard();

  bool can(UserRole role, AppAction action) {
    return switch (action) {
      AppAction.manageUsers => role == UserRole.admin,
      AppAction.manageTariff => role == UserRole.admin,
      AppAction.manageEmployees => role == UserRole.admin || role == UserRole.hr,
      AppAction.viewEmployees => role == UserRole.admin || role == UserRole.hr || role == UserRole.finance || role == UserRole.viewer,
      AppAction.inputAttendanceLoan => role == UserRole.admin || role == UserRole.hr || role == UserRole.finance,
      AppAction.generatePayroll => role == UserRole.admin || role == UserRole.finance,
      AppAction.approvePayroll => role == UserRole.admin || role == UserRole.finance,
      AppAction.markPayrollPaid => role == UserRole.admin || role == UserRole.finance,
      AppAction.unapprovePayroll => role == UserRole.admin,
      AppAction.viewReports => role == UserRole.admin || role == UserRole.hr || role == UserRole.finance || role == UserRole.viewer,
      AppAction.viewAuditLog => role == UserRole.admin,
      AppAction.backupRestore => role == UserRole.admin,
    };
  }

  String denyMessage(AppAction action) {
    return 'Anda tidak memiliki akses untuk tindakan ini.';
  }
}
