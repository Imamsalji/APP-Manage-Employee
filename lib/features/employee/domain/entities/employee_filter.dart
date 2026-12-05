/// Status keaktifan yang dipakai filter daftar karyawan.
enum EmployeeStatusFilter { active, inactive, all }

/// Kondisi pencarian dan filter daftar karyawan.
class EmployeeFilter {
  const EmployeeFilter({
    this.query = '',
    this.departmentId,
    this.status = EmployeeStatusFilter.active,
  });

  final String query;
  final int? departmentId;
  final EmployeeStatusFilter status;

  bool get isDefault =>
      query.isEmpty &&
      departmentId == null &&
      status == EmployeeStatusFilter.active;

  int get activeFilterCount {
    var count = 0;
    if (departmentId != null) {
      count++;
    }
    if (status != EmployeeStatusFilter.active) {
      count++;
    }
    return count;
  }

  EmployeeFilter copyWith({
    String? query,
    int? departmentId,
    bool clearDepartment = false,
    EmployeeStatusFilter? status,
  }) {
    return EmployeeFilter(
      query: query ?? this.query,
      departmentId: clearDepartment
          ? null
          : (departmentId ?? this.departmentId),
      status: status ?? this.status,
    );
  }
}
