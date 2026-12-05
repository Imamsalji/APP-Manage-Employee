import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart' as database;
import '../../../../core/errors/app_exception.dart';
import '../../../../core/errors/result.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/company.dart';
import '../../domain/repositories/company_repository.dart';

class DriftCompanyRepository implements CompanyRepository {
  DriftCompanyRepository(this._db);

  final database.AppDatabase _db;

  @override
  Future<Result<Company>> get() async {
    try {
      final row =
          await (_db.select(_db.companies)
                ..orderBy([(tbl) => OrderingTerm.asc(tbl.id)])
                ..limit(1))
              .getSingleOrNull();
      return Success(row == null ? Company.empty : _toEntity(row));
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal memuat profil perusahaan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal memuat profil perusahaan.'),
      );
    }
  }

  @override
  Future<Result<Company>> save(Company company) async {
    final name = company.name.trim();
    if (name.isEmpty) {
      return const Failure(
        AppException.validation('Nama perusahaan wajib diisi.'),
      );
    }

    try {
      final now = DateTime.now().toUtc().millisecondsSinceEpoch;
      if (company.isNew) {
        final id = await _db
            .into(_db.companies)
            .insert(
              database.CompaniesCompanion.insert(
                name: name,
                address: Value(company.address.trim()),
                npwp: Value(company.npwp.trim()),
                phone: Value(company.phone.trim()),
                logoPath: Value(company.logoPath),
              ),
            );
        return Success(company.copyWith(id: id, name: name));
      }

      final affected =
          await (_db.update(
            _db.companies,
          )..where((tbl) => tbl.id.equals(company.id))).write(
            database.CompaniesCompanion(
              name: Value(name),
              address: Value(company.address.trim()),
              npwp: Value(company.npwp.trim()),
              phone: Value(company.phone.trim()),
              logoPath: Value(company.logoPath),
              updatedAt: Value(now),
            ),
          );
      if (affected == 0) {
        return const Failure(
          AppException.notFound('Perusahaan tidak ditemukan.'),
        );
      }
      return Success(company.copyWith(name: name));
    } catch (error, stackTrace) {
      Logger.error(
        'Gagal menyimpan profil perusahaan',
        error: error,
        stackTrace: stackTrace,
      );
      return const Failure(
        AppException.database('Gagal menyimpan profil perusahaan.'),
      );
    }
  }

  Company _toEntity(database.Company row) {
    return Company(
      id: row.id,
      name: row.name,
      address: row.address,
      npwp: row.npwp,
      phone: row.phone,
      logoPath: row.logoPath,
    );
  }
}
