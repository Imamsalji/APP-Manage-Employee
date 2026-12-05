class Department {
  const Department({
    this.id = 0,
    required this.code,
    required this.name,
    this.isActive = true,
  });

  final int id;
  final String code;
  final String name;
  final bool isActive;

  bool get isNew => id == 0;

  Department copyWith({int? id, String? code, String? name, bool? isActive}) {
    return Department(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
    );
  }
}
