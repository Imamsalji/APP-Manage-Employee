import '../../../../core/constants/enums.dart';

/// Data karyawan untuk kebutuhan tampilan dan form.
class Employee {
  const Employee({
    this.id = 0,
    required this.employeeCode,
    required this.fullName,
    required this.gender,
    required this.departmentId,
    required this.positionId,
    required this.status,
    required this.joinDate,
    required this.baseSalary,
    required this.ptkpStatus,
    this.departmentName = '',
    this.positionName = '',
    this.phone = '',
    this.email = '',
    this.address = '',
    this.resignDate,
    this.bankName = '',
    this.bankAccountNo = '',
    this.bankAccountName = '',
    this.npwp = '',
    this.bpjsKesehatan = true,
    this.bpjsKetenagakerjaan = true,
    this.isActive = true,
  });

  final int id;
  final String employeeCode;
  final String fullName;
  final Gender gender;
  final String phone;
  final String email;
  final String address;
  final int departmentId;
  final int positionId;

  /// Nama hasil join untuk tampilan daftar dan detail.
  final String departmentName;
  final String positionName;
  final EmploymentStatus status;
  final DateTime joinDate;
  final DateTime? resignDate;
  final int baseSalary;
  final String bankName;
  final String bankAccountNo;
  final String bankAccountName;
  final String npwp;
  final PtkpStatus ptkpStatus;
  final bool bpjsKesehatan;
  final bool bpjsKetenagakerjaan;
  final bool isActive;

  bool get isNew => id == 0;

  Employee copyWith({
    int? id,
    String? employeeCode,
    String? fullName,
    Gender? gender,
    String? phone,
    String? email,
    String? address,
    int? departmentId,
    int? positionId,
    String? departmentName,
    String? positionName,
    EmploymentStatus? status,
    DateTime? joinDate,
    DateTime? resignDate,
    bool clearResignDate = false,
    int? baseSalary,
    String? bankName,
    String? bankAccountNo,
    String? bankAccountName,
    String? npwp,
    PtkpStatus? ptkpStatus,
    bool? bpjsKesehatan,
    bool? bpjsKetenagakerjaan,
    bool? isActive,
  }) {
    return Employee(
      id: id ?? this.id,
      employeeCode: employeeCode ?? this.employeeCode,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      departmentId: departmentId ?? this.departmentId,
      positionId: positionId ?? this.positionId,
      departmentName: departmentName ?? this.departmentName,
      positionName: positionName ?? this.positionName,
      status: status ?? this.status,
      joinDate: joinDate ?? this.joinDate,
      resignDate: clearResignDate ? null : (resignDate ?? this.resignDate),
      baseSalary: baseSalary ?? this.baseSalary,
      bankName: bankName ?? this.bankName,
      bankAccountNo: bankAccountNo ?? this.bankAccountNo,
      bankAccountName: bankAccountName ?? this.bankAccountName,
      npwp: npwp ?? this.npwp,
      ptkpStatus: ptkpStatus ?? this.ptkpStatus,
      bpjsKesehatan: bpjsKesehatan ?? this.bpjsKesehatan,
      bpjsKetenagakerjaan: bpjsKetenagakerjaan ?? this.bpjsKetenagakerjaan,
      isActive: isActive ?? this.isActive,
    );
  }
}
