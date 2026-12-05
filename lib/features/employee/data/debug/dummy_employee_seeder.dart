import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';

/// Pengisi data dummy khusus mode debug untuk menguji performa daftar.
///
/// Tidak menulis riwayat gaji agar proses 10.000 baris tetap cepat.
class DummyEmployeeSeeder {
  DummyEmployeeSeeder(this._db);

  final database.AppDatabase _db;

  static const int _chunkSize = 100;

  static const List<String> _firstNames = [
    'Andi',
    'Budi',
    'Citra',
    'Dewi',
    'Eko',
    'Fitri',
    'Gita',
    'Hendra',
    'Indah',
    'Joko',
    'Kartika',
    'Lukman',
  ];

  static const List<String> _lastNames = [
    'Pratama',
    'Saputra',
    'Wijaya',
    'Lestari',
    'Nugroho',
    'Halim',
    'Ramadhan',
    'Sari',
  ];

  static const List<String> _banks = ['BCA', 'BRI', 'BNI', 'Mandiri'];

  Future<Result<int>> seed({
    int count = 10000,
    String codePrefix = 'DMY',
  }) async {
    if (!kDebugMode) {
      return const Failure(
        AppException.validation('Data dummy hanya tersedia pada mode debug.'),
      );
    }
    if (count <= 0 || count > 50000) {
      return const Failure(
        AppException.validation('Jumlah data dummy harus 1 sampai 50.000.'),
      );
    }

    try {
      final inserted = await _db.transaction(() async {
        final target = await _resolveDepartmentAndPosition();
        final prefix = codePrefix.trim().toUpperCase();
        final batchId = DateTime.now().microsecondsSinceEpoch;
        final companions = List<database.EmployeesCompanion>.generate(
          count,
          (index) => _companion(
            index: index,
            code: '$prefix-$batchId-${index.toString().padLeft(5, '0')}',
            departmentId: target.departmentId,
            positionId: target.positionId,
          ),
        );

        await _db.batch((batch) {
          for (var start = 0; start < companions.length; start += _chunkSize) {
            final end = (start + _chunkSize).clamp(0, companions.length);
            batch.insertAll(_db.employees, companions.sublist(start, end));
          }
        });
        return count;
      });
      return Success(inserted);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal mengisi karyawan dummy',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal mengisi karyawan dummy.'),
      );
    }
  }

  Future<({int departmentId, int positionId})>
  _resolveDepartmentAndPosition() async {
    final positions = await (_db.select(_db.positions)..limit(1)).get();
    if (positions.isNotEmpty) {
      return (
        departmentId: positions.first.departmentId,
        positionId: positions.first.id,
      );
    }

    var departments = await (_db.select(_db.departments)..limit(1)).get();
    if (departments.isEmpty) {
      await _db
          .into(_db.departments)
          .insert(
            database.DepartmentsCompanion.insert(
              code: 'DEBUG',
              name: 'Departemen Debug',
            ),
          );
      departments = await (_db.select(_db.departments)..limit(1)).get();
    }

    final positionId = await _db
        .into(_db.positions)
        .insert(
          database.PositionsCompanion.insert(
            name: 'Staf Debug',
            departmentId: departments.first.id,
          ),
        );
    return (departmentId: departments.first.id, positionId: positionId);
  }

  database.EmployeesCompanion _companion({
    required int index,
    required String code,
    required int departmentId,
    required int positionId,
  }) {
    final first = _firstNames[index % _firstNames.length];
    final last = _lastNames[(index ~/ _firstNames.length) % _lastNames.length];
    final status =
        EmploymentStatus.values[index % EmploymentStatus.values.length];
    final gender = Gender.values[index % Gender.values.length];
    final ptkp = PtkpStatus.values[index % PtkpStatus.values.length];
    final bank = _banks[index % _banks.length];
    final joinDate = DateTime(
      2018 + (index % 8),
      1 + (index % 12),
      1 + (index % 28),
    );
    final account = (index + 1).toString().padLeft(10, '0');

    return database.EmployeesCompanion.insert(
      employeeCode: code,
      fullName: '$first $last',
      gender: gender,
      phone: Value('0812$account'),
      email: Value('karyawan$index@contoh.id'),
      address: Value('Jl. Contoh No. ${index + 1}'),
      departmentId: departmentId,
      positionId: positionId,
      status: status,
      joinDate: joinDate,
      baseSalary: 3000000 + (index % 70) * 100000,
      bankName: Value(bank),
      bankAccountNo: Value(account),
      bankAccountName: Value('$first $last'),
      npwp: Value('09$account'),
      ptkpStatus: ptkp,
      bpjsKesehatan: true,
      bpjsKetenagakerjaan: index.isEven,
    );
  }
}
