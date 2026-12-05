import '../../../../core/constants/enums.dart';

/// Master komponen gaji (tunjangan/potongan).
class SalaryComponent {
  const SalaryComponent({
    this.id = 0,
    required this.code,
    required this.name,
    required this.type,
    required this.calcType,
    this.defaultAmount = 0,
    this.defaultPercentBp = 0,
    this.isTaxable = false,
    this.isBpjsBase = false,
    this.isFixed = true,
    this.isActive = true,
  });

  final int id;
  final String code;
  final String name;
  final ComponentType type;
  final ComponentCalcType calcType;

  /// Nominal default untuk tipe `fixed` (rupiah, integer).
  final int defaultAmount;

  /// Persen default dalam basis poin untuk tipe `percentOfBase` (100 bp = 1%).
  final int defaultPercentBp;
  final bool isTaxable;
  final bool isBpjsBase;
  final bool isFixed;
  final bool isActive;

  bool get isNew => id == 0;

  SalaryComponent copyWith({
    int? id,
    String? code,
    String? name,
    ComponentType? type,
    ComponentCalcType? calcType,
    int? defaultAmount,
    int? defaultPercentBp,
    bool? isTaxable,
    bool? isBpjsBase,
    bool? isFixed,
    bool? isActive,
  }) {
    return SalaryComponent(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      type: type ?? this.type,
      calcType: calcType ?? this.calcType,
      defaultAmount: defaultAmount ?? this.defaultAmount,
      defaultPercentBp: defaultPercentBp ?? this.defaultPercentBp,
      isTaxable: isTaxable ?? this.isTaxable,
      isBpjsBase: isBpjsBase ?? this.isBpjsBase,
      isFixed: isFixed ?? this.isFixed,
      isActive: isActive ?? this.isActive,
    );
  }
}
