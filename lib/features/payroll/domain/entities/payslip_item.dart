import '../../../../core/constants/enums.dart';

class PayslipItem {
  const PayslipItem({
    this.id = 0,
    this.payslipId = 0,
    required this.kind,
    required this.label,
    required this.amount,
    required this.sortOrder,
    this.componentId,
  });

  final int id;
  final int payslipId;
  final PayslipItemKind kind;
  final String label;
  final int amount;
  final int sortOrder;
  final int? componentId;
}
