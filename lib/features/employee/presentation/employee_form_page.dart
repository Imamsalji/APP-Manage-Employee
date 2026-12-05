import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/error_message.dart';
import '../../../../core/widgets/error_state.dart';
import '../../../../core/widgets/loading_skeleton.dart';
import 'providers/employee_providers.dart';
import 'widgets/employee_form.dart';

class EmployeeFormPage extends ConsumerWidget {
  const EmployeeFormPage({super.key, this.employeeId});

  /// Null berarti membuat karyawan baru.
  final int? employeeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id = employeeId;
    if (id == null) {
      return const EmployeeForm();
    }

    final employee = ref.watch(employeeDetailProvider(id));
    return employee.when(
      loading: () => const LoadingSkeleton(),
      error: (error, stackTrace) => ErrorState(
        message: userErrorMessage(error),
        onRetry: () => ref.invalidate(employeeDetailProvider(id)),
      ),
      data: (value) => EmployeeForm(employee: value),
    );
  }
}
