import '../constants/app_strings.dart';
import '../errors/app_exception.dart';

/// Mengubah error internal menjadi pesan yang aman ditampilkan ke pengguna.
String userErrorMessage(Object error) {
  if (error is AppException) {
    return error.message;
  }
  return AppStrings.genericError;
}
