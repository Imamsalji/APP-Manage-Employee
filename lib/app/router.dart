import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/audit_log_page.dart';
import '../features/auth/presentation/login_page.dart';
import '../features/auth/presentation/providers/auth_providers.dart';
import '../features/auth/presentation/setup_admin_page.dart';
import '../features/auth/presentation/user_management_page.dart';
import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/employee/presentation/employee_detail_page.dart';
import '../features/employee/presentation/employee_form_page.dart';
import '../features/employee/presentation/employee_list_page.dart';
import '../features/attendance/presentation/employee_attendance_page.dart';
import '../features/payroll/presentation/payroll_page.dart';
import '../features/payroll/presentation/payroll_period_page.dart';
import '../features/payroll/presentation/payslip_preview_page.dart';
import '../features/report/presentation/report_page.dart';
import '../features/settings/presentation/organization_page.dart';
import '../features/component/presentation/component_list_page.dart';
import '../features/loan/presentation/loan_detail_page.dart';
import '../features/loan/presentation/loan_list_page.dart';
import '../features/settings/presentation/settings_page.dart';
import 'shell/app_shell.dart';

abstract final class AppRoutes {
  static const String home = '/';
  static const String login = '/login';
  static const String setup = '/setup';
  static const String employees = '/employees';
  static const String employeeNew = '/employees/new';

  static String employeeDetail(int id) => '/employees/$id';

  static String employeeEdit(int id) => '/employees/$id/edit';

  static String employeeAttendance(int id) => '/employees/$id/attendance';

  static const String payroll = '/payroll';
  static String payrollPeriod(int id) => '/payroll/periods/$id';
  static String payslipPreview(int id, String periodLabel) =>
      '/payroll/slips/$id?period=${Uri.encodeComponent(periodLabel)}';
  static const String reports = '/reports';
  static const String settings = '/settings';
  static const String organization = '/settings/organization';
  static const String components = '/settings/components';
  static const String loans = '/settings/loans';
  static String loanDetail(int id) => '/settings/loans/$id';
  static const String users = '/settings/users';
  static const String auditLogs = '/settings/audit-logs';
}

final Provider<GoRouter> routerProvider = Provider<GoRouter>((ref) {
  final session = ref.watch(currentSessionProvider);
  final hasAdminAsync = ref.watch(hasAdminProvider);

  return GoRouter(
    initialLocation: AppRoutes.home,
    redirect: (context, state) {
      final hasAdmin = hasAdminAsync.asData?.value;
      final loc = state.matchedLocation;
      if (hasAdmin == false) {
        return loc == AppRoutes.setup ? null : AppRoutes.setup;
      }
      if (hasAdmin == true && session == null) {
        return loc == AppRoutes.login ? null : AppRoutes.login;
      }
      if (session != null && (loc == AppRoutes.login || loc == AppRoutes.setup)) {
        return AppRoutes.home;
      }
      // Guard admin-only routes
      if (session != null) {
        final isAdmin = session.role.name == 'admin';
        final adminOnly = loc == AppRoutes.users || loc == AppRoutes.auditLogs;
        if (adminOnly && !isAdmin) return AppRoutes.settings;
      }
      return null;
    },
    routes: [
      GoRoute(path: AppRoutes.login, builder: (context, state) => const LoginPage()),
      GoRoute(path: AppRoutes.setup, builder: (context, state) => const SetupAdminPage()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const DashboardPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.employees,
                builder: (context, state) => const EmployeeListPage(),
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (context, state) => const EmployeeFormPage(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (context, state) => EmployeeDetailPage(
                      employeeId:
                          int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
                    ),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (context, state) => EmployeeFormPage(
                          employeeId:
                              int.tryParse(state.pathParameters['id'] ?? '') ??
                              0,
                        ),
                      ),
                      GoRoute(
                        path: 'attendance',
                        builder: (context, state) => EmployeeAttendancePage(
                          employeeId:
                              int.tryParse(state.pathParameters['id'] ?? '') ??
                              0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.payroll,
                builder: (context, state) => const PayrollPage(),
                routes: [
                  GoRoute(
                    path: 'periods/:id',
                    builder: (context, state) => PayrollPeriodPage(
                      periodId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
                    ),
                  ),
                  GoRoute(
                    path: 'slips/:id',
                    builder: (context, state) => PayslipPreviewPage(
                      payslipId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
                      periodLabel: state.uri.queryParameters['period'] ?? '',
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.reports,
                builder: (context, state) => const ReportPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsPage(),
                routes: [
                  GoRoute(
                    path: 'organization',
                    builder: (context, state) => const OrganizationPage(),
                  ),
                  GoRoute(
                    path: 'components',
                    builder: (context, state) => const ComponentListPage(),
                  ),
                  GoRoute(
                    path: 'loans',
                    builder: (context, state) => const LoanListPage(),
                    routes: [
                      GoRoute(
                        path: ':id',
                        builder: (context, state) => LoanDetailPage(
                          loanId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'users',
                    builder: (context, state) => const UserManagementPage(),
                  ),
                  GoRoute(
                    path: 'audit-logs',
                    builder: (context, state) => const AuditLogPage(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
