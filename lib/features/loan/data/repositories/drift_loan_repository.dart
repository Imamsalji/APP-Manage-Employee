import 'package:drift/drift.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/loan.dart';
import '../../domain/repositories/loan_repository.dart';

class DriftLoanRepository implements LoanRepository {
  DriftLoanRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<List<Loan>>> getPage({
    required int limit,
    required int offset,
    int? employeeId,
  }) async {
    try {
      final query = _db.select(_db.loans).join([
        innerJoin(
          _db.employees,
          _db.employees.id.equalsExp(_db.loans.employeeId),
        ),
      ]);
      if (employeeId != null) {
        query.where(_db.loans.employeeId.equals(employeeId));
      }
      query
        ..orderBy([
          OrderingTerm.desc(_db.loans.startDate),
          OrderingTerm.desc(_db.loans.id),
        ])
        ..limit(limit, offset: offset);
      final rows = await query.get();
      return Success(rows.map(_toEntity).toList());
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat kasbon', error: error, stackTrace: stackTrace);
      return const Failure(
        AppException.database('Gagal memuat daftar kasbon.'),
      );
    }
  }

  @override
  Future<Result<Loan>> getById(int id) async {
    try {
      final query =
          _db.select(_db.loans).join([
              innerJoin(
                _db.employees,
                _db.employees.id.equalsExp(_db.loans.employeeId),
              ),
            ])
            ..where(_db.loans.id.equals(id))
            ..limit(1);
      final row = await query.getSingleOrNull();
      if (row == null) {
        return const Failure(AppException.notFound('Kasbon tidak ditemukan.'));
      }
      return Success(_toEntity(row));
    } catch (error, stackTrace) {
      Logger.error('Gagal memuat kasbon', error: error, stackTrace: stackTrace);
      return const Failure(AppException.database('Gagal memuat kasbon.'));
    }
  }

  @override
  Future<Result<int>> create(Loan loan) async {
    final validation = _validate(loan);
    if (validation != null) {
      return Failure(validation);
    }
    try {
      final id = await _db
          .into(_db.loans)
          .insert(
            database.LoansCompanion.insert(
              employeeId: loan.employeeId,
              principal: loan.principal,
              installmentAmount: loan.installmentAmount,
              tenorMonths: loan.tenorMonths,
              startDate: loan.startDate,
              remainingBalance: loan.principal,
              status: loan.status,
              note: Value(loan.note.trim()),
            ),
          );
      return Success(id);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan kasbon',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal menyimpan kasbon.'));
    }
  }

  @override
  Future<Result<void>> markPaidOff(int id) async {
    try {
      final affected =
          await (_db.update(
            _db.loans,
          )..where((tbl) => tbl.id.equals(id))).write(
            database.LoansCompanion(
              remainingBalance: const Value(0),
              status: const Value(LoanStatus.paidOff),
              updatedAt: Value(DateTime.now().toUtc().millisecondsSinceEpoch),
            ),
          );
      if (affected == 0) {
        return const Failure(AppException.notFound('Kasbon tidak ditemukan.'));
      }
      return const Success<void>(null);
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal melunasi kasbon',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(AppException.database('Gagal memperbarui kasbon.'));
    }
  }

  AppException? _validate(Loan loan) {
    if (loan.employeeId <= 0) {
      return const AppException.validation('Karyawan wajib dipilih.');
    }
    if (loan.principal <= 0) {
      return const AppException.validation(
        'Jumlah kasbon harus lebih dari nol.',
      );
    }
    if (loan.tenorMonths <= 0) {
      return const AppException.validation('Tenor harus lebih dari nol.');
    }
    if (loan.installmentAmount <= 0) {
      return const AppException.validation(
        'Cicilan per bulan harus lebih dari nol.',
      );
    }
    if (loan.installmentAmount > loan.principal) {
      return const AppException.validation(
        'Cicilan per bulan tidak boleh melebihi jumlah kasbon.',
      );
    }
    return null;
  }

  Loan _toEntity(TypedResult row) {
    final loan = row.readTable(_db.loans);
    final employee = row.readTable(_db.employees);
    return Loan(
      id: loan.id,
      employeeId: loan.employeeId,
      principal: loan.principal,
      installmentAmount: loan.installmentAmount,
      tenorMonths: loan.tenorMonths,
      startDate: loan.startDate,
      remainingBalance: loan.remainingBalance,
      status: loan.status,
      note: loan.note,
      employeeName: employee.fullName,
    );
  }
}
