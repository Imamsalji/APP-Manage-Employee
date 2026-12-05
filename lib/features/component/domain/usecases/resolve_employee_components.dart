import '../../../../core/constants/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/money.dart';
import '../entities/employee_component_assignment.dart';
import '../entities/resolved_component.dart';
import '../repositories/employee_component_repository.dart';

/// Menghitung nilai rupiah komponen gaji aktif untuk satu karyawan pada periode.
///
/// Aturan:
/// - Komponen persen dihitung dari gaji pokok dengan `Money.percentBp`.
/// - Override nominal/persen per karyawan dipakai jika > 0.
/// - Hanya assignment aktif yang periodenya mencakup bulan [period].
class ResolveEmployeeComponents {
  const ResolveEmployeeComponents(this._repository);

  final EmployeeComponentRepository _repository;

  Future<Result<List<ResolvedComponent>>> call({
    required int employeeId,
    required int baseSalary,
    required DateTime period,
  }) async {
    if (baseSalary < 0) {
      return const Failure(
        AppException.validation('Gaji pokok tidak boleh negatif.'),
      );
    }

    final result = await _repository.getActiveForPeriod(
      employeeId: employeeId,
      period: period,
    );

    return switch (result) {
      Failure(:final error) => Failure(error),
      Success(:final value) => Success(resolveAssignments(value, baseSalary, period)),
    };
  }

  /// Pure resolver untuk memudahkan unit test tanpa DB.
  static List<ResolvedComponent> resolveAssignments(
    List<EmployeeComponentAssignment> assignments,
    int baseSalary,
    DateTime period,
  ) {
    final resolved = <ResolvedComponent>[];
    for (final assignment in assignments) {
      final component = assignment.component;
      if (component == null || !component.isActive) {
        continue;
      }
      if (!assignment.isActiveInPeriod(period)) {
        continue;
      }

      final amount = amountFor(
        assignment: assignment,
        defaultAmount: component.defaultAmount,
        defaultPercentBp: component.defaultPercentBp,
        calcType: component.calcType,
        baseSalary: baseSalary,
      );

      resolved.add(
        ResolvedComponent(
          componentId: component.id,
          code: component.code,
          name: component.name,
          type: component.type,
          calcType: component.calcType,
          amount: amount,
          isTaxable: component.isTaxable,
          isBpjsBase: component.isBpjsBase,
          isFixed: component.isFixed,
        ),
      );
    }

    resolved.sort((a, b) {
      final typeCompare = a.type.index.compareTo(b.type.index);
      if (typeCompare != 0) {
        return typeCompare;
      }
      return a.code.compareTo(b.code);
    });
    return resolved;
  }

  /// Hitung nilai rupiah final.
  ///
  /// Override > 0 diprioritaskan. Untuk persen, basis poin 100 = 1%.
  static int amountFor({
    required EmployeeComponentAssignment assignment,
    required int defaultAmount,
    required int defaultPercentBp,
    required ComponentCalcType calcType,
    required int baseSalary,
  }) {
    return switch (calcType) {
      ComponentCalcType.fixed =>
        assignment.overrideAmount > 0 ? assignment.overrideAmount : defaultAmount,
      ComponentCalcType.percentOfBase => Money.percentBp(
          baseSalary,
          assignment.overridePercentBp > 0
              ? assignment.overridePercentBp
              : defaultPercentBp,
        ),
    };
  }
}
