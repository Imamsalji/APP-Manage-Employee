import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:gaji_ku/app/app.dart';
import 'package:gaji_ku/core/constants/app_strings.dart';
import 'package:gaji_ku/core/database/app_database.dart';
import 'package:gaji_ku/core/providers/database_provider.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/features/auth/domain/entities/auth_session.dart';
import 'package:gaji_ku/features/auth/presentation/providers/auth_providers.dart';

void main() {
  testWidgets('departemen dapat ditambahkan dari layar organisasi', (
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

    await tester.tap(find.text(AppStrings.navSettings));
    await tester.pumpAndSettle();

    final organizationCard = find.widgetWithText(
      ListTile,
      AppStrings.organizationTitle,
    );
    await tester.scrollUntilVisible(
      organizationCard,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(organizationCard);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.departmentsTab), findsOneWidget);
    expect(find.text(AppStrings.positionsTab), findsOneWidget);

    await tester.tap(find.text(AppStrings.addDepartment));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'FIN');
    await tester.enterText(find.byType(TextFormField).at(1), 'Keuangan');
    await tester.tap(find.text(AppStrings.save));
    await tester.pumpAndSettle();

    expect(find.text('Keuangan'), findsOneWidget);
    expect(find.textContaining('FIN'), findsOneWidget);
  });

  testWidgets('profil perusahaan dapat disimpan dari Pengaturan', (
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

    await tester.tap(find.text(AppStrings.navSettings));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'PT Contoh');
    final saveButton = find.text(AppStrings.saveProfile);
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    final rows = await database.select(database.companies).get();
    expect(rows, hasLength(1));
    expect(rows.single.name, 'PT Contoh');
  });
}


class _Session extends SessionNotifier {
  @override
  AuthSession? build() => const AuthSession(userId: 1, username: 'admin', fullName: 'Admin', role: UserRole.admin);
}
