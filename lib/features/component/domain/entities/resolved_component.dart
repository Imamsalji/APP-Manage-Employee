import '../../../../core/constants/enums.dart';

/// Hasil resolve komponen karyawan untuk satu periode.
class ResolvedComponent {
  const ResolvedComponent({
    required this.componentId,
    required this.code,
    required this.name,
    required this.type,
    required this.calcType,
    required this.amount,
    required this.isTaxable,
    required this.isBpjsBase,
    required this.isFixed,
  });

  final int componentId;
  final String code;
  final String name;
  final ComponentType type;
  final ComponentCalcType calcType;

  /// Nilai rupiah final untuk periode ini.
  final int amount;
  final bool isTaxable;
  final bool isBpjsBase;
  final bool isFixed;

  bool get isEarning => type == ComponentType.earning;
  bool get isDeduction => type == ComponentType.deduction;
}
