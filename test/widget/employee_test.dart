import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/app/app.dart';
import 'package:gaji_ku/core/constants/app_strings.dart';
import 'package:gaji_ku/core/database/app_database.dart';
import 'package:gaji_ku/core/providers/database_provider.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/features/auth/domain/entities/auth_session.dart';
import 'package:gaji_ku/features/auth/presentation/providers/auth_providers.dart';
import 'package:gaji_ku/core/utils/date_utils.dart';

void main() {
  setUpAll(() async {
    await AppDate.initialize();
  });

  testWidgets('tab karyawan menampilkan empty state dan membuka form', (
    tester,
  ) async {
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

    await tester.tap(find.text(AppStrings.navEmployees));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.emptyEmployeesTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.addEmployee));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.createEmployeeTitle), findsWidgets);
    expect(find.text(AppStrings.sectionPersonal), findsOneWidget);

    final saveButton = find.text(AppStrings.save);
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.fieldRequired), findsWidgets);
  });
}


class _Session extends SessionNotifier {
  @override
  AuthSession? build() => const AuthSession(userId: 1, username: 'admin', fullName: 'Admin', role: UserRole.admin);
}
