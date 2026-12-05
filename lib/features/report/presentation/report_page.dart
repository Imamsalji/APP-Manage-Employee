import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/empty_state.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.assessment_outlined,
      title: AppStrings.reportTitle,
      message: AppStrings.placeholderMessage,
    );
  }
}
