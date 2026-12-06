import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/result.dart';
import '../../../../core/providers/database_provider.dart';
import '../../data/repositories/drift_audit_repository.dart';
import '../../data/repositories/drift_auth_repository.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/repositories/audit_repository.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/services/permission_guard.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/manage_user_use_cases.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => DriftAuthRepository(ref.watch(databaseProvider)));
final auditRepositoryProvider = Provider<AuditRepository>((ref) => DriftAuditRepository(ref.watch(databaseProvider)));
final permissionGuardProvider = Provider<PermissionGuard>((ref) => const PermissionGuard());

final hasAdminProvider = FutureProvider<bool>((ref) async {
  final result = await ref.watch(authRepositoryProvider).hasAnyAdmin();
  return switch (result) { Success(:final value) => value, Failure(:final error) => throw error };
});

class SessionNotifier extends Notifier<AuthSession?> {
  @override
  AuthSession? build() => null;

  void setSession(AuthSession? session) => state = session;
}

final currentSessionProvider = NotifierProvider<SessionNotifier, AuthSession?>(SessionNotifier.new);

final loginUseCaseProvider = Provider<LoginUseCase>((ref) => LoginUseCase(ref.watch(authRepositoryProvider)));
final createFirstAdminUseCaseProvider = Provider<CreateFirstAdminUseCase>((ref) => CreateFirstAdminUseCase(ref.watch(authRepositoryProvider)));
final createUserUseCaseProvider = Provider<CreateUserUseCase>((ref) => CreateUserUseCase(ref.watch(authRepositoryProvider)));
final resetPasswordUseCaseProvider = Provider<ResetPasswordUseCase>((ref) => ResetPasswordUseCase(ref.watch(authRepositoryProvider)));
final setUserActiveUseCaseProvider = Provider<SetUserActiveUseCase>((ref) => SetUserActiveUseCase(ref.watch(authRepositoryProvider)));
final listUsersUseCaseProvider = Provider<ListUsersUseCase>((ref) => ListUsersUseCase(ref.watch(authRepositoryProvider)));

final usersProvider = FutureProvider<List<AppUser>>((ref) async {
  final session = ref.watch(currentSessionProvider);
  if (session == null) return [];
  final result = await ref.watch(listUsersUseCaseProvider).execute(actorRole: session.role);
  return switch (result) { Success(:final value) => value, Failure(:final error) => throw error };
});

final auditLogsProvider = FutureProvider<List<AuditLogEntry>>((ref) async {
  final session = ref.watch(currentSessionProvider);
  if (session == null || !const PermissionGuard().can(session.role, AppAction.viewAuditLog)) {
    return <AuditLogEntry>[];
  }
  final result = await ref.watch(auditRepositoryProvider).list();
  return switch (result) { Success(:final value) => value, Failure(:final error) => throw error };
});
