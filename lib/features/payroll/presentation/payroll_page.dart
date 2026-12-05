import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/empty_state.dart';

class PayrollPage extends StatelessWidget {
  const PayrollPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.payments_outlined,
      title: AppStrings.payrollTitle,
      message: AppStrings.placeholderMessage,
    );
  }
}
