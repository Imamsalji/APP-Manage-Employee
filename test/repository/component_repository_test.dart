import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gaji_ku/core/constants/enums.dart';
import 'package:gaji_ku/core/database/app_database.dart'
    hide Department, Employee, Position, SalaryComponent, EmployeeComponent;
import 'package:gaji_ku/core/errors/app_exception.dart';
import 'package:gaji_ku/core/errors/result.dart';
import 'package:gaji_ku/features/component/data/repositories/drift_employee_component_repository.dart';
import 'package:gaji_ku/features/component/data/repositories/drift_salary_component_repository.dart';
import 'package:gaji_ku/features/component/domain/entities/employee_component_assignment.dart';
import 'package:gaji_ku/features/component/domain/entities/salary_component.dart';
import 'package:gaji_ku/features/component/domain/usecases/resolve_employee_components.dart';
import 'package:gaji_ku/features/department/data/repositories/drift_department_repository.dart';
import 'package:gaji_ku/features/department/domain/entities/department.dart';
import 'package:gaji_ku/features/employee/data/repositories/drift_employee_repository.dart';
import 'package:gaji_ku/features/employee/domain/entities/employee.dart';
import 'package:gaji_ku/features/position/data/repositories/drift_position_repository.dart';
import 'package:gaji_ku/features/position/domain/entities/position.dart';

void main() {
  late AppDatabase db;
  late DriftSalaryComponentRepository components;
  late DriftEmployeeComponentRepository employeeComponents;
  late DriftEmployeeRepository employees;
  late int employeeId;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    components = DriftSalaryComponentRepository(db);
    employeeComponents = DriftEmployeeComponentRepository(db);
    employees = DriftEmployeeRepository(db);

    final deptRepo = DriftDepartmentRepository(db);
    final posRepo = DriftPositionRepository(db);
    final deptId = (await deptRepo.create(const Department(code: 'HR', name: 'SDM'))
            as Success<int>)
        .value;
    final posId = (await posRepo.create(Position(name: 'Staf', departmentId: deptId))
            as Success<int>)
        .value;
    employeeId = (await employees.create(Employee(
      employeeCode: 'EMP-001',
      fullName: 'Andi',
      gender: Gender.male,
      departmentId: deptId,
      positionId: posId,
      status: EmploymentStatus.permanent,
      joinDate: DateTime(2024, 1, 1),
      baseSalary: 10000000,
      ptkpStatus: PtkpStatus.tk0,
    )) as Success<int>)
        .value;
  });

  tearDown(() async {
    await db.close();
  });

  Future<int> createComponent({
    String code = 'MEAL',
    String name = 'Uang Makan',
    ComponentType type = ComponentType.earning,
    ComponentCalcType calcType = ComponentCalcType.fixed,
    int defaultAmount = 500000,
    int defaultPercentBp = 0,
  }) async {
    final result = await components.create(SalaryComponent(
      code: code,
      name: name,
      type: type,
      calcType: calcType,
      defaultAmount: defaultAmount,
      defaultPercentBp: defaultPercentBp,
    ));
    return (result as Success<int>).value;
  }

  test('kode komponen unik', () async {
    await createComponent(code: 'MEAL');
    final dup = await components.create(const SalaryComponent(
      code: 'MEAL',
      name: 'Duplikat',
      type: ComponentType.earning,
      calcType: ComponentCalcType.fixed,
    ));
    expect(dup, isA<Failure<int>>());
    expect((dup as Failure<int>).error.type, AppExceptionType.validation);
  });

  test('assignment komponen ditolak jika rentang tanggal tumpang tindih', () async {
    final compId = await createComponent();
    final first = await employeeComponents.create(EmployeeComponentAssignment(
      employeeId: employeeId,
      componentId: compId,
      startDate: DateTime(2026, 1, 1),
      endDate: DateTime(2026, 6, 30),
    ));
    expect(first, isA<Success<int>>());

    final overlap = await employeeComponents.create(EmployeeComponentAssignment(
      employeeId: employeeId,
      componentId: compId,
      startDate: DateTime(2026, 6, 1), // tumpang tindih
      endDate: DateTime(2026, 12, 31),
    ));
    expect(overlap, isA<Failure<int>>());
    expect(
      (overlap as Failure<int>).error.message,
      contains('bertumpang tindih'),
    );
  });

  test('assignment boleh berdampingan tanpa tumpang tindih', () async {
    final compId = await createComponent();
    await employeeComponents.create(EmployeeComponentAssignment(
      employeeId: employeeId,
      componentId: compId,
      startDate: DateTime(2026, 1, 1),
      endDate: DateTime(2026, 5, 31),
    ));
    final next = await employeeComponents.create(EmployeeComponentAssignment(
      employeeId: employeeId,
      componentId: compId,
      startDate: DateTime(2026, 6, 1),
      endDate: null,
    ));
    expect(next, isA<Success<int>>());
  });

  test('resolve komponen aktif mengembalikan nilai rupiah final', () async {
    final mealId = await createComponent(
      code: 'MEAL',
      name: 'Uang Makan',
      defaultAmount: 500000,
    );
    final allowanceId = await createComponent(
      code: 'T_JAB',
      name: 'Tunjangan Jabatan',
      calcType: ComponentCalcType.percentOfBase,
      defaultAmount: 0,
      defaultPercentBp: 1000, // 10%
    );

    await employeeComponents.create(EmployeeComponentAssignment(
      employeeId: employeeId,
      componentId: mealId,
      startDate: DateTime(2026, 1, 1),
      overrideAmount: 750000, // override nominal
    ));
    await employeeComponents.create(EmployeeComponentAssignment(
      employeeId: employeeId,
      componentId: allowanceId,
      startDate: DateTime(2026, 1, 1),
      // pakai default persen
    ));

    final active = await employeeComponents.getActiveForPeriod(
      employeeId: employeeId,
      period: DateTime(2026, 5),
    );
    final items = ResolveEmployeeComponents.resolveAssignments(
      (active as Success<List<EmployeeComponentAssignment>>).value,
      10000000,
      DateTime(2026, 5),
    );

    expect(items.map((e) => e.code).toList(), containsAll(['MEAL', 'T_JAB']));
    final meal = items.firstWhere((e) => e.code == 'MEAL');
    final jab = items.firstWhere((e) => e.code == 'T_JAB');
    expect(meal.amount, 750000); // override
    expect(jab.amount, 1000000); // 10% dari 10jt
  });

  test('assignment nonaktif tidak diambil untuk periode', () async {
    final compId = await createComponent();
    final id = (await employeeComponents.create(EmployeeComponentAssignment(
      employeeId: employeeId,
      componentId: compId,
      startDate: DateTime(2026, 1, 1),
    )) as Success<int>)
        .value;
    await employeeComponents.deactivate(id);

    final active = await employeeComponents.getActiveForPeriod(
      employeeId: employeeId,
      period: DateTime(2026, 5),
    );
    expect((active as Success<List<EmployeeComponentAssignment>>).value, isEmpty);
  });
}
