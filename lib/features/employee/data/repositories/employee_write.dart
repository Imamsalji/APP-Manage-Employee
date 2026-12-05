import 'package:drift/drift.dart';
import 'package:drift/native.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/employee.dart';

/// Validasi field wajib sebelum menulis ke database.
AppException? validateEmployeeFields(Employee employee) {
  if (employee.employeeCode.trim().isEmpty) {
    return const AppException.validation('NIK karyawan wajib diisi.');
  }
  if (employee.fullName.trim().isEmpty) {
    return const AppException.validation('Nama karyawan wajib diisi.');
  }
  if (employee.departmentId <= 0) {
    return const AppException.validation('Departemen wajib dipilih.');
  }
  if (employee.positionId <= 0) {
    return const AppException.validation('Jabatan wajib dipilih.');
  }
  if (employee.baseSalary < 0) {
    return const AppException.validation('Gaji pokok tidak boleh negatif.');
  }
  return null;
}

database.EmployeesCompanion employeeToCompanion(Employee employee) {
  return database.EmployeesCompanion(
    employeeCode: Value(employee.employeeCode.trim().toUpperCase()),
    fullName: Value(employee.fullName.trim()),
    gender: Value(employee.gender),
    phone: Value(employee.phone.trim()),
    email: Value(employee.email.trim()),
    address: Value(employee.address.trim()),
    departmentId: Value(employee.departmentId),
    positionId: Value(employee.positionId),
    status: Value(employee.status),
    joinDate: Value(employee.joinDate),
    resignDate: Value(employee.resignDate),
    baseSalary: Value(employee.baseSalary),
    bankName: Value(employee.bankName.trim()),
    bankAccountNo: Value(employee.bankAccountNo.trim()),
    bankAccountName: Value(employee.bankAccountName.trim()),
    npwp: Value(employee.npwp.trim()),
    ptkpStatus: Value(employee.ptkpStatus),
    bpjsKesehatan: Value(employee.bpjsKesehatan),
    bpjsKetenagakerjaan: Value(employee.bpjsKetenagakerjaan),
    isActive: Value(employee.isActive),
    updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
  );
}

Failure<T> mapEmployeeWriteError<T>(SqliteException error) {
  final message = error.message;
  if (message.contains('UNIQUE constraint failed')) {
    return const Failure(
      AppException.validation('NIK karyawan sudah digunakan.'),
    );
  }
  if (message.contains('FOREIGN KEY constraint failed')) {
    return const Failure(
      AppException.validation(
        'Departemen atau jabatan yang dipilih tidak valid.',
      ),
    );
  }
  Logger.error('Gagal menulis karyawan', error: error);
  return const Failure(AppException.database('Gagal menyimpan karyawan.'));
}
