import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/payroll/domain/entities/payroll_period.dart';
import 'package:gaji_ku/features/payroll/domain/guards/period_guard.dart';

void main() {
  group('PeriodGuard', () {
    const guard = PeriodGuard();

    PayrollPeriod period(PeriodStatus status) => PayrollPeriod(
          id: 1,
          year: 2026,
          month: 5,
          startDate: DateTime(2026, 5, 1),
          endDate: DateTime(2026, 5, 31),
          workDays: 22,
          status: status,
        );

    test('mengizinkan saat periode belum ada', () {
      final result = guard.ensureEditable(null);
      expect(result, isA<Success<void>>());
    });

    test('mengizinkan status draft', () {
      expect(guard.ensureEditable(period(PeriodStatus.draft)), isA<Success<void>>());
    });

    test('mengizinkan status calculated', () {
      expect(
        guard.ensureEditable(period(PeriodStatus.calculated)),
        isA<Success<void>>(),
      );
    });

    test('menolak status approved', () {
      final result = guard.ensureEditable(period(PeriodStatus.approved));
      expect(result, isA<Failure<void>>());
      expect((result as Failure<void>).error.type, AppExceptionType.locked);
    });

    test('menolak status paid', () {
      final result = guard.ensureEditable(period(PeriodStatus.paid));
      expect(result, isA<Failure<void>>());
      expect((result as Failure<void>).error.type, AppExceptionType.locked);
    });
  });
}
