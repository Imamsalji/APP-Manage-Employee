import 'dart:developer' as developer;

/// Jangan pernah mencatat data pribadi (rekening, NPWP, password) ke log.
abstract final class Logger {
  static const String _name = 'gaji_ku';

  static void debug(String message) => _log(message, level: 500);

  static void info(String message) => _log(message, level: 800);

  static void warning(String message) => _log(message, level: 900);

  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    developer.log(
      message,
      name: _name,
      level: 1000,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void _log(String message, {required int level}) {
    developer.log(message, name: _name, level: level);
  }
}
