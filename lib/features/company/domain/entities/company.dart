class Company {
  const Company({
    this.id = 0,
    required this.name,
    this.address = '',
    this.npwp = '',
    this.phone = '',
    this.logoPath,
  });

  static const Company empty = Company(name: '');

  final int id;
  final String name;
  final String address;
  final String npwp;
  final String phone;
  final String? logoPath;

  bool get isNew => id == 0;

  Company copyWith({
    int? id,
    String? name,
    String? address,
    String? npwp,
    String? phone,
    String? logoPath,
  }) {
    return Company(
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      npwp: npwp ?? this.npwp,
      phone: phone ?? this.phone,
      logoPath: logoPath ?? this.logoPath,
    );
  }
}
