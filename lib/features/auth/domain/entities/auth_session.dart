import '../../../../core/constants/enums.dart';

class AuthSession {
  const AuthSession({
    required this.userId,
    required this.username,
    required this.fullName,
    required this.role,
  });

  final int userId;
  final String username;
  final String fullName;
  final UserRole role;
}
