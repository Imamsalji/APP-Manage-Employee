import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/providers/database_provider.dart';
import '../../data/repositories/drift_company_repository.dart';
import '../../domain/entities/company.dart';
import '../../domain/repositories/company_repository.dart';

final Provider<CompanyRepository> companyRepositoryProvider =
    Provider<CompanyRepository>((ref) {
      return DriftCompanyRepository(ref.watch(databaseProvider));
    });

final AsyncNotifierProvider<CompanyNotifier, Company> companyProvider =
    AsyncNotifierProvider<CompanyNotifier, Company>(CompanyNotifier.new);

class CompanyNotifier extends AsyncNotifier<Company> {
  @override
  Future<Company> build() async {
    final result = await ref.watch(companyRepositoryProvider).get();
    return switch (result) {
      Success(:final value) => value,
      Failure(:final error) => throw error,
    };
  }

  Future<Result<Company>> save(Company company) async {
    final result = await ref.read(companyRepositoryProvider).save(company);
    if (result is Success<Company> && ref.mounted) {
      state = AsyncData(result.value);
    }
    return result;
  }
}
