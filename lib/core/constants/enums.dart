enum UserRole { admin, hr, finance, viewer }

enum EmploymentStatus { permanent, contract, probation, daily }

enum Gender { male, female }

enum PtkpStatus { tk0, tk1, tk2, tk3, k0, k1, k2, k3 }

enum ComponentType { earning, deduction }

enum ComponentCalcType { fixed, percentOfBase }

enum PeriodStatus { draft, calculated, approved, paid }

enum LoanStatus { active, paidOff, cancelled }

enum AdjustmentType { earning, deduction }

enum PayslipItemKind {
  basic,
  allowance,
  overtime,
  bonus,
  absenceDeduction,
  bpjsEmployee,
  bpjsEmployer,
  tax,
  loan,
  otherDeduction,
  adjustment,
}

enum TaxMode { none, ter, manual }

enum AuditAction {
  create,
  update,
  delete,
  approve,
  pay,
  unapprove,
  login,
  backup,
  restore,
}
