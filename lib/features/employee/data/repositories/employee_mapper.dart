import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../domain/entities/employee.dart';
import '../../domain/entities/salary_history.dart';

/// Mengubah baris join karyawan + departemen + jabatan menjadi entity domain.
Employee employeeFromRow(database.AppDatabase db, TypedResult row) {
  final employee = row.readTable(db.employees);
  final department = row.readTable(db.departments);
  final position = row.readTable(db.positions);
  return Employee(
    id: employee.id,
    employeeCode: employee.employeeCode,
    fullName: employee.fullName,
    gender: employee.gender,
    phone: employee.phone,
    email: employee.email,
    address: employee.address,
    departmentId: employee.departmentId,
    positionId: employee.positionId,
    departmentName: department.name,
    positionName: position.name,
    status: employee.status,
    joinDate: employee.joinDate,
    resignDate: employee.resignDate,
    baseSalary: employee.baseSalary,
    bankName: employee.bankName,
    bankAccountNo: employee.bankAccountNo,
    bankAccountName: employee.bankAccountName,
    npwp: employee.npwp,
    ptkpStatus: employee.ptkpStatus,
    bpjsKesehatan: employee.bpjsKesehatan,
    bpjsKetenagakerjaan: employee.bpjsKetenagakerjaan,
    isActive: employee.isActive,
  );
}

SalaryHistory salaryHistoryFromRow(database.SalaryHistory row) {
  return SalaryHistory(
    id: row.id,
    employeeId: row.employeeId,
    oldSalary: row.oldSalary,
    newSalary: row.newSalary,
    effectiveDate: row.effectiveDate,
    reason: row.reason,
  );
}
