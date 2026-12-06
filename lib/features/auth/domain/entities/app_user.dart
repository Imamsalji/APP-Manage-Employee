import '../../../../core/constants/enums.dart';

class AppUser {
  const AppUser({
    this.id = 0,
    required this.username,
    required this.fullName,
    required this.role,
    this.isActive = true,
  });

  final int id;
  final String username;
  final String fullName;
  final UserRole role;
  final bool isActive;
}
