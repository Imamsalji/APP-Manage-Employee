import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/component/domain/entities/employee_component_assignment.dart';
import 'package:gaji_ku/features/component/domain/entities/resolved_component.dart';
import 'package:gaji_ku/features/component/domain/entities/salary_component.dart';
import 'package:gaji_ku/features/component/domain/repositories/employee_component_repository.dart';
import 'package:gaji_ku/features/component/domain/usecases/resolve_employee_components.dart';

void main() {
  group('ResolveEmployeeComponents', () {
    const baseSalary = 10000000; // Rp10.000.000
    final period = DateTime(2026, 5);

    SalaryComponent component({
      required int id,
      required String code,
      required String name,
      required ComponentType type,
      required ComponentCalcType calcType,
      int defaultAmount = 0,
      int defaultPercentBp = 0,
      bool isActive = true,
    }) {
      return SalaryComponent(
        id: id,
        code: code,
        name: name,
        type: type,
        calcType: calcType,
        defaultAmount: defaultAmount,
        defaultPercentBp: defaultPercentBp,
        isActive: isActive,
      );
    }

    EmployeeComponentAssignment assignment({
      required int id,
      required SalaryComponent comp,
      DateTime? start,
      DateTime? end,
      int overrideAmount = 0,
      int overridePercentBp = 0,
      bool isActive = true,
    }) {
      return EmployeeComponentAssignment(
        id: id,
        employeeId: 1,
        componentId: comp.id,
        startDate: start ?? DateTime(2026, 1, 1),
        endDate: end,
        overrideAmount: overrideAmount,
        overridePercentBp: overridePercentBp,
        isActive: isActive,
        component: comp,
      );
    }

    test('menghitung komponen nominal tetap dari default', () async {
      final repo = _FakeRepo([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'MEAL',
            name: 'Uang Makan',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 750000,
          ),
        ),
      ]);
      final useCase = ResolveEmployeeComponents(repo);

      final result = await useCase(
        employeeId: 1,
        baseSalary: baseSalary,
        period: period,
      );

      final items = (result as Success<List<ResolvedComponent>>).value;
      expect(items, hasLength(1));
      expect(items.single.amount, 750000);
      expect(items.single.code, 'MEAL');
    });

    test('menghitung komponen persen dari gaji pokok dengan Money.percentBp', () {
      final items = ResolveEmployeeComponents.resolveAssignments([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'T_JAB',
            name: 'Tunjangan Jabatan',
            type: ComponentType.earning,
            calcType: ComponentCalcType.percentOfBase,
            defaultPercentBp: 1000, // 10%
          ),
        ),
      ], baseSalary, period);

      expect(items.single.amount, 1000000); // 10% dari 10jt
    });

    test('override nominal per karyawan dipakai jika > 0', () {
      final items = ResolveEmployeeComponents.resolveAssignments([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'MEAL',
            name: 'Uang Makan',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 750000,
          ),
          overrideAmount: 900000,
        ),
      ], baseSalary, period);

      expect(items.single.amount, 900000);
    });

    test('override persen per karyawan dipakai jika > 0', () {
      final items = ResolveEmployeeComponents.resolveAssignments([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'T_JAB',
            name: 'Tunjangan Jabatan',
            type: ComponentType.earning,
            calcType: ComponentCalcType.percentOfBase,
            defaultPercentBp: 1000, // default 10%
          ),
          overridePercentBp: 1500, // override 15%
        ),
      ], baseSalary, period);

      expect(items.single.amount, 1500000);
    });

    test('komponen di luar periode tidak ikut dihitung', () {
      final items = ResolveEmployeeComponents.resolveAssignments([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'OLD',
            name: 'Tunjangan Lama',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 500000,
          ),
          start: DateTime(2025, 1, 1),
          end: DateTime(2026, 4, 30), // berakhir sebelum Mei 2026
        ),
      ], baseSalary, period);

      expect(items, isEmpty);
    });

    test('komponen yang aktif pada bulan periode ikut dihitung', () {
      final items = ResolveEmployeeComponents.resolveAssignments([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'NEW',
            name: 'Tunjangan Baru',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 500000,
          ),
          start: DateTime(2026, 5, 15), // mulai di tengah bulan periode
          end: null,
        ),
      ], baseSalary, period);

      expect(items.single.amount, 500000);
    });

    test('assignment atau komponen nonaktif tidak ikut dihitung', () {
      final items = ResolveEmployeeComponents.resolveAssignments([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'A',
            name: 'Nonaktif Assignment',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 100,
          ),
          isActive: false,
        ),
        assignment(
          id: 2,
          comp: component(
            id: 2,
            code: 'B',
            name: 'Nonaktif Master',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 200,
            isActive: false,
          ),
        ),
      ], baseSalary, period);

      expect(items, isEmpty);
    });

    test('hasil diurutkan: earning dulu lalu deduction, lalu kode', () {
      final items = ResolveEmployeeComponents.resolveAssignments([
        assignment(
          id: 1,
          comp: component(
            id: 1,
            code: 'Z_DED',
            name: 'Potongan Z',
            type: ComponentType.deduction,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 100,
          ),
        ),
        assignment(
          id: 2,
          comp: component(
            id: 2,
            code: 'B_EARN',
            name: 'Tunjangan B',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 200,
          ),
        ),
        assignment(
          id: 3,
          comp: component(
            id: 3,
            code: 'A_EARN',
            name: 'Tunjangan A',
            type: ComponentType.earning,
            calcType: ComponentCalcType.fixed,
            defaultAmount: 300,
          ),
        ),
      ], baseSalary, period);

      expect(items.map((e) => e.code).toList(), ['A_EARN', 'B_EARN', 'Z_DED']);
    });

    test('gaji pokok negatif ditolak', () async {
      final useCase = ResolveEmployeeComponents(_FakeRepo(const []));
      final result = await useCase(employeeId: 1, baseSalary: -1, period: period);
      expect(result, isA<Failure<List<ResolvedComponent>>>());
    });
  });
}

class _FakeRepo implements EmployeeComponentRepository {
  _FakeRepo(this.items);
  final List<EmployeeComponentAssignment> items;

  @override
  Future<Result<List<EmployeeComponentAssignment>>> getActiveForPeriod({
    required int employeeId,
    required DateTime period,
  }) async {
    return Success(items);
  }

  @override
  Future<Result<List<EmployeeComponentAssignment>>> getByEmployee({
    required int employeeId,
  }) async => Success(items);

  @override
  Future<Result<int>> create(EmployeeComponentAssignment assignment) async =>
      const Success(1);

  @override
  Future<Result<void>> deactivate(int id) async => const Success<void>(null);

  @override
  Future<Result<void>> update(EmployeeComponentAssignment assignment) async =>
      const Success<void>(null);
}
