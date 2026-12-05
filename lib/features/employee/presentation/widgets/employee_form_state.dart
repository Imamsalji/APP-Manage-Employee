import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/enums.dart';
import '../../../../core/utils/money.dart';
import '../../domain/entities/employee.dart';

/// State form karyawan yang dipakai bersama oleh section-section form.
class EmployeeFormState {
  EmployeeFormState(this.original)
    : employeeCode = TextEditingController(text: original?.employeeCode ?? ''),
      fullName = TextEditingController(text: original?.fullName ?? ''),
      phone = TextEditingController(text: original?.phone ?? ''),
      email = TextEditingController(text: original?.email ?? ''),
      address = TextEditingController(text: original?.address ?? ''),
      bankName = TextEditingController(text: original?.bankName ?? ''),
      bankAccountNo = TextEditingController(
        text: original?.bankAccountNo ?? '',
      ),
      bankAccountName = TextEditingController(
        text: original?.bankAccountName ?? '',
      ),
      npwp = TextEditingController(text: original?.npwp ?? ''),
      baseSalary = TextEditingController(
        text: original == null || original.baseSalary == 0
            ? ''
            : Money.formatInput(original.baseSalary),
      ),
      gender = original?.gender ?? Gender.male,
      departmentId = original?.departmentId,
      positionId = original?.positionId,
      status = original?.status ?? EmploymentStatus.permanent,
      ptkpStatus = original?.ptkpStatus ?? PtkpStatus.tk0,
      joinDate = original?.joinDate ?? DateTime.now(),
      resignDate = original?.resignDate,
      bpjsKesehatan = original?.bpjsKesehatan ?? true,
      bpjsKetenagakerjaan = original?.bpjsKetenagakerjaan ?? true,
      isActive = original?.isActive ?? true;

  final Employee? original;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController employeeCode;
  final TextEditingController fullName;
  final TextEditingController phone;
  final TextEditingController email;
  final TextEditingController address;
  final TextEditingController bankName;
  final TextEditingController bankAccountNo;
  final TextEditingController bankAccountName;
  final TextEditingController npwp;
  final TextEditingController baseSalary;

  Gender gender;
  int? departmentId;
  int? positionId;
  EmploymentStatus status;
  PtkpStatus ptkpStatus;
  DateTime? joinDate;
  DateTime? resignDate;
  bool bpjsKesehatan;
  bool bpjsKetenagakerjaan;
  bool isActive;
  final TextEditingController salaryReason = TextEditingController();
  DateTime salaryEffectiveDate = DateTime.now();

  int get salaryValue => Money.parseInput(baseSalary.text) ?? 0;

  bool get isSalaryChanged =>
      original == null || original!.baseSalary != salaryValue;

  void dispose() {
    employeeCode.dispose();
    fullName.dispose();
    phone.dispose();
    email.dispose();
    address.dispose();
    bankName.dispose();
    bankAccountNo.dispose();
    bankAccountName.dispose();
    npwp.dispose();
    baseSalary.dispose();
    salaryReason.dispose();
  }

  Employee toEmployee() {
    final code = employeeCode.text.trim().toUpperCase();
    final name = fullName.text.trim();
    final current = original;
    final salary = salaryValue;

    if (current == null) {
      return Employee(
        employeeCode: code,
        fullName: name,
        gender: gender,
        phone: phone.text.trim(),
        email: email.text.trim(),
        address: address.text.trim(),
        departmentId: departmentId ?? 0,
        positionId: positionId ?? 0,
        status: status,
        joinDate: joinDate ?? DateTime.now(),
        resignDate: resignDate,
        baseSalary: salary,
        bankName: bankName.text.trim(),
        bankAccountNo: bankAccountNo.text.trim(),
        bankAccountName: bankAccountName.text.trim(),
        npwp: npwp.text.trim(),
        ptkpStatus: ptkpStatus,
        bpjsKesehatan: bpjsKesehatan,
        bpjsKetenagakerjaan: bpjsKetenagakerjaan,
        isActive: isActive,
      );
    }

    return current.copyWith(
      employeeCode: code,
      fullName: name,
      gender: gender,
      phone: phone.text.trim(),
      email: email.text.trim(),
      address: address.text.trim(),
      departmentId: departmentId,
      positionId: positionId,
      status: status,
      joinDate: joinDate,
      resignDate: resignDate,
      clearResignDate: resignDate == null,
      baseSalary: salary,
      bankName: bankName.text.trim(),
      bankAccountNo: bankAccountNo.text.trim(),
      bankAccountName: bankAccountName.text.trim(),
      npwp: npwp.text.trim(),
      ptkpStatus: ptkpStatus,
      bpjsKesehatan: bpjsKesehatan,
      bpjsKetenagakerjaan: bpjsKetenagakerjaan,
      isActive: isActive,
    );
  }
}
