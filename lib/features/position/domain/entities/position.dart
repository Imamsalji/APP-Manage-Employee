class Position {
  const Position({
    this.id = 0,
    required this.name,
    required this.departmentId,
    this.departmentName = '',
    this.isActive = true,
  });

  final int id;
  final String name;
  final int departmentId;

  /// Nama departemen hasil join untuk tampilan daftar.
  final String departmentName;
  final bool isActive;

  bool get isNew => id == 0;

  Position copyWith({
    int? id,
    String? name,
    int? departmentId,
    String? departmentName,
    bool? isActive,
  }) {
    return Position(
      id: id ?? this.id,
      name: name ?? this.name,
      departmentId: departmentId ?? this.departmentId,
      departmentName: departmentName ?? this.departmentName,
      isActive: isActive ?? this.isActive,
    );
  }
}
