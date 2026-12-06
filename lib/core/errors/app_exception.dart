enum AppExceptionType {
  validation,
  notFound,
  locked,
  unauthorized,
  forbidden,
  database,
  unexpected,
}

final class AppException implements Exception {
  const AppException(
    this.message, {
    this.type = AppExceptionType.unexpected,
    this.cause,
  });

  const AppException.validation(this.message)
    : type = AppExceptionType.validation,
      cause = null;

  const AppException.notFound(this.message)
    : type = AppExceptionType.notFound,
      cause = null;

  const AppException.locked(this.message)
    : type = AppExceptionType.locked,
      cause = null;

  const AppException.unauthorized(this.message)
    : type = AppExceptionType.unauthorized,
      cause = null;

  const AppException.forbidden(this.message)
    : type = AppExceptionType.forbidden,
      cause = null;

  const AppException.database(this.message)
    : type = AppExceptionType.database,
      cause = null;

  final String message;
  final AppExceptionType type;
  final Object? cause;

  @override
  String toString() => 'AppException(${type.name}): $message';
}
