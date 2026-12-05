import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/money.dart';

/// Input nominal rupiah yang selalu menghasilkan bilangan bulat.
class MoneyField extends StatelessWidget {
  const MoneyField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.validator,
    this.enabled = true,
    this.textInputAction,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final String? Function(String?)? validator;
  final bool enabled;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      validator: validator,
      keyboardType: TextInputType.number,
      textInputAction: textInputAction,
      inputFormatters: const [RupiahInputFormatter()],
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixText: 'Rp ',
      ),
    );
  }
}

/// Memformat digit menjadi pemisah ribuan saat pengguna mengetik.
class RupiahInputFormatter extends TextInputFormatter {
  const RupiahInputFormatter();

  static const int maxDigits = 12;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp('[^0-9]'), '');
    if (digits.isEmpty) {
      return const TextEditingValue();
    }
    if (digits.length > maxDigits) {
      digits = digits.substring(0, maxDigits);
    }
    final value = int.tryParse(digits);
    if (value == null) {
      return oldValue;
    }
    final formatted = Money.formatInput(value);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
