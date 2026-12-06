import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/app/app.dart';
import 'package:gaji_ku/core/constants/app_strings.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart';
import 'package:gaji_ku/core/providers/database_provider.dart';
import 'package:gaji_ku/features/auth/domain/entities/auth_session.dart';
import 'package:gaji_ku/features/auth/presentation/providers/auth_providers.dart';

void main() {
  testWidgets('lima tab navigasi dapat berpindah', (tester) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(database.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          hasAdminProvider.overrideWith((ref) async => true),
          currentSessionProvider.overrideWith(() => _Session()),
        ],
        child: const GajiKuApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.dashboardTitle), findsWidgets);

    const tabs = [
      (label: AppStrings.navEmployees, title: AppStrings.employeeTitle),
      (label: AppStrings.navPayroll, title: AppStrings.payrollTitle),
      (label: AppStrings.navReports, title: AppStrings.reportTitle),
      (label: AppStrings.navSettings, title: AppStrings.settingsTitle),
      (label: AppStrings.navHome, title: AppStrings.dashboardTitle),
    ];

    for (final tab in tabs) {
      await tester.tap(find.text(tab.label));
      await tester.pumpAndSettle();
      expect(find.text(tab.title), findsWidgets);
    }
  });
}

class _Session extends SessionNotifier {
  @override
  AuthSession? build() => const AuthSession(userId: 1, username: 'admin', fullName: 'Admin', role: UserRole.admin);
}
