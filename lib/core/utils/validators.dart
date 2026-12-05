abstract final class Validators {
  static final RegExp _emailPattern = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null;
    }
    return _emailPattern.hasMatch(value.trim())
        ? null
        : 'Format email tidak valid.';
  }

  static String? required(String? value, {String message = 'Wajib diisi.'}) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }

  static String? maxLength(
    String? value,
    int max, {
    String message = 'Teks terlalu panjang.',
  }) {
    if (value != null && value.trim().length > max) {
      return message;
    }
    return null;
  }
}
