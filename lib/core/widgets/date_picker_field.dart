import 'package:material_ui/material_ui.dart';

import '../constants/app_strings.dart';
import '../utils/date_utils.dart';

/// Field tanggal yang membuka date picker saat ditekan.
class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.validator,
    this.onClear,
    this.firstDate,
    this.lastDate,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final bool enabled;
  final String? Function(String?)? validator;
  final VoidCallback? onClear;
  final DateTime? firstDate;
  final DateTime? lastDate;

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? now,
      firstDate: firstDate ?? DateTime(1950),
      lastDate: lastDate ?? DateTime(now.year + 5),
    );
    if (picked != null) {
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: ValueKey<DateTime?>(value),
      readOnly: true,
      enabled: enabled,
      initialValue: value == null ? '' : AppDate.format(value!),
      validator: validator,
      onTap: enabled ? () => _pick(context) : null,
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: value == null
            ? const Icon(Icons.calendar_today_outlined)
            : IconButton(
                tooltip: AppStrings.clear,
                onPressed: enabled ? onClear : null,
                icon: const Icon(Icons.close),
              ),
      ),
    );
  }
}
