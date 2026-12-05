// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CompaniesTable extends Companies
    with TableInfo<$CompaniesTable, Company> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompaniesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 200,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _npwpMeta = const VerificationMeta('npwp');
  @override
  late final GeneratedColumn<String> npwp = GeneratedColumn<String>(
    'npwp',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _logoPathMeta = const VerificationMeta(
    'logoPath',
  );
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
    'logo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    name,
    address,
    npwp,
    phone,
    logoPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'companies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Company> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('npwp')) {
      context.handle(
        _npwpMeta,
        npwp.isAcceptableOrUnknown(data['npwp']!, _npwpMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('logo_path')) {
      context.handle(
        _logoPathMeta,
        logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Company map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Company(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      npwp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npwp'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      logoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_path'],
      ),
    );
  }

  @override
  $CompaniesTable createAlias(String alias) {
    return $CompaniesTable(attachedDatabase, alias);
  }
}

class Company extends DataClass implements Insertable<Company> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String name;
  final String address;
  final String npwp;
  final String phone;
  final String? logoPath;
  const Company({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.name,
    required this.address,
    required this.npwp,
    required this.phone,
    this.logoPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['address'] = Variable<String>(address);
    map['npwp'] = Variable<String>(npwp);
    map['phone'] = Variable<String>(phone);
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    return map;
  }

  CompaniesCompanion toCompanion(bool nullToAbsent) {
    return CompaniesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      name: Value(name),
      address: Value(address),
      npwp: Value(npwp),
      phone: Value(phone),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
    );
  }

  factory Company.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Company(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      address: serializer.fromJson<String>(json['address']),
      npwp: serializer.fromJson<String>(json['npwp']),
      phone: serializer.fromJson<String>(json['phone']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'address': serializer.toJson<String>(address),
      'npwp': serializer.toJson<String>(npwp),
      'phone': serializer.toJson<String>(phone),
      'logoPath': serializer.toJson<String?>(logoPath),
    };
  }

  Company copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    String? name,
    String? address,
    String? npwp,
    String? phone,
    Value<String?> logoPath = const Value.absent(),
  }) => Company(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    name: name ?? this.name,
    address: address ?? this.address,
    npwp: npwp ?? this.npwp,
    phone: phone ?? this.phone,
    logoPath: logoPath.present ? logoPath.value : this.logoPath,
  );
  Company copyWithCompanion(CompaniesCompanion data) {
    return Company(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      address: data.address.present ? data.address.value : this.address,
      npwp: data.npwp.present ? data.npwp.value : this.npwp,
      phone: data.phone.present ? data.phone.value : this.phone,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Company(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('npwp: $npwp, ')
          ..write('phone: $phone, ')
          ..write('logoPath: $logoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    name,
    address,
    npwp,
    phone,
    logoPath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Company &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.name == this.name &&
          other.address == this.address &&
          other.npwp == this.npwp &&
          other.phone == this.phone &&
          other.logoPath == this.logoPath);
}

class CompaniesCompanion extends UpdateCompanion<Company> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> name;
  final Value<String> address;
  final Value<String> npwp;
  final Value<String> phone;
  final Value<String?> logoPath;
  const CompaniesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.address = const Value.absent(),
    this.npwp = const Value.absent(),
    this.phone = const Value.absent(),
    this.logoPath = const Value.absent(),
  });
  CompaniesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String name,
    this.address = const Value.absent(),
    this.npwp = const Value.absent(),
    this.phone = const Value.absent(),
    this.logoPath = const Value.absent(),
  }) : name = Value(name);
  static Insertable<Company> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? address,
    Expression<String>? npwp,
    Expression<String>? phone,
    Expression<String>? logoPath,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (address != null) 'address': address,
      if (npwp != null) 'npwp': npwp,
      if (phone != null) 'phone': phone,
      if (logoPath != null) 'logo_path': logoPath,
    });
  }

  CompaniesCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? name,
    Value<String>? address,
    Value<String>? npwp,
    Value<String>? phone,
    Value<String?>? logoPath,
  }) {
    return CompaniesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      name: name ?? this.name,
      address: address ?? this.address,
      npwp: npwp ?? this.npwp,
      phone: phone ?? this.phone,
      logoPath: logoPath ?? this.logoPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (npwp.present) {
      map['npwp'] = Variable<String>(npwp.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompaniesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('address: $address, ')
          ..write('npwp: $npwp, ')
          ..write('phone: $phone, ')
          ..write('logoPath: $logoPath')
          ..write(')'))
        .toString();
  }
}

class $AppUsersTable extends AppUsers with TableInfo<$AppUsersTable, AppUser> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppUsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saltMeta = const VerificationMeta('salt');
  @override
  late final GeneratedColumn<String> salt = GeneratedColumn<String>(
    'salt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<UserRole, String> role =
      GeneratedColumn<String>(
        'role',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<UserRole>($AppUsersTable.$converterrole);
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _lastLoginAtMeta = const VerificationMeta(
    'lastLoginAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastLoginAt = GeneratedColumn<DateTime>(
    'last_login_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    username,
    passwordHash,
    salt,
    fullName,
    role,
    isActive,
    lastLoginAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_users';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppUser> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    } else if (isInserting) {
      context.missing(_saltMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('last_login_at')) {
      context.handle(
        _lastLoginAtMeta,
        lastLoginAt.isAcceptableOrUnknown(
          data['last_login_at']!,
          _lastLoginAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppUser map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppUser(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salt'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      role: $AppUsersTable.$converterrole.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}role'],
        )!,
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      lastLoginAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_login_at'],
      ),
    );
  }

  @override
  $AppUsersTable createAlias(String alias) {
    return $AppUsersTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<UserRole, String, String> $converterrole =
      const EnumNameConverter<UserRole>(UserRole.values);
}

class AppUser extends DataClass implements Insertable<AppUser> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String username;
  final String passwordHash;
  final String salt;
  final String fullName;
  final UserRole role;
  final bool isActive;
  final DateTime? lastLoginAt;
  const AppUser({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.username,
    required this.passwordHash,
    required this.salt,
    required this.fullName,
    required this.role,
    required this.isActive,
    this.lastLoginAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['username'] = Variable<String>(username);
    map['password_hash'] = Variable<String>(passwordHash);
    map['salt'] = Variable<String>(salt);
    map['full_name'] = Variable<String>(fullName);
    {
      map['role'] = Variable<String>($AppUsersTable.$converterrole.toSql(role));
    }
    map['is_active'] = Variable<bool>(isActive);
    if (!nullToAbsent || lastLoginAt != null) {
      map['last_login_at'] = Variable<DateTime>(lastLoginAt);
    }
    return map;
  }

  AppUsersCompanion toCompanion(bool nullToAbsent) {
    return AppUsersCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      username: Value(username),
      passwordHash: Value(passwordHash),
      salt: Value(salt),
      fullName: Value(fullName),
      role: Value(role),
      isActive: Value(isActive),
      lastLoginAt: lastLoginAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLoginAt),
    );
  }

  factory AppUser.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppUser(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      username: serializer.fromJson<String>(json['username']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      salt: serializer.fromJson<String>(json['salt']),
      fullName: serializer.fromJson<String>(json['fullName']),
      role: $AppUsersTable.$converterrole.fromJson(
        serializer.fromJson<String>(json['role']),
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
      lastLoginAt: serializer.fromJson<DateTime?>(json['lastLoginAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'username': serializer.toJson<String>(username),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'salt': serializer.toJson<String>(salt),
      'fullName': serializer.toJson<String>(fullName),
      'role': serializer.toJson<String>(
        $AppUsersTable.$converterrole.toJson(role),
      ),
      'isActive': serializer.toJson<bool>(isActive),
      'lastLoginAt': serializer.toJson<DateTime?>(lastLoginAt),
    };
  }

  AppUser copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    String? username,
    String? passwordHash,
    String? salt,
    String? fullName,
    UserRole? role,
    bool? isActive,
    Value<DateTime?> lastLoginAt = const Value.absent(),
  }) => AppUser(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    username: username ?? this.username,
    passwordHash: passwordHash ?? this.passwordHash,
    salt: salt ?? this.salt,
    fullName: fullName ?? this.fullName,
    role: role ?? this.role,
    isActive: isActive ?? this.isActive,
    lastLoginAt: lastLoginAt.present ? lastLoginAt.value : this.lastLoginAt,
  );
  AppUser copyWithCompanion(AppUsersCompanion data) {
    return AppUser(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      salt: data.salt.present ? data.salt.value : this.salt,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      role: data.role.present ? data.role.value : this.role,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      lastLoginAt: data.lastLoginAt.present
          ? data.lastLoginAt.value
          : this.lastLoginAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppUser(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('fullName: $fullName, ')
          ..write('role: $role, ')
          ..write('isActive: $isActive, ')
          ..write('lastLoginAt: $lastLoginAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    username,
    passwordHash,
    salt,
    fullName,
    role,
    isActive,
    lastLoginAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppUser &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.username == this.username &&
          other.passwordHash == this.passwordHash &&
          other.salt == this.salt &&
          other.fullName == this.fullName &&
          other.role == this.role &&
          other.isActive == this.isActive &&
          other.lastLoginAt == this.lastLoginAt);
}

class AppUsersCompanion extends UpdateCompanion<AppUser> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> username;
  final Value<String> passwordHash;
  final Value<String> salt;
  final Value<String> fullName;
  final Value<UserRole> role;
  final Value<bool> isActive;
  final Value<DateTime?> lastLoginAt;
  const AppUsersCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.salt = const Value.absent(),
    this.fullName = const Value.absent(),
    this.role = const Value.absent(),
    this.isActive = const Value.absent(),
    this.lastLoginAt = const Value.absent(),
  });
  AppUsersCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String username,
    required String passwordHash,
    required String salt,
    required String fullName,
    required UserRole role,
    this.isActive = const Value.absent(),
    this.lastLoginAt = const Value.absent(),
  }) : username = Value(username),
       passwordHash = Value(passwordHash),
       salt = Value(salt),
       fullName = Value(fullName),
       role = Value(role);
  static Insertable<AppUser> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? username,
    Expression<String>? passwordHash,
    Expression<String>? salt,
    Expression<String>? fullName,
    Expression<String>? role,
    Expression<bool>? isActive,
    Expression<DateTime>? lastLoginAt,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (salt != null) 'salt': salt,
      if (fullName != null) 'full_name': fullName,
      if (role != null) 'role': role,
      if (isActive != null) 'is_active': isActive,
      if (lastLoginAt != null) 'last_login_at': lastLoginAt,
    });
  }

  AppUsersCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? username,
    Value<String>? passwordHash,
    Value<String>? salt,
    Value<String>? fullName,
    Value<UserRole>? role,
    Value<bool>? isActive,
    Value<DateTime?>? lastLoginAt,
  }) {
    return AppUsersCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      username: username ?? this.username,
      passwordHash: passwordHash ?? this.passwordHash,
      salt: salt ?? this.salt,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (salt.present) {
      map['salt'] = Variable<String>(salt.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(
        $AppUsersTable.$converterrole.toSql(role.value),
      );
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (lastLoginAt.present) {
      map['last_login_at'] = Variable<DateTime>(lastLoginAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppUsersCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('salt: $salt, ')
          ..write('fullName: $fullName, ')
          ..write('role: $role, ')
          ..write('isActive: $isActive, ')
          ..write('lastLoginAt: $lastLoginAt')
          ..write(')'))
        .toString();
  }
}

class $DepartmentsTable extends Departments
    with TableInfo<$DepartmentsTable, Department> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepartmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    code,
    name,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'departments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Department> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Department map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Department(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $DepartmentsTable createAlias(String alias) {
    return $DepartmentsTable(attachedDatabase, alias);
  }
}

class Department extends DataClass implements Insertable<Department> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String code;
  final String name;
  final bool isActive;
  const Department({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.code,
    required this.name,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  DepartmentsCompanion toCompanion(bool nullToAbsent) {
    return DepartmentsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      code: Value(code),
      name: Value(name),
      isActive: Value(isActive),
    );
  }

  factory Department.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Department(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Department copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    String? code,
    String? name,
    bool? isActive,
  }) => Department(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    isActive: isActive ?? this.isActive,
  );
  Department copyWithCompanion(DepartmentsCompanion data) {
    return Department(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Department(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(createdAt, updatedAt, id, code, name, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Department &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.isActive == this.isActive);
}

class DepartmentsCompanion extends UpdateCompanion<Department> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<bool> isActive;
  const DepartmentsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  DepartmentsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String code,
    required String name,
    this.isActive = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<Department> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
    });
  }

  DepartmentsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<bool>? isActive,
  }) {
    return DepartmentsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepartmentsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $PositionsTable extends Positions
    with TableInfo<$PositionsTable, Position> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PositionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _departmentIdMeta = const VerificationMeta(
    'departmentId',
  );
  @override
  late final GeneratedColumn<int> departmentId = GeneratedColumn<int>(
    'department_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES departments (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    name,
    departmentId,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Position> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('department_id')) {
      context.handle(
        _departmentIdMeta,
        departmentId.isAcceptableOrUnknown(
          data['department_id']!,
          _departmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_departmentIdMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Position map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Position(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      departmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}department_id'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $PositionsTable createAlias(String alias) {
    return $PositionsTable(attachedDatabase, alias);
  }
}

class Position extends DataClass implements Insertable<Position> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String name;
  final int departmentId;
  final bool isActive;
  const Position({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.name,
    required this.departmentId,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['department_id'] = Variable<int>(departmentId);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  PositionsCompanion toCompanion(bool nullToAbsent) {
    return PositionsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      name: Value(name),
      departmentId: Value(departmentId),
      isActive: Value(isActive),
    );
  }

  factory Position.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Position(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      departmentId: serializer.fromJson<int>(json['departmentId']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'departmentId': serializer.toJson<int>(departmentId),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Position copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    String? name,
    int? departmentId,
    bool? isActive,
  }) => Position(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    name: name ?? this.name,
    departmentId: departmentId ?? this.departmentId,
    isActive: isActive ?? this.isActive,
  );
  Position copyWithCompanion(PositionsCompanion data) {
    return Position(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      departmentId: data.departmentId.present
          ? data.departmentId.value
          : this.departmentId,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Position(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('departmentId: $departmentId, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(createdAt, updatedAt, id, name, departmentId, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Position &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.name == this.name &&
          other.departmentId == this.departmentId &&
          other.isActive == this.isActive);
}

class PositionsCompanion extends UpdateCompanion<Position> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> name;
  final Value<int> departmentId;
  final Value<bool> isActive;
  const PositionsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.departmentId = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  PositionsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String name,
    required int departmentId,
    this.isActive = const Value.absent(),
  }) : name = Value(name),
       departmentId = Value(departmentId);
  static Insertable<Position> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? departmentId,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (departmentId != null) 'department_id': departmentId,
      if (isActive != null) 'is_active': isActive,
    });
  }

  PositionsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? name,
    Value<int>? departmentId,
    Value<bool>? isActive,
  }) {
    return PositionsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      name: name ?? this.name,
      departmentId: departmentId ?? this.departmentId,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (departmentId.present) {
      map['department_id'] = Variable<int>(departmentId.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PositionsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('departmentId: $departmentId, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $EmployeesTable extends Employees
    with TableInfo<$EmployeesTable, Employee> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmployeesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _employeeCodeMeta = const VerificationMeta(
    'employeeCode',
  );
  @override
  late final GeneratedColumn<String> employeeCode = GeneratedColumn<String>(
    'employee_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Gender, String> gender =
      GeneratedColumn<String>(
        'gender',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Gender>($EmployeesTable.$convertergender);
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _departmentIdMeta = const VerificationMeta(
    'departmentId',
  );
  @override
  late final GeneratedColumn<int> departmentId = GeneratedColumn<int>(
    'department_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES departments (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _positionIdMeta = const VerificationMeta(
    'positionId',
  );
  @override
  late final GeneratedColumn<int> positionId = GeneratedColumn<int>(
    'position_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES positions (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<EmploymentStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EmploymentStatus>($EmployeesTable.$converterstatus);
  static const VerificationMeta _joinDateMeta = const VerificationMeta(
    'joinDate',
  );
  @override
  late final GeneratedColumn<DateTime> joinDate = GeneratedColumn<DateTime>(
    'join_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resignDateMeta = const VerificationMeta(
    'resignDate',
  );
  @override
  late final GeneratedColumn<DateTime> resignDate = GeneratedColumn<DateTime>(
    'resign_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _baseSalaryMeta = const VerificationMeta(
    'baseSalary',
  );
  @override
  late final GeneratedColumn<int> baseSalary = GeneratedColumn<int>(
    'base_salary',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bankAccountNoMeta = const VerificationMeta(
    'bankAccountNo',
  );
  @override
  late final GeneratedColumn<String> bankAccountNo = GeneratedColumn<String>(
    'bank_account_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bankAccountNameMeta = const VerificationMeta(
    'bankAccountName',
  );
  @override
  late final GeneratedColumn<String> bankAccountName = GeneratedColumn<String>(
    'bank_account_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _npwpMeta = const VerificationMeta('npwp');
  @override
  late final GeneratedColumn<String> npwp = GeneratedColumn<String>(
    'npwp',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PtkpStatus, String> ptkpStatus =
      GeneratedColumn<String>(
        'ptkp_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PtkpStatus>($EmployeesTable.$converterptkpStatus);
  static const VerificationMeta _bpjsKesehatanMeta = const VerificationMeta(
    'bpjsKesehatan',
  );
  @override
  late final GeneratedColumn<bool> bpjsKesehatan = GeneratedColumn<bool>(
    'bpjs_kesehatan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("bpjs_kesehatan" IN (0, 1))',
    ),
  );
  static const VerificationMeta _bpjsKetenagakerjaanMeta =
      const VerificationMeta('bpjsKetenagakerjaan');
  @override
  late final GeneratedColumn<bool> bpjsKetenagakerjaan = GeneratedColumn<bool>(
    'bpjs_ketenagakerjaan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("bpjs_ketenagakerjaan" IN (0, 1))',
    ),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    employeeCode,
    fullName,
    gender,
    phone,
    email,
    address,
    departmentId,
    positionId,
    status,
    joinDate,
    resignDate,
    baseSalary,
    bankName,
    bankAccountNo,
    bankAccountName,
    npwp,
    ptkpStatus,
    bpjsKesehatan,
    bpjsKetenagakerjaan,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'employees';
  @override
  VerificationContext validateIntegrity(
    Insertable<Employee> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_code')) {
      context.handle(
        _employeeCodeMeta,
        employeeCode.isAcceptableOrUnknown(
          data['employee_code']!,
          _employeeCodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeCodeMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('department_id')) {
      context.handle(
        _departmentIdMeta,
        departmentId.isAcceptableOrUnknown(
          data['department_id']!,
          _departmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_departmentIdMeta);
    }
    if (data.containsKey('position_id')) {
      context.handle(
        _positionIdMeta,
        positionId.isAcceptableOrUnknown(data['position_id']!, _positionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_positionIdMeta);
    }
    if (data.containsKey('join_date')) {
      context.handle(
        _joinDateMeta,
        joinDate.isAcceptableOrUnknown(data['join_date']!, _joinDateMeta),
      );
    } else if (isInserting) {
      context.missing(_joinDateMeta);
    }
    if (data.containsKey('resign_date')) {
      context.handle(
        _resignDateMeta,
        resignDate.isAcceptableOrUnknown(data['resign_date']!, _resignDateMeta),
      );
    }
    if (data.containsKey('base_salary')) {
      context.handle(
        _baseSalaryMeta,
        baseSalary.isAcceptableOrUnknown(data['base_salary']!, _baseSalaryMeta),
      );
    } else if (isInserting) {
      context.missing(_baseSalaryMeta);
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    }
    if (data.containsKey('bank_account_no')) {
      context.handle(
        _bankAccountNoMeta,
        bankAccountNo.isAcceptableOrUnknown(
          data['bank_account_no']!,
          _bankAccountNoMeta,
        ),
      );
    }
    if (data.containsKey('bank_account_name')) {
      context.handle(
        _bankAccountNameMeta,
        bankAccountName.isAcceptableOrUnknown(
          data['bank_account_name']!,
          _bankAccountNameMeta,
        ),
      );
    }
    if (data.containsKey('npwp')) {
      context.handle(
        _npwpMeta,
        npwp.isAcceptableOrUnknown(data['npwp']!, _npwpMeta),
      );
    }
    if (data.containsKey('bpjs_kesehatan')) {
      context.handle(
        _bpjsKesehatanMeta,
        bpjsKesehatan.isAcceptableOrUnknown(
          data['bpjs_kesehatan']!,
          _bpjsKesehatanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bpjsKesehatanMeta);
    }
    if (data.containsKey('bpjs_ketenagakerjaan')) {
      context.handle(
        _bpjsKetenagakerjaanMeta,
        bpjsKetenagakerjaan.isAcceptableOrUnknown(
          data['bpjs_ketenagakerjaan']!,
          _bpjsKetenagakerjaanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bpjsKetenagakerjaanMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Employee map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Employee(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_code'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      gender: $EmployeesTable.$convertergender.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}gender'],
        )!,
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      )!,
      departmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}department_id'],
      )!,
      positionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position_id'],
      )!,
      status: $EmployeesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      joinDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}join_date'],
      )!,
      resignDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}resign_date'],
      ),
      baseSalary: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_salary'],
      )!,
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      )!,
      bankAccountNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_account_no'],
      )!,
      bankAccountName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_account_name'],
      )!,
      npwp: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}npwp'],
      )!,
      ptkpStatus: $EmployeesTable.$converterptkpStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}ptkp_status'],
        )!,
      ),
      bpjsKesehatan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bpjs_kesehatan'],
      )!,
      bpjsKetenagakerjaan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}bpjs_ketenagakerjaan'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $EmployeesTable createAlias(String alias) {
    return $EmployeesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Gender, String, String> $convertergender =
      const EnumNameConverter<Gender>(Gender.values);
  static JsonTypeConverter2<EmploymentStatus, String, String> $converterstatus =
      const EnumNameConverter<EmploymentStatus>(EmploymentStatus.values);
  static TypeConverter<PtkpStatus, String> $converterptkpStatus =
      const PtkpStatusConverter();
}

class Employee extends DataClass implements Insertable<Employee> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String employeeCode;
  final String fullName;
  final Gender gender;
  final String phone;
  final String email;
  final String address;
  final int departmentId;
  final int positionId;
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
  const Employee({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.employeeCode,
    required this.fullName,
    required this.gender,
    required this.phone,
    required this.email,
    required this.address,
    required this.departmentId,
    required this.positionId,
    required this.status,
    required this.joinDate,
    this.resignDate,
    required this.baseSalary,
    required this.bankName,
    required this.bankAccountNo,
    required this.bankAccountName,
    required this.npwp,
    required this.ptkpStatus,
    required this.bpjsKesehatan,
    required this.bpjsKetenagakerjaan,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['employee_code'] = Variable<String>(employeeCode);
    map['full_name'] = Variable<String>(fullName);
    {
      map['gender'] = Variable<String>(
        $EmployeesTable.$convertergender.toSql(gender),
      );
    }
    map['phone'] = Variable<String>(phone);
    map['email'] = Variable<String>(email);
    map['address'] = Variable<String>(address);
    map['department_id'] = Variable<int>(departmentId);
    map['position_id'] = Variable<int>(positionId);
    {
      map['status'] = Variable<String>(
        $EmployeesTable.$converterstatus.toSql(status),
      );
    }
    map['join_date'] = Variable<DateTime>(joinDate);
    if (!nullToAbsent || resignDate != null) {
      map['resign_date'] = Variable<DateTime>(resignDate);
    }
    map['base_salary'] = Variable<int>(baseSalary);
    map['bank_name'] = Variable<String>(bankName);
    map['bank_account_no'] = Variable<String>(bankAccountNo);
    map['bank_account_name'] = Variable<String>(bankAccountName);
    map['npwp'] = Variable<String>(npwp);
    {
      map['ptkp_status'] = Variable<String>(
        $EmployeesTable.$converterptkpStatus.toSql(ptkpStatus),
      );
    }
    map['bpjs_kesehatan'] = Variable<bool>(bpjsKesehatan);
    map['bpjs_ketenagakerjaan'] = Variable<bool>(bpjsKetenagakerjaan);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  EmployeesCompanion toCompanion(bool nullToAbsent) {
    return EmployeesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      employeeCode: Value(employeeCode),
      fullName: Value(fullName),
      gender: Value(gender),
      phone: Value(phone),
      email: Value(email),
      address: Value(address),
      departmentId: Value(departmentId),
      positionId: Value(positionId),
      status: Value(status),
      joinDate: Value(joinDate),
      resignDate: resignDate == null && nullToAbsent
          ? const Value.absent()
          : Value(resignDate),
      baseSalary: Value(baseSalary),
      bankName: Value(bankName),
      bankAccountNo: Value(bankAccountNo),
      bankAccountName: Value(bankAccountName),
      npwp: Value(npwp),
      ptkpStatus: Value(ptkpStatus),
      bpjsKesehatan: Value(bpjsKesehatan),
      bpjsKetenagakerjaan: Value(bpjsKetenagakerjaan),
      isActive: Value(isActive),
    );
  }

  factory Employee.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Employee(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      employeeCode: serializer.fromJson<String>(json['employeeCode']),
      fullName: serializer.fromJson<String>(json['fullName']),
      gender: $EmployeesTable.$convertergender.fromJson(
        serializer.fromJson<String>(json['gender']),
      ),
      phone: serializer.fromJson<String>(json['phone']),
      email: serializer.fromJson<String>(json['email']),
      address: serializer.fromJson<String>(json['address']),
      departmentId: serializer.fromJson<int>(json['departmentId']),
      positionId: serializer.fromJson<int>(json['positionId']),
      status: $EmployeesTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      joinDate: serializer.fromJson<DateTime>(json['joinDate']),
      resignDate: serializer.fromJson<DateTime?>(json['resignDate']),
      baseSalary: serializer.fromJson<int>(json['baseSalary']),
      bankName: serializer.fromJson<String>(json['bankName']),
      bankAccountNo: serializer.fromJson<String>(json['bankAccountNo']),
      bankAccountName: serializer.fromJson<String>(json['bankAccountName']),
      npwp: serializer.fromJson<String>(json['npwp']),
      ptkpStatus: serializer.fromJson<PtkpStatus>(json['ptkpStatus']),
      bpjsKesehatan: serializer.fromJson<bool>(json['bpjsKesehatan']),
      bpjsKetenagakerjaan: serializer.fromJson<bool>(
        json['bpjsKetenagakerjaan'],
      ),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'employeeCode': serializer.toJson<String>(employeeCode),
      'fullName': serializer.toJson<String>(fullName),
      'gender': serializer.toJson<String>(
        $EmployeesTable.$convertergender.toJson(gender),
      ),
      'phone': serializer.toJson<String>(phone),
      'email': serializer.toJson<String>(email),
      'address': serializer.toJson<String>(address),
      'departmentId': serializer.toJson<int>(departmentId),
      'positionId': serializer.toJson<int>(positionId),
      'status': serializer.toJson<String>(
        $EmployeesTable.$converterstatus.toJson(status),
      ),
      'joinDate': serializer.toJson<DateTime>(joinDate),
      'resignDate': serializer.toJson<DateTime?>(resignDate),
      'baseSalary': serializer.toJson<int>(baseSalary),
      'bankName': serializer.toJson<String>(bankName),
      'bankAccountNo': serializer.toJson<String>(bankAccountNo),
      'bankAccountName': serializer.toJson<String>(bankAccountName),
      'npwp': serializer.toJson<String>(npwp),
      'ptkpStatus': serializer.toJson<PtkpStatus>(ptkpStatus),
      'bpjsKesehatan': serializer.toJson<bool>(bpjsKesehatan),
      'bpjsKetenagakerjaan': serializer.toJson<bool>(bpjsKetenagakerjaan),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  Employee copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    String? employeeCode,
    String? fullName,
    Gender? gender,
    String? phone,
    String? email,
    String? address,
    int? departmentId,
    int? positionId,
    EmploymentStatus? status,
    DateTime? joinDate,
    Value<DateTime?> resignDate = const Value.absent(),
    int? baseSalary,
    String? bankName,
    String? bankAccountNo,
    String? bankAccountName,
    String? npwp,
    PtkpStatus? ptkpStatus,
    bool? bpjsKesehatan,
    bool? bpjsKetenagakerjaan,
    bool? isActive,
  }) => Employee(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    employeeCode: employeeCode ?? this.employeeCode,
    fullName: fullName ?? this.fullName,
    gender: gender ?? this.gender,
    phone: phone ?? this.phone,
    email: email ?? this.email,
    address: address ?? this.address,
    departmentId: departmentId ?? this.departmentId,
    positionId: positionId ?? this.positionId,
    status: status ?? this.status,
    joinDate: joinDate ?? this.joinDate,
    resignDate: resignDate.present ? resignDate.value : this.resignDate,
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
  Employee copyWithCompanion(EmployeesCompanion data) {
    return Employee(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      employeeCode: data.employeeCode.present
          ? data.employeeCode.value
          : this.employeeCode,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      gender: data.gender.present ? data.gender.value : this.gender,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      departmentId: data.departmentId.present
          ? data.departmentId.value
          : this.departmentId,
      positionId: data.positionId.present
          ? data.positionId.value
          : this.positionId,
      status: data.status.present ? data.status.value : this.status,
      joinDate: data.joinDate.present ? data.joinDate.value : this.joinDate,
      resignDate: data.resignDate.present
          ? data.resignDate.value
          : this.resignDate,
      baseSalary: data.baseSalary.present
          ? data.baseSalary.value
          : this.baseSalary,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      bankAccountNo: data.bankAccountNo.present
          ? data.bankAccountNo.value
          : this.bankAccountNo,
      bankAccountName: data.bankAccountName.present
          ? data.bankAccountName.value
          : this.bankAccountName,
      npwp: data.npwp.present ? data.npwp.value : this.npwp,
      ptkpStatus: data.ptkpStatus.present
          ? data.ptkpStatus.value
          : this.ptkpStatus,
      bpjsKesehatan: data.bpjsKesehatan.present
          ? data.bpjsKesehatan.value
          : this.bpjsKesehatan,
      bpjsKetenagakerjaan: data.bpjsKetenagakerjaan.present
          ? data.bpjsKetenagakerjaan.value
          : this.bpjsKetenagakerjaan,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Employee(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeCode: $employeeCode, ')
          ..write('fullName: $fullName, ')
          ..write('gender: $gender, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('departmentId: $departmentId, ')
          ..write('positionId: $positionId, ')
          ..write('status: $status, ')
          ..write('joinDate: $joinDate, ')
          ..write('resignDate: $resignDate, ')
          ..write('baseSalary: $baseSalary, ')
          ..write('bankName: $bankName, ')
          ..write('bankAccountNo: $bankAccountNo, ')
          ..write('bankAccountName: $bankAccountName, ')
          ..write('npwp: $npwp, ')
          ..write('ptkpStatus: $ptkpStatus, ')
          ..write('bpjsKesehatan: $bpjsKesehatan, ')
          ..write('bpjsKetenagakerjaan: $bpjsKetenagakerjaan, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    createdAt,
    updatedAt,
    id,
    employeeCode,
    fullName,
    gender,
    phone,
    email,
    address,
    departmentId,
    positionId,
    status,
    joinDate,
    resignDate,
    baseSalary,
    bankName,
    bankAccountNo,
    bankAccountName,
    npwp,
    ptkpStatus,
    bpjsKesehatan,
    bpjsKetenagakerjaan,
    isActive,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Employee &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.employeeCode == this.employeeCode &&
          other.fullName == this.fullName &&
          other.gender == this.gender &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.address == this.address &&
          other.departmentId == this.departmentId &&
          other.positionId == this.positionId &&
          other.status == this.status &&
          other.joinDate == this.joinDate &&
          other.resignDate == this.resignDate &&
          other.baseSalary == this.baseSalary &&
          other.bankName == this.bankName &&
          other.bankAccountNo == this.bankAccountNo &&
          other.bankAccountName == this.bankAccountName &&
          other.npwp == this.npwp &&
          other.ptkpStatus == this.ptkpStatus &&
          other.bpjsKesehatan == this.bpjsKesehatan &&
          other.bpjsKetenagakerjaan == this.bpjsKetenagakerjaan &&
          other.isActive == this.isActive);
}

class EmployeesCompanion extends UpdateCompanion<Employee> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> employeeCode;
  final Value<String> fullName;
  final Value<Gender> gender;
  final Value<String> phone;
  final Value<String> email;
  final Value<String> address;
  final Value<int> departmentId;
  final Value<int> positionId;
  final Value<EmploymentStatus> status;
  final Value<DateTime> joinDate;
  final Value<DateTime?> resignDate;
  final Value<int> baseSalary;
  final Value<String> bankName;
  final Value<String> bankAccountNo;
  final Value<String> bankAccountName;
  final Value<String> npwp;
  final Value<PtkpStatus> ptkpStatus;
  final Value<bool> bpjsKesehatan;
  final Value<bool> bpjsKetenagakerjaan;
  final Value<bool> isActive;
  const EmployeesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.employeeCode = const Value.absent(),
    this.fullName = const Value.absent(),
    this.gender = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.departmentId = const Value.absent(),
    this.positionId = const Value.absent(),
    this.status = const Value.absent(),
    this.joinDate = const Value.absent(),
    this.resignDate = const Value.absent(),
    this.baseSalary = const Value.absent(),
    this.bankName = const Value.absent(),
    this.bankAccountNo = const Value.absent(),
    this.bankAccountName = const Value.absent(),
    this.npwp = const Value.absent(),
    this.ptkpStatus = const Value.absent(),
    this.bpjsKesehatan = const Value.absent(),
    this.bpjsKetenagakerjaan = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  EmployeesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String employeeCode,
    required String fullName,
    required Gender gender,
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    required int departmentId,
    required int positionId,
    required EmploymentStatus status,
    required DateTime joinDate,
    this.resignDate = const Value.absent(),
    required int baseSalary,
    this.bankName = const Value.absent(),
    this.bankAccountNo = const Value.absent(),
    this.bankAccountName = const Value.absent(),
    this.npwp = const Value.absent(),
    required PtkpStatus ptkpStatus,
    required bool bpjsKesehatan,
    required bool bpjsKetenagakerjaan,
    this.isActive = const Value.absent(),
  }) : employeeCode = Value(employeeCode),
       fullName = Value(fullName),
       gender = Value(gender),
       departmentId = Value(departmentId),
       positionId = Value(positionId),
       status = Value(status),
       joinDate = Value(joinDate),
       baseSalary = Value(baseSalary),
       ptkpStatus = Value(ptkpStatus),
       bpjsKesehatan = Value(bpjsKesehatan),
       bpjsKetenagakerjaan = Value(bpjsKetenagakerjaan);
  static Insertable<Employee> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? employeeCode,
    Expression<String>? fullName,
    Expression<String>? gender,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? address,
    Expression<int>? departmentId,
    Expression<int>? positionId,
    Expression<String>? status,
    Expression<DateTime>? joinDate,
    Expression<DateTime>? resignDate,
    Expression<int>? baseSalary,
    Expression<String>? bankName,
    Expression<String>? bankAccountNo,
    Expression<String>? bankAccountName,
    Expression<String>? npwp,
    Expression<String>? ptkpStatus,
    Expression<bool>? bpjsKesehatan,
    Expression<bool>? bpjsKetenagakerjaan,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (employeeCode != null) 'employee_code': employeeCode,
      if (fullName != null) 'full_name': fullName,
      if (gender != null) 'gender': gender,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (departmentId != null) 'department_id': departmentId,
      if (positionId != null) 'position_id': positionId,
      if (status != null) 'status': status,
      if (joinDate != null) 'join_date': joinDate,
      if (resignDate != null) 'resign_date': resignDate,
      if (baseSalary != null) 'base_salary': baseSalary,
      if (bankName != null) 'bank_name': bankName,
      if (bankAccountNo != null) 'bank_account_no': bankAccountNo,
      if (bankAccountName != null) 'bank_account_name': bankAccountName,
      if (npwp != null) 'npwp': npwp,
      if (ptkpStatus != null) 'ptkp_status': ptkpStatus,
      if (bpjsKesehatan != null) 'bpjs_kesehatan': bpjsKesehatan,
      if (bpjsKetenagakerjaan != null)
        'bpjs_ketenagakerjaan': bpjsKetenagakerjaan,
      if (isActive != null) 'is_active': isActive,
    });
  }

  EmployeesCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? employeeCode,
    Value<String>? fullName,
    Value<Gender>? gender,
    Value<String>? phone,
    Value<String>? email,
    Value<String>? address,
    Value<int>? departmentId,
    Value<int>? positionId,
    Value<EmploymentStatus>? status,
    Value<DateTime>? joinDate,
    Value<DateTime?>? resignDate,
    Value<int>? baseSalary,
    Value<String>? bankName,
    Value<String>? bankAccountNo,
    Value<String>? bankAccountName,
    Value<String>? npwp,
    Value<PtkpStatus>? ptkpStatus,
    Value<bool>? bpjsKesehatan,
    Value<bool>? bpjsKetenagakerjaan,
    Value<bool>? isActive,
  }) {
    return EmployeesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      employeeCode: employeeCode ?? this.employeeCode,
      fullName: fullName ?? this.fullName,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      departmentId: departmentId ?? this.departmentId,
      positionId: positionId ?? this.positionId,
      status: status ?? this.status,
      joinDate: joinDate ?? this.joinDate,
      resignDate: resignDate ?? this.resignDate,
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeCode.present) {
      map['employee_code'] = Variable<String>(employeeCode.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(
        $EmployeesTable.$convertergender.toSql(gender.value),
      );
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (departmentId.present) {
      map['department_id'] = Variable<int>(departmentId.value);
    }
    if (positionId.present) {
      map['position_id'] = Variable<int>(positionId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $EmployeesTable.$converterstatus.toSql(status.value),
      );
    }
    if (joinDate.present) {
      map['join_date'] = Variable<DateTime>(joinDate.value);
    }
    if (resignDate.present) {
      map['resign_date'] = Variable<DateTime>(resignDate.value);
    }
    if (baseSalary.present) {
      map['base_salary'] = Variable<int>(baseSalary.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (bankAccountNo.present) {
      map['bank_account_no'] = Variable<String>(bankAccountNo.value);
    }
    if (bankAccountName.present) {
      map['bank_account_name'] = Variable<String>(bankAccountName.value);
    }
    if (npwp.present) {
      map['npwp'] = Variable<String>(npwp.value);
    }
    if (ptkpStatus.present) {
      map['ptkp_status'] = Variable<String>(
        $EmployeesTable.$converterptkpStatus.toSql(ptkpStatus.value),
      );
    }
    if (bpjsKesehatan.present) {
      map['bpjs_kesehatan'] = Variable<bool>(bpjsKesehatan.value);
    }
    if (bpjsKetenagakerjaan.present) {
      map['bpjs_ketenagakerjaan'] = Variable<bool>(bpjsKetenagakerjaan.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmployeesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeCode: $employeeCode, ')
          ..write('fullName: $fullName, ')
          ..write('gender: $gender, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('departmentId: $departmentId, ')
          ..write('positionId: $positionId, ')
          ..write('status: $status, ')
          ..write('joinDate: $joinDate, ')
          ..write('resignDate: $resignDate, ')
          ..write('baseSalary: $baseSalary, ')
          ..write('bankName: $bankName, ')
          ..write('bankAccountNo: $bankAccountNo, ')
          ..write('bankAccountName: $bankAccountName, ')
          ..write('npwp: $npwp, ')
          ..write('ptkpStatus: $ptkpStatus, ')
          ..write('bpjsKesehatan: $bpjsKesehatan, ')
          ..write('bpjsKetenagakerjaan: $bpjsKetenagakerjaan, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $SalaryHistoriesTable extends SalaryHistories
    with TableInfo<$SalaryHistoriesTable, SalaryHistory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES employees (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _oldSalaryMeta = const VerificationMeta(
    'oldSalary',
  );
  @override
  late final GeneratedColumn<int> oldSalary = GeneratedColumn<int>(
    'old_salary',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _newSalaryMeta = const VerificationMeta(
    'newSalary',
  );
  @override
  late final GeneratedColumn<int> newSalary = GeneratedColumn<int>(
    'new_salary',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveDateMeta = const VerificationMeta(
    'effectiveDate',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveDate =
      GeneratedColumn<DateTime>(
        'effective_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    employeeId,
    oldSalary,
    newSalary,
    effectiveDate,
    reason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_histories';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryHistory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('old_salary')) {
      context.handle(
        _oldSalaryMeta,
        oldSalary.isAcceptableOrUnknown(data['old_salary']!, _oldSalaryMeta),
      );
    } else if (isInserting) {
      context.missing(_oldSalaryMeta);
    }
    if (data.containsKey('new_salary')) {
      context.handle(
        _newSalaryMeta,
        newSalary.isAcceptableOrUnknown(data['new_salary']!, _newSalaryMeta),
      );
    } else if (isInserting) {
      context.missing(_newSalaryMeta);
    }
    if (data.containsKey('effective_date')) {
      context.handle(
        _effectiveDateMeta,
        effectiveDate.isAcceptableOrUnknown(
          data['effective_date']!,
          _effectiveDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveDateMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalaryHistory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryHistory(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      oldSalary: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}old_salary'],
      )!,
      newSalary: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}new_salary'],
      )!,
      effectiveDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_date'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
    );
  }

  @override
  $SalaryHistoriesTable createAlias(String alias) {
    return $SalaryHistoriesTable(attachedDatabase, alias);
  }
}

class SalaryHistory extends DataClass implements Insertable<SalaryHistory> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int employeeId;
  final int oldSalary;
  final int newSalary;
  final DateTime effectiveDate;
  final String reason;
  const SalaryHistory({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.employeeId,
    required this.oldSalary,
    required this.newSalary,
    required this.effectiveDate,
    required this.reason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['employee_id'] = Variable<int>(employeeId);
    map['old_salary'] = Variable<int>(oldSalary);
    map['new_salary'] = Variable<int>(newSalary);
    map['effective_date'] = Variable<DateTime>(effectiveDate);
    map['reason'] = Variable<String>(reason);
    return map;
  }

  SalaryHistoriesCompanion toCompanion(bool nullToAbsent) {
    return SalaryHistoriesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      employeeId: Value(employeeId),
      oldSalary: Value(oldSalary),
      newSalary: Value(newSalary),
      effectiveDate: Value(effectiveDate),
      reason: Value(reason),
    );
  }

  factory SalaryHistory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryHistory(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      oldSalary: serializer.fromJson<int>(json['oldSalary']),
      newSalary: serializer.fromJson<int>(json['newSalary']),
      effectiveDate: serializer.fromJson<DateTime>(json['effectiveDate']),
      reason: serializer.fromJson<String>(json['reason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'employeeId': serializer.toJson<int>(employeeId),
      'oldSalary': serializer.toJson<int>(oldSalary),
      'newSalary': serializer.toJson<int>(newSalary),
      'effectiveDate': serializer.toJson<DateTime>(effectiveDate),
      'reason': serializer.toJson<String>(reason),
    };
  }

  SalaryHistory copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? employeeId,
    int? oldSalary,
    int? newSalary,
    DateTime? effectiveDate,
    String? reason,
  }) => SalaryHistory(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    employeeId: employeeId ?? this.employeeId,
    oldSalary: oldSalary ?? this.oldSalary,
    newSalary: newSalary ?? this.newSalary,
    effectiveDate: effectiveDate ?? this.effectiveDate,
    reason: reason ?? this.reason,
  );
  SalaryHistory copyWithCompanion(SalaryHistoriesCompanion data) {
    return SalaryHistory(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      oldSalary: data.oldSalary.present ? data.oldSalary.value : this.oldSalary,
      newSalary: data.newSalary.present ? data.newSalary.value : this.newSalary,
      effectiveDate: data.effectiveDate.present
          ? data.effectiveDate.value
          : this.effectiveDate,
      reason: data.reason.present ? data.reason.value : this.reason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryHistory(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('oldSalary: $oldSalary, ')
          ..write('newSalary: $newSalary, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    employeeId,
    oldSalary,
    newSalary,
    effectiveDate,
    reason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryHistory &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.employeeId == this.employeeId &&
          other.oldSalary == this.oldSalary &&
          other.newSalary == this.newSalary &&
          other.effectiveDate == this.effectiveDate &&
          other.reason == this.reason);
}

class SalaryHistoriesCompanion extends UpdateCompanion<SalaryHistory> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> employeeId;
  final Value<int> oldSalary;
  final Value<int> newSalary;
  final Value<DateTime> effectiveDate;
  final Value<String> reason;
  const SalaryHistoriesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.oldSalary = const Value.absent(),
    this.newSalary = const Value.absent(),
    this.effectiveDate = const Value.absent(),
    this.reason = const Value.absent(),
  });
  SalaryHistoriesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int employeeId,
    required int oldSalary,
    required int newSalary,
    required DateTime effectiveDate,
    this.reason = const Value.absent(),
  }) : employeeId = Value(employeeId),
       oldSalary = Value(oldSalary),
       newSalary = Value(newSalary),
       effectiveDate = Value(effectiveDate);
  static Insertable<SalaryHistory> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? employeeId,
    Expression<int>? oldSalary,
    Expression<int>? newSalary,
    Expression<DateTime>? effectiveDate,
    Expression<String>? reason,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (employeeId != null) 'employee_id': employeeId,
      if (oldSalary != null) 'old_salary': oldSalary,
      if (newSalary != null) 'new_salary': newSalary,
      if (effectiveDate != null) 'effective_date': effectiveDate,
      if (reason != null) 'reason': reason,
    });
  }

  SalaryHistoriesCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? employeeId,
    Value<int>? oldSalary,
    Value<int>? newSalary,
    Value<DateTime>? effectiveDate,
    Value<String>? reason,
  }) {
    return SalaryHistoriesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      oldSalary: oldSalary ?? this.oldSalary,
      newSalary: newSalary ?? this.newSalary,
      effectiveDate: effectiveDate ?? this.effectiveDate,
      reason: reason ?? this.reason,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (oldSalary.present) {
      map['old_salary'] = Variable<int>(oldSalary.value);
    }
    if (newSalary.present) {
      map['new_salary'] = Variable<int>(newSalary.value);
    }
    if (effectiveDate.present) {
      map['effective_date'] = Variable<DateTime>(effectiveDate.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalaryHistoriesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('oldSalary: $oldSalary, ')
          ..write('newSalary: $newSalary, ')
          ..write('effectiveDate: $effectiveDate, ')
          ..write('reason: $reason')
          ..write(')'))
        .toString();
  }
}

class $SalaryComponentsTable extends SalaryComponents
    with TableInfo<$SalaryComponentsTable, SalaryComponent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalaryComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ComponentType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ComponentType>($SalaryComponentsTable.$convertertype);
  @override
  late final GeneratedColumnWithTypeConverter<ComponentCalcType, String>
  calcType = GeneratedColumn<String>(
    'calc_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ComponentCalcType>($SalaryComponentsTable.$convertercalcType);
  static const VerificationMeta _defaultAmountMeta = const VerificationMeta(
    'defaultAmount',
  );
  @override
  late final GeneratedColumn<int> defaultAmount = GeneratedColumn<int>(
    'default_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _defaultPercentBpMeta = const VerificationMeta(
    'defaultPercentBp',
  );
  @override
  late final GeneratedColumn<int> defaultPercentBp = GeneratedColumn<int>(
    'default_percent_bp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isTaxableMeta = const VerificationMeta(
    'isTaxable',
  );
  @override
  late final GeneratedColumn<bool> isTaxable = GeneratedColumn<bool>(
    'is_taxable',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_taxable" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isBpjsBaseMeta = const VerificationMeta(
    'isBpjsBase',
  );
  @override
  late final GeneratedColumn<bool> isBpjsBase = GeneratedColumn<bool>(
    'is_bpjs_base',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_bpjs_base" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isFixedMeta = const VerificationMeta(
    'isFixed',
  );
  @override
  late final GeneratedColumn<bool> isFixed = GeneratedColumn<bool>(
    'is_fixed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_fixed" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    code,
    name,
    type,
    calcType,
    defaultAmount,
    defaultPercentBp,
    isTaxable,
    isBpjsBase,
    isFixed,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'salary_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalaryComponent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('default_amount')) {
      context.handle(
        _defaultAmountMeta,
        defaultAmount.isAcceptableOrUnknown(
          data['default_amount']!,
          _defaultAmountMeta,
        ),
      );
    }
    if (data.containsKey('default_percent_bp')) {
      context.handle(
        _defaultPercentBpMeta,
        defaultPercentBp.isAcceptableOrUnknown(
          data['default_percent_bp']!,
          _defaultPercentBpMeta,
        ),
      );
    }
    if (data.containsKey('is_taxable')) {
      context.handle(
        _isTaxableMeta,
        isTaxable.isAcceptableOrUnknown(data['is_taxable']!, _isTaxableMeta),
      );
    }
    if (data.containsKey('is_bpjs_base')) {
      context.handle(
        _isBpjsBaseMeta,
        isBpjsBase.isAcceptableOrUnknown(
          data['is_bpjs_base']!,
          _isBpjsBaseMeta,
        ),
      );
    }
    if (data.containsKey('is_fixed')) {
      context.handle(
        _isFixedMeta,
        isFixed.isAcceptableOrUnknown(data['is_fixed']!, _isFixedMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalaryComponent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalaryComponent(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      type: $SalaryComponentsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      calcType: $SalaryComponentsTable.$convertercalcType.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}calc_type'],
        )!,
      ),
      defaultAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_amount'],
      )!,
      defaultPercentBp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_percent_bp'],
      )!,
      isTaxable: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_taxable'],
      )!,
      isBpjsBase: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_bpjs_base'],
      )!,
      isFixed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_fixed'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $SalaryComponentsTable createAlias(String alias) {
    return $SalaryComponentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ComponentType, String, String> $convertertype =
      const EnumNameConverter<ComponentType>(ComponentType.values);
  static JsonTypeConverter2<ComponentCalcType, String, String>
  $convertercalcType = const EnumNameConverter<ComponentCalcType>(
    ComponentCalcType.values,
  );
}

class SalaryComponent extends DataClass implements Insertable<SalaryComponent> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String code;
  final String name;
  final ComponentType type;
  final ComponentCalcType calcType;
  final int defaultAmount;
  final int defaultPercentBp;
  final bool isTaxable;
  final bool isBpjsBase;
  final bool isFixed;
  final bool isActive;
  const SalaryComponent({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    required this.calcType,
    required this.defaultAmount,
    required this.defaultPercentBp,
    required this.isTaxable,
    required this.isBpjsBase,
    required this.isFixed,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    {
      map['type'] = Variable<String>(
        $SalaryComponentsTable.$convertertype.toSql(type),
      );
    }
    {
      map['calc_type'] = Variable<String>(
        $SalaryComponentsTable.$convertercalcType.toSql(calcType),
      );
    }
    map['default_amount'] = Variable<int>(defaultAmount);
    map['default_percent_bp'] = Variable<int>(defaultPercentBp);
    map['is_taxable'] = Variable<bool>(isTaxable);
    map['is_bpjs_base'] = Variable<bool>(isBpjsBase);
    map['is_fixed'] = Variable<bool>(isFixed);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  SalaryComponentsCompanion toCompanion(bool nullToAbsent) {
    return SalaryComponentsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      code: Value(code),
      name: Value(name),
      type: Value(type),
      calcType: Value(calcType),
      defaultAmount: Value(defaultAmount),
      defaultPercentBp: Value(defaultPercentBp),
      isTaxable: Value(isTaxable),
      isBpjsBase: Value(isBpjsBase),
      isFixed: Value(isFixed),
      isActive: Value(isActive),
    );
  }

  factory SalaryComponent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalaryComponent(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      type: $SalaryComponentsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      calcType: $SalaryComponentsTable.$convertercalcType.fromJson(
        serializer.fromJson<String>(json['calcType']),
      ),
      defaultAmount: serializer.fromJson<int>(json['defaultAmount']),
      defaultPercentBp: serializer.fromJson<int>(json['defaultPercentBp']),
      isTaxable: serializer.fromJson<bool>(json['isTaxable']),
      isBpjsBase: serializer.fromJson<bool>(json['isBpjsBase']),
      isFixed: serializer.fromJson<bool>(json['isFixed']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(
        $SalaryComponentsTable.$convertertype.toJson(type),
      ),
      'calcType': serializer.toJson<String>(
        $SalaryComponentsTable.$convertercalcType.toJson(calcType),
      ),
      'defaultAmount': serializer.toJson<int>(defaultAmount),
      'defaultPercentBp': serializer.toJson<int>(defaultPercentBp),
      'isTaxable': serializer.toJson<bool>(isTaxable),
      'isBpjsBase': serializer.toJson<bool>(isBpjsBase),
      'isFixed': serializer.toJson<bool>(isFixed),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  SalaryComponent copyWith({
    int? createdAt,
    int? updatedAt,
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
  }) => SalaryComponent(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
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
  SalaryComponent copyWithCompanion(SalaryComponentsCompanion data) {
    return SalaryComponent(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      calcType: data.calcType.present ? data.calcType.value : this.calcType,
      defaultAmount: data.defaultAmount.present
          ? data.defaultAmount.value
          : this.defaultAmount,
      defaultPercentBp: data.defaultPercentBp.present
          ? data.defaultPercentBp.value
          : this.defaultPercentBp,
      isTaxable: data.isTaxable.present ? data.isTaxable.value : this.isTaxable,
      isBpjsBase: data.isBpjsBase.present
          ? data.isBpjsBase.value
          : this.isBpjsBase,
      isFixed: data.isFixed.present ? data.isFixed.value : this.isFixed,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalaryComponent(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('calcType: $calcType, ')
          ..write('defaultAmount: $defaultAmount, ')
          ..write('defaultPercentBp: $defaultPercentBp, ')
          ..write('isTaxable: $isTaxable, ')
          ..write('isBpjsBase: $isBpjsBase, ')
          ..write('isFixed: $isFixed, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    code,
    name,
    type,
    calcType,
    defaultAmount,
    defaultPercentBp,
    isTaxable,
    isBpjsBase,
    isFixed,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalaryComponent &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.type == this.type &&
          other.calcType == this.calcType &&
          other.defaultAmount == this.defaultAmount &&
          other.defaultPercentBp == this.defaultPercentBp &&
          other.isTaxable == this.isTaxable &&
          other.isBpjsBase == this.isBpjsBase &&
          other.isFixed == this.isFixed &&
          other.isActive == this.isActive);
}

class SalaryComponentsCompanion extends UpdateCompanion<SalaryComponent> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<ComponentType> type;
  final Value<ComponentCalcType> calcType;
  final Value<int> defaultAmount;
  final Value<int> defaultPercentBp;
  final Value<bool> isTaxable;
  final Value<bool> isBpjsBase;
  final Value<bool> isFixed;
  final Value<bool> isActive;
  const SalaryComponentsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.calcType = const Value.absent(),
    this.defaultAmount = const Value.absent(),
    this.defaultPercentBp = const Value.absent(),
    this.isTaxable = const Value.absent(),
    this.isBpjsBase = const Value.absent(),
    this.isFixed = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  SalaryComponentsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String code,
    required String name,
    required ComponentType type,
    required ComponentCalcType calcType,
    this.defaultAmount = const Value.absent(),
    this.defaultPercentBp = const Value.absent(),
    this.isTaxable = const Value.absent(),
    this.isBpjsBase = const Value.absent(),
    this.isFixed = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : code = Value(code),
       name = Value(name),
       type = Value(type),
       calcType = Value(calcType);
  static Insertable<SalaryComponent> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? type,
    Expression<String>? calcType,
    Expression<int>? defaultAmount,
    Expression<int>? defaultPercentBp,
    Expression<bool>? isTaxable,
    Expression<bool>? isBpjsBase,
    Expression<bool>? isFixed,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (calcType != null) 'calc_type': calcType,
      if (defaultAmount != null) 'default_amount': defaultAmount,
      if (defaultPercentBp != null) 'default_percent_bp': defaultPercentBp,
      if (isTaxable != null) 'is_taxable': isTaxable,
      if (isBpjsBase != null) 'is_bpjs_base': isBpjsBase,
      if (isFixed != null) 'is_fixed': isFixed,
      if (isActive != null) 'is_active': isActive,
    });
  }

  SalaryComponentsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<ComponentType>? type,
    Value<ComponentCalcType>? calcType,
    Value<int>? defaultAmount,
    Value<int>? defaultPercentBp,
    Value<bool>? isTaxable,
    Value<bool>? isBpjsBase,
    Value<bool>? isFixed,
    Value<bool>? isActive,
  }) {
    return SalaryComponentsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $SalaryComponentsTable.$convertertype.toSql(type.value),
      );
    }
    if (calcType.present) {
      map['calc_type'] = Variable<String>(
        $SalaryComponentsTable.$convertercalcType.toSql(calcType.value),
      );
    }
    if (defaultAmount.present) {
      map['default_amount'] = Variable<int>(defaultAmount.value);
    }
    if (defaultPercentBp.present) {
      map['default_percent_bp'] = Variable<int>(defaultPercentBp.value);
    }
    if (isTaxable.present) {
      map['is_taxable'] = Variable<bool>(isTaxable.value);
    }
    if (isBpjsBase.present) {
      map['is_bpjs_base'] = Variable<bool>(isBpjsBase.value);
    }
    if (isFixed.present) {
      map['is_fixed'] = Variable<bool>(isFixed.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalaryComponentsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('calcType: $calcType, ')
          ..write('defaultAmount: $defaultAmount, ')
          ..write('defaultPercentBp: $defaultPercentBp, ')
          ..write('isTaxable: $isTaxable, ')
          ..write('isBpjsBase: $isBpjsBase, ')
          ..write('isFixed: $isFixed, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $EmployeeComponentsTable extends EmployeeComponents
    with TableInfo<$EmployeeComponentsTable, EmployeeComponent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EmployeeComponentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES employees (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _componentIdMeta = const VerificationMeta(
    'componentId',
  );
  @override
  late final GeneratedColumn<int> componentId = GeneratedColumn<int>(
    'component_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES salary_components (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _overrideAmountMeta = const VerificationMeta(
    'overrideAmount',
  );
  @override
  late final GeneratedColumn<int> overrideAmount = GeneratedColumn<int>(
    'override_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _overridePercentBpMeta = const VerificationMeta(
    'overridePercentBp',
  );
  @override
  late final GeneratedColumn<int> overridePercentBp = GeneratedColumn<int>(
    'override_percent_bp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    employeeId,
    componentId,
    overrideAmount,
    overridePercentBp,
    startDate,
    endDate,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'employee_components';
  @override
  VerificationContext validateIntegrity(
    Insertable<EmployeeComponent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('component_id')) {
      context.handle(
        _componentIdMeta,
        componentId.isAcceptableOrUnknown(
          data['component_id']!,
          _componentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_componentIdMeta);
    }
    if (data.containsKey('override_amount')) {
      context.handle(
        _overrideAmountMeta,
        overrideAmount.isAcceptableOrUnknown(
          data['override_amount']!,
          _overrideAmountMeta,
        ),
      );
    }
    if (data.containsKey('override_percent_bp')) {
      context.handle(
        _overridePercentBpMeta,
        overridePercentBp.isAcceptableOrUnknown(
          data['override_percent_bp']!,
          _overridePercentBpMeta,
        ),
      );
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {employeeId, componentId, startDate},
  ];
  @override
  EmployeeComponent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EmployeeComponent(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      componentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}component_id'],
      )!,
      overrideAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}override_amount'],
      )!,
      overridePercentBp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}override_percent_bp'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $EmployeeComponentsTable createAlias(String alias) {
    return $EmployeeComponentsTable(attachedDatabase, alias);
  }
}

class EmployeeComponent extends DataClass
    implements Insertable<EmployeeComponent> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int employeeId;
  final int componentId;
  final int overrideAmount;
  final int overridePercentBp;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isActive;
  const EmployeeComponent({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.employeeId,
    required this.componentId,
    required this.overrideAmount,
    required this.overridePercentBp,
    required this.startDate,
    this.endDate,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['employee_id'] = Variable<int>(employeeId);
    map['component_id'] = Variable<int>(componentId);
    map['override_amount'] = Variable<int>(overrideAmount);
    map['override_percent_bp'] = Variable<int>(overridePercentBp);
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  EmployeeComponentsCompanion toCompanion(bool nullToAbsent) {
    return EmployeeComponentsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      employeeId: Value(employeeId),
      componentId: Value(componentId),
      overrideAmount: Value(overrideAmount),
      overridePercentBp: Value(overridePercentBp),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      isActive: Value(isActive),
    );
  }

  factory EmployeeComponent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EmployeeComponent(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      componentId: serializer.fromJson<int>(json['componentId']),
      overrideAmount: serializer.fromJson<int>(json['overrideAmount']),
      overridePercentBp: serializer.fromJson<int>(json['overridePercentBp']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'employeeId': serializer.toJson<int>(employeeId),
      'componentId': serializer.toJson<int>(componentId),
      'overrideAmount': serializer.toJson<int>(overrideAmount),
      'overridePercentBp': serializer.toJson<int>(overridePercentBp),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  EmployeeComponent copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? employeeId,
    int? componentId,
    int? overrideAmount,
    int? overridePercentBp,
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    bool? isActive,
  }) => EmployeeComponent(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    employeeId: employeeId ?? this.employeeId,
    componentId: componentId ?? this.componentId,
    overrideAmount: overrideAmount ?? this.overrideAmount,
    overridePercentBp: overridePercentBp ?? this.overridePercentBp,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    isActive: isActive ?? this.isActive,
  );
  EmployeeComponent copyWithCompanion(EmployeeComponentsCompanion data) {
    return EmployeeComponent(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      componentId: data.componentId.present
          ? data.componentId.value
          : this.componentId,
      overrideAmount: data.overrideAmount.present
          ? data.overrideAmount.value
          : this.overrideAmount,
      overridePercentBp: data.overridePercentBp.present
          ? data.overridePercentBp.value
          : this.overridePercentBp,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeComponent(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('componentId: $componentId, ')
          ..write('overrideAmount: $overrideAmount, ')
          ..write('overridePercentBp: $overridePercentBp, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    employeeId,
    componentId,
    overrideAmount,
    overridePercentBp,
    startDate,
    endDate,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EmployeeComponent &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.employeeId == this.employeeId &&
          other.componentId == this.componentId &&
          other.overrideAmount == this.overrideAmount &&
          other.overridePercentBp == this.overridePercentBp &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isActive == this.isActive);
}

class EmployeeComponentsCompanion extends UpdateCompanion<EmployeeComponent> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> employeeId;
  final Value<int> componentId;
  final Value<int> overrideAmount;
  final Value<int> overridePercentBp;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<bool> isActive;
  const EmployeeComponentsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.componentId = const Value.absent(),
    this.overrideAmount = const Value.absent(),
    this.overridePercentBp = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  EmployeeComponentsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int employeeId,
    required int componentId,
    this.overrideAmount = const Value.absent(),
    this.overridePercentBp = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.isActive = const Value.absent(),
  }) : employeeId = Value(employeeId),
       componentId = Value(componentId),
       startDate = Value(startDate);
  static Insertable<EmployeeComponent> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? employeeId,
    Expression<int>? componentId,
    Expression<int>? overrideAmount,
    Expression<int>? overridePercentBp,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (employeeId != null) 'employee_id': employeeId,
      if (componentId != null) 'component_id': componentId,
      if (overrideAmount != null) 'override_amount': overrideAmount,
      if (overridePercentBp != null) 'override_percent_bp': overridePercentBp,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isActive != null) 'is_active': isActive,
    });
  }

  EmployeeComponentsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? employeeId,
    Value<int>? componentId,
    Value<int>? overrideAmount,
    Value<int>? overridePercentBp,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<bool>? isActive,
  }) {
    return EmployeeComponentsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      componentId: componentId ?? this.componentId,
      overrideAmount: overrideAmount ?? this.overrideAmount,
      overridePercentBp: overridePercentBp ?? this.overridePercentBp,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (componentId.present) {
      map['component_id'] = Variable<int>(componentId.value);
    }
    if (overrideAmount.present) {
      map['override_amount'] = Variable<int>(overrideAmount.value);
    }
    if (overridePercentBp.present) {
      map['override_percent_bp'] = Variable<int>(overridePercentBp.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EmployeeComponentsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('componentId: $componentId, ')
          ..write('overrideAmount: $overrideAmount, ')
          ..write('overridePercentBp: $overridePercentBp, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

class $AttendanceSummariesTable extends AttendanceSummaries
    with TableInfo<$AttendanceSummariesTable, AttendanceSummary> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttendanceSummariesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES employees (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _presentDaysMeta = const VerificationMeta(
    'presentDays',
  );
  @override
  late final GeneratedColumn<int> presentDays = GeneratedColumn<int>(
    'present_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _sickDaysMeta = const VerificationMeta(
    'sickDays',
  );
  @override
  late final GeneratedColumn<int> sickDays = GeneratedColumn<int>(
    'sick_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _permitDaysMeta = const VerificationMeta(
    'permitDays',
  );
  @override
  late final GeneratedColumn<int> permitDays = GeneratedColumn<int>(
    'permit_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _leaveDaysMeta = const VerificationMeta(
    'leaveDays',
  );
  @override
  late final GeneratedColumn<int> leaveDays = GeneratedColumn<int>(
    'leave_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _absentDaysMeta = const VerificationMeta(
    'absentDays',
  );
  @override
  late final GeneratedColumn<int> absentDays = GeneratedColumn<int>(
    'absent_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lateCountMeta = const VerificationMeta(
    'lateCount',
  );
  @override
  late final GeneratedColumn<int> lateCount = GeneratedColumn<int>(
    'late_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    employeeId,
    year,
    month,
    presentDays,
    sickDays,
    permitDays,
    leaveDays,
    absentDays,
    lateCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attendance_summaries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AttendanceSummary> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('present_days')) {
      context.handle(
        _presentDaysMeta,
        presentDays.isAcceptableOrUnknown(
          data['present_days']!,
          _presentDaysMeta,
        ),
      );
    }
    if (data.containsKey('sick_days')) {
      context.handle(
        _sickDaysMeta,
        sickDays.isAcceptableOrUnknown(data['sick_days']!, _sickDaysMeta),
      );
    }
    if (data.containsKey('permit_days')) {
      context.handle(
        _permitDaysMeta,
        permitDays.isAcceptableOrUnknown(data['permit_days']!, _permitDaysMeta),
      );
    }
    if (data.containsKey('leave_days')) {
      context.handle(
        _leaveDaysMeta,
        leaveDays.isAcceptableOrUnknown(data['leave_days']!, _leaveDaysMeta),
      );
    }
    if (data.containsKey('absent_days')) {
      context.handle(
        _absentDaysMeta,
        absentDays.isAcceptableOrUnknown(data['absent_days']!, _absentDaysMeta),
      );
    }
    if (data.containsKey('late_count')) {
      context.handle(
        _lateCountMeta,
        lateCount.isAcceptableOrUnknown(data['late_count']!, _lateCountMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {employeeId, year, month},
  ];
  @override
  AttendanceSummary map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttendanceSummary(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      presentDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}present_days'],
      )!,
      sickDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sick_days'],
      )!,
      permitDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}permit_days'],
      )!,
      leaveDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}leave_days'],
      )!,
      absentDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}absent_days'],
      )!,
      lateCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}late_count'],
      )!,
    );
  }

  @override
  $AttendanceSummariesTable createAlias(String alias) {
    return $AttendanceSummariesTable(attachedDatabase, alias);
  }
}

class AttendanceSummary extends DataClass
    implements Insertable<AttendanceSummary> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int employeeId;
  final int year;
  final int month;
  final int presentDays;
  final int sickDays;
  final int permitDays;
  final int leaveDays;
  final int absentDays;
  final int lateCount;
  const AttendanceSummary({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.employeeId,
    required this.year,
    required this.month,
    required this.presentDays,
    required this.sickDays,
    required this.permitDays,
    required this.leaveDays,
    required this.absentDays,
    required this.lateCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['employee_id'] = Variable<int>(employeeId);
    map['year'] = Variable<int>(year);
    map['month'] = Variable<int>(month);
    map['present_days'] = Variable<int>(presentDays);
    map['sick_days'] = Variable<int>(sickDays);
    map['permit_days'] = Variable<int>(permitDays);
    map['leave_days'] = Variable<int>(leaveDays);
    map['absent_days'] = Variable<int>(absentDays);
    map['late_count'] = Variable<int>(lateCount);
    return map;
  }

  AttendanceSummariesCompanion toCompanion(bool nullToAbsent) {
    return AttendanceSummariesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      employeeId: Value(employeeId),
      year: Value(year),
      month: Value(month),
      presentDays: Value(presentDays),
      sickDays: Value(sickDays),
      permitDays: Value(permitDays),
      leaveDays: Value(leaveDays),
      absentDays: Value(absentDays),
      lateCount: Value(lateCount),
    );
  }

  factory AttendanceSummary.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttendanceSummary(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      year: serializer.fromJson<int>(json['year']),
      month: serializer.fromJson<int>(json['month']),
      presentDays: serializer.fromJson<int>(json['presentDays']),
      sickDays: serializer.fromJson<int>(json['sickDays']),
      permitDays: serializer.fromJson<int>(json['permitDays']),
      leaveDays: serializer.fromJson<int>(json['leaveDays']),
      absentDays: serializer.fromJson<int>(json['absentDays']),
      lateCount: serializer.fromJson<int>(json['lateCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'employeeId': serializer.toJson<int>(employeeId),
      'year': serializer.toJson<int>(year),
      'month': serializer.toJson<int>(month),
      'presentDays': serializer.toJson<int>(presentDays),
      'sickDays': serializer.toJson<int>(sickDays),
      'permitDays': serializer.toJson<int>(permitDays),
      'leaveDays': serializer.toJson<int>(leaveDays),
      'absentDays': serializer.toJson<int>(absentDays),
      'lateCount': serializer.toJson<int>(lateCount),
    };
  }

  AttendanceSummary copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? employeeId,
    int? year,
    int? month,
    int? presentDays,
    int? sickDays,
    int? permitDays,
    int? leaveDays,
    int? absentDays,
    int? lateCount,
  }) => AttendanceSummary(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    employeeId: employeeId ?? this.employeeId,
    year: year ?? this.year,
    month: month ?? this.month,
    presentDays: presentDays ?? this.presentDays,
    sickDays: sickDays ?? this.sickDays,
    permitDays: permitDays ?? this.permitDays,
    leaveDays: leaveDays ?? this.leaveDays,
    absentDays: absentDays ?? this.absentDays,
    lateCount: lateCount ?? this.lateCount,
  );
  AttendanceSummary copyWithCompanion(AttendanceSummariesCompanion data) {
    return AttendanceSummary(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      year: data.year.present ? data.year.value : this.year,
      month: data.month.present ? data.month.value : this.month,
      presentDays: data.presentDays.present
          ? data.presentDays.value
          : this.presentDays,
      sickDays: data.sickDays.present ? data.sickDays.value : this.sickDays,
      permitDays: data.permitDays.present
          ? data.permitDays.value
          : this.permitDays,
      leaveDays: data.leaveDays.present ? data.leaveDays.value : this.leaveDays,
      absentDays: data.absentDays.present
          ? data.absentDays.value
          : this.absentDays,
      lateCount: data.lateCount.present ? data.lateCount.value : this.lateCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceSummary(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('presentDays: $presentDays, ')
          ..write('sickDays: $sickDays, ')
          ..write('permitDays: $permitDays, ')
          ..write('leaveDays: $leaveDays, ')
          ..write('absentDays: $absentDays, ')
          ..write('lateCount: $lateCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    employeeId,
    year,
    month,
    presentDays,
    sickDays,
    permitDays,
    leaveDays,
    absentDays,
    lateCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttendanceSummary &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.employeeId == this.employeeId &&
          other.year == this.year &&
          other.month == this.month &&
          other.presentDays == this.presentDays &&
          other.sickDays == this.sickDays &&
          other.permitDays == this.permitDays &&
          other.leaveDays == this.leaveDays &&
          other.absentDays == this.absentDays &&
          other.lateCount == this.lateCount);
}

class AttendanceSummariesCompanion extends UpdateCompanion<AttendanceSummary> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> employeeId;
  final Value<int> year;
  final Value<int> month;
  final Value<int> presentDays;
  final Value<int> sickDays;
  final Value<int> permitDays;
  final Value<int> leaveDays;
  final Value<int> absentDays;
  final Value<int> lateCount;
  const AttendanceSummariesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.year = const Value.absent(),
    this.month = const Value.absent(),
    this.presentDays = const Value.absent(),
    this.sickDays = const Value.absent(),
    this.permitDays = const Value.absent(),
    this.leaveDays = const Value.absent(),
    this.absentDays = const Value.absent(),
    this.lateCount = const Value.absent(),
  });
  AttendanceSummariesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int employeeId,
    required int year,
    required int month,
    this.presentDays = const Value.absent(),
    this.sickDays = const Value.absent(),
    this.permitDays = const Value.absent(),
    this.leaveDays = const Value.absent(),
    this.absentDays = const Value.absent(),
    this.lateCount = const Value.absent(),
  }) : employeeId = Value(employeeId),
       year = Value(year),
       month = Value(month);
  static Insertable<AttendanceSummary> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? employeeId,
    Expression<int>? year,
    Expression<int>? month,
    Expression<int>? presentDays,
    Expression<int>? sickDays,
    Expression<int>? permitDays,
    Expression<int>? leaveDays,
    Expression<int>? absentDays,
    Expression<int>? lateCount,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (employeeId != null) 'employee_id': employeeId,
      if (year != null) 'year': year,
      if (month != null) 'month': month,
      if (presentDays != null) 'present_days': presentDays,
      if (sickDays != null) 'sick_days': sickDays,
      if (permitDays != null) 'permit_days': permitDays,
      if (leaveDays != null) 'leave_days': leaveDays,
      if (absentDays != null) 'absent_days': absentDays,
      if (lateCount != null) 'late_count': lateCount,
    });
  }

  AttendanceSummariesCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? employeeId,
    Value<int>? year,
    Value<int>? month,
    Value<int>? presentDays,
    Value<int>? sickDays,
    Value<int>? permitDays,
    Value<int>? leaveDays,
    Value<int>? absentDays,
    Value<int>? lateCount,
  }) {
    return AttendanceSummariesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      year: year ?? this.year,
      month: month ?? this.month,
      presentDays: presentDays ?? this.presentDays,
      sickDays: sickDays ?? this.sickDays,
      permitDays: permitDays ?? this.permitDays,
      leaveDays: leaveDays ?? this.leaveDays,
      absentDays: absentDays ?? this.absentDays,
      lateCount: lateCount ?? this.lateCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (presentDays.present) {
      map['present_days'] = Variable<int>(presentDays.value);
    }
    if (sickDays.present) {
      map['sick_days'] = Variable<int>(sickDays.value);
    }
    if (permitDays.present) {
      map['permit_days'] = Variable<int>(permitDays.value);
    }
    if (leaveDays.present) {
      map['leave_days'] = Variable<int>(leaveDays.value);
    }
    if (absentDays.present) {
      map['absent_days'] = Variable<int>(absentDays.value);
    }
    if (lateCount.present) {
      map['late_count'] = Variable<int>(lateCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttendanceSummariesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('presentDays: $presentDays, ')
          ..write('sickDays: $sickDays, ')
          ..write('permitDays: $permitDays, ')
          ..write('leaveDays: $leaveDays, ')
          ..write('absentDays: $absentDays, ')
          ..write('lateCount: $lateCount')
          ..write(')'))
        .toString();
  }
}

class $OvertimeEntriesTable extends OvertimeEntries
    with TableInfo<$OvertimeEntriesTable, OvertimeEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OvertimeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES employees (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _workDateMeta = const VerificationMeta(
    'workDate',
  );
  @override
  late final GeneratedColumn<DateTime> workDate = GeneratedColumn<DateTime>(
    'work_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _multiplierBpMeta = const VerificationMeta(
    'multiplierBp',
  );
  @override
  late final GeneratedColumn<int> multiplierBp = GeneratedColumn<int>(
    'multiplier_bp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    employeeId,
    workDate,
    minutes,
    multiplierBp,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'overtime_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<OvertimeEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('work_date')) {
      context.handle(
        _workDateMeta,
        workDate.isAcceptableOrUnknown(data['work_date']!, _workDateMeta),
      );
    } else if (isInserting) {
      context.missing(_workDateMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    if (data.containsKey('multiplier_bp')) {
      context.handle(
        _multiplierBpMeta,
        multiplierBp.isAcceptableOrUnknown(
          data['multiplier_bp']!,
          _multiplierBpMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_multiplierBpMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OvertimeEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OvertimeEntry(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      workDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}work_date'],
      )!,
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
      multiplierBp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}multiplier_bp'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $OvertimeEntriesTable createAlias(String alias) {
    return $OvertimeEntriesTable(attachedDatabase, alias);
  }
}

class OvertimeEntry extends DataClass implements Insertable<OvertimeEntry> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int employeeId;
  final DateTime workDate;
  final int minutes;
  final int multiplierBp;
  final String note;
  const OvertimeEntry({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.employeeId,
    required this.workDate,
    required this.minutes,
    required this.multiplierBp,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['employee_id'] = Variable<int>(employeeId);
    map['work_date'] = Variable<DateTime>(workDate);
    map['minutes'] = Variable<int>(minutes);
    map['multiplier_bp'] = Variable<int>(multiplierBp);
    map['note'] = Variable<String>(note);
    return map;
  }

  OvertimeEntriesCompanion toCompanion(bool nullToAbsent) {
    return OvertimeEntriesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      employeeId: Value(employeeId),
      workDate: Value(workDate),
      minutes: Value(minutes),
      multiplierBp: Value(multiplierBp),
      note: Value(note),
    );
  }

  factory OvertimeEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OvertimeEntry(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      workDate: serializer.fromJson<DateTime>(json['workDate']),
      minutes: serializer.fromJson<int>(json['minutes']),
      multiplierBp: serializer.fromJson<int>(json['multiplierBp']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'employeeId': serializer.toJson<int>(employeeId),
      'workDate': serializer.toJson<DateTime>(workDate),
      'minutes': serializer.toJson<int>(minutes),
      'multiplierBp': serializer.toJson<int>(multiplierBp),
      'note': serializer.toJson<String>(note),
    };
  }

  OvertimeEntry copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? employeeId,
    DateTime? workDate,
    int? minutes,
    int? multiplierBp,
    String? note,
  }) => OvertimeEntry(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    employeeId: employeeId ?? this.employeeId,
    workDate: workDate ?? this.workDate,
    minutes: minutes ?? this.minutes,
    multiplierBp: multiplierBp ?? this.multiplierBp,
    note: note ?? this.note,
  );
  OvertimeEntry copyWithCompanion(OvertimeEntriesCompanion data) {
    return OvertimeEntry(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      workDate: data.workDate.present ? data.workDate.value : this.workDate,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
      multiplierBp: data.multiplierBp.present
          ? data.multiplierBp.value
          : this.multiplierBp,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OvertimeEntry(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('workDate: $workDate, ')
          ..write('minutes: $minutes, ')
          ..write('multiplierBp: $multiplierBp, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    employeeId,
    workDate,
    minutes,
    multiplierBp,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OvertimeEntry &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.employeeId == this.employeeId &&
          other.workDate == this.workDate &&
          other.minutes == this.minutes &&
          other.multiplierBp == this.multiplierBp &&
          other.note == this.note);
}

class OvertimeEntriesCompanion extends UpdateCompanion<OvertimeEntry> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> employeeId;
  final Value<DateTime> workDate;
  final Value<int> minutes;
  final Value<int> multiplierBp;
  final Value<String> note;
  const OvertimeEntriesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.workDate = const Value.absent(),
    this.minutes = const Value.absent(),
    this.multiplierBp = const Value.absent(),
    this.note = const Value.absent(),
  });
  OvertimeEntriesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int employeeId,
    required DateTime workDate,
    required int minutes,
    required int multiplierBp,
    this.note = const Value.absent(),
  }) : employeeId = Value(employeeId),
       workDate = Value(workDate),
       minutes = Value(minutes),
       multiplierBp = Value(multiplierBp);
  static Insertable<OvertimeEntry> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? employeeId,
    Expression<DateTime>? workDate,
    Expression<int>? minutes,
    Expression<int>? multiplierBp,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (employeeId != null) 'employee_id': employeeId,
      if (workDate != null) 'work_date': workDate,
      if (minutes != null) 'minutes': minutes,
      if (multiplierBp != null) 'multiplier_bp': multiplierBp,
      if (note != null) 'note': note,
    });
  }

  OvertimeEntriesCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? employeeId,
    Value<DateTime>? workDate,
    Value<int>? minutes,
    Value<int>? multiplierBp,
    Value<String>? note,
  }) {
    return OvertimeEntriesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      workDate: workDate ?? this.workDate,
      minutes: minutes ?? this.minutes,
      multiplierBp: multiplierBp ?? this.multiplierBp,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (workDate.present) {
      map['work_date'] = Variable<DateTime>(workDate.value);
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (multiplierBp.present) {
      map['multiplier_bp'] = Variable<int>(multiplierBp.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OvertimeEntriesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('workDate: $workDate, ')
          ..write('minutes: $minutes, ')
          ..write('multiplierBp: $multiplierBp, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $LoansTable extends Loans with TableInfo<$LoansTable, Loan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES employees (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _principalMeta = const VerificationMeta(
    'principal',
  );
  @override
  late final GeneratedColumn<int> principal = GeneratedColumn<int>(
    'principal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installmentAmountMeta = const VerificationMeta(
    'installmentAmount',
  );
  @override
  late final GeneratedColumn<int> installmentAmount = GeneratedColumn<int>(
    'installment_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tenorMonthsMeta = const VerificationMeta(
    'tenorMonths',
  );
  @override
  late final GeneratedColumn<int> tenorMonths = GeneratedColumn<int>(
    'tenor_months',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remainingBalanceMeta = const VerificationMeta(
    'remainingBalance',
  );
  @override
  late final GeneratedColumn<int> remainingBalance = GeneratedColumn<int>(
    'remaining_balance',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<LoanStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<LoanStatus>($LoansTable.$converterstatus);
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    employeeId,
    principal,
    installmentAmount,
    tenorMonths,
    startDate,
    remainingBalance,
    status,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loans';
  @override
  VerificationContext validateIntegrity(
    Insertable<Loan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('principal')) {
      context.handle(
        _principalMeta,
        principal.isAcceptableOrUnknown(data['principal']!, _principalMeta),
      );
    } else if (isInserting) {
      context.missing(_principalMeta);
    }
    if (data.containsKey('installment_amount')) {
      context.handle(
        _installmentAmountMeta,
        installmentAmount.isAcceptableOrUnknown(
          data['installment_amount']!,
          _installmentAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installmentAmountMeta);
    }
    if (data.containsKey('tenor_months')) {
      context.handle(
        _tenorMonthsMeta,
        tenorMonths.isAcceptableOrUnknown(
          data['tenor_months']!,
          _tenorMonthsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tenorMonthsMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('remaining_balance')) {
      context.handle(
        _remainingBalanceMeta,
        remainingBalance.isAcceptableOrUnknown(
          data['remaining_balance']!,
          _remainingBalanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remainingBalanceMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Loan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Loan(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      principal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}principal'],
      )!,
      installmentAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installment_amount'],
      )!,
      tenorMonths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tenor_months'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      remainingBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}remaining_balance'],
      )!,
      status: $LoansTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $LoansTable createAlias(String alias) {
    return $LoansTable(attachedDatabase, alias);
  }

  static TypeConverter<LoanStatus, String> $converterstatus =
      const LoanStatusConverter();
}

class Loan extends DataClass implements Insertable<Loan> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int employeeId;
  final int principal;
  final int installmentAmount;
  final int tenorMonths;
  final DateTime startDate;
  final int remainingBalance;
  final LoanStatus status;
  final String note;
  const Loan({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.employeeId,
    required this.principal,
    required this.installmentAmount,
    required this.tenorMonths,
    required this.startDate,
    required this.remainingBalance,
    required this.status,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['employee_id'] = Variable<int>(employeeId);
    map['principal'] = Variable<int>(principal);
    map['installment_amount'] = Variable<int>(installmentAmount);
    map['tenor_months'] = Variable<int>(tenorMonths);
    map['start_date'] = Variable<DateTime>(startDate);
    map['remaining_balance'] = Variable<int>(remainingBalance);
    {
      map['status'] = Variable<String>(
        $LoansTable.$converterstatus.toSql(status),
      );
    }
    map['note'] = Variable<String>(note);
    return map;
  }

  LoansCompanion toCompanion(bool nullToAbsent) {
    return LoansCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      employeeId: Value(employeeId),
      principal: Value(principal),
      installmentAmount: Value(installmentAmount),
      tenorMonths: Value(tenorMonths),
      startDate: Value(startDate),
      remainingBalance: Value(remainingBalance),
      status: Value(status),
      note: Value(note),
    );
  }

  factory Loan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Loan(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      principal: serializer.fromJson<int>(json['principal']),
      installmentAmount: serializer.fromJson<int>(json['installmentAmount']),
      tenorMonths: serializer.fromJson<int>(json['tenorMonths']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      remainingBalance: serializer.fromJson<int>(json['remainingBalance']),
      status: serializer.fromJson<LoanStatus>(json['status']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'employeeId': serializer.toJson<int>(employeeId),
      'principal': serializer.toJson<int>(principal),
      'installmentAmount': serializer.toJson<int>(installmentAmount),
      'tenorMonths': serializer.toJson<int>(tenorMonths),
      'startDate': serializer.toJson<DateTime>(startDate),
      'remainingBalance': serializer.toJson<int>(remainingBalance),
      'status': serializer.toJson<LoanStatus>(status),
      'note': serializer.toJson<String>(note),
    };
  }

  Loan copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? employeeId,
    int? principal,
    int? installmentAmount,
    int? tenorMonths,
    DateTime? startDate,
    int? remainingBalance,
    LoanStatus? status,
    String? note,
  }) => Loan(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    employeeId: employeeId ?? this.employeeId,
    principal: principal ?? this.principal,
    installmentAmount: installmentAmount ?? this.installmentAmount,
    tenorMonths: tenorMonths ?? this.tenorMonths,
    startDate: startDate ?? this.startDate,
    remainingBalance: remainingBalance ?? this.remainingBalance,
    status: status ?? this.status,
    note: note ?? this.note,
  );
  Loan copyWithCompanion(LoansCompanion data) {
    return Loan(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      principal: data.principal.present ? data.principal.value : this.principal,
      installmentAmount: data.installmentAmount.present
          ? data.installmentAmount.value
          : this.installmentAmount,
      tenorMonths: data.tenorMonths.present
          ? data.tenorMonths.value
          : this.tenorMonths,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      remainingBalance: data.remainingBalance.present
          ? data.remainingBalance.value
          : this.remainingBalance,
      status: data.status.present ? data.status.value : this.status,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Loan(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('principal: $principal, ')
          ..write('installmentAmount: $installmentAmount, ')
          ..write('tenorMonths: $tenorMonths, ')
          ..write('startDate: $startDate, ')
          ..write('remainingBalance: $remainingBalance, ')
          ..write('status: $status, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    employeeId,
    principal,
    installmentAmount,
    tenorMonths,
    startDate,
    remainingBalance,
    status,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Loan &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.employeeId == this.employeeId &&
          other.principal == this.principal &&
          other.installmentAmount == this.installmentAmount &&
          other.tenorMonths == this.tenorMonths &&
          other.startDate == this.startDate &&
          other.remainingBalance == this.remainingBalance &&
          other.status == this.status &&
          other.note == this.note);
}

class LoansCompanion extends UpdateCompanion<Loan> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> employeeId;
  final Value<int> principal;
  final Value<int> installmentAmount;
  final Value<int> tenorMonths;
  final Value<DateTime> startDate;
  final Value<int> remainingBalance;
  final Value<LoanStatus> status;
  final Value<String> note;
  const LoansCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.principal = const Value.absent(),
    this.installmentAmount = const Value.absent(),
    this.tenorMonths = const Value.absent(),
    this.startDate = const Value.absent(),
    this.remainingBalance = const Value.absent(),
    this.status = const Value.absent(),
    this.note = const Value.absent(),
  });
  LoansCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int employeeId,
    required int principal,
    required int installmentAmount,
    required int tenorMonths,
    required DateTime startDate,
    required int remainingBalance,
    required LoanStatus status,
    this.note = const Value.absent(),
  }) : employeeId = Value(employeeId),
       principal = Value(principal),
       installmentAmount = Value(installmentAmount),
       tenorMonths = Value(tenorMonths),
       startDate = Value(startDate),
       remainingBalance = Value(remainingBalance),
       status = Value(status);
  static Insertable<Loan> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? employeeId,
    Expression<int>? principal,
    Expression<int>? installmentAmount,
    Expression<int>? tenorMonths,
    Expression<DateTime>? startDate,
    Expression<int>? remainingBalance,
    Expression<String>? status,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (employeeId != null) 'employee_id': employeeId,
      if (principal != null) 'principal': principal,
      if (installmentAmount != null) 'installment_amount': installmentAmount,
      if (tenorMonths != null) 'tenor_months': tenorMonths,
      if (startDate != null) 'start_date': startDate,
      if (remainingBalance != null) 'remaining_balance': remainingBalance,
      if (status != null) 'status': status,
      if (note != null) 'note': note,
    });
  }

  LoansCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? employeeId,
    Value<int>? principal,
    Value<int>? installmentAmount,
    Value<int>? tenorMonths,
    Value<DateTime>? startDate,
    Value<int>? remainingBalance,
    Value<LoanStatus>? status,
    Value<String>? note,
  }) {
    return LoansCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      principal: principal ?? this.principal,
      installmentAmount: installmentAmount ?? this.installmentAmount,
      tenorMonths: tenorMonths ?? this.tenorMonths,
      startDate: startDate ?? this.startDate,
      remainingBalance: remainingBalance ?? this.remainingBalance,
      status: status ?? this.status,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (principal.present) {
      map['principal'] = Variable<int>(principal.value);
    }
    if (installmentAmount.present) {
      map['installment_amount'] = Variable<int>(installmentAmount.value);
    }
    if (tenorMonths.present) {
      map['tenor_months'] = Variable<int>(tenorMonths.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (remainingBalance.present) {
      map['remaining_balance'] = Variable<int>(remainingBalance.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $LoansTable.$converterstatus.toSql(status.value),
      );
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoansCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('employeeId: $employeeId, ')
          ..write('principal: $principal, ')
          ..write('installmentAmount: $installmentAmount, ')
          ..write('tenorMonths: $tenorMonths, ')
          ..write('startDate: $startDate, ')
          ..write('remainingBalance: $remainingBalance, ')
          ..write('status: $status, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $PayrollPeriodsTable extends PayrollPeriods
    with TableInfo<$PayrollPeriodsTable, PayrollPeriod> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayrollPeriodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthMeta = const VerificationMeta('month');
  @override
  late final GeneratedColumn<int> month = GeneratedColumn<int>(
    'month',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta(
    'startDate',
  );
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta(
    'endDate',
  );
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workDaysMeta = const VerificationMeta(
    'workDays',
  );
  @override
  late final GeneratedColumn<int> workDays = GeneratedColumn<int>(
    'work_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PeriodStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('draft'),
      ).withConverter<PeriodStatus>($PayrollPeriodsTable.$converterstatus);
  static const VerificationMeta _totalGrossMeta = const VerificationMeta(
    'totalGross',
  );
  @override
  late final GeneratedColumn<int> totalGross = GeneratedColumn<int>(
    'total_gross',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalNetMeta = const VerificationMeta(
    'totalNet',
  );
  @override
  late final GeneratedColumn<int> totalNet = GeneratedColumn<int>(
    'total_net',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _employeeCountMeta = const VerificationMeta(
    'employeeCount',
  );
  @override
  late final GeneratedColumn<int> employeeCount = GeneratedColumn<int>(
    'employee_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _approvedByMeta = const VerificationMeta(
    'approvedBy',
  );
  @override
  late final GeneratedColumn<int> approvedBy = GeneratedColumn<int>(
    'approved_by',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES app_users (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _approvedAtMeta = const VerificationMeta(
    'approvedAt',
  );
  @override
  late final GeneratedColumn<DateTime> approvedAt = GeneratedColumn<DateTime>(
    'approved_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    year,
    month,
    startDate,
    endDate,
    workDays,
    status,
    totalGross,
    totalNet,
    employeeCount,
    approvedBy,
    approvedAt,
    paidAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payroll_periods';
  @override
  VerificationContext validateIntegrity(
    Insertable<PayrollPeriod> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    } else if (isInserting) {
      context.missing(_yearMeta);
    }
    if (data.containsKey('month')) {
      context.handle(
        _monthMeta,
        month.isAcceptableOrUnknown(data['month']!, _monthMeta),
      );
    } else if (isInserting) {
      context.missing(_monthMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(
        _startDateMeta,
        startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta),
      );
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(
        _endDateMeta,
        endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta),
      );
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('work_days')) {
      context.handle(
        _workDaysMeta,
        workDays.isAcceptableOrUnknown(data['work_days']!, _workDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_workDaysMeta);
    }
    if (data.containsKey('total_gross')) {
      context.handle(
        _totalGrossMeta,
        totalGross.isAcceptableOrUnknown(data['total_gross']!, _totalGrossMeta),
      );
    }
    if (data.containsKey('total_net')) {
      context.handle(
        _totalNetMeta,
        totalNet.isAcceptableOrUnknown(data['total_net']!, _totalNetMeta),
      );
    }
    if (data.containsKey('employee_count')) {
      context.handle(
        _employeeCountMeta,
        employeeCount.isAcceptableOrUnknown(
          data['employee_count']!,
          _employeeCountMeta,
        ),
      );
    }
    if (data.containsKey('approved_by')) {
      context.handle(
        _approvedByMeta,
        approvedBy.isAcceptableOrUnknown(data['approved_by']!, _approvedByMeta),
      );
    }
    if (data.containsKey('approved_at')) {
      context.handle(
        _approvedAtMeta,
        approvedAt.isAcceptableOrUnknown(data['approved_at']!, _approvedAtMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {year, month},
  ];
  @override
  PayrollPeriod map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PayrollPeriod(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      )!,
      month: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month'],
      )!,
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      )!,
      workDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}work_days'],
      )!,
      status: $PayrollPeriodsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      totalGross: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_gross'],
      )!,
      totalNet: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_net'],
      )!,
      employeeCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_count'],
      )!,
      approvedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}approved_by'],
      ),
      approvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}approved_at'],
      ),
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      ),
    );
  }

  @override
  $PayrollPeriodsTable createAlias(String alias) {
    return $PayrollPeriodsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<PeriodStatus, String, String> $converterstatus =
      const EnumNameConverter<PeriodStatus>(PeriodStatus.values);
}

class PayrollPeriod extends DataClass implements Insertable<PayrollPeriod> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int year;
  final int month;
  final DateTime startDate;
  final DateTime endDate;
  final int workDays;
  final PeriodStatus status;
  final int totalGross;
  final int totalNet;
  final int employeeCount;
  final int? approvedBy;
  final DateTime? approvedAt;
  final DateTime? paidAt;
  const PayrollPeriod({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.year,
    required this.month,
    required this.startDate,
    required this.endDate,
    required this.workDays,
    required this.status,
    required this.totalGross,
    required this.totalNet,
    required this.employeeCount,
    this.approvedBy,
    this.approvedAt,
    this.paidAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['year'] = Variable<int>(year);
    map['month'] = Variable<int>(month);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    map['work_days'] = Variable<int>(workDays);
    {
      map['status'] = Variable<String>(
        $PayrollPeriodsTable.$converterstatus.toSql(status),
      );
    }
    map['total_gross'] = Variable<int>(totalGross);
    map['total_net'] = Variable<int>(totalNet);
    map['employee_count'] = Variable<int>(employeeCount);
    if (!nullToAbsent || approvedBy != null) {
      map['approved_by'] = Variable<int>(approvedBy);
    }
    if (!nullToAbsent || approvedAt != null) {
      map['approved_at'] = Variable<DateTime>(approvedAt);
    }
    if (!nullToAbsent || paidAt != null) {
      map['paid_at'] = Variable<DateTime>(paidAt);
    }
    return map;
  }

  PayrollPeriodsCompanion toCompanion(bool nullToAbsent) {
    return PayrollPeriodsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      year: Value(year),
      month: Value(month),
      startDate: Value(startDate),
      endDate: Value(endDate),
      workDays: Value(workDays),
      status: Value(status),
      totalGross: Value(totalGross),
      totalNet: Value(totalNet),
      employeeCount: Value(employeeCount),
      approvedBy: approvedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedBy),
      approvedAt: approvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedAt),
      paidAt: paidAt == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAt),
    );
  }

  factory PayrollPeriod.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PayrollPeriod(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      year: serializer.fromJson<int>(json['year']),
      month: serializer.fromJson<int>(json['month']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      workDays: serializer.fromJson<int>(json['workDays']),
      status: $PayrollPeriodsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      totalGross: serializer.fromJson<int>(json['totalGross']),
      totalNet: serializer.fromJson<int>(json['totalNet']),
      employeeCount: serializer.fromJson<int>(json['employeeCount']),
      approvedBy: serializer.fromJson<int?>(json['approvedBy']),
      approvedAt: serializer.fromJson<DateTime?>(json['approvedAt']),
      paidAt: serializer.fromJson<DateTime?>(json['paidAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'year': serializer.toJson<int>(year),
      'month': serializer.toJson<int>(month),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'workDays': serializer.toJson<int>(workDays),
      'status': serializer.toJson<String>(
        $PayrollPeriodsTable.$converterstatus.toJson(status),
      ),
      'totalGross': serializer.toJson<int>(totalGross),
      'totalNet': serializer.toJson<int>(totalNet),
      'employeeCount': serializer.toJson<int>(employeeCount),
      'approvedBy': serializer.toJson<int?>(approvedBy),
      'approvedAt': serializer.toJson<DateTime?>(approvedAt),
      'paidAt': serializer.toJson<DateTime?>(paidAt),
    };
  }

  PayrollPeriod copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? year,
    int? month,
    DateTime? startDate,
    DateTime? endDate,
    int? workDays,
    PeriodStatus? status,
    int? totalGross,
    int? totalNet,
    int? employeeCount,
    Value<int?> approvedBy = const Value.absent(),
    Value<DateTime?> approvedAt = const Value.absent(),
    Value<DateTime?> paidAt = const Value.absent(),
  }) => PayrollPeriod(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    year: year ?? this.year,
    month: month ?? this.month,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    workDays: workDays ?? this.workDays,
    status: status ?? this.status,
    totalGross: totalGross ?? this.totalGross,
    totalNet: totalNet ?? this.totalNet,
    employeeCount: employeeCount ?? this.employeeCount,
    approvedBy: approvedBy.present ? approvedBy.value : this.approvedBy,
    approvedAt: approvedAt.present ? approvedAt.value : this.approvedAt,
    paidAt: paidAt.present ? paidAt.value : this.paidAt,
  );
  PayrollPeriod copyWithCompanion(PayrollPeriodsCompanion data) {
    return PayrollPeriod(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      year: data.year.present ? data.year.value : this.year,
      month: data.month.present ? data.month.value : this.month,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      workDays: data.workDays.present ? data.workDays.value : this.workDays,
      status: data.status.present ? data.status.value : this.status,
      totalGross: data.totalGross.present
          ? data.totalGross.value
          : this.totalGross,
      totalNet: data.totalNet.present ? data.totalNet.value : this.totalNet,
      employeeCount: data.employeeCount.present
          ? data.employeeCount.value
          : this.employeeCount,
      approvedBy: data.approvedBy.present
          ? data.approvedBy.value
          : this.approvedBy,
      approvedAt: data.approvedAt.present
          ? data.approvedAt.value
          : this.approvedAt,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PayrollPeriod(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('workDays: $workDays, ')
          ..write('status: $status, ')
          ..write('totalGross: $totalGross, ')
          ..write('totalNet: $totalNet, ')
          ..write('employeeCount: $employeeCount, ')
          ..write('approvedBy: $approvedBy, ')
          ..write('approvedAt: $approvedAt, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    year,
    month,
    startDate,
    endDate,
    workDays,
    status,
    totalGross,
    totalNet,
    employeeCount,
    approvedBy,
    approvedAt,
    paidAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PayrollPeriod &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.year == this.year &&
          other.month == this.month &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.workDays == this.workDays &&
          other.status == this.status &&
          other.totalGross == this.totalGross &&
          other.totalNet == this.totalNet &&
          other.employeeCount == this.employeeCount &&
          other.approvedBy == this.approvedBy &&
          other.approvedAt == this.approvedAt &&
          other.paidAt == this.paidAt);
}

class PayrollPeriodsCompanion extends UpdateCompanion<PayrollPeriod> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> year;
  final Value<int> month;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<int> workDays;
  final Value<PeriodStatus> status;
  final Value<int> totalGross;
  final Value<int> totalNet;
  final Value<int> employeeCount;
  final Value<int?> approvedBy;
  final Value<DateTime?> approvedAt;
  final Value<DateTime?> paidAt;
  const PayrollPeriodsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.year = const Value.absent(),
    this.month = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.workDays = const Value.absent(),
    this.status = const Value.absent(),
    this.totalGross = const Value.absent(),
    this.totalNet = const Value.absent(),
    this.employeeCount = const Value.absent(),
    this.approvedBy = const Value.absent(),
    this.approvedAt = const Value.absent(),
    this.paidAt = const Value.absent(),
  });
  PayrollPeriodsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int year,
    required int month,
    required DateTime startDate,
    required DateTime endDate,
    required int workDays,
    this.status = const Value.absent(),
    this.totalGross = const Value.absent(),
    this.totalNet = const Value.absent(),
    this.employeeCount = const Value.absent(),
    this.approvedBy = const Value.absent(),
    this.approvedAt = const Value.absent(),
    this.paidAt = const Value.absent(),
  }) : year = Value(year),
       month = Value(month),
       startDate = Value(startDate),
       endDate = Value(endDate),
       workDays = Value(workDays);
  static Insertable<PayrollPeriod> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? year,
    Expression<int>? month,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<int>? workDays,
    Expression<String>? status,
    Expression<int>? totalGross,
    Expression<int>? totalNet,
    Expression<int>? employeeCount,
    Expression<int>? approvedBy,
    Expression<DateTime>? approvedAt,
    Expression<DateTime>? paidAt,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (year != null) 'year': year,
      if (month != null) 'month': month,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (workDays != null) 'work_days': workDays,
      if (status != null) 'status': status,
      if (totalGross != null) 'total_gross': totalGross,
      if (totalNet != null) 'total_net': totalNet,
      if (employeeCount != null) 'employee_count': employeeCount,
      if (approvedBy != null) 'approved_by': approvedBy,
      if (approvedAt != null) 'approved_at': approvedAt,
      if (paidAt != null) 'paid_at': paidAt,
    });
  }

  PayrollPeriodsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? year,
    Value<int>? month,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<int>? workDays,
    Value<PeriodStatus>? status,
    Value<int>? totalGross,
    Value<int>? totalNet,
    Value<int>? employeeCount,
    Value<int?>? approvedBy,
    Value<DateTime?>? approvedAt,
    Value<DateTime?>? paidAt,
  }) {
    return PayrollPeriodsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      year: year ?? this.year,
      month: month ?? this.month,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      workDays: workDays ?? this.workDays,
      status: status ?? this.status,
      totalGross: totalGross ?? this.totalGross,
      totalNet: totalNet ?? this.totalNet,
      employeeCount: employeeCount ?? this.employeeCount,
      approvedBy: approvedBy ?? this.approvedBy,
      approvedAt: approvedAt ?? this.approvedAt,
      paidAt: paidAt ?? this.paidAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (month.present) {
      map['month'] = Variable<int>(month.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (workDays.present) {
      map['work_days'] = Variable<int>(workDays.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $PayrollPeriodsTable.$converterstatus.toSql(status.value),
      );
    }
    if (totalGross.present) {
      map['total_gross'] = Variable<int>(totalGross.value);
    }
    if (totalNet.present) {
      map['total_net'] = Variable<int>(totalNet.value);
    }
    if (employeeCount.present) {
      map['employee_count'] = Variable<int>(employeeCount.value);
    }
    if (approvedBy.present) {
      map['approved_by'] = Variable<int>(approvedBy.value);
    }
    if (approvedAt.present) {
      map['approved_at'] = Variable<DateTime>(approvedAt.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayrollPeriodsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('year: $year, ')
          ..write('month: $month, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('workDays: $workDays, ')
          ..write('status: $status, ')
          ..write('totalGross: $totalGross, ')
          ..write('totalNet: $totalNet, ')
          ..write('employeeCount: $employeeCount, ')
          ..write('approvedBy: $approvedBy, ')
          ..write('approvedAt: $approvedAt, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }
}

class $LoanInstallmentsTable extends LoanInstallments
    with TableInfo<$LoanInstallmentsTable, LoanInstallment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoanInstallmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _loanIdMeta = const VerificationMeta('loanId');
  @override
  late final GeneratedColumn<int> loanId = GeneratedColumn<int>(
    'loan_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES loans (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<int> periodId = GeneratedColumn<int>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payroll_periods (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<DateTime> paidAt = GeneratedColumn<DateTime>(
    'paid_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    loanId,
    periodId,
    amount,
    paidAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loan_installments';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoanInstallment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('loan_id')) {
      context.handle(
        _loanIdMeta,
        loanId.isAcceptableOrUnknown(data['loan_id']!, _loanIdMeta),
      );
    } else if (isInserting) {
      context.missing(_loanIdMeta);
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {loanId, periodId},
  ];
  @override
  LoanInstallment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoanInstallment(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      loanId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}loan_id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}period_id'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}paid_at'],
      ),
    );
  }

  @override
  $LoanInstallmentsTable createAlias(String alias) {
    return $LoanInstallmentsTable(attachedDatabase, alias);
  }
}

class LoanInstallment extends DataClass implements Insertable<LoanInstallment> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int loanId;
  final int periodId;
  final int amount;
  final DateTime? paidAt;
  const LoanInstallment({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.loanId,
    required this.periodId,
    required this.amount,
    this.paidAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['loan_id'] = Variable<int>(loanId);
    map['period_id'] = Variable<int>(periodId);
    map['amount'] = Variable<int>(amount);
    if (!nullToAbsent || paidAt != null) {
      map['paid_at'] = Variable<DateTime>(paidAt);
    }
    return map;
  }

  LoanInstallmentsCompanion toCompanion(bool nullToAbsent) {
    return LoanInstallmentsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      loanId: Value(loanId),
      periodId: Value(periodId),
      amount: Value(amount),
      paidAt: paidAt == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAt),
    );
  }

  factory LoanInstallment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoanInstallment(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      loanId: serializer.fromJson<int>(json['loanId']),
      periodId: serializer.fromJson<int>(json['periodId']),
      amount: serializer.fromJson<int>(json['amount']),
      paidAt: serializer.fromJson<DateTime?>(json['paidAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'loanId': serializer.toJson<int>(loanId),
      'periodId': serializer.toJson<int>(periodId),
      'amount': serializer.toJson<int>(amount),
      'paidAt': serializer.toJson<DateTime?>(paidAt),
    };
  }

  LoanInstallment copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? loanId,
    int? periodId,
    int? amount,
    Value<DateTime?> paidAt = const Value.absent(),
  }) => LoanInstallment(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    loanId: loanId ?? this.loanId,
    periodId: periodId ?? this.periodId,
    amount: amount ?? this.amount,
    paidAt: paidAt.present ? paidAt.value : this.paidAt,
  );
  LoanInstallment copyWithCompanion(LoanInstallmentsCompanion data) {
    return LoanInstallment(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      loanId: data.loanId.present ? data.loanId.value : this.loanId,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      amount: data.amount.present ? data.amount.value : this.amount,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoanInstallment(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('loanId: $loanId, ')
          ..write('periodId: $periodId, ')
          ..write('amount: $amount, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(createdAt, updatedAt, id, loanId, periodId, amount, paidAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoanInstallment &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.loanId == this.loanId &&
          other.periodId == this.periodId &&
          other.amount == this.amount &&
          other.paidAt == this.paidAt);
}

class LoanInstallmentsCompanion extends UpdateCompanion<LoanInstallment> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> loanId;
  final Value<int> periodId;
  final Value<int> amount;
  final Value<DateTime?> paidAt;
  const LoanInstallmentsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.loanId = const Value.absent(),
    this.periodId = const Value.absent(),
    this.amount = const Value.absent(),
    this.paidAt = const Value.absent(),
  });
  LoanInstallmentsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int loanId,
    required int periodId,
    required int amount,
    this.paidAt = const Value.absent(),
  }) : loanId = Value(loanId),
       periodId = Value(periodId),
       amount = Value(amount);
  static Insertable<LoanInstallment> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? loanId,
    Expression<int>? periodId,
    Expression<int>? amount,
    Expression<DateTime>? paidAt,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (loanId != null) 'loan_id': loanId,
      if (periodId != null) 'period_id': periodId,
      if (amount != null) 'amount': amount,
      if (paidAt != null) 'paid_at': paidAt,
    });
  }

  LoanInstallmentsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? loanId,
    Value<int>? periodId,
    Value<int>? amount,
    Value<DateTime?>? paidAt,
  }) {
    return LoanInstallmentsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      loanId: loanId ?? this.loanId,
      periodId: periodId ?? this.periodId,
      amount: amount ?? this.amount,
      paidAt: paidAt ?? this.paidAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (loanId.present) {
      map['loan_id'] = Variable<int>(loanId.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<int>(periodId.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<DateTime>(paidAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoanInstallmentsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('loanId: $loanId, ')
          ..write('periodId: $periodId, ')
          ..write('amount: $amount, ')
          ..write('paidAt: $paidAt')
          ..write(')'))
        .toString();
  }
}

class $PayslipsTable extends Payslips with TableInfo<$PayslipsTable, Payslip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayslipsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<int> periodId = GeneratedColumn<int>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payroll_periods (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES employees (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _baseSalarySnapshotMeta =
      const VerificationMeta('baseSalarySnapshot');
  @override
  late final GeneratedColumn<int> baseSalarySnapshot = GeneratedColumn<int>(
    'base_salary_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _grossIncomeMeta = const VerificationMeta(
    'grossIncome',
  );
  @override
  late final GeneratedColumn<int> grossIncome = GeneratedColumn<int>(
    'gross_income',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalEarningsMeta = const VerificationMeta(
    'totalEarnings',
  );
  @override
  late final GeneratedColumn<int> totalEarnings = GeneratedColumn<int>(
    'total_earnings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalDeductionsMeta = const VerificationMeta(
    'totalDeductions',
  );
  @override
  late final GeneratedColumn<int> totalDeductions = GeneratedColumn<int>(
    'total_deductions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bpjsEmployeeMeta = const VerificationMeta(
    'bpjsEmployee',
  );
  @override
  late final GeneratedColumn<int> bpjsEmployee = GeneratedColumn<int>(
    'bpjs_employee',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bpjsEmployerMeta = const VerificationMeta(
    'bpjsEmployer',
  );
  @override
  late final GeneratedColumn<int> bpjsEmployer = GeneratedColumn<int>(
    'bpjs_employer',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taxAmountMeta = const VerificationMeta(
    'taxAmount',
  );
  @override
  late final GeneratedColumn<int> taxAmount = GeneratedColumn<int>(
    'tax_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _netPayMeta = const VerificationMeta('netPay');
  @override
  late final GeneratedColumn<int> netPay = GeneratedColumn<int>(
    'net_pay',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employeeNameSnapshotMeta =
      const VerificationMeta('employeeNameSnapshot');
  @override
  late final GeneratedColumn<String> employeeNameSnapshot =
      GeneratedColumn<String>(
        'employee_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _employeeCodeSnapshotMeta =
      const VerificationMeta('employeeCodeSnapshot');
  @override
  late final GeneratedColumn<String> employeeCodeSnapshot =
      GeneratedColumn<String>(
        'employee_code_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _departmentSnapshotMeta =
      const VerificationMeta('departmentSnapshot');
  @override
  late final GeneratedColumn<String> departmentSnapshot =
      GeneratedColumn<String>(
        'department_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _positionSnapshotMeta = const VerificationMeta(
    'positionSnapshot',
  );
  @override
  late final GeneratedColumn<String> positionSnapshot = GeneratedColumn<String>(
    'position_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PtkpStatus, String> ptkpSnapshot =
      GeneratedColumn<String>(
        'ptkp_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PtkpStatus>($PayslipsTable.$converterptkpSnapshot);
  static const VerificationMeta _hasWarningMeta = const VerificationMeta(
    'hasWarning',
  );
  @override
  late final GeneratedColumn<bool> hasWarning = GeneratedColumn<bool>(
    'has_warning',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_warning" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    periodId,
    employeeId,
    baseSalarySnapshot,
    grossIncome,
    totalEarnings,
    totalDeductions,
    bpjsEmployee,
    bpjsEmployer,
    taxAmount,
    netPay,
    employeeNameSnapshot,
    employeeCodeSnapshot,
    departmentSnapshot,
    positionSnapshot,
    ptkpSnapshot,
    hasWarning,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payslips';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payslip> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('base_salary_snapshot')) {
      context.handle(
        _baseSalarySnapshotMeta,
        baseSalarySnapshot.isAcceptableOrUnknown(
          data['base_salary_snapshot']!,
          _baseSalarySnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseSalarySnapshotMeta);
    }
    if (data.containsKey('gross_income')) {
      context.handle(
        _grossIncomeMeta,
        grossIncome.isAcceptableOrUnknown(
          data['gross_income']!,
          _grossIncomeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_grossIncomeMeta);
    }
    if (data.containsKey('total_earnings')) {
      context.handle(
        _totalEarningsMeta,
        totalEarnings.isAcceptableOrUnknown(
          data['total_earnings']!,
          _totalEarningsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalEarningsMeta);
    }
    if (data.containsKey('total_deductions')) {
      context.handle(
        _totalDeductionsMeta,
        totalDeductions.isAcceptableOrUnknown(
          data['total_deductions']!,
          _totalDeductionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalDeductionsMeta);
    }
    if (data.containsKey('bpjs_employee')) {
      context.handle(
        _bpjsEmployeeMeta,
        bpjsEmployee.isAcceptableOrUnknown(
          data['bpjs_employee']!,
          _bpjsEmployeeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bpjsEmployeeMeta);
    }
    if (data.containsKey('bpjs_employer')) {
      context.handle(
        _bpjsEmployerMeta,
        bpjsEmployer.isAcceptableOrUnknown(
          data['bpjs_employer']!,
          _bpjsEmployerMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bpjsEmployerMeta);
    }
    if (data.containsKey('tax_amount')) {
      context.handle(
        _taxAmountMeta,
        taxAmount.isAcceptableOrUnknown(data['tax_amount']!, _taxAmountMeta),
      );
    } else if (isInserting) {
      context.missing(_taxAmountMeta);
    }
    if (data.containsKey('net_pay')) {
      context.handle(
        _netPayMeta,
        netPay.isAcceptableOrUnknown(data['net_pay']!, _netPayMeta),
      );
    } else if (isInserting) {
      context.missing(_netPayMeta);
    }
    if (data.containsKey('employee_name_snapshot')) {
      context.handle(
        _employeeNameSnapshotMeta,
        employeeNameSnapshot.isAcceptableOrUnknown(
          data['employee_name_snapshot']!,
          _employeeNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeNameSnapshotMeta);
    }
    if (data.containsKey('employee_code_snapshot')) {
      context.handle(
        _employeeCodeSnapshotMeta,
        employeeCodeSnapshot.isAcceptableOrUnknown(
          data['employee_code_snapshot']!,
          _employeeCodeSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeCodeSnapshotMeta);
    }
    if (data.containsKey('department_snapshot')) {
      context.handle(
        _departmentSnapshotMeta,
        departmentSnapshot.isAcceptableOrUnknown(
          data['department_snapshot']!,
          _departmentSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_departmentSnapshotMeta);
    }
    if (data.containsKey('position_snapshot')) {
      context.handle(
        _positionSnapshotMeta,
        positionSnapshot.isAcceptableOrUnknown(
          data['position_snapshot']!,
          _positionSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_positionSnapshotMeta);
    }
    if (data.containsKey('has_warning')) {
      context.handle(
        _hasWarningMeta,
        hasWarning.isAcceptableOrUnknown(data['has_warning']!, _hasWarningMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {periodId, employeeId},
  ];
  @override
  Payslip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payslip(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}period_id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      baseSalarySnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_salary_snapshot'],
      )!,
      grossIncome: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gross_income'],
      )!,
      totalEarnings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_earnings'],
      )!,
      totalDeductions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_deductions'],
      )!,
      bpjsEmployee: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bpjs_employee'],
      )!,
      bpjsEmployer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bpjs_employer'],
      )!,
      taxAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tax_amount'],
      )!,
      netPay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_pay'],
      )!,
      employeeNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_name_snapshot'],
      )!,
      employeeCodeSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}employee_code_snapshot'],
      )!,
      departmentSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}department_snapshot'],
      )!,
      positionSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}position_snapshot'],
      )!,
      ptkpSnapshot: $PayslipsTable.$converterptkpSnapshot.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}ptkp_snapshot'],
        )!,
      ),
      hasWarning: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_warning'],
      )!,
    );
  }

  @override
  $PayslipsTable createAlias(String alias) {
    return $PayslipsTable(attachedDatabase, alias);
  }

  static TypeConverter<PtkpStatus, String> $converterptkpSnapshot =
      const PtkpStatusConverter();
}

class Payslip extends DataClass implements Insertable<Payslip> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int periodId;
  final int employeeId;
  final int baseSalarySnapshot;
  final int grossIncome;
  final int totalEarnings;
  final int totalDeductions;
  final int bpjsEmployee;
  final int bpjsEmployer;
  final int taxAmount;
  final int netPay;
  final String employeeNameSnapshot;
  final String employeeCodeSnapshot;
  final String departmentSnapshot;
  final String positionSnapshot;
  final PtkpStatus ptkpSnapshot;
  final bool hasWarning;
  const Payslip({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.periodId,
    required this.employeeId,
    required this.baseSalarySnapshot,
    required this.grossIncome,
    required this.totalEarnings,
    required this.totalDeductions,
    required this.bpjsEmployee,
    required this.bpjsEmployer,
    required this.taxAmount,
    required this.netPay,
    required this.employeeNameSnapshot,
    required this.employeeCodeSnapshot,
    required this.departmentSnapshot,
    required this.positionSnapshot,
    required this.ptkpSnapshot,
    required this.hasWarning,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['period_id'] = Variable<int>(periodId);
    map['employee_id'] = Variable<int>(employeeId);
    map['base_salary_snapshot'] = Variable<int>(baseSalarySnapshot);
    map['gross_income'] = Variable<int>(grossIncome);
    map['total_earnings'] = Variable<int>(totalEarnings);
    map['total_deductions'] = Variable<int>(totalDeductions);
    map['bpjs_employee'] = Variable<int>(bpjsEmployee);
    map['bpjs_employer'] = Variable<int>(bpjsEmployer);
    map['tax_amount'] = Variable<int>(taxAmount);
    map['net_pay'] = Variable<int>(netPay);
    map['employee_name_snapshot'] = Variable<String>(employeeNameSnapshot);
    map['employee_code_snapshot'] = Variable<String>(employeeCodeSnapshot);
    map['department_snapshot'] = Variable<String>(departmentSnapshot);
    map['position_snapshot'] = Variable<String>(positionSnapshot);
    {
      map['ptkp_snapshot'] = Variable<String>(
        $PayslipsTable.$converterptkpSnapshot.toSql(ptkpSnapshot),
      );
    }
    map['has_warning'] = Variable<bool>(hasWarning);
    return map;
  }

  PayslipsCompanion toCompanion(bool nullToAbsent) {
    return PayslipsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      periodId: Value(periodId),
      employeeId: Value(employeeId),
      baseSalarySnapshot: Value(baseSalarySnapshot),
      grossIncome: Value(grossIncome),
      totalEarnings: Value(totalEarnings),
      totalDeductions: Value(totalDeductions),
      bpjsEmployee: Value(bpjsEmployee),
      bpjsEmployer: Value(bpjsEmployer),
      taxAmount: Value(taxAmount),
      netPay: Value(netPay),
      employeeNameSnapshot: Value(employeeNameSnapshot),
      employeeCodeSnapshot: Value(employeeCodeSnapshot),
      departmentSnapshot: Value(departmentSnapshot),
      positionSnapshot: Value(positionSnapshot),
      ptkpSnapshot: Value(ptkpSnapshot),
      hasWarning: Value(hasWarning),
    );
  }

  factory Payslip.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payslip(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      periodId: serializer.fromJson<int>(json['periodId']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      baseSalarySnapshot: serializer.fromJson<int>(json['baseSalarySnapshot']),
      grossIncome: serializer.fromJson<int>(json['grossIncome']),
      totalEarnings: serializer.fromJson<int>(json['totalEarnings']),
      totalDeductions: serializer.fromJson<int>(json['totalDeductions']),
      bpjsEmployee: serializer.fromJson<int>(json['bpjsEmployee']),
      bpjsEmployer: serializer.fromJson<int>(json['bpjsEmployer']),
      taxAmount: serializer.fromJson<int>(json['taxAmount']),
      netPay: serializer.fromJson<int>(json['netPay']),
      employeeNameSnapshot: serializer.fromJson<String>(
        json['employeeNameSnapshot'],
      ),
      employeeCodeSnapshot: serializer.fromJson<String>(
        json['employeeCodeSnapshot'],
      ),
      departmentSnapshot: serializer.fromJson<String>(
        json['departmentSnapshot'],
      ),
      positionSnapshot: serializer.fromJson<String>(json['positionSnapshot']),
      ptkpSnapshot: serializer.fromJson<PtkpStatus>(json['ptkpSnapshot']),
      hasWarning: serializer.fromJson<bool>(json['hasWarning']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'periodId': serializer.toJson<int>(periodId),
      'employeeId': serializer.toJson<int>(employeeId),
      'baseSalarySnapshot': serializer.toJson<int>(baseSalarySnapshot),
      'grossIncome': serializer.toJson<int>(grossIncome),
      'totalEarnings': serializer.toJson<int>(totalEarnings),
      'totalDeductions': serializer.toJson<int>(totalDeductions),
      'bpjsEmployee': serializer.toJson<int>(bpjsEmployee),
      'bpjsEmployer': serializer.toJson<int>(bpjsEmployer),
      'taxAmount': serializer.toJson<int>(taxAmount),
      'netPay': serializer.toJson<int>(netPay),
      'employeeNameSnapshot': serializer.toJson<String>(employeeNameSnapshot),
      'employeeCodeSnapshot': serializer.toJson<String>(employeeCodeSnapshot),
      'departmentSnapshot': serializer.toJson<String>(departmentSnapshot),
      'positionSnapshot': serializer.toJson<String>(positionSnapshot),
      'ptkpSnapshot': serializer.toJson<PtkpStatus>(ptkpSnapshot),
      'hasWarning': serializer.toJson<bool>(hasWarning),
    };
  }

  Payslip copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? periodId,
    int? employeeId,
    int? baseSalarySnapshot,
    int? grossIncome,
    int? totalEarnings,
    int? totalDeductions,
    int? bpjsEmployee,
    int? bpjsEmployer,
    int? taxAmount,
    int? netPay,
    String? employeeNameSnapshot,
    String? employeeCodeSnapshot,
    String? departmentSnapshot,
    String? positionSnapshot,
    PtkpStatus? ptkpSnapshot,
    bool? hasWarning,
  }) => Payslip(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    periodId: periodId ?? this.periodId,
    employeeId: employeeId ?? this.employeeId,
    baseSalarySnapshot: baseSalarySnapshot ?? this.baseSalarySnapshot,
    grossIncome: grossIncome ?? this.grossIncome,
    totalEarnings: totalEarnings ?? this.totalEarnings,
    totalDeductions: totalDeductions ?? this.totalDeductions,
    bpjsEmployee: bpjsEmployee ?? this.bpjsEmployee,
    bpjsEmployer: bpjsEmployer ?? this.bpjsEmployer,
    taxAmount: taxAmount ?? this.taxAmount,
    netPay: netPay ?? this.netPay,
    employeeNameSnapshot: employeeNameSnapshot ?? this.employeeNameSnapshot,
    employeeCodeSnapshot: employeeCodeSnapshot ?? this.employeeCodeSnapshot,
    departmentSnapshot: departmentSnapshot ?? this.departmentSnapshot,
    positionSnapshot: positionSnapshot ?? this.positionSnapshot,
    ptkpSnapshot: ptkpSnapshot ?? this.ptkpSnapshot,
    hasWarning: hasWarning ?? this.hasWarning,
  );
  Payslip copyWithCompanion(PayslipsCompanion data) {
    return Payslip(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      baseSalarySnapshot: data.baseSalarySnapshot.present
          ? data.baseSalarySnapshot.value
          : this.baseSalarySnapshot,
      grossIncome: data.grossIncome.present
          ? data.grossIncome.value
          : this.grossIncome,
      totalEarnings: data.totalEarnings.present
          ? data.totalEarnings.value
          : this.totalEarnings,
      totalDeductions: data.totalDeductions.present
          ? data.totalDeductions.value
          : this.totalDeductions,
      bpjsEmployee: data.bpjsEmployee.present
          ? data.bpjsEmployee.value
          : this.bpjsEmployee,
      bpjsEmployer: data.bpjsEmployer.present
          ? data.bpjsEmployer.value
          : this.bpjsEmployer,
      taxAmount: data.taxAmount.present ? data.taxAmount.value : this.taxAmount,
      netPay: data.netPay.present ? data.netPay.value : this.netPay,
      employeeNameSnapshot: data.employeeNameSnapshot.present
          ? data.employeeNameSnapshot.value
          : this.employeeNameSnapshot,
      employeeCodeSnapshot: data.employeeCodeSnapshot.present
          ? data.employeeCodeSnapshot.value
          : this.employeeCodeSnapshot,
      departmentSnapshot: data.departmentSnapshot.present
          ? data.departmentSnapshot.value
          : this.departmentSnapshot,
      positionSnapshot: data.positionSnapshot.present
          ? data.positionSnapshot.value
          : this.positionSnapshot,
      ptkpSnapshot: data.ptkpSnapshot.present
          ? data.ptkpSnapshot.value
          : this.ptkpSnapshot,
      hasWarning: data.hasWarning.present
          ? data.hasWarning.value
          : this.hasWarning,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payslip(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('employeeId: $employeeId, ')
          ..write('baseSalarySnapshot: $baseSalarySnapshot, ')
          ..write('grossIncome: $grossIncome, ')
          ..write('totalEarnings: $totalEarnings, ')
          ..write('totalDeductions: $totalDeductions, ')
          ..write('bpjsEmployee: $bpjsEmployee, ')
          ..write('bpjsEmployer: $bpjsEmployer, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('netPay: $netPay, ')
          ..write('employeeNameSnapshot: $employeeNameSnapshot, ')
          ..write('employeeCodeSnapshot: $employeeCodeSnapshot, ')
          ..write('departmentSnapshot: $departmentSnapshot, ')
          ..write('positionSnapshot: $positionSnapshot, ')
          ..write('ptkpSnapshot: $ptkpSnapshot, ')
          ..write('hasWarning: $hasWarning')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    periodId,
    employeeId,
    baseSalarySnapshot,
    grossIncome,
    totalEarnings,
    totalDeductions,
    bpjsEmployee,
    bpjsEmployer,
    taxAmount,
    netPay,
    employeeNameSnapshot,
    employeeCodeSnapshot,
    departmentSnapshot,
    positionSnapshot,
    ptkpSnapshot,
    hasWarning,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payslip &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.periodId == this.periodId &&
          other.employeeId == this.employeeId &&
          other.baseSalarySnapshot == this.baseSalarySnapshot &&
          other.grossIncome == this.grossIncome &&
          other.totalEarnings == this.totalEarnings &&
          other.totalDeductions == this.totalDeductions &&
          other.bpjsEmployee == this.bpjsEmployee &&
          other.bpjsEmployer == this.bpjsEmployer &&
          other.taxAmount == this.taxAmount &&
          other.netPay == this.netPay &&
          other.employeeNameSnapshot == this.employeeNameSnapshot &&
          other.employeeCodeSnapshot == this.employeeCodeSnapshot &&
          other.departmentSnapshot == this.departmentSnapshot &&
          other.positionSnapshot == this.positionSnapshot &&
          other.ptkpSnapshot == this.ptkpSnapshot &&
          other.hasWarning == this.hasWarning);
}

class PayslipsCompanion extends UpdateCompanion<Payslip> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> periodId;
  final Value<int> employeeId;
  final Value<int> baseSalarySnapshot;
  final Value<int> grossIncome;
  final Value<int> totalEarnings;
  final Value<int> totalDeductions;
  final Value<int> bpjsEmployee;
  final Value<int> bpjsEmployer;
  final Value<int> taxAmount;
  final Value<int> netPay;
  final Value<String> employeeNameSnapshot;
  final Value<String> employeeCodeSnapshot;
  final Value<String> departmentSnapshot;
  final Value<String> positionSnapshot;
  final Value<PtkpStatus> ptkpSnapshot;
  final Value<bool> hasWarning;
  const PayslipsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.periodId = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.baseSalarySnapshot = const Value.absent(),
    this.grossIncome = const Value.absent(),
    this.totalEarnings = const Value.absent(),
    this.totalDeductions = const Value.absent(),
    this.bpjsEmployee = const Value.absent(),
    this.bpjsEmployer = const Value.absent(),
    this.taxAmount = const Value.absent(),
    this.netPay = const Value.absent(),
    this.employeeNameSnapshot = const Value.absent(),
    this.employeeCodeSnapshot = const Value.absent(),
    this.departmentSnapshot = const Value.absent(),
    this.positionSnapshot = const Value.absent(),
    this.ptkpSnapshot = const Value.absent(),
    this.hasWarning = const Value.absent(),
  });
  PayslipsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int periodId,
    required int employeeId,
    required int baseSalarySnapshot,
    required int grossIncome,
    required int totalEarnings,
    required int totalDeductions,
    required int bpjsEmployee,
    required int bpjsEmployer,
    required int taxAmount,
    required int netPay,
    required String employeeNameSnapshot,
    required String employeeCodeSnapshot,
    required String departmentSnapshot,
    required String positionSnapshot,
    required PtkpStatus ptkpSnapshot,
    this.hasWarning = const Value.absent(),
  }) : periodId = Value(periodId),
       employeeId = Value(employeeId),
       baseSalarySnapshot = Value(baseSalarySnapshot),
       grossIncome = Value(grossIncome),
       totalEarnings = Value(totalEarnings),
       totalDeductions = Value(totalDeductions),
       bpjsEmployee = Value(bpjsEmployee),
       bpjsEmployer = Value(bpjsEmployer),
       taxAmount = Value(taxAmount),
       netPay = Value(netPay),
       employeeNameSnapshot = Value(employeeNameSnapshot),
       employeeCodeSnapshot = Value(employeeCodeSnapshot),
       departmentSnapshot = Value(departmentSnapshot),
       positionSnapshot = Value(positionSnapshot),
       ptkpSnapshot = Value(ptkpSnapshot);
  static Insertable<Payslip> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? periodId,
    Expression<int>? employeeId,
    Expression<int>? baseSalarySnapshot,
    Expression<int>? grossIncome,
    Expression<int>? totalEarnings,
    Expression<int>? totalDeductions,
    Expression<int>? bpjsEmployee,
    Expression<int>? bpjsEmployer,
    Expression<int>? taxAmount,
    Expression<int>? netPay,
    Expression<String>? employeeNameSnapshot,
    Expression<String>? employeeCodeSnapshot,
    Expression<String>? departmentSnapshot,
    Expression<String>? positionSnapshot,
    Expression<String>? ptkpSnapshot,
    Expression<bool>? hasWarning,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (periodId != null) 'period_id': periodId,
      if (employeeId != null) 'employee_id': employeeId,
      if (baseSalarySnapshot != null)
        'base_salary_snapshot': baseSalarySnapshot,
      if (grossIncome != null) 'gross_income': grossIncome,
      if (totalEarnings != null) 'total_earnings': totalEarnings,
      if (totalDeductions != null) 'total_deductions': totalDeductions,
      if (bpjsEmployee != null) 'bpjs_employee': bpjsEmployee,
      if (bpjsEmployer != null) 'bpjs_employer': bpjsEmployer,
      if (taxAmount != null) 'tax_amount': taxAmount,
      if (netPay != null) 'net_pay': netPay,
      if (employeeNameSnapshot != null)
        'employee_name_snapshot': employeeNameSnapshot,
      if (employeeCodeSnapshot != null)
        'employee_code_snapshot': employeeCodeSnapshot,
      if (departmentSnapshot != null) 'department_snapshot': departmentSnapshot,
      if (positionSnapshot != null) 'position_snapshot': positionSnapshot,
      if (ptkpSnapshot != null) 'ptkp_snapshot': ptkpSnapshot,
      if (hasWarning != null) 'has_warning': hasWarning,
    });
  }

  PayslipsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? periodId,
    Value<int>? employeeId,
    Value<int>? baseSalarySnapshot,
    Value<int>? grossIncome,
    Value<int>? totalEarnings,
    Value<int>? totalDeductions,
    Value<int>? bpjsEmployee,
    Value<int>? bpjsEmployer,
    Value<int>? taxAmount,
    Value<int>? netPay,
    Value<String>? employeeNameSnapshot,
    Value<String>? employeeCodeSnapshot,
    Value<String>? departmentSnapshot,
    Value<String>? positionSnapshot,
    Value<PtkpStatus>? ptkpSnapshot,
    Value<bool>? hasWarning,
  }) {
    return PayslipsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      periodId: periodId ?? this.periodId,
      employeeId: employeeId ?? this.employeeId,
      baseSalarySnapshot: baseSalarySnapshot ?? this.baseSalarySnapshot,
      grossIncome: grossIncome ?? this.grossIncome,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      totalDeductions: totalDeductions ?? this.totalDeductions,
      bpjsEmployee: bpjsEmployee ?? this.bpjsEmployee,
      bpjsEmployer: bpjsEmployer ?? this.bpjsEmployer,
      taxAmount: taxAmount ?? this.taxAmount,
      netPay: netPay ?? this.netPay,
      employeeNameSnapshot: employeeNameSnapshot ?? this.employeeNameSnapshot,
      employeeCodeSnapshot: employeeCodeSnapshot ?? this.employeeCodeSnapshot,
      departmentSnapshot: departmentSnapshot ?? this.departmentSnapshot,
      positionSnapshot: positionSnapshot ?? this.positionSnapshot,
      ptkpSnapshot: ptkpSnapshot ?? this.ptkpSnapshot,
      hasWarning: hasWarning ?? this.hasWarning,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<int>(periodId.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (baseSalarySnapshot.present) {
      map['base_salary_snapshot'] = Variable<int>(baseSalarySnapshot.value);
    }
    if (grossIncome.present) {
      map['gross_income'] = Variable<int>(grossIncome.value);
    }
    if (totalEarnings.present) {
      map['total_earnings'] = Variable<int>(totalEarnings.value);
    }
    if (totalDeductions.present) {
      map['total_deductions'] = Variable<int>(totalDeductions.value);
    }
    if (bpjsEmployee.present) {
      map['bpjs_employee'] = Variable<int>(bpjsEmployee.value);
    }
    if (bpjsEmployer.present) {
      map['bpjs_employer'] = Variable<int>(bpjsEmployer.value);
    }
    if (taxAmount.present) {
      map['tax_amount'] = Variable<int>(taxAmount.value);
    }
    if (netPay.present) {
      map['net_pay'] = Variable<int>(netPay.value);
    }
    if (employeeNameSnapshot.present) {
      map['employee_name_snapshot'] = Variable<String>(
        employeeNameSnapshot.value,
      );
    }
    if (employeeCodeSnapshot.present) {
      map['employee_code_snapshot'] = Variable<String>(
        employeeCodeSnapshot.value,
      );
    }
    if (departmentSnapshot.present) {
      map['department_snapshot'] = Variable<String>(departmentSnapshot.value);
    }
    if (positionSnapshot.present) {
      map['position_snapshot'] = Variable<String>(positionSnapshot.value);
    }
    if (ptkpSnapshot.present) {
      map['ptkp_snapshot'] = Variable<String>(
        $PayslipsTable.$converterptkpSnapshot.toSql(ptkpSnapshot.value),
      );
    }
    if (hasWarning.present) {
      map['has_warning'] = Variable<bool>(hasWarning.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayslipsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('employeeId: $employeeId, ')
          ..write('baseSalarySnapshot: $baseSalarySnapshot, ')
          ..write('grossIncome: $grossIncome, ')
          ..write('totalEarnings: $totalEarnings, ')
          ..write('totalDeductions: $totalDeductions, ')
          ..write('bpjsEmployee: $bpjsEmployee, ')
          ..write('bpjsEmployer: $bpjsEmployer, ')
          ..write('taxAmount: $taxAmount, ')
          ..write('netPay: $netPay, ')
          ..write('employeeNameSnapshot: $employeeNameSnapshot, ')
          ..write('employeeCodeSnapshot: $employeeCodeSnapshot, ')
          ..write('departmentSnapshot: $departmentSnapshot, ')
          ..write('positionSnapshot: $positionSnapshot, ')
          ..write('ptkpSnapshot: $ptkpSnapshot, ')
          ..write('hasWarning: $hasWarning')
          ..write(')'))
        .toString();
  }
}

class $PayslipItemsTable extends PayslipItems
    with TableInfo<$PayslipItemsTable, PayslipItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayslipItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _payslipIdMeta = const VerificationMeta(
    'payslipId',
  );
  @override
  late final GeneratedColumn<int> payslipId = GeneratedColumn<int>(
    'payslip_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payslips (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PayslipItemKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PayslipItemKind>($PayslipItemsTable.$converterkind);
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _componentIdMeta = const VerificationMeta(
    'componentId',
  );
  @override
  late final GeneratedColumn<int> componentId = GeneratedColumn<int>(
    'component_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES salary_components (id) ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    payslipId,
    kind,
    label,
    amount,
    sortOrder,
    componentId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payslip_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PayslipItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('payslip_id')) {
      context.handle(
        _payslipIdMeta,
        payslipId.isAcceptableOrUnknown(data['payslip_id']!, _payslipIdMeta),
      );
    } else if (isInserting) {
      context.missing(_payslipIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('component_id')) {
      context.handle(
        _componentIdMeta,
        componentId.isAcceptableOrUnknown(
          data['component_id']!,
          _componentIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PayslipItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PayslipItem(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      payslipId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payslip_id'],
      )!,
      kind: $PayslipItemsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      componentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}component_id'],
      ),
    );
  }

  @override
  $PayslipItemsTable createAlias(String alias) {
    return $PayslipItemsTable(attachedDatabase, alias);
  }

  static TypeConverter<PayslipItemKind, String> $converterkind =
      const PayslipItemKindConverter();
}

class PayslipItem extends DataClass implements Insertable<PayslipItem> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int payslipId;
  final PayslipItemKind kind;
  final String label;
  final int amount;
  final int sortOrder;
  final int? componentId;
  const PayslipItem({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.payslipId,
    required this.kind,
    required this.label,
    required this.amount,
    required this.sortOrder,
    this.componentId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['payslip_id'] = Variable<int>(payslipId);
    {
      map['kind'] = Variable<String>(
        $PayslipItemsTable.$converterkind.toSql(kind),
      );
    }
    map['label'] = Variable<String>(label);
    map['amount'] = Variable<int>(amount);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || componentId != null) {
      map['component_id'] = Variable<int>(componentId);
    }
    return map;
  }

  PayslipItemsCompanion toCompanion(bool nullToAbsent) {
    return PayslipItemsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      payslipId: Value(payslipId),
      kind: Value(kind),
      label: Value(label),
      amount: Value(amount),
      sortOrder: Value(sortOrder),
      componentId: componentId == null && nullToAbsent
          ? const Value.absent()
          : Value(componentId),
    );
  }

  factory PayslipItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PayslipItem(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      payslipId: serializer.fromJson<int>(json['payslipId']),
      kind: serializer.fromJson<PayslipItemKind>(json['kind']),
      label: serializer.fromJson<String>(json['label']),
      amount: serializer.fromJson<int>(json['amount']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      componentId: serializer.fromJson<int?>(json['componentId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'payslipId': serializer.toJson<int>(payslipId),
      'kind': serializer.toJson<PayslipItemKind>(kind),
      'label': serializer.toJson<String>(label),
      'amount': serializer.toJson<int>(amount),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'componentId': serializer.toJson<int?>(componentId),
    };
  }

  PayslipItem copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? payslipId,
    PayslipItemKind? kind,
    String? label,
    int? amount,
    int? sortOrder,
    Value<int?> componentId = const Value.absent(),
  }) => PayslipItem(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    payslipId: payslipId ?? this.payslipId,
    kind: kind ?? this.kind,
    label: label ?? this.label,
    amount: amount ?? this.amount,
    sortOrder: sortOrder ?? this.sortOrder,
    componentId: componentId.present ? componentId.value : this.componentId,
  );
  PayslipItem copyWithCompanion(PayslipItemsCompanion data) {
    return PayslipItem(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      payslipId: data.payslipId.present ? data.payslipId.value : this.payslipId,
      kind: data.kind.present ? data.kind.value : this.kind,
      label: data.label.present ? data.label.value : this.label,
      amount: data.amount.present ? data.amount.value : this.amount,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      componentId: data.componentId.present
          ? data.componentId.value
          : this.componentId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PayslipItem(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('payslipId: $payslipId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('amount: $amount, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('componentId: $componentId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    payslipId,
    kind,
    label,
    amount,
    sortOrder,
    componentId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PayslipItem &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.payslipId == this.payslipId &&
          other.kind == this.kind &&
          other.label == this.label &&
          other.amount == this.amount &&
          other.sortOrder == this.sortOrder &&
          other.componentId == this.componentId);
}

class PayslipItemsCompanion extends UpdateCompanion<PayslipItem> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> payslipId;
  final Value<PayslipItemKind> kind;
  final Value<String> label;
  final Value<int> amount;
  final Value<int> sortOrder;
  final Value<int?> componentId;
  const PayslipItemsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.payslipId = const Value.absent(),
    this.kind = const Value.absent(),
    this.label = const Value.absent(),
    this.amount = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.componentId = const Value.absent(),
  });
  PayslipItemsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int payslipId,
    required PayslipItemKind kind,
    required String label,
    required int amount,
    required int sortOrder,
    this.componentId = const Value.absent(),
  }) : payslipId = Value(payslipId),
       kind = Value(kind),
       label = Value(label),
       amount = Value(amount),
       sortOrder = Value(sortOrder);
  static Insertable<PayslipItem> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? payslipId,
    Expression<String>? kind,
    Expression<String>? label,
    Expression<int>? amount,
    Expression<int>? sortOrder,
    Expression<int>? componentId,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (payslipId != null) 'payslip_id': payslipId,
      if (kind != null) 'kind': kind,
      if (label != null) 'label': label,
      if (amount != null) 'amount': amount,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (componentId != null) 'component_id': componentId,
    });
  }

  PayslipItemsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? payslipId,
    Value<PayslipItemKind>? kind,
    Value<String>? label,
    Value<int>? amount,
    Value<int>? sortOrder,
    Value<int?>? componentId,
  }) {
    return PayslipItemsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      payslipId: payslipId ?? this.payslipId,
      kind: kind ?? this.kind,
      label: label ?? this.label,
      amount: amount ?? this.amount,
      sortOrder: sortOrder ?? this.sortOrder,
      componentId: componentId ?? this.componentId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (payslipId.present) {
      map['payslip_id'] = Variable<int>(payslipId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $PayslipItemsTable.$converterkind.toSql(kind.value),
      );
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (componentId.present) {
      map['component_id'] = Variable<int>(componentId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayslipItemsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('payslipId: $payslipId, ')
          ..write('kind: $kind, ')
          ..write('label: $label, ')
          ..write('amount: $amount, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('componentId: $componentId')
          ..write(')'))
        .toString();
  }
}

class $PayrollAdjustmentsTable extends PayrollAdjustments
    with TableInfo<$PayrollAdjustmentsTable, PayrollAdjustment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayrollAdjustmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _periodIdMeta = const VerificationMeta(
    'periodId',
  );
  @override
  late final GeneratedColumn<int> periodId = GeneratedColumn<int>(
    'period_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payroll_periods (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _employeeIdMeta = const VerificationMeta(
    'employeeId',
  );
  @override
  late final GeneratedColumn<int> employeeId = GeneratedColumn<int>(
    'employee_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES employees (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<AdjustmentType, String> type =
      GeneratedColumn<String>(
        'type',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AdjustmentType>($PayrollAdjustmentsTable.$convertertype);
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<int> amount = GeneratedColumn<int>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<int> createdBy = GeneratedColumn<int>(
    'created_by',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES app_users (id) ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    periodId,
    employeeId,
    type,
    label,
    amount,
    reason,
    createdBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payroll_adjustments';
  @override
  VerificationContext validateIntegrity(
    Insertable<PayrollAdjustment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('period_id')) {
      context.handle(
        _periodIdMeta,
        periodId.isAcceptableOrUnknown(data['period_id']!, _periodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_periodIdMeta);
    }
    if (data.containsKey('employee_id')) {
      context.handle(
        _employeeIdMeta,
        employeeId.isAcceptableOrUnknown(data['employee_id']!, _employeeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_employeeIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    } else if (isInserting) {
      context.missing(_createdByMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PayrollAdjustment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PayrollAdjustment(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      periodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}period_id'],
      )!,
      employeeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_id'],
      )!,
      type: $PayrollAdjustmentsTable.$convertertype.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}type'],
        )!,
      ),
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_by'],
      )!,
    );
  }

  @override
  $PayrollAdjustmentsTable createAlias(String alias) {
    return $PayrollAdjustmentsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AdjustmentType, String, String> $convertertype =
      const EnumNameConverter<AdjustmentType>(AdjustmentType.values);
}

class PayrollAdjustment extends DataClass
    implements Insertable<PayrollAdjustment> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int periodId;
  final int employeeId;
  final AdjustmentType type;
  final String label;
  final int amount;
  final String reason;
  final int createdBy;
  const PayrollAdjustment({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.periodId,
    required this.employeeId,
    required this.type,
    required this.label,
    required this.amount,
    required this.reason,
    required this.createdBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['period_id'] = Variable<int>(periodId);
    map['employee_id'] = Variable<int>(employeeId);
    {
      map['type'] = Variable<String>(
        $PayrollAdjustmentsTable.$convertertype.toSql(type),
      );
    }
    map['label'] = Variable<String>(label);
    map['amount'] = Variable<int>(amount);
    map['reason'] = Variable<String>(reason);
    map['created_by'] = Variable<int>(createdBy);
    return map;
  }

  PayrollAdjustmentsCompanion toCompanion(bool nullToAbsent) {
    return PayrollAdjustmentsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      periodId: Value(periodId),
      employeeId: Value(employeeId),
      type: Value(type),
      label: Value(label),
      amount: Value(amount),
      reason: Value(reason),
      createdBy: Value(createdBy),
    );
  }

  factory PayrollAdjustment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PayrollAdjustment(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      periodId: serializer.fromJson<int>(json['periodId']),
      employeeId: serializer.fromJson<int>(json['employeeId']),
      type: $PayrollAdjustmentsTable.$convertertype.fromJson(
        serializer.fromJson<String>(json['type']),
      ),
      label: serializer.fromJson<String>(json['label']),
      amount: serializer.fromJson<int>(json['amount']),
      reason: serializer.fromJson<String>(json['reason']),
      createdBy: serializer.fromJson<int>(json['createdBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'periodId': serializer.toJson<int>(periodId),
      'employeeId': serializer.toJson<int>(employeeId),
      'type': serializer.toJson<String>(
        $PayrollAdjustmentsTable.$convertertype.toJson(type),
      ),
      'label': serializer.toJson<String>(label),
      'amount': serializer.toJson<int>(amount),
      'reason': serializer.toJson<String>(reason),
      'createdBy': serializer.toJson<int>(createdBy),
    };
  }

  PayrollAdjustment copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? periodId,
    int? employeeId,
    AdjustmentType? type,
    String? label,
    int? amount,
    String? reason,
    int? createdBy,
  }) => PayrollAdjustment(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    periodId: periodId ?? this.periodId,
    employeeId: employeeId ?? this.employeeId,
    type: type ?? this.type,
    label: label ?? this.label,
    amount: amount ?? this.amount,
    reason: reason ?? this.reason,
    createdBy: createdBy ?? this.createdBy,
  );
  PayrollAdjustment copyWithCompanion(PayrollAdjustmentsCompanion data) {
    return PayrollAdjustment(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      periodId: data.periodId.present ? data.periodId.value : this.periodId,
      employeeId: data.employeeId.present
          ? data.employeeId.value
          : this.employeeId,
      type: data.type.present ? data.type.value : this.type,
      label: data.label.present ? data.label.value : this.label,
      amount: data.amount.present ? data.amount.value : this.amount,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PayrollAdjustment(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('employeeId: $employeeId, ')
          ..write('type: $type, ')
          ..write('label: $label, ')
          ..write('amount: $amount, ')
          ..write('reason: $reason, ')
          ..write('createdBy: $createdBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    periodId,
    employeeId,
    type,
    label,
    amount,
    reason,
    createdBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PayrollAdjustment &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.periodId == this.periodId &&
          other.employeeId == this.employeeId &&
          other.type == this.type &&
          other.label == this.label &&
          other.amount == this.amount &&
          other.reason == this.reason &&
          other.createdBy == this.createdBy);
}

class PayrollAdjustmentsCompanion extends UpdateCompanion<PayrollAdjustment> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> periodId;
  final Value<int> employeeId;
  final Value<AdjustmentType> type;
  final Value<String> label;
  final Value<int> amount;
  final Value<String> reason;
  final Value<int> createdBy;
  const PayrollAdjustmentsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.periodId = const Value.absent(),
    this.employeeId = const Value.absent(),
    this.type = const Value.absent(),
    this.label = const Value.absent(),
    this.amount = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdBy = const Value.absent(),
  });
  PayrollAdjustmentsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int periodId,
    required int employeeId,
    required AdjustmentType type,
    required String label,
    required int amount,
    required String reason,
    required int createdBy,
  }) : periodId = Value(periodId),
       employeeId = Value(employeeId),
       type = Value(type),
       label = Value(label),
       amount = Value(amount),
       reason = Value(reason),
       createdBy = Value(createdBy);
  static Insertable<PayrollAdjustment> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? periodId,
    Expression<int>? employeeId,
    Expression<String>? type,
    Expression<String>? label,
    Expression<int>? amount,
    Expression<String>? reason,
    Expression<int>? createdBy,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (periodId != null) 'period_id': periodId,
      if (employeeId != null) 'employee_id': employeeId,
      if (type != null) 'type': type,
      if (label != null) 'label': label,
      if (amount != null) 'amount': amount,
      if (reason != null) 'reason': reason,
      if (createdBy != null) 'created_by': createdBy,
    });
  }

  PayrollAdjustmentsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? periodId,
    Value<int>? employeeId,
    Value<AdjustmentType>? type,
    Value<String>? label,
    Value<int>? amount,
    Value<String>? reason,
    Value<int>? createdBy,
  }) {
    return PayrollAdjustmentsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      periodId: periodId ?? this.periodId,
      employeeId: employeeId ?? this.employeeId,
      type: type ?? this.type,
      label: label ?? this.label,
      amount: amount ?? this.amount,
      reason: reason ?? this.reason,
      createdBy: createdBy ?? this.createdBy,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (periodId.present) {
      map['period_id'] = Variable<int>(periodId.value);
    }
    if (employeeId.present) {
      map['employee_id'] = Variable<int>(employeeId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(
        $PayrollAdjustmentsTable.$convertertype.toSql(type.value),
      );
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (amount.present) {
      map['amount'] = Variable<int>(amount.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<int>(createdBy.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayrollAdjustmentsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('periodId: $periodId, ')
          ..write('employeeId: $employeeId, ')
          ..write('type: $type, ')
          ..write('label: $label, ')
          ..write('amount: $amount, ')
          ..write('reason: $reason, ')
          ..write('createdBy: $createdBy')
          ..write(')'))
        .toString();
  }
}

class $TaxBracketTersTable extends TaxBracketTers
    with TableInfo<$TaxBracketTersTable, TaxBracketTer> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaxBracketTersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minIncomeMeta = const VerificationMeta(
    'minIncome',
  );
  @override
  late final GeneratedColumn<int> minIncome = GeneratedColumn<int>(
    'min_income',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _maxIncomeMeta = const VerificationMeta(
    'maxIncome',
  );
  @override
  late final GeneratedColumn<int> maxIncome = GeneratedColumn<int>(
    'max_income',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rateBpMeta = const VerificationMeta('rateBp');
  @override
  late final GeneratedColumn<int> rateBp = GeneratedColumn<int>(
    'rate_bp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    category,
    minIncome,
    maxIncome,
    rateBp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tax_bracket_ter';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaxBracketTer> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('min_income')) {
      context.handle(
        _minIncomeMeta,
        minIncome.isAcceptableOrUnknown(data['min_income']!, _minIncomeMeta),
      );
    } else if (isInserting) {
      context.missing(_minIncomeMeta);
    }
    if (data.containsKey('max_income')) {
      context.handle(
        _maxIncomeMeta,
        maxIncome.isAcceptableOrUnknown(data['max_income']!, _maxIncomeMeta),
      );
    } else if (isInserting) {
      context.missing(_maxIncomeMeta);
    }
    if (data.containsKey('rate_bp')) {
      context.handle(
        _rateBpMeta,
        rateBp.isAcceptableOrUnknown(data['rate_bp']!, _rateBpMeta),
      );
    } else if (isInserting) {
      context.missing(_rateBpMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaxBracketTer map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaxBracketTer(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      minIncome: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}min_income'],
      )!,
      maxIncome: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_income'],
      )!,
      rateBp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_bp'],
      )!,
    );
  }

  @override
  $TaxBracketTersTable createAlias(String alias) {
    return $TaxBracketTersTable(attachedDatabase, alias);
  }
}

class TaxBracketTer extends DataClass implements Insertable<TaxBracketTer> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String category;
  final int minIncome;
  final int maxIncome;
  final int rateBp;
  const TaxBracketTer({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.category,
    required this.minIncome,
    required this.maxIncome,
    required this.rateBp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['category'] = Variable<String>(category);
    map['min_income'] = Variable<int>(minIncome);
    map['max_income'] = Variable<int>(maxIncome);
    map['rate_bp'] = Variable<int>(rateBp);
    return map;
  }

  TaxBracketTersCompanion toCompanion(bool nullToAbsent) {
    return TaxBracketTersCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      category: Value(category),
      minIncome: Value(minIncome),
      maxIncome: Value(maxIncome),
      rateBp: Value(rateBp),
    );
  }

  factory TaxBracketTer.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaxBracketTer(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      minIncome: serializer.fromJson<int>(json['minIncome']),
      maxIncome: serializer.fromJson<int>(json['maxIncome']),
      rateBp: serializer.fromJson<int>(json['rateBp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'category': serializer.toJson<String>(category),
      'minIncome': serializer.toJson<int>(minIncome),
      'maxIncome': serializer.toJson<int>(maxIncome),
      'rateBp': serializer.toJson<int>(rateBp),
    };
  }

  TaxBracketTer copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    String? category,
    int? minIncome,
    int? maxIncome,
    int? rateBp,
  }) => TaxBracketTer(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    category: category ?? this.category,
    minIncome: minIncome ?? this.minIncome,
    maxIncome: maxIncome ?? this.maxIncome,
    rateBp: rateBp ?? this.rateBp,
  );
  TaxBracketTer copyWithCompanion(TaxBracketTersCompanion data) {
    return TaxBracketTer(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      minIncome: data.minIncome.present ? data.minIncome.value : this.minIncome,
      maxIncome: data.maxIncome.present ? data.maxIncome.value : this.maxIncome,
      rateBp: data.rateBp.present ? data.rateBp.value : this.rateBp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaxBracketTer(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('minIncome: $minIncome, ')
          ..write('maxIncome: $maxIncome, ')
          ..write('rateBp: $rateBp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    category,
    minIncome,
    maxIncome,
    rateBp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaxBracketTer &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.category == this.category &&
          other.minIncome == this.minIncome &&
          other.maxIncome == this.maxIncome &&
          other.rateBp == this.rateBp);
}

class TaxBracketTersCompanion extends UpdateCompanion<TaxBracketTer> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> category;
  final Value<int> minIncome;
  final Value<int> maxIncome;
  final Value<int> rateBp;
  const TaxBracketTersCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.minIncome = const Value.absent(),
    this.maxIncome = const Value.absent(),
    this.rateBp = const Value.absent(),
  });
  TaxBracketTersCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String category,
    required int minIncome,
    required int maxIncome,
    required int rateBp,
  }) : category = Value(category),
       minIncome = Value(minIncome),
       maxIncome = Value(maxIncome),
       rateBp = Value(rateBp);
  static Insertable<TaxBracketTer> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? category,
    Expression<int>? minIncome,
    Expression<int>? maxIncome,
    Expression<int>? rateBp,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (minIncome != null) 'min_income': minIncome,
      if (maxIncome != null) 'max_income': maxIncome,
      if (rateBp != null) 'rate_bp': rateBp,
    });
  }

  TaxBracketTersCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? category,
    Value<int>? minIncome,
    Value<int>? maxIncome,
    Value<int>? rateBp,
  }) {
    return TaxBracketTersCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      category: category ?? this.category,
      minIncome: minIncome ?? this.minIncome,
      maxIncome: maxIncome ?? this.maxIncome,
      rateBp: rateBp ?? this.rateBp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (minIncome.present) {
      map['min_income'] = Variable<int>(minIncome.value);
    }
    if (maxIncome.present) {
      map['max_income'] = Variable<int>(maxIncome.value);
    }
    if (rateBp.present) {
      map['rate_bp'] = Variable<int>(rateBp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaxBracketTersCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('minIncome: $minIncome, ')
          ..write('maxIncome: $maxIncome, ')
          ..write('rateBp: $rateBp')
          ..write(')'))
        .toString();
  }
}

class $PtkpRatesTable extends PtkpRates
    with TableInfo<$PtkpRatesTable, PtkpRate> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PtkpRatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PtkpStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<PtkpStatus>($PtkpRatesTable.$converterstatus);
  static const VerificationMeta _annualAmountMeta = const VerificationMeta(
    'annualAmount',
  );
  @override
  late final GeneratedColumn<int> annualAmount = GeneratedColumn<int>(
    'annual_amount',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _terCategoryMeta = const VerificationMeta(
    'terCategory',
  );
  @override
  late final GeneratedColumn<String> terCategory = GeneratedColumn<String>(
    'ter_category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    status,
    annualAmount,
    terCategory,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ptkp_rates';
  @override
  VerificationContext validateIntegrity(
    Insertable<PtkpRate> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('annual_amount')) {
      context.handle(
        _annualAmountMeta,
        annualAmount.isAcceptableOrUnknown(
          data['annual_amount']!,
          _annualAmountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_annualAmountMeta);
    }
    if (data.containsKey('ter_category')) {
      context.handle(
        _terCategoryMeta,
        terCategory.isAcceptableOrUnknown(
          data['ter_category']!,
          _terCategoryMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_terCategoryMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PtkpRate map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PtkpRate(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      status: $PtkpRatesTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      annualAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}annual_amount'],
      )!,
      terCategory: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ter_category'],
      )!,
    );
  }

  @override
  $PtkpRatesTable createAlias(String alias) {
    return $PtkpRatesTable(attachedDatabase, alias);
  }

  static TypeConverter<PtkpStatus, String> $converterstatus =
      const PtkpStatusConverter();
}

class PtkpRate extends DataClass implements Insertable<PtkpRate> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final PtkpStatus status;
  final int annualAmount;
  final String terCategory;
  const PtkpRate({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.status,
    required this.annualAmount,
    required this.terCategory,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    {
      map['status'] = Variable<String>(
        $PtkpRatesTable.$converterstatus.toSql(status),
      );
    }
    map['annual_amount'] = Variable<int>(annualAmount);
    map['ter_category'] = Variable<String>(terCategory);
    return map;
  }

  PtkpRatesCompanion toCompanion(bool nullToAbsent) {
    return PtkpRatesCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      status: Value(status),
      annualAmount: Value(annualAmount),
      terCategory: Value(terCategory),
    );
  }

  factory PtkpRate.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PtkpRate(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      status: serializer.fromJson<PtkpStatus>(json['status']),
      annualAmount: serializer.fromJson<int>(json['annualAmount']),
      terCategory: serializer.fromJson<String>(json['terCategory']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'status': serializer.toJson<PtkpStatus>(status),
      'annualAmount': serializer.toJson<int>(annualAmount),
      'terCategory': serializer.toJson<String>(terCategory),
    };
  }

  PtkpRate copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    PtkpStatus? status,
    int? annualAmount,
    String? terCategory,
  }) => PtkpRate(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    status: status ?? this.status,
    annualAmount: annualAmount ?? this.annualAmount,
    terCategory: terCategory ?? this.terCategory,
  );
  PtkpRate copyWithCompanion(PtkpRatesCompanion data) {
    return PtkpRate(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      status: data.status.present ? data.status.value : this.status,
      annualAmount: data.annualAmount.present
          ? data.annualAmount.value
          : this.annualAmount,
      terCategory: data.terCategory.present
          ? data.terCategory.value
          : this.terCategory,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PtkpRate(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('status: $status, ')
          ..write('annualAmount: $annualAmount, ')
          ..write('terCategory: $terCategory')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(createdAt, updatedAt, id, status, annualAmount, terCategory);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PtkpRate &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.status == this.status &&
          other.annualAmount == this.annualAmount &&
          other.terCategory == this.terCategory);
}

class PtkpRatesCompanion extends UpdateCompanion<PtkpRate> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<PtkpStatus> status;
  final Value<int> annualAmount;
  final Value<String> terCategory;
  const PtkpRatesCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.status = const Value.absent(),
    this.annualAmount = const Value.absent(),
    this.terCategory = const Value.absent(),
  });
  PtkpRatesCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required PtkpStatus status,
    required int annualAmount,
    required String terCategory,
  }) : status = Value(status),
       annualAmount = Value(annualAmount),
       terCategory = Value(terCategory);
  static Insertable<PtkpRate> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? status,
    Expression<int>? annualAmount,
    Expression<String>? terCategory,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (status != null) 'status': status,
      if (annualAmount != null) 'annual_amount': annualAmount,
      if (terCategory != null) 'ter_category': terCategory,
    });
  }

  PtkpRatesCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<PtkpStatus>? status,
    Value<int>? annualAmount,
    Value<String>? terCategory,
  }) {
    return PtkpRatesCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      status: status ?? this.status,
      annualAmount: annualAmount ?? this.annualAmount,
      terCategory: terCategory ?? this.terCategory,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $PtkpRatesTable.$converterstatus.toSql(status.value),
      );
    }
    if (annualAmount.present) {
      map['annual_amount'] = Variable<int>(annualAmount.value);
    }
    if (terCategory.present) {
      map['ter_category'] = Variable<String>(terCategory.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PtkpRatesCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('status: $status, ')
          ..write('annualAmount: $annualAmount, ')
          ..write('terCategory: $terCategory')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    key,
    value,
    description,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int createdAt;
  final int updatedAt;
  final String key;
  final String value;
  final String description;
  const AppSetting({
    required this.createdAt,
    required this.updatedAt,
    required this.key,
    required this.value,
    required this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['description'] = Variable<String>(description);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      key: Value(key),
      value: Value(value),
      description: Value(description),
    );
  }

  factory AppSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      description: serializer.fromJson<String>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'description': serializer.toJson<String>(description),
    };
  }

  AppSetting copyWith({
    int? createdAt,
    int? updatedAt,
    String? key,
    String? value,
    String? description,
  }) => AppSetting(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    key: key ?? this.key,
    value: value ?? this.value,
    description: description ?? this.description,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(createdAt, updatedAt, key, value, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.key == this.key &&
          other.value == this.value &&
          other.description == this.description);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<String> key;
  final Value<String> value;
  final Value<String> description;
  final Value<int> rowid;
  const AppSettingsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required String key,
    required String value,
    this.description = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<AppSetting> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<String>? key,
    Expression<String>? value,
    Expression<String>? description,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (description != null) 'description': description,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<String>? key,
    Value<String>? value,
    Value<String>? description,
    Value<int>? rowid,
  }) {
    return AppSettingsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      key: key ?? this.key,
      value: value ?? this.value,
      description: description ?? this.description,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('description: $description, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BpjsConfigsTable extends BpjsConfigs
    with TableInfo<$BpjsConfigsTable, BpjsConfig> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BpjsConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employeeRateBpMeta = const VerificationMeta(
    'employeeRateBp',
  );
  @override
  late final GeneratedColumn<int> employeeRateBp = GeneratedColumn<int>(
    'employee_rate_bp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _employerRateBpMeta = const VerificationMeta(
    'employerRateBp',
  );
  @override
  late final GeneratedColumn<int> employerRateBp = GeneratedColumn<int>(
    'employer_rate_bp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salaryCapMeta = const VerificationMeta(
    'salaryCap',
  );
  @override
  late final GeneratedColumn<int> salaryCap = GeneratedColumn<int>(
    'salary_cap',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveFromMeta = const VerificationMeta(
    'effectiveFrom',
  );
  @override
  late final GeneratedColumn<DateTime> effectiveFrom =
      GeneratedColumn<DateTime>(
        'effective_from',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    code,
    employeeRateBp,
    employerRateBp,
    salaryCap,
    effectiveFrom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bpjs_configs';
  @override
  VerificationContext validateIntegrity(
    Insertable<BpjsConfig> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('employee_rate_bp')) {
      context.handle(
        _employeeRateBpMeta,
        employeeRateBp.isAcceptableOrUnknown(
          data['employee_rate_bp']!,
          _employeeRateBpMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employeeRateBpMeta);
    }
    if (data.containsKey('employer_rate_bp')) {
      context.handle(
        _employerRateBpMeta,
        employerRateBp.isAcceptableOrUnknown(
          data['employer_rate_bp']!,
          _employerRateBpMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_employerRateBpMeta);
    }
    if (data.containsKey('salary_cap')) {
      context.handle(
        _salaryCapMeta,
        salaryCap.isAcceptableOrUnknown(data['salary_cap']!, _salaryCapMeta),
      );
    } else if (isInserting) {
      context.missing(_salaryCapMeta);
    }
    if (data.containsKey('effective_from')) {
      context.handle(
        _effectiveFromMeta,
        effectiveFrom.isAcceptableOrUnknown(
          data['effective_from']!,
          _effectiveFromMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BpjsConfig map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BpjsConfig(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      employeeRateBp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employee_rate_bp'],
      )!,
      employerRateBp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}employer_rate_bp'],
      )!,
      salaryCap: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}salary_cap'],
      )!,
      effectiveFrom: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective_from'],
      )!,
    );
  }

  @override
  $BpjsConfigsTable createAlias(String alias) {
    return $BpjsConfigsTable(attachedDatabase, alias);
  }
}

class BpjsConfig extends DataClass implements Insertable<BpjsConfig> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final String code;
  final int employeeRateBp;
  final int employerRateBp;
  final int salaryCap;
  final DateTime effectiveFrom;
  const BpjsConfig({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.code,
    required this.employeeRateBp,
    required this.employerRateBp,
    required this.salaryCap,
    required this.effectiveFrom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['employee_rate_bp'] = Variable<int>(employeeRateBp);
    map['employer_rate_bp'] = Variable<int>(employerRateBp);
    map['salary_cap'] = Variable<int>(salaryCap);
    map['effective_from'] = Variable<DateTime>(effectiveFrom);
    return map;
  }

  BpjsConfigsCompanion toCompanion(bool nullToAbsent) {
    return BpjsConfigsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      code: Value(code),
      employeeRateBp: Value(employeeRateBp),
      employerRateBp: Value(employerRateBp),
      salaryCap: Value(salaryCap),
      effectiveFrom: Value(effectiveFrom),
    );
  }

  factory BpjsConfig.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BpjsConfig(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      employeeRateBp: serializer.fromJson<int>(json['employeeRateBp']),
      employerRateBp: serializer.fromJson<int>(json['employerRateBp']),
      salaryCap: serializer.fromJson<int>(json['salaryCap']),
      effectiveFrom: serializer.fromJson<DateTime>(json['effectiveFrom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'employeeRateBp': serializer.toJson<int>(employeeRateBp),
      'employerRateBp': serializer.toJson<int>(employerRateBp),
      'salaryCap': serializer.toJson<int>(salaryCap),
      'effectiveFrom': serializer.toJson<DateTime>(effectiveFrom),
    };
  }

  BpjsConfig copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    String? code,
    int? employeeRateBp,
    int? employerRateBp,
    int? salaryCap,
    DateTime? effectiveFrom,
  }) => BpjsConfig(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    code: code ?? this.code,
    employeeRateBp: employeeRateBp ?? this.employeeRateBp,
    employerRateBp: employerRateBp ?? this.employerRateBp,
    salaryCap: salaryCap ?? this.salaryCap,
    effectiveFrom: effectiveFrom ?? this.effectiveFrom,
  );
  BpjsConfig copyWithCompanion(BpjsConfigsCompanion data) {
    return BpjsConfig(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      employeeRateBp: data.employeeRateBp.present
          ? data.employeeRateBp.value
          : this.employeeRateBp,
      employerRateBp: data.employerRateBp.present
          ? data.employerRateBp.value
          : this.employerRateBp,
      salaryCap: data.salaryCap.present ? data.salaryCap.value : this.salaryCap,
      effectiveFrom: data.effectiveFrom.present
          ? data.effectiveFrom.value
          : this.effectiveFrom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BpjsConfig(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('employeeRateBp: $employeeRateBp, ')
          ..write('employerRateBp: $employerRateBp, ')
          ..write('salaryCap: $salaryCap, ')
          ..write('effectiveFrom: $effectiveFrom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    code,
    employeeRateBp,
    employerRateBp,
    salaryCap,
    effectiveFrom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BpjsConfig &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.code == this.code &&
          other.employeeRateBp == this.employeeRateBp &&
          other.employerRateBp == this.employerRateBp &&
          other.salaryCap == this.salaryCap &&
          other.effectiveFrom == this.effectiveFrom);
}

class BpjsConfigsCompanion extends UpdateCompanion<BpjsConfig> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<String> code;
  final Value<int> employeeRateBp;
  final Value<int> employerRateBp;
  final Value<int> salaryCap;
  final Value<DateTime> effectiveFrom;
  const BpjsConfigsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.employeeRateBp = const Value.absent(),
    this.employerRateBp = const Value.absent(),
    this.salaryCap = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
  });
  BpjsConfigsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required String code,
    required int employeeRateBp,
    required int employerRateBp,
    required int salaryCap,
    required DateTime effectiveFrom,
  }) : code = Value(code),
       employeeRateBp = Value(employeeRateBp),
       employerRateBp = Value(employerRateBp),
       salaryCap = Value(salaryCap),
       effectiveFrom = Value(effectiveFrom);
  static Insertable<BpjsConfig> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<String>? code,
    Expression<int>? employeeRateBp,
    Expression<int>? employerRateBp,
    Expression<int>? salaryCap,
    Expression<DateTime>? effectiveFrom,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (employeeRateBp != null) 'employee_rate_bp': employeeRateBp,
      if (employerRateBp != null) 'employer_rate_bp': employerRateBp,
      if (salaryCap != null) 'salary_cap': salaryCap,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
    });
  }

  BpjsConfigsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<String>? code,
    Value<int>? employeeRateBp,
    Value<int>? employerRateBp,
    Value<int>? salaryCap,
    Value<DateTime>? effectiveFrom,
  }) {
    return BpjsConfigsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      code: code ?? this.code,
      employeeRateBp: employeeRateBp ?? this.employeeRateBp,
      employerRateBp: employerRateBp ?? this.employerRateBp,
      salaryCap: salaryCap ?? this.salaryCap,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (employeeRateBp.present) {
      map['employee_rate_bp'] = Variable<int>(employeeRateBp.value);
    }
    if (employerRateBp.present) {
      map['employer_rate_bp'] = Variable<int>(employerRateBp.value);
    }
    if (salaryCap.present) {
      map['salary_cap'] = Variable<int>(salaryCap.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<DateTime>(effectiveFrom.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BpjsConfigsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('employeeRateBp: $employeeRateBp, ')
          ..write('employerRateBp: $employerRateBp, ')
          ..write('salaryCap: $salaryCap, ')
          ..write('effectiveFrom: $effectiveFrom')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTable extends AuditLogs
    with TableInfo<$AuditLogsTable, AuditLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().millisecondsSinceEpoch,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES app_users (id) ON DELETE RESTRICT',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<AuditAction, String> action =
      GeneratedColumn<String>(
        'action',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<AuditAction>($AuditLogsTable.$converteraction);
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  @override
  late final GeneratedColumn<int> entityId = GeneratedColumn<int>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    createdAt,
    updatedAt,
    id,
    userId,
    action,
    entityType,
    entityId,
    detail,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      action: $AuditLogsTable.$converteraction.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}action'],
        )!,
      ),
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}entity_id'],
      )!,
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<AuditAction, String, String> $converteraction =
      const EnumNameConverter<AuditAction>(AuditAction.values);
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final int createdAt;
  final int updatedAt;
  final int id;
  final int userId;
  final AuditAction action;
  final String entityType;
  final int entityId;
  final String detail;
  const AuditLog({
    required this.createdAt,
    required this.updatedAt,
    required this.id,
    required this.userId,
    required this.action,
    required this.entityType,
    required this.entityId,
    required this.detail,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<int>(userId);
    {
      map['action'] = Variable<String>(
        $AuditLogsTable.$converteraction.toSql(action),
      );
    }
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<int>(entityId);
    map['detail'] = Variable<String>(detail);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      id: Value(id),
      userId: Value(userId),
      action: Value(action),
      entityType: Value(entityType),
      entityId: Value(entityId),
      detail: Value(detail),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int>(json['userId']),
      action: $AuditLogsTable.$converteraction.fromJson(
        serializer.fromJson<String>(json['action']),
      ),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<int>(json['entityId']),
      detail: serializer.fromJson<String>(json['detail']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<int>(userId),
      'action': serializer.toJson<String>(
        $AuditLogsTable.$converteraction.toJson(action),
      ),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<int>(entityId),
      'detail': serializer.toJson<String>(detail),
    };
  }

  AuditLog copyWith({
    int? createdAt,
    int? updatedAt,
    int? id,
    int? userId,
    AuditAction? action,
    String? entityType,
    int? entityId,
    String? detail,
  }) => AuditLog(
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    id: id ?? this.id,
    userId: userId ?? this.userId,
    action: action ?? this.action,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    detail: detail ?? this.detail,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      action: data.action.present ? data.action.value : this.action,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      detail: data.detail.present ? data.detail.value : this.detail,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('action: $action, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('detail: $detail')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    createdAt,
    updatedAt,
    id,
    userId,
    action,
    entityType,
    entityId,
    detail,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.action == this.action &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.detail == this.detail);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> id;
  final Value<int> userId;
  final Value<AuditAction> action;
  final Value<String> entityType;
  final Value<int> entityId;
  final Value<String> detail;
  const AuditLogsCompanion({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.action = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.detail = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.id = const Value.absent(),
    required int userId,
    required AuditAction action,
    required String entityType,
    required int entityId,
    this.detail = const Value.absent(),
  }) : userId = Value(userId),
       action = Value(action),
       entityType = Value(entityType),
       entityId = Value(entityId);
  static Insertable<AuditLog> custom({
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? id,
    Expression<int>? userId,
    Expression<String>? action,
    Expression<String>? entityType,
    Expression<int>? entityId,
    Expression<String>? detail,
  }) {
    return RawValuesInsertable({
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (action != null) 'action': action,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (detail != null) 'detail': detail,
    });
  }

  AuditLogsCompanion copyWith({
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? id,
    Value<int>? userId,
    Value<AuditAction>? action,
    Value<String>? entityType,
    Value<int>? entityId,
    Value<String>? detail,
  }) {
    return AuditLogsCompanion(
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      id: id ?? this.id,
      userId: userId ?? this.userId,
      action: action ?? this.action,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      detail: detail ?? this.detail,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(
        $AuditLogsTable.$converteraction.toSql(action.value),
      );
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<int>(entityId.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('action: $action, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('detail: $detail')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CompaniesTable companies = $CompaniesTable(this);
  late final $AppUsersTable appUsers = $AppUsersTable(this);
  late final $DepartmentsTable departments = $DepartmentsTable(this);
  late final $PositionsTable positions = $PositionsTable(this);
  late final $EmployeesTable employees = $EmployeesTable(this);
  late final $SalaryHistoriesTable salaryHistories = $SalaryHistoriesTable(
    this,
  );
  late final $SalaryComponentsTable salaryComponents = $SalaryComponentsTable(
    this,
  );
  late final $EmployeeComponentsTable employeeComponents =
      $EmployeeComponentsTable(this);
  late final $AttendanceSummariesTable attendanceSummaries =
      $AttendanceSummariesTable(this);
  late final $OvertimeEntriesTable overtimeEntries = $OvertimeEntriesTable(
    this,
  );
  late final $LoansTable loans = $LoansTable(this);
  late final $PayrollPeriodsTable payrollPeriods = $PayrollPeriodsTable(this);
  late final $LoanInstallmentsTable loanInstallments = $LoanInstallmentsTable(
    this,
  );
  late final $PayslipsTable payslips = $PayslipsTable(this);
  late final $PayslipItemsTable payslipItems = $PayslipItemsTable(this);
  late final $PayrollAdjustmentsTable payrollAdjustments =
      $PayrollAdjustmentsTable(this);
  late final $TaxBracketTersTable taxBracketTers = $TaxBracketTersTable(this);
  late final $PtkpRatesTable ptkpRates = $PtkpRatesTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $BpjsConfigsTable bpjsConfigs = $BpjsConfigsTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  late final Index employeesFullName = Index(
    'employees_full_name',
    'CREATE INDEX employees_full_name ON employees (full_name)',
  );
  late final Index employeesDepartmentActive = Index(
    'employees_department_active',
    'CREATE INDEX employees_department_active ON employees (department_id, is_active)',
  );
  late final Index employeesActiveJoinDate = Index(
    'employees_active_join_date',
    'CREATE INDEX employees_active_join_date ON employees (is_active, join_date)',
  );
  late final Index overtimeEntriesEmployeeDate = Index(
    'overtime_entries_employee_date',
    'CREATE INDEX overtime_entries_employee_date ON overtime_entries (employee_id, work_date)',
  );
  late final Index loansEmployeeStatus = Index(
    'loans_employee_status',
    'CREATE INDEX loans_employee_status ON loans (employee_id, status)',
  );
  late final Index payslipsPeriodId = Index(
    'payslips_period_id',
    'CREATE INDEX payslips_period_id ON payslips (period_id)',
  );
  late final Index payslipsEmployeeId = Index(
    'payslips_employee_id',
    'CREATE INDEX payslips_employee_id ON payslips (employee_id)',
  );
  late final Index payslipItemsPayslipId = Index(
    'payslip_items_payslip_id',
    'CREATE INDEX payslip_items_payslip_id ON payslip_items (payslip_id)',
  );
  late final Index auditLogsCreatedAt = Index(
    'audit_logs_created_at',
    'CREATE INDEX audit_logs_created_at ON audit_logs (created_at)',
  );
  late final Index auditLogsEntity = Index(
    'audit_logs_entity',
    'CREATE INDEX audit_logs_entity ON audit_logs (entity_type, entity_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    companies,
    appUsers,
    departments,
    positions,
    employees,
    salaryHistories,
    salaryComponents,
    employeeComponents,
    attendanceSummaries,
    overtimeEntries,
    loans,
    payrollPeriods,
    loanInstallments,
    payslips,
    payslipItems,
    payrollAdjustments,
    taxBracketTers,
    ptkpRates,
    appSettings,
    bpjsConfigs,
    auditLogs,
    employeesFullName,
    employeesDepartmentActive,
    employeesActiveJoinDate,
    overtimeEntriesEmployeeDate,
    loansEmployeeStatus,
    payslipsPeriodId,
    payslipsEmployeeId,
    payslipItemsPayslipId,
    auditLogsCreatedAt,
    auditLogsEntity,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'payslips',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('payslip_items', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$CompaniesTableCreateCompanionBuilder = CompaniesCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required String name,
  Value<String> address,
  Value<String> npwp,
  Value<String> phone,
  Value<String?> logoPath,
});
typedef $$CompaniesTableUpdateCompanionBuilder = CompaniesCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<String> name,
  Value<String> address,
  Value<String> npwp,
  Value<String> phone,
  Value<String?> logoPath,
});

class $$CompaniesTableFilterComposer
    extends Composer<_$AppDatabase, $CompaniesTable> {
  $$CompaniesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npwp => $composableBuilder(
    column: $table.npwp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CompaniesTableOrderingComposer
    extends Composer<_$AppDatabase, $CompaniesTable> {
  $$CompaniesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npwp => $composableBuilder(
    column: $table.npwp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CompaniesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompaniesTable> {
  $$CompaniesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get npwp =>
      $composableBuilder(column: $table.npwp, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);
}

class $$CompaniesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompaniesTable,
          Company,
          $$CompaniesTableFilterComposer,
          $$CompaniesTableOrderingComposer,
          $$CompaniesTableAnnotationComposer,
          $$CompaniesTableCreateCompanionBuilder,
          $$CompaniesTableUpdateCompanionBuilder,
          (Company, BaseReferences<_$AppDatabase, $CompaniesTable, Company>),
          Company,
          PrefetchHooks Function()
        > {
  $$CompaniesTableTableManager(_$AppDatabase db, $CompaniesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompaniesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompaniesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompaniesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> npwp = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
              }) => CompaniesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                name: name,
                address: address,
                npwp: npwp,
                phone: phone,
                logoPath: logoPath,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> address = const Value.absent(),
                Value<String> npwp = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
              }) => CompaniesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                name: name,
                address: address,
                npwp: npwp,
                phone: phone,
                logoPath: logoPath,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CompaniesTable, Company>(table),
                  BaseReferences<_$AppDatabase, $CompaniesTable, Company>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CompaniesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompaniesTable,
      Company,
      $$CompaniesTableFilterComposer,
      $$CompaniesTableOrderingComposer,
      $$CompaniesTableAnnotationComposer,
      $$CompaniesTableCreateCompanionBuilder,
      $$CompaniesTableUpdateCompanionBuilder,
      (Company, BaseReferences<_$AppDatabase, $CompaniesTable, Company>),
      Company,
      PrefetchHooks Function()
    >;
typedef $$AppUsersTableCreateCompanionBuilder = AppUsersCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required String username,
  required String passwordHash,
  required String salt,
  required String fullName,
  required UserRole role,
  Value<bool> isActive,
  Value<DateTime?> lastLoginAt,
});
typedef $$AppUsersTableUpdateCompanionBuilder = AppUsersCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<String> username,
  Value<String> passwordHash,
  Value<String> salt,
  Value<String> fullName,
  Value<UserRole> role,
  Value<bool> isActive,
  Value<DateTime?> lastLoginAt,
});

final class $$AppUsersTableReferences
    extends BaseReferences<_$AppDatabase, $AppUsersTable, AppUser> {
  $$AppUsersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PayrollPeriodsTable, List<PayrollPeriod>>
  _payrollPeriodsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.payrollPeriods,
    aliasName: 'app_users__id__payroll_periods__approved_by',
  );

  $$PayrollPeriodsTableProcessedTableManager get payrollPeriodsRefs {
    final manager = $$PayrollPeriodsTableTableManager(
      $_db,
      $_db.payrollPeriods,
    ).filter((f) => f.approvedBy.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_payrollPeriodsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayrollAdjustmentsTable, List<PayrollAdjustment>>
  _payrollAdjustmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payrollAdjustments,
        aliasName: 'app_users__id__payroll_adjustments__created_by',
      );

  $$PayrollAdjustmentsTableProcessedTableManager get payrollAdjustmentsRefs {
    final manager = $$PayrollAdjustmentsTableTableManager(
      $_db,
      $_db.payrollAdjustments,
    ).filter((f) => f.createdBy.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payrollAdjustmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AuditLogsTable, List<AuditLog>>
  _auditLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.auditLogs,
    aliasName: 'app_users__id__audit_logs__user_id',
  );

  $$AuditLogsTableProcessedTableManager get auditLogsRefs {
    final manager = $$AuditLogsTableTableManager(
      $_db,
      $_db.auditLogs,
    ).filter((f) => f.userId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_auditLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AppUsersTableFilterComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UserRole, UserRole, String> get role =>
      $composableBuilder(
        column: $table.role,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastLoginAt => $composableBuilder(
    column: $table.lastLoginAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> payrollPeriodsRefs(
    Expression<bool> Function($$PayrollPeriodsTableFilterComposer f) f,
  ) {
    final $$PayrollPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.approvedBy,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payrollAdjustmentsRefs(
    Expression<bool> Function($$PayrollAdjustmentsTableFilterComposer f) f,
  ) {
    final $$PayrollAdjustmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payrollAdjustments,
      getReferencedColumn: (t) => t.createdBy,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollAdjustmentsTableFilterComposer(
            $db: $db,
            $table: $db.payrollAdjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> auditLogsRefs(
    Expression<bool> Function($$AuditLogsTableFilterComposer f) f,
  ) {
    final $$AuditLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.auditLogs,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuditLogsTableFilterComposer(
            $db: $db,
            $table: $db.auditLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AppUsersTableOrderingComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastLoginAt => $composableBuilder(
    column: $table.lastLoginAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppUsersTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppUsersTable> {
  $$AppUsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UserRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get lastLoginAt => $composableBuilder(
    column: $table.lastLoginAt,
    builder: (column) => column,
  );

  Expression<T> payrollPeriodsRefs<T extends Object>(
    Expression<T> Function($$PayrollPeriodsTableAnnotationComposer a) f,
  ) {
    final $$PayrollPeriodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.approvedBy,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableAnnotationComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payrollAdjustmentsRefs<T extends Object>(
    Expression<T> Function($$PayrollAdjustmentsTableAnnotationComposer a) f,
  ) {
    final $$PayrollAdjustmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payrollAdjustments,
          getReferencedColumn: (t) => t.createdBy,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayrollAdjustmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.payrollAdjustments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> auditLogsRefs<T extends Object>(
    Expression<T> Function($$AuditLogsTableAnnotationComposer a) f,
  ) {
    final $$AuditLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.auditLogs,
      getReferencedColumn: (t) => t.userId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuditLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.auditLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AppUsersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppUsersTable,
          AppUser,
          $$AppUsersTableFilterComposer,
          $$AppUsersTableOrderingComposer,
          $$AppUsersTableAnnotationComposer,
          $$AppUsersTableCreateCompanionBuilder,
          $$AppUsersTableUpdateCompanionBuilder,
          (AppUser, $$AppUsersTableReferences),
          AppUser,
          PrefetchHooks Function({
            bool payrollPeriodsRefs,
            bool payrollAdjustmentsRefs,
            bool auditLogsRefs,
          })
        > {
  $$AppUsersTableTableManager(_$AppDatabase db, $AppUsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppUsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppUsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppUsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> username = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> salt = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<UserRole> role = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> lastLoginAt = const Value.absent(),
              }) => AppUsersCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                username: username,
                passwordHash: passwordHash,
                salt: salt,
                fullName: fullName,
                role: role,
                isActive: isActive,
                lastLoginAt: lastLoginAt,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String username,
                required String passwordHash,
                required String salt,
                required String fullName,
                required UserRole role,
                Value<bool> isActive = const Value.absent(),
                Value<DateTime?> lastLoginAt = const Value.absent(),
              }) => AppUsersCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                username: username,
                passwordHash: passwordHash,
                salt: salt,
                fullName: fullName,
                role: role,
                isActive: isActive,
                lastLoginAt: lastLoginAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppUsersTable, AppUser>(table),
                  $$AppUsersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                payrollPeriodsRefs = false,
                payrollAdjustmentsRefs = false,
                auditLogsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (payrollPeriodsRefs) db.payrollPeriods,
                    if (payrollAdjustmentsRefs) db.payrollAdjustments,
                    if (auditLogsRefs) db.auditLogs,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (payrollPeriodsRefs)
                        await $_getPrefetchedDataByColumns<
                          AppUser,
                          $AppUsersTable,
                          PayrollPeriod,
                          $PayrollPeriodsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AppUsersTableReferences
                              ._payrollPeriodsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AppUsersTableReferences(
                                db,
                                table,
                                p0,
                              ).payrollPeriodsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'approved_by',
                          typedResults: items,
                        ),
                      if (payrollAdjustmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          AppUser,
                          $AppUsersTable,
                          PayrollAdjustment,
                          $PayrollAdjustmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AppUsersTableReferences
                              ._payrollAdjustmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AppUsersTableReferences(
                                db,
                                table,
                                p0,
                              ).payrollAdjustmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'created_by',
                          typedResults: items,
                        ),
                      if (auditLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          AppUser,
                          $AppUsersTable,
                          AuditLog,
                          $AuditLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$AppUsersTableReferences
                              ._auditLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AppUsersTableReferences(
                                db,
                                table,
                                p0,
                              ).auditLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'user_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$AppUsersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppUsersTable,
      AppUser,
      $$AppUsersTableFilterComposer,
      $$AppUsersTableOrderingComposer,
      $$AppUsersTableAnnotationComposer,
      $$AppUsersTableCreateCompanionBuilder,
      $$AppUsersTableUpdateCompanionBuilder,
      (AppUser, $$AppUsersTableReferences),
      AppUser,
      PrefetchHooks Function({
        bool payrollPeriodsRefs,
        bool payrollAdjustmentsRefs,
        bool auditLogsRefs,
      })
    >;
typedef $$DepartmentsTableCreateCompanionBuilder =
    DepartmentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required String code,
      required String name,
      Value<bool> isActive,
    });
typedef $$DepartmentsTableUpdateCompanionBuilder =
    DepartmentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<bool> isActive,
    });

final class $$DepartmentsTableReferences
    extends BaseReferences<_$AppDatabase, $DepartmentsTable, Department> {
  $$DepartmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PositionsTable, List<Position>>
  _positionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.positions,
    aliasName: 'departments__id__positions__department_id',
  );

  $$PositionsTableProcessedTableManager get positionsRefs {
    final manager = $$PositionsTableTableManager(
      $_db,
      $_db.positions,
    ).filter((f) => f.departmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_positionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EmployeesTable, List<Employee>>
  _employeesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.employees,
    aliasName: 'departments__id__employees__department_id',
  );

  $$EmployeesTableProcessedTableManager get employeesRefs {
    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.departmentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_employeesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DepartmentsTableFilterComposer
    extends Composer<_$AppDatabase, $DepartmentsTable> {
  $$DepartmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> positionsRefs(
    Expression<bool> Function($$PositionsTableFilterComposer f) f,
  ) {
    final $$PositionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.positions,
      getReferencedColumn: (t) => t.departmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PositionsTableFilterComposer(
            $db: $db,
            $table: $db.positions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> employeesRefs(
    Expression<bool> Function($$EmployeesTableFilterComposer f) f,
  ) {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.departmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DepartmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DepartmentsTable> {
  $$DepartmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DepartmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepartmentsTable> {
  $$DepartmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> positionsRefs<T extends Object>(
    Expression<T> Function($$PositionsTableAnnotationComposer a) f,
  ) {
    final $$PositionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.positions,
      getReferencedColumn: (t) => t.departmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PositionsTableAnnotationComposer(
            $db: $db,
            $table: $db.positions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> employeesRefs<T extends Object>(
    Expression<T> Function($$EmployeesTableAnnotationComposer a) f,
  ) {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.departmentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DepartmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DepartmentsTable,
          Department,
          $$DepartmentsTableFilterComposer,
          $$DepartmentsTableOrderingComposer,
          $$DepartmentsTableAnnotationComposer,
          $$DepartmentsTableCreateCompanionBuilder,
          $$DepartmentsTableUpdateCompanionBuilder,
          (Department, $$DepartmentsTableReferences),
          Department,
          PrefetchHooks Function({bool positionsRefs, bool employeesRefs})
        > {
  $$DepartmentsTableTableManager(_$AppDatabase db, $DepartmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepartmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepartmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepartmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => DepartmentsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                code: code,
                name: name,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                Value<bool> isActive = const Value.absent(),
              }) => DepartmentsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                code: code,
                name: name,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DepartmentsTable, Department>(table),
                  $$DepartmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({positionsRefs = false, employeesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (positionsRefs) db.positions,
                    if (employeesRefs) db.employees,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (positionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Department,
                          $DepartmentsTable,
                          Position,
                          $PositionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$DepartmentsTableReferences
                              ._positionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DepartmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).positionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'department_id',
                          typedResults: items,
                        ),
                      if (employeesRefs)
                        await $_getPrefetchedDataByColumns<
                          Department,
                          $DepartmentsTable,
                          Employee,
                          $EmployeesTable
                        >(
                          currentTable: table,
                          referencedTable: $$DepartmentsTableReferences
                              ._employeesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DepartmentsTableReferences(
                                db,
                                table,
                                p0,
                              ).employeesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'department_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DepartmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DepartmentsTable,
      Department,
      $$DepartmentsTableFilterComposer,
      $$DepartmentsTableOrderingComposer,
      $$DepartmentsTableAnnotationComposer,
      $$DepartmentsTableCreateCompanionBuilder,
      $$DepartmentsTableUpdateCompanionBuilder,
      (Department, $$DepartmentsTableReferences),
      Department,
      PrefetchHooks Function({bool positionsRefs, bool employeesRefs})
    >;
typedef $$PositionsTableCreateCompanionBuilder = PositionsCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required String name,
  required int departmentId,
  Value<bool> isActive,
});
typedef $$PositionsTableUpdateCompanionBuilder = PositionsCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<String> name,
  Value<int> departmentId,
  Value<bool> isActive,
});

final class $$PositionsTableReferences
    extends BaseReferences<_$AppDatabase, $PositionsTable, Position> {
  $$PositionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DepartmentsTable _departmentIdTable(_$AppDatabase db) =>
      db.departments.createAlias('positions__department_id__departments__id');

  $$DepartmentsTableProcessedTableManager get departmentId {
    final $_column = $_itemColumn<int>('department_id')!;

    final manager = $$DepartmentsTableTableManager(
      $_db,
      $_db.departments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_departmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$EmployeesTable, List<Employee>>
  _employeesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.employees,
    aliasName: 'positions__id__employees__position_id',
  );

  $$EmployeesTableProcessedTableManager get employeesRefs {
    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.positionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_employeesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PositionsTableFilterComposer
    extends Composer<_$AppDatabase, $PositionsTable> {
  $$PositionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$DepartmentsTableFilterComposer get departmentId {
    final $$DepartmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.departmentId,
      referencedTable: $db.departments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepartmentsTableFilterComposer(
            $db: $db,
            $table: $db.departments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> employeesRefs(
    Expression<bool> Function($$EmployeesTableFilterComposer f) f,
  ) {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.positionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PositionsTable> {
  $$PositionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$DepartmentsTableOrderingComposer get departmentId {
    final $$DepartmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.departmentId,
      referencedTable: $db.departments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepartmentsTableOrderingComposer(
            $db: $db,
            $table: $db.departments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PositionsTable> {
  $$PositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$DepartmentsTableAnnotationComposer get departmentId {
    final $$DepartmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.departmentId,
      referencedTable: $db.departments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepartmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.departments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> employeesRefs<T extends Object>(
    Expression<T> Function($$EmployeesTableAnnotationComposer a) f,
  ) {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.positionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PositionsTable,
          Position,
          $$PositionsTableFilterComposer,
          $$PositionsTableOrderingComposer,
          $$PositionsTableAnnotationComposer,
          $$PositionsTableCreateCompanionBuilder,
          $$PositionsTableUpdateCompanionBuilder,
          (Position, $$PositionsTableReferences),
          Position,
          PrefetchHooks Function({bool departmentId, bool employeesRefs})
        > {
  $$PositionsTableTableManager(_$AppDatabase db, $PositionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PositionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PositionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PositionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> departmentId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => PositionsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                name: name,
                departmentId: departmentId,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String name,
                required int departmentId,
                Value<bool> isActive = const Value.absent(),
              }) => PositionsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                name: name,
                departmentId: departmentId,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PositionsTable, Position>(table),
                  $$PositionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({departmentId = false, employeesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (employeesRefs) db.employees],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (departmentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.departmentId,
                            referencedTable: $$PositionsTableReferences
                                ._departmentIdTable(db),
                            referencedColumn: $$PositionsTableReferences
                                ._departmentIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (employeesRefs)
                        await $_getPrefetchedDataByColumns<
                          Position,
                          $PositionsTable,
                          Employee,
                          $EmployeesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PositionsTableReferences
                              ._employeesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PositionsTableReferences(
                                db,
                                table,
                                p0,
                              ).employeesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'position_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PositionsTable,
      Position,
      $$PositionsTableFilterComposer,
      $$PositionsTableOrderingComposer,
      $$PositionsTableAnnotationComposer,
      $$PositionsTableCreateCompanionBuilder,
      $$PositionsTableUpdateCompanionBuilder,
      (Position, $$PositionsTableReferences),
      Position,
      PrefetchHooks Function({bool departmentId, bool employeesRefs})
    >;
typedef $$EmployeesTableCreateCompanionBuilder = EmployeesCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required String employeeCode,
  required String fullName,
  required Gender gender,
  Value<String> phone,
  Value<String> email,
  Value<String> address,
  required int departmentId,
  required int positionId,
  required EmploymentStatus status,
  required DateTime joinDate,
  Value<DateTime?> resignDate,
  required int baseSalary,
  Value<String> bankName,
  Value<String> bankAccountNo,
  Value<String> bankAccountName,
  Value<String> npwp,
  required PtkpStatus ptkpStatus,
  required bool bpjsKesehatan,
  required bool bpjsKetenagakerjaan,
  Value<bool> isActive,
});
typedef $$EmployeesTableUpdateCompanionBuilder = EmployeesCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<String> employeeCode,
  Value<String> fullName,
  Value<Gender> gender,
  Value<String> phone,
  Value<String> email,
  Value<String> address,
  Value<int> departmentId,
  Value<int> positionId,
  Value<EmploymentStatus> status,
  Value<DateTime> joinDate,
  Value<DateTime?> resignDate,
  Value<int> baseSalary,
  Value<String> bankName,
  Value<String> bankAccountNo,
  Value<String> bankAccountName,
  Value<String> npwp,
  Value<PtkpStatus> ptkpStatus,
  Value<bool> bpjsKesehatan,
  Value<bool> bpjsKetenagakerjaan,
  Value<bool> isActive,
});

final class $$EmployeesTableReferences
    extends BaseReferences<_$AppDatabase, $EmployeesTable, Employee> {
  $$EmployeesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $DepartmentsTable _departmentIdTable(_$AppDatabase db) =>
      db.departments.createAlias('employees__department_id__departments__id');

  $$DepartmentsTableProcessedTableManager get departmentId {
    final $_column = $_itemColumn<int>('department_id')!;

    final manager = $$DepartmentsTableTableManager(
      $_db,
      $_db.departments,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_departmentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PositionsTable _positionIdTable(_$AppDatabase db) =>
      db.positions.createAlias('employees__position_id__positions__id');

  $$PositionsTableProcessedTableManager get positionId {
    final $_column = $_itemColumn<int>('position_id')!;

    final manager = $$PositionsTableTableManager(
      $_db,
      $_db.positions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_positionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SalaryHistoriesTable, List<SalaryHistory>>
  _salaryHistoriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.salaryHistories,
    aliasName: 'employees__id__salary_histories__employee_id',
  );

  $$SalaryHistoriesTableProcessedTableManager get salaryHistoriesRefs {
    final manager = $$SalaryHistoriesTableTableManager(
      $_db,
      $_db.salaryHistories,
    ).filter((f) => f.employeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _salaryHistoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$EmployeeComponentsTable, List<EmployeeComponent>>
  _employeeComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.employeeComponents,
        aliasName: 'employees__id__employee_components__employee_id',
      );

  $$EmployeeComponentsTableProcessedTableManager get employeeComponentsRefs {
    final manager = $$EmployeeComponentsTableTableManager(
      $_db,
      $_db.employeeComponents,
    ).filter((f) => f.employeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _employeeComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AttendanceSummariesTable, List<AttendanceSummary>>
  _attendanceSummariesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.attendanceSummaries,
        aliasName: 'employees__id__attendance_summaries__employee_id',
      );

  $$AttendanceSummariesTableProcessedTableManager get attendanceSummariesRefs {
    final manager = $$AttendanceSummariesTableTableManager(
      $_db,
      $_db.attendanceSummaries,
    ).filter((f) => f.employeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _attendanceSummariesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OvertimeEntriesTable, List<OvertimeEntry>>
  _overtimeEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.overtimeEntries,
    aliasName: 'employees__id__overtime_entries__employee_id',
  );

  $$OvertimeEntriesTableProcessedTableManager get overtimeEntriesRefs {
    final manager = $$OvertimeEntriesTableTableManager(
      $_db,
      $_db.overtimeEntries,
    ).filter((f) => f.employeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _overtimeEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LoansTable, List<Loan>> _loansRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.loans,
    aliasName: 'employees__id__loans__employee_id',
  );

  $$LoansTableProcessedTableManager get loansRefs {
    final manager = $$LoansTableTableManager(
      $_db,
      $_db.loans,
    ).filter((f) => f.employeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_loansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayslipsTable, List<Payslip>> _payslipsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payslips,
    aliasName: 'employees__id__payslips__employee_id',
  );

  $$PayslipsTableProcessedTableManager get payslipsRefs {
    final manager = $$PayslipsTableTableManager(
      $_db,
      $_db.payslips,
    ).filter((f) => f.employeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_payslipsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayrollAdjustmentsTable, List<PayrollAdjustment>>
  _payrollAdjustmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payrollAdjustments,
        aliasName: 'employees__id__payroll_adjustments__employee_id',
      );

  $$PayrollAdjustmentsTableProcessedTableManager get payrollAdjustmentsRefs {
    final manager = $$PayrollAdjustmentsTableTableManager(
      $_db,
      $_db.payrollAdjustments,
    ).filter((f) => f.employeeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payrollAdjustmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$EmployeesTableFilterComposer
    extends Composer<_$AppDatabase, $EmployeesTable> {
  $$EmployeesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeCode => $composableBuilder(
    column: $table.employeeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Gender, Gender, String> get gender =>
      $composableBuilder(
        column: $table.gender,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EmploymentStatus, EmploymentStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get joinDate => $composableBuilder(
    column: $table.joinDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get resignDate => $composableBuilder(
    column: $table.resignDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseSalary => $composableBuilder(
    column: $table.baseSalary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankAccountNo => $composableBuilder(
    column: $table.bankAccountNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankAccountName => $composableBuilder(
    column: $table.bankAccountName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get npwp => $composableBuilder(
    column: $table.npwp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PtkpStatus, PtkpStatus, String>
  get ptkpStatus => $composableBuilder(
    column: $table.ptkpStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get bpjsKesehatan => $composableBuilder(
    column: $table.bpjsKesehatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get bpjsKetenagakerjaan => $composableBuilder(
    column: $table.bpjsKetenagakerjaan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$DepartmentsTableFilterComposer get departmentId {
    final $$DepartmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.departmentId,
      referencedTable: $db.departments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepartmentsTableFilterComposer(
            $db: $db,
            $table: $db.departments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PositionsTableFilterComposer get positionId {
    final $$PositionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.positionId,
      referencedTable: $db.positions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PositionsTableFilterComposer(
            $db: $db,
            $table: $db.positions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> salaryHistoriesRefs(
    Expression<bool> Function($$SalaryHistoriesTableFilterComposer f) f,
  ) {
    final $$SalaryHistoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryHistories,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryHistoriesTableFilterComposer(
            $db: $db,
            $table: $db.salaryHistories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> employeeComponentsRefs(
    Expression<bool> Function($$EmployeeComponentsTableFilterComposer f) f,
  ) {
    final $$EmployeeComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employeeComponents,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeComponentsTableFilterComposer(
            $db: $db,
            $table: $db.employeeComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> attendanceSummariesRefs(
    Expression<bool> Function($$AttendanceSummariesTableFilterComposer f) f,
  ) {
    final $$AttendanceSummariesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.attendanceSummaries,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AttendanceSummariesTableFilterComposer(
            $db: $db,
            $table: $db.attendanceSummaries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> overtimeEntriesRefs(
    Expression<bool> Function($$OvertimeEntriesTableFilterComposer f) f,
  ) {
    final $$OvertimeEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.overtimeEntries,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OvertimeEntriesTableFilterComposer(
            $db: $db,
            $table: $db.overtimeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> loansRefs(
    Expression<bool> Function($$LoansTableFilterComposer f) f,
  ) {
    final $$LoansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableFilterComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payslipsRefs(
    Expression<bool> Function($$PayslipsTableFilterComposer f) f,
  ) {
    final $$PayslipsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslips,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipsTableFilterComposer(
            $db: $db,
            $table: $db.payslips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payrollAdjustmentsRefs(
    Expression<bool> Function($$PayrollAdjustmentsTableFilterComposer f) f,
  ) {
    final $$PayrollAdjustmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payrollAdjustments,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollAdjustmentsTableFilterComposer(
            $db: $db,
            $table: $db.payrollAdjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$EmployeesTableOrderingComposer
    extends Composer<_$AppDatabase, $EmployeesTable> {
  $$EmployeesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeCode => $composableBuilder(
    column: $table.employeeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get joinDate => $composableBuilder(
    column: $table.joinDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get resignDate => $composableBuilder(
    column: $table.resignDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseSalary => $composableBuilder(
    column: $table.baseSalary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankAccountNo => $composableBuilder(
    column: $table.bankAccountNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankAccountName => $composableBuilder(
    column: $table.bankAccountName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get npwp => $composableBuilder(
    column: $table.npwp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ptkpStatus => $composableBuilder(
    column: $table.ptkpStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bpjsKesehatan => $composableBuilder(
    column: $table.bpjsKesehatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get bpjsKetenagakerjaan => $composableBuilder(
    column: $table.bpjsKetenagakerjaan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$DepartmentsTableOrderingComposer get departmentId {
    final $$DepartmentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.departmentId,
      referencedTable: $db.departments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepartmentsTableOrderingComposer(
            $db: $db,
            $table: $db.departments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PositionsTableOrderingComposer get positionId {
    final $$PositionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.positionId,
      referencedTable: $db.positions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PositionsTableOrderingComposer(
            $db: $db,
            $table: $db.positions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmployeesTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmployeesTable> {
  $$EmployeesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get employeeCode => $composableBuilder(
    column: $table.employeeCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Gender, String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EmploymentStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get joinDate =>
      $composableBuilder(column: $table.joinDate, builder: (column) => column);

  GeneratedColumn<DateTime> get resignDate => $composableBuilder(
    column: $table.resignDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseSalary => $composableBuilder(
    column: $table.baseSalary,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get bankAccountNo => $composableBuilder(
    column: $table.bankAccountNo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bankAccountName => $composableBuilder(
    column: $table.bankAccountName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get npwp =>
      $composableBuilder(column: $table.npwp, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PtkpStatus, String> get ptkpStatus =>
      $composableBuilder(
        column: $table.ptkpStatus,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get bpjsKesehatan => $composableBuilder(
    column: $table.bpjsKesehatan,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get bpjsKetenagakerjaan => $composableBuilder(
    column: $table.bpjsKetenagakerjaan,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$DepartmentsTableAnnotationComposer get departmentId {
    final $$DepartmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.departmentId,
      referencedTable: $db.departments,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DepartmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.departments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PositionsTableAnnotationComposer get positionId {
    final $$PositionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.positionId,
      referencedTable: $db.positions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PositionsTableAnnotationComposer(
            $db: $db,
            $table: $db.positions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> salaryHistoriesRefs<T extends Object>(
    Expression<T> Function($$SalaryHistoriesTableAnnotationComposer a) f,
  ) {
    final $$SalaryHistoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salaryHistories,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryHistoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryHistories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> employeeComponentsRefs<T extends Object>(
    Expression<T> Function($$EmployeeComponentsTableAnnotationComposer a) f,
  ) {
    final $$EmployeeComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.employeeComponents,
          getReferencedColumn: (t) => t.employeeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EmployeeComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.employeeComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> attendanceSummariesRefs<T extends Object>(
    Expression<T> Function($$AttendanceSummariesTableAnnotationComposer a) f,
  ) {
    final $$AttendanceSummariesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.attendanceSummaries,
          getReferencedColumn: (t) => t.employeeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AttendanceSummariesTableAnnotationComposer(
                $db: $db,
                $table: $db.attendanceSummaries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> overtimeEntriesRefs<T extends Object>(
    Expression<T> Function($$OvertimeEntriesTableAnnotationComposer a) f,
  ) {
    final $$OvertimeEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.overtimeEntries,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OvertimeEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.overtimeEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> loansRefs<T extends Object>(
    Expression<T> Function($$LoansTableAnnotationComposer a) f,
  ) {
    final $$LoansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableAnnotationComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payslipsRefs<T extends Object>(
    Expression<T> Function($$PayslipsTableAnnotationComposer a) f,
  ) {
    final $$PayslipsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslips,
      getReferencedColumn: (t) => t.employeeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipsTableAnnotationComposer(
            $db: $db,
            $table: $db.payslips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payrollAdjustmentsRefs<T extends Object>(
    Expression<T> Function($$PayrollAdjustmentsTableAnnotationComposer a) f,
  ) {
    final $$PayrollAdjustmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payrollAdjustments,
          getReferencedColumn: (t) => t.employeeId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayrollAdjustmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.payrollAdjustments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$EmployeesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmployeesTable,
          Employee,
          $$EmployeesTableFilterComposer,
          $$EmployeesTableOrderingComposer,
          $$EmployeesTableAnnotationComposer,
          $$EmployeesTableCreateCompanionBuilder,
          $$EmployeesTableUpdateCompanionBuilder,
          (Employee, $$EmployeesTableReferences),
          Employee,
          PrefetchHooks Function({
            bool departmentId,
            bool positionId,
            bool salaryHistoriesRefs,
            bool employeeComponentsRefs,
            bool attendanceSummariesRefs,
            bool overtimeEntriesRefs,
            bool loansRefs,
            bool payslipsRefs,
            bool payrollAdjustmentsRefs,
          })
        > {
  $$EmployeesTableTableManager(_$AppDatabase db, $EmployeesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmployeesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmployeesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmployeesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> employeeCode = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<Gender> gender = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<int> departmentId = const Value.absent(),
                Value<int> positionId = const Value.absent(),
                Value<EmploymentStatus> status = const Value.absent(),
                Value<DateTime> joinDate = const Value.absent(),
                Value<DateTime?> resignDate = const Value.absent(),
                Value<int> baseSalary = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<String> bankAccountNo = const Value.absent(),
                Value<String> bankAccountName = const Value.absent(),
                Value<String> npwp = const Value.absent(),
                Value<PtkpStatus> ptkpStatus = const Value.absent(),
                Value<bool> bpjsKesehatan = const Value.absent(),
                Value<bool> bpjsKetenagakerjaan = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => EmployeesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeCode: employeeCode,
                fullName: fullName,
                gender: gender,
                phone: phone,
                email: email,
                address: address,
                departmentId: departmentId,
                positionId: positionId,
                status: status,
                joinDate: joinDate,
                resignDate: resignDate,
                baseSalary: baseSalary,
                bankName: bankName,
                bankAccountNo: bankAccountNo,
                bankAccountName: bankAccountName,
                npwp: npwp,
                ptkpStatus: ptkpStatus,
                bpjsKesehatan: bpjsKesehatan,
                bpjsKetenagakerjaan: bpjsKetenagakerjaan,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String employeeCode,
                required String fullName,
                required Gender gender,
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> address = const Value.absent(),
                required int departmentId,
                required int positionId,
                required EmploymentStatus status,
                required DateTime joinDate,
                Value<DateTime?> resignDate = const Value.absent(),
                required int baseSalary,
                Value<String> bankName = const Value.absent(),
                Value<String> bankAccountNo = const Value.absent(),
                Value<String> bankAccountName = const Value.absent(),
                Value<String> npwp = const Value.absent(),
                required PtkpStatus ptkpStatus,
                required bool bpjsKesehatan,
                required bool bpjsKetenagakerjaan,
                Value<bool> isActive = const Value.absent(),
              }) => EmployeesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeCode: employeeCode,
                fullName: fullName,
                gender: gender,
                phone: phone,
                email: email,
                address: address,
                departmentId: departmentId,
                positionId: positionId,
                status: status,
                joinDate: joinDate,
                resignDate: resignDate,
                baseSalary: baseSalary,
                bankName: bankName,
                bankAccountNo: bankAccountNo,
                bankAccountName: bankAccountName,
                npwp: npwp,
                ptkpStatus: ptkpStatus,
                bpjsKesehatan: bpjsKesehatan,
                bpjsKetenagakerjaan: bpjsKetenagakerjaan,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EmployeesTable, Employee>(table),
                  $$EmployeesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                departmentId = false,
                positionId = false,
                salaryHistoriesRefs = false,
                employeeComponentsRefs = false,
                attendanceSummariesRefs = false,
                overtimeEntriesRefs = false,
                loansRefs = false,
                payslipsRefs = false,
                payrollAdjustmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (salaryHistoriesRefs) db.salaryHistories,
                    if (employeeComponentsRefs) db.employeeComponents,
                    if (attendanceSummariesRefs) db.attendanceSummaries,
                    if (overtimeEntriesRefs) db.overtimeEntries,
                    if (loansRefs) db.loans,
                    if (payslipsRefs) db.payslips,
                    if (payrollAdjustmentsRefs) db.payrollAdjustments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (departmentId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.departmentId,
                            referencedTable: $$EmployeesTableReferences
                                ._departmentIdTable(db),
                            referencedColumn: $$EmployeesTableReferences
                                ._departmentIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (positionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.positionId,
                            referencedTable: $$EmployeesTableReferences
                                ._positionIdTable(db),
                            referencedColumn: $$EmployeesTableReferences
                                ._positionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (salaryHistoriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Employee,
                          $EmployeesTable,
                          SalaryHistory,
                          $SalaryHistoriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeesTableReferences
                              ._salaryHistoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeesTableReferences(
                                db,
                                table,
                                p0,
                              ).salaryHistoriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'employee_id',
                          typedResults: items,
                        ),
                      if (employeeComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Employee,
                          $EmployeesTable,
                          EmployeeComponent,
                          $EmployeeComponentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeesTableReferences
                              ._employeeComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeesTableReferences(
                                db,
                                table,
                                p0,
                              ).employeeComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'employee_id',
                          typedResults: items,
                        ),
                      if (attendanceSummariesRefs)
                        await $_getPrefetchedDataByColumns<
                          Employee,
                          $EmployeesTable,
                          AttendanceSummary,
                          $AttendanceSummariesTable
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeesTableReferences
                              ._attendanceSummariesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeesTableReferences(
                                db,
                                table,
                                p0,
                              ).attendanceSummariesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'employee_id',
                          typedResults: items,
                        ),
                      if (overtimeEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Employee,
                          $EmployeesTable,
                          OvertimeEntry,
                          $OvertimeEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeesTableReferences
                              ._overtimeEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeesTableReferences(
                                db,
                                table,
                                p0,
                              ).overtimeEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'employee_id',
                          typedResults: items,
                        ),
                      if (loansRefs)
                        await $_getPrefetchedDataByColumns<
                          Employee,
                          $EmployeesTable,
                          Loan,
                          $LoansTable
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeesTableReferences
                              ._loansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeesTableReferences(
                                db,
                                table,
                                p0,
                              ).loansRefs,
                          currentColumn: 'id',
                          referencedColumn: 'employee_id',
                          typedResults: items,
                        ),
                      if (payslipsRefs)
                        await $_getPrefetchedDataByColumns<
                          Employee,
                          $EmployeesTable,
                          Payslip,
                          $PayslipsTable
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeesTableReferences
                              ._payslipsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeesTableReferences(
                                db,
                                table,
                                p0,
                              ).payslipsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'employee_id',
                          typedResults: items,
                        ),
                      if (payrollAdjustmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Employee,
                          $EmployeesTable,
                          PayrollAdjustment,
                          $PayrollAdjustmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$EmployeesTableReferences
                              ._payrollAdjustmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$EmployeesTableReferences(
                                db,
                                table,
                                p0,
                              ).payrollAdjustmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'employee_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$EmployeesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmployeesTable,
      Employee,
      $$EmployeesTableFilterComposer,
      $$EmployeesTableOrderingComposer,
      $$EmployeesTableAnnotationComposer,
      $$EmployeesTableCreateCompanionBuilder,
      $$EmployeesTableUpdateCompanionBuilder,
      (Employee, $$EmployeesTableReferences),
      Employee,
      PrefetchHooks Function({
        bool departmentId,
        bool positionId,
        bool salaryHistoriesRefs,
        bool employeeComponentsRefs,
        bool attendanceSummariesRefs,
        bool overtimeEntriesRefs,
        bool loansRefs,
        bool payslipsRefs,
        bool payrollAdjustmentsRefs,
      })
    >;
typedef $$SalaryHistoriesTableCreateCompanionBuilder =
    SalaryHistoriesCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int employeeId,
      required int oldSalary,
      required int newSalary,
      required DateTime effectiveDate,
      Value<String> reason,
    });
typedef $$SalaryHistoriesTableUpdateCompanionBuilder =
    SalaryHistoriesCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> employeeId,
      Value<int> oldSalary,
      Value<int> newSalary,
      Value<DateTime> effectiveDate,
      Value<String> reason,
    });

final class $$SalaryHistoriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $SalaryHistoriesTable, SalaryHistory> {
  $$SalaryHistoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EmployeesTable _employeeIdTable(_$AppDatabase db) =>
      db.employees.createAlias('salary_histories__employee_id__employees__id');

  $$EmployeesTableProcessedTableManager get employeeId {
    final $_column = $_itemColumn<int>('employee_id')!;

    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SalaryHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $SalaryHistoriesTable> {
  $$SalaryHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get oldSalary => $composableBuilder(
    column: $table.oldSalary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get newSalary => $composableBuilder(
    column: $table.newSalary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  $$EmployeesTableFilterComposer get employeeId {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalaryHistoriesTable> {
  $$SalaryHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get oldSalary => $composableBuilder(
    column: $table.oldSalary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get newSalary => $composableBuilder(
    column: $table.newSalary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmployeesTableOrderingComposer get employeeId {
    final $$EmployeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableOrderingComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalaryHistoriesTable> {
  $$SalaryHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get oldSalary =>
      $composableBuilder(column: $table.oldSalary, builder: (column) => column);

  GeneratedColumn<int> get newSalary =>
      $composableBuilder(column: $table.newSalary, builder: (column) => column);

  GeneratedColumn<DateTime> get effectiveDate => $composableBuilder(
    column: $table.effectiveDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  $$EmployeesTableAnnotationComposer get employeeId {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalaryHistoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalaryHistoriesTable,
          SalaryHistory,
          $$SalaryHistoriesTableFilterComposer,
          $$SalaryHistoriesTableOrderingComposer,
          $$SalaryHistoriesTableAnnotationComposer,
          $$SalaryHistoriesTableCreateCompanionBuilder,
          $$SalaryHistoriesTableUpdateCompanionBuilder,
          (SalaryHistory, $$SalaryHistoriesTableReferences),
          SalaryHistory,
          PrefetchHooks Function({bool employeeId})
        > {
  $$SalaryHistoriesTableTableManager(
    _$AppDatabase db,
    $SalaryHistoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalaryHistoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalaryHistoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<int> oldSalary = const Value.absent(),
                Value<int> newSalary = const Value.absent(),
                Value<DateTime> effectiveDate = const Value.absent(),
                Value<String> reason = const Value.absent(),
              }) => SalaryHistoriesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                oldSalary: oldSalary,
                newSalary: newSalary,
                effectiveDate: effectiveDate,
                reason: reason,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int employeeId,
                required int oldSalary,
                required int newSalary,
                required DateTime effectiveDate,
                Value<String> reason = const Value.absent(),
              }) => SalaryHistoriesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                oldSalary: oldSalary,
                newSalary: newSalary,
                effectiveDate: effectiveDate,
                reason: reason,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalaryHistoriesTable, SalaryHistory>(table),
                  $$SalaryHistoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({employeeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (employeeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.employeeId,
                        referencedTable: $$SalaryHistoriesTableReferences
                            ._employeeIdTable(db),
                        referencedColumn: $$SalaryHistoriesTableReferences
                            ._employeeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SalaryHistoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalaryHistoriesTable,
      SalaryHistory,
      $$SalaryHistoriesTableFilterComposer,
      $$SalaryHistoriesTableOrderingComposer,
      $$SalaryHistoriesTableAnnotationComposer,
      $$SalaryHistoriesTableCreateCompanionBuilder,
      $$SalaryHistoriesTableUpdateCompanionBuilder,
      (SalaryHistory, $$SalaryHistoriesTableReferences),
      SalaryHistory,
      PrefetchHooks Function({bool employeeId})
    >;
typedef $$SalaryComponentsTableCreateCompanionBuilder =
    SalaryComponentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required String code,
      required String name,
      required ComponentType type,
      required ComponentCalcType calcType,
      Value<int> defaultAmount,
      Value<int> defaultPercentBp,
      Value<bool> isTaxable,
      Value<bool> isBpjsBase,
      Value<bool> isFixed,
      Value<bool> isActive,
    });
typedef $$SalaryComponentsTableUpdateCompanionBuilder =
    SalaryComponentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<ComponentType> type,
      Value<ComponentCalcType> calcType,
      Value<int> defaultAmount,
      Value<int> defaultPercentBp,
      Value<bool> isTaxable,
      Value<bool> isBpjsBase,
      Value<bool> isFixed,
      Value<bool> isActive,
    });

final class $$SalaryComponentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $SalaryComponentsTable, SalaryComponent> {
  $$SalaryComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$EmployeeComponentsTable, List<EmployeeComponent>>
  _employeeComponentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.employeeComponents,
        aliasName: 'salary_components__id__employee_components__component_id',
      );

  $$EmployeeComponentsTableProcessedTableManager get employeeComponentsRefs {
    final manager = $$EmployeeComponentsTableTableManager(
      $_db,
      $_db.employeeComponents,
    ).filter((f) => f.componentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _employeeComponentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayslipItemsTable, List<PayslipItem>>
  _payslipItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.payslipItems,
    aliasName: 'salary_components__id__payslip_items__component_id',
  );

  $$PayslipItemsTableProcessedTableManager get payslipItemsRefs {
    final manager = $$PayslipItemsTableTableManager(
      $_db,
      $_db.payslipItems,
    ).filter((f) => f.componentId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_payslipItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SalaryComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $SalaryComponentsTable> {
  $$SalaryComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ComponentType, ComponentType, String>
  get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<ComponentCalcType, ComponentCalcType, String>
  get calcType => $composableBuilder(
    column: $table.calcType,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get defaultAmount => $composableBuilder(
    column: $table.defaultAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultPercentBp => $composableBuilder(
    column: $table.defaultPercentBp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isTaxable => $composableBuilder(
    column: $table.isTaxable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isBpjsBase => $composableBuilder(
    column: $table.isBpjsBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFixed => $composableBuilder(
    column: $table.isFixed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> employeeComponentsRefs(
    Expression<bool> Function($$EmployeeComponentsTableFilterComposer f) f,
  ) {
    final $$EmployeeComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.employeeComponents,
      getReferencedColumn: (t) => t.componentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeeComponentsTableFilterComposer(
            $db: $db,
            $table: $db.employeeComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payslipItemsRefs(
    Expression<bool> Function($$PayslipItemsTableFilterComposer f) f,
  ) {
    final $$PayslipItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslipItems,
      getReferencedColumn: (t) => t.componentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipItemsTableFilterComposer(
            $db: $db,
            $table: $db.payslipItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalaryComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalaryComponentsTable> {
  $$SalaryComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get calcType => $composableBuilder(
    column: $table.calcType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultAmount => $composableBuilder(
    column: $table.defaultAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultPercentBp => $composableBuilder(
    column: $table.defaultPercentBp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isTaxable => $composableBuilder(
    column: $table.isTaxable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isBpjsBase => $composableBuilder(
    column: $table.isBpjsBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFixed => $composableBuilder(
    column: $table.isFixed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalaryComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalaryComponentsTable> {
  $$SalaryComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ComponentType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ComponentCalcType, String> get calcType =>
      $composableBuilder(column: $table.calcType, builder: (column) => column);

  GeneratedColumn<int> get defaultAmount => $composableBuilder(
    column: $table.defaultAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultPercentBp => $composableBuilder(
    column: $table.defaultPercentBp,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isTaxable =>
      $composableBuilder(column: $table.isTaxable, builder: (column) => column);

  GeneratedColumn<bool> get isBpjsBase => $composableBuilder(
    column: $table.isBpjsBase,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isFixed =>
      $composableBuilder(column: $table.isFixed, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  Expression<T> employeeComponentsRefs<T extends Object>(
    Expression<T> Function($$EmployeeComponentsTableAnnotationComposer a) f,
  ) {
    final $$EmployeeComponentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.employeeComponents,
          getReferencedColumn: (t) => t.componentId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$EmployeeComponentsTableAnnotationComposer(
                $db: $db,
                $table: $db.employeeComponents,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> payslipItemsRefs<T extends Object>(
    Expression<T> Function($$PayslipItemsTableAnnotationComposer a) f,
  ) {
    final $$PayslipItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslipItems,
      getReferencedColumn: (t) => t.componentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.payslipItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalaryComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalaryComponentsTable,
          SalaryComponent,
          $$SalaryComponentsTableFilterComposer,
          $$SalaryComponentsTableOrderingComposer,
          $$SalaryComponentsTableAnnotationComposer,
          $$SalaryComponentsTableCreateCompanionBuilder,
          $$SalaryComponentsTableUpdateCompanionBuilder,
          (SalaryComponent, $$SalaryComponentsTableReferences),
          SalaryComponent,
          PrefetchHooks Function({
            bool employeeComponentsRefs,
            bool payslipItemsRefs,
          })
        > {
  $$SalaryComponentsTableTableManager(
    _$AppDatabase db,
    $SalaryComponentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalaryComponentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalaryComponentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalaryComponentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<ComponentType> type = const Value.absent(),
                Value<ComponentCalcType> calcType = const Value.absent(),
                Value<int> defaultAmount = const Value.absent(),
                Value<int> defaultPercentBp = const Value.absent(),
                Value<bool> isTaxable = const Value.absent(),
                Value<bool> isBpjsBase = const Value.absent(),
                Value<bool> isFixed = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => SalaryComponentsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                code: code,
                name: name,
                type: type,
                calcType: calcType,
                defaultAmount: defaultAmount,
                defaultPercentBp: defaultPercentBp,
                isTaxable: isTaxable,
                isBpjsBase: isBpjsBase,
                isFixed: isFixed,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                required ComponentType type,
                required ComponentCalcType calcType,
                Value<int> defaultAmount = const Value.absent(),
                Value<int> defaultPercentBp = const Value.absent(),
                Value<bool> isTaxable = const Value.absent(),
                Value<bool> isBpjsBase = const Value.absent(),
                Value<bool> isFixed = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => SalaryComponentsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                code: code,
                name: name,
                type: type,
                calcType: calcType,
                defaultAmount: defaultAmount,
                defaultPercentBp: defaultPercentBp,
                isTaxable: isTaxable,
                isBpjsBase: isBpjsBase,
                isFixed: isFixed,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalaryComponentsTable, SalaryComponent>(table),
                  $$SalaryComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({employeeComponentsRefs = false, payslipItemsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (employeeComponentsRefs) db.employeeComponents,
                    if (payslipItemsRefs) db.payslipItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (employeeComponentsRefs)
                        await $_getPrefetchedDataByColumns<
                          SalaryComponent,
                          $SalaryComponentsTable,
                          EmployeeComponent,
                          $EmployeeComponentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalaryComponentsTableReferences
                              ._employeeComponentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalaryComponentsTableReferences(
                                db,
                                table,
                                p0,
                              ).employeeComponentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'component_id',
                          typedResults: items,
                        ),
                      if (payslipItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          SalaryComponent,
                          $SalaryComponentsTable,
                          PayslipItem,
                          $PayslipItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalaryComponentsTableReferences
                              ._payslipItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalaryComponentsTableReferences(
                                db,
                                table,
                                p0,
                              ).payslipItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'component_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SalaryComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalaryComponentsTable,
      SalaryComponent,
      $$SalaryComponentsTableFilterComposer,
      $$SalaryComponentsTableOrderingComposer,
      $$SalaryComponentsTableAnnotationComposer,
      $$SalaryComponentsTableCreateCompanionBuilder,
      $$SalaryComponentsTableUpdateCompanionBuilder,
      (SalaryComponent, $$SalaryComponentsTableReferences),
      SalaryComponent,
      PrefetchHooks Function({
        bool employeeComponentsRefs,
        bool payslipItemsRefs,
      })
    >;
typedef $$EmployeeComponentsTableCreateCompanionBuilder =
    EmployeeComponentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int employeeId,
      required int componentId,
      Value<int> overrideAmount,
      Value<int> overridePercentBp,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<bool> isActive,
    });
typedef $$EmployeeComponentsTableUpdateCompanionBuilder =
    EmployeeComponentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> employeeId,
      Value<int> componentId,
      Value<int> overrideAmount,
      Value<int> overridePercentBp,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<bool> isActive,
    });

final class $$EmployeeComponentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $EmployeeComponentsTable,
          EmployeeComponent
        > {
  $$EmployeeComponentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EmployeesTable _employeeIdTable(_$AppDatabase db) => db.employees
      .createAlias('employee_components__employee_id__employees__id');

  $$EmployeesTableProcessedTableManager get employeeId {
    final $_column = $_itemColumn<int>('employee_id')!;

    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalaryComponentsTable _componentIdTable(_$AppDatabase db) => db
      .salaryComponents
      .createAlias('employee_components__component_id__salary_components__id');

  $$SalaryComponentsTableProcessedTableManager get componentId {
    final $_column = $_itemColumn<int>('component_id')!;

    final manager = $$SalaryComponentsTableTableManager(
      $_db,
      $_db.salaryComponents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_componentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EmployeeComponentsTableFilterComposer
    extends Composer<_$AppDatabase, $EmployeeComponentsTable> {
  $$EmployeeComponentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get overrideAmount => $composableBuilder(
    column: $table.overrideAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get overridePercentBp => $composableBuilder(
    column: $table.overridePercentBp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$EmployeesTableFilterComposer get employeeId {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryComponentsTableFilterComposer get componentId {
    final $$SalaryComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.salaryComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryComponentsTableFilterComposer(
            $db: $db,
            $table: $db.salaryComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmployeeComponentsTableOrderingComposer
    extends Composer<_$AppDatabase, $EmployeeComponentsTable> {
  $$EmployeeComponentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get overrideAmount => $composableBuilder(
    column: $table.overrideAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get overridePercentBp => $composableBuilder(
    column: $table.overridePercentBp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmployeesTableOrderingComposer get employeeId {
    final $$EmployeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableOrderingComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryComponentsTableOrderingComposer get componentId {
    final $$SalaryComponentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.salaryComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryComponentsTableOrderingComposer(
            $db: $db,
            $table: $db.salaryComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmployeeComponentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EmployeeComponentsTable> {
  $$EmployeeComponentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get overrideAmount => $composableBuilder(
    column: $table.overrideAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get overridePercentBp => $composableBuilder(
    column: $table.overridePercentBp,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$EmployeesTableAnnotationComposer get employeeId {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryComponentsTableAnnotationComposer get componentId {
    final $$SalaryComponentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.salaryComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryComponentsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EmployeeComponentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EmployeeComponentsTable,
          EmployeeComponent,
          $$EmployeeComponentsTableFilterComposer,
          $$EmployeeComponentsTableOrderingComposer,
          $$EmployeeComponentsTableAnnotationComposer,
          $$EmployeeComponentsTableCreateCompanionBuilder,
          $$EmployeeComponentsTableUpdateCompanionBuilder,
          (EmployeeComponent, $$EmployeeComponentsTableReferences),
          EmployeeComponent,
          PrefetchHooks Function({bool employeeId, bool componentId})
        > {
  $$EmployeeComponentsTableTableManager(
    _$AppDatabase db,
    $EmployeeComponentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EmployeeComponentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EmployeeComponentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EmployeeComponentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<int> componentId = const Value.absent(),
                Value<int> overrideAmount = const Value.absent(),
                Value<int> overridePercentBp = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => EmployeeComponentsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                componentId: componentId,
                overrideAmount: overrideAmount,
                overridePercentBp: overridePercentBp,
                startDate: startDate,
                endDate: endDate,
                isActive: isActive,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int employeeId,
                required int componentId,
                Value<int> overrideAmount = const Value.absent(),
                Value<int> overridePercentBp = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
              }) => EmployeeComponentsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                componentId: componentId,
                overrideAmount: overrideAmount,
                overridePercentBp: overridePercentBp,
                startDate: startDate,
                endDate: endDate,
                isActive: isActive,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EmployeeComponentsTable, EmployeeComponent>(
                    table,
                  ),
                  $$EmployeeComponentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({employeeId = false, componentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (employeeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.employeeId,
                        referencedTable: $$EmployeeComponentsTableReferences
                            ._employeeIdTable(db),
                        referencedColumn: $$EmployeeComponentsTableReferences
                            ._employeeIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (componentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.componentId,
                        referencedTable: $$EmployeeComponentsTableReferences
                            ._componentIdTable(db),
                        referencedColumn: $$EmployeeComponentsTableReferences
                            ._componentIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$EmployeeComponentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EmployeeComponentsTable,
      EmployeeComponent,
      $$EmployeeComponentsTableFilterComposer,
      $$EmployeeComponentsTableOrderingComposer,
      $$EmployeeComponentsTableAnnotationComposer,
      $$EmployeeComponentsTableCreateCompanionBuilder,
      $$EmployeeComponentsTableUpdateCompanionBuilder,
      (EmployeeComponent, $$EmployeeComponentsTableReferences),
      EmployeeComponent,
      PrefetchHooks Function({bool employeeId, bool componentId})
    >;
typedef $$AttendanceSummariesTableCreateCompanionBuilder =
    AttendanceSummariesCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int employeeId,
      required int year,
      required int month,
      Value<int> presentDays,
      Value<int> sickDays,
      Value<int> permitDays,
      Value<int> leaveDays,
      Value<int> absentDays,
      Value<int> lateCount,
    });
typedef $$AttendanceSummariesTableUpdateCompanionBuilder =
    AttendanceSummariesCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> employeeId,
      Value<int> year,
      Value<int> month,
      Value<int> presentDays,
      Value<int> sickDays,
      Value<int> permitDays,
      Value<int> leaveDays,
      Value<int> absentDays,
      Value<int> lateCount,
    });

final class $$AttendanceSummariesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AttendanceSummariesTable,
          AttendanceSummary
        > {
  $$AttendanceSummariesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EmployeesTable _employeeIdTable(_$AppDatabase db) => db.employees
      .createAlias('attendance_summaries__employee_id__employees__id');

  $$EmployeesTableProcessedTableManager get employeeId {
    final $_column = $_itemColumn<int>('employee_id')!;

    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AttendanceSummariesTableFilterComposer
    extends Composer<_$AppDatabase, $AttendanceSummariesTable> {
  $$AttendanceSummariesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get presentDays => $composableBuilder(
    column: $table.presentDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sickDays => $composableBuilder(
    column: $table.sickDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get permitDays => $composableBuilder(
    column: $table.permitDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get leaveDays => $composableBuilder(
    column: $table.leaveDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get absentDays => $composableBuilder(
    column: $table.absentDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lateCount => $composableBuilder(
    column: $table.lateCount,
    builder: (column) => ColumnFilters(column),
  );

  $$EmployeesTableFilterComposer get employeeId {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceSummariesTableOrderingComposer
    extends Composer<_$AppDatabase, $AttendanceSummariesTable> {
  $$AttendanceSummariesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get presentDays => $composableBuilder(
    column: $table.presentDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sickDays => $composableBuilder(
    column: $table.sickDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get permitDays => $composableBuilder(
    column: $table.permitDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get leaveDays => $composableBuilder(
    column: $table.leaveDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get absentDays => $composableBuilder(
    column: $table.absentDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lateCount => $composableBuilder(
    column: $table.lateCount,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmployeesTableOrderingComposer get employeeId {
    final $$EmployeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableOrderingComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceSummariesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttendanceSummariesTable> {
  $$AttendanceSummariesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<int> get presentDays => $composableBuilder(
    column: $table.presentDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sickDays =>
      $composableBuilder(column: $table.sickDays, builder: (column) => column);

  GeneratedColumn<int> get permitDays => $composableBuilder(
    column: $table.permitDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get leaveDays =>
      $composableBuilder(column: $table.leaveDays, builder: (column) => column);

  GeneratedColumn<int> get absentDays => $composableBuilder(
    column: $table.absentDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lateCount =>
      $composableBuilder(column: $table.lateCount, builder: (column) => column);

  $$EmployeesTableAnnotationComposer get employeeId {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AttendanceSummariesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AttendanceSummariesTable,
          AttendanceSummary,
          $$AttendanceSummariesTableFilterComposer,
          $$AttendanceSummariesTableOrderingComposer,
          $$AttendanceSummariesTableAnnotationComposer,
          $$AttendanceSummariesTableCreateCompanionBuilder,
          $$AttendanceSummariesTableUpdateCompanionBuilder,
          (AttendanceSummary, $$AttendanceSummariesTableReferences),
          AttendanceSummary,
          PrefetchHooks Function({bool employeeId})
        > {
  $$AttendanceSummariesTableTableManager(
    _$AppDatabase db,
    $AttendanceSummariesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttendanceSummariesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttendanceSummariesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AttendanceSummariesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<int> presentDays = const Value.absent(),
                Value<int> sickDays = const Value.absent(),
                Value<int> permitDays = const Value.absent(),
                Value<int> leaveDays = const Value.absent(),
                Value<int> absentDays = const Value.absent(),
                Value<int> lateCount = const Value.absent(),
              }) => AttendanceSummariesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                year: year,
                month: month,
                presentDays: presentDays,
                sickDays: sickDays,
                permitDays: permitDays,
                leaveDays: leaveDays,
                absentDays: absentDays,
                lateCount: lateCount,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int employeeId,
                required int year,
                required int month,
                Value<int> presentDays = const Value.absent(),
                Value<int> sickDays = const Value.absent(),
                Value<int> permitDays = const Value.absent(),
                Value<int> leaveDays = const Value.absent(),
                Value<int> absentDays = const Value.absent(),
                Value<int> lateCount = const Value.absent(),
              }) => AttendanceSummariesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                year: year,
                month: month,
                presentDays: presentDays,
                sickDays: sickDays,
                permitDays: permitDays,
                leaveDays: leaveDays,
                absentDays: absentDays,
                lateCount: lateCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AttendanceSummariesTable, AttendanceSummary>(
                    table,
                  ),
                  $$AttendanceSummariesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({employeeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (employeeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.employeeId,
                        referencedTable: $$AttendanceSummariesTableReferences
                            ._employeeIdTable(db),
                        referencedColumn: $$AttendanceSummariesTableReferences
                            ._employeeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AttendanceSummariesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AttendanceSummariesTable,
      AttendanceSummary,
      $$AttendanceSummariesTableFilterComposer,
      $$AttendanceSummariesTableOrderingComposer,
      $$AttendanceSummariesTableAnnotationComposer,
      $$AttendanceSummariesTableCreateCompanionBuilder,
      $$AttendanceSummariesTableUpdateCompanionBuilder,
      (AttendanceSummary, $$AttendanceSummariesTableReferences),
      AttendanceSummary,
      PrefetchHooks Function({bool employeeId})
    >;
typedef $$OvertimeEntriesTableCreateCompanionBuilder =
    OvertimeEntriesCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int employeeId,
      required DateTime workDate,
      required int minutes,
      required int multiplierBp,
      Value<String> note,
    });
typedef $$OvertimeEntriesTableUpdateCompanionBuilder =
    OvertimeEntriesCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> employeeId,
      Value<DateTime> workDate,
      Value<int> minutes,
      Value<int> multiplierBp,
      Value<String> note,
    });

final class $$OvertimeEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $OvertimeEntriesTable, OvertimeEntry> {
  $$OvertimeEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $EmployeesTable _employeeIdTable(_$AppDatabase db) =>
      db.employees.createAlias('overtime_entries__employee_id__employees__id');

  $$EmployeesTableProcessedTableManager get employeeId {
    final $_column = $_itemColumn<int>('employee_id')!;

    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OvertimeEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $OvertimeEntriesTable> {
  $$OvertimeEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get workDate => $composableBuilder(
    column: $table.workDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get multiplierBp => $composableBuilder(
    column: $table.multiplierBp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$EmployeesTableFilterComposer get employeeId {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OvertimeEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $OvertimeEntriesTable> {
  $$OvertimeEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get workDate => $composableBuilder(
    column: $table.workDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get multiplierBp => $composableBuilder(
    column: $table.multiplierBp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmployeesTableOrderingComposer get employeeId {
    final $$EmployeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableOrderingComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OvertimeEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $OvertimeEntriesTable> {
  $$OvertimeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get workDate =>
      $composableBuilder(column: $table.workDate, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);

  GeneratedColumn<int> get multiplierBp => $composableBuilder(
    column: $table.multiplierBp,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$EmployeesTableAnnotationComposer get employeeId {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OvertimeEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OvertimeEntriesTable,
          OvertimeEntry,
          $$OvertimeEntriesTableFilterComposer,
          $$OvertimeEntriesTableOrderingComposer,
          $$OvertimeEntriesTableAnnotationComposer,
          $$OvertimeEntriesTableCreateCompanionBuilder,
          $$OvertimeEntriesTableUpdateCompanionBuilder,
          (OvertimeEntry, $$OvertimeEntriesTableReferences),
          OvertimeEntry,
          PrefetchHooks Function({bool employeeId})
        > {
  $$OvertimeEntriesTableTableManager(
    _$AppDatabase db,
    $OvertimeEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OvertimeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OvertimeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OvertimeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<DateTime> workDate = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<int> multiplierBp = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => OvertimeEntriesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                workDate: workDate,
                minutes: minutes,
                multiplierBp: multiplierBp,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int employeeId,
                required DateTime workDate,
                required int minutes,
                required int multiplierBp,
                Value<String> note = const Value.absent(),
              }) => OvertimeEntriesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                workDate: workDate,
                minutes: minutes,
                multiplierBp: multiplierBp,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OvertimeEntriesTable, OvertimeEntry>(table),
                  $$OvertimeEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({employeeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (employeeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.employeeId,
                        referencedTable: $$OvertimeEntriesTableReferences
                            ._employeeIdTable(db),
                        referencedColumn: $$OvertimeEntriesTableReferences
                            ._employeeIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$OvertimeEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OvertimeEntriesTable,
      OvertimeEntry,
      $$OvertimeEntriesTableFilterComposer,
      $$OvertimeEntriesTableOrderingComposer,
      $$OvertimeEntriesTableAnnotationComposer,
      $$OvertimeEntriesTableCreateCompanionBuilder,
      $$OvertimeEntriesTableUpdateCompanionBuilder,
      (OvertimeEntry, $$OvertimeEntriesTableReferences),
      OvertimeEntry,
      PrefetchHooks Function({bool employeeId})
    >;
typedef $$LoansTableCreateCompanionBuilder = LoansCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required int employeeId,
  required int principal,
  required int installmentAmount,
  required int tenorMonths,
  required DateTime startDate,
  required int remainingBalance,
  required LoanStatus status,
  Value<String> note,
});
typedef $$LoansTableUpdateCompanionBuilder = LoansCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<int> employeeId,
  Value<int> principal,
  Value<int> installmentAmount,
  Value<int> tenorMonths,
  Value<DateTime> startDate,
  Value<int> remainingBalance,
  Value<LoanStatus> status,
  Value<String> note,
});

final class $$LoansTableReferences
    extends BaseReferences<_$AppDatabase, $LoansTable, Loan> {
  $$LoansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $EmployeesTable _employeeIdTable(_$AppDatabase db) =>
      db.employees.createAlias('loans__employee_id__employees__id');

  $$EmployeesTableProcessedTableManager get employeeId {
    final $_column = $_itemColumn<int>('employee_id')!;

    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$LoanInstallmentsTable, List<LoanInstallment>>
  _loanInstallmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.loanInstallments,
    aliasName: 'loans__id__loan_installments__loan_id',
  );

  $$LoanInstallmentsTableProcessedTableManager get loanInstallmentsRefs {
    final manager = $$LoanInstallmentsTableTableManager(
      $_db,
      $_db.loanInstallments,
    ).filter((f) => f.loanId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _loanInstallmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LoansTableFilterComposer extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get principal => $composableBuilder(
    column: $table.principal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installmentAmount => $composableBuilder(
    column: $table.installmentAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get tenorMonths => $composableBuilder(
    column: $table.tenorMonths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get remainingBalance => $composableBuilder(
    column: $table.remainingBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<LoanStatus, LoanStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$EmployeesTableFilterComposer get employeeId {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> loanInstallmentsRefs(
    Expression<bool> Function($$LoanInstallmentsTableFilterComposer f) f,
  ) {
    final $$LoanInstallmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loanInstallments,
      getReferencedColumn: (t) => t.loanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoanInstallmentsTableFilterComposer(
            $db: $db,
            $table: $db.loanInstallments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoansTableOrderingComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get principal => $composableBuilder(
    column: $table.principal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installmentAmount => $composableBuilder(
    column: $table.installmentAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get tenorMonths => $composableBuilder(
    column: $table.tenorMonths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get remainingBalance => $composableBuilder(
    column: $table.remainingBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$EmployeesTableOrderingComposer get employeeId {
    final $$EmployeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableOrderingComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoansTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoansTable> {
  $$LoansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get principal =>
      $composableBuilder(column: $table.principal, builder: (column) => column);

  GeneratedColumn<int> get installmentAmount => $composableBuilder(
    column: $table.installmentAmount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get tenorMonths => $composableBuilder(
    column: $table.tenorMonths,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get remainingBalance => $composableBuilder(
    column: $table.remainingBalance,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<LoanStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$EmployeesTableAnnotationComposer get employeeId {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> loanInstallmentsRefs<T extends Object>(
    Expression<T> Function($$LoanInstallmentsTableAnnotationComposer a) f,
  ) {
    final $$LoanInstallmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loanInstallments,
      getReferencedColumn: (t) => t.loanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoanInstallmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.loanInstallments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LoansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoansTable,
          Loan,
          $$LoansTableFilterComposer,
          $$LoansTableOrderingComposer,
          $$LoansTableAnnotationComposer,
          $$LoansTableCreateCompanionBuilder,
          $$LoansTableUpdateCompanionBuilder,
          (Loan, $$LoansTableReferences),
          Loan,
          PrefetchHooks Function({bool employeeId, bool loanInstallmentsRefs})
        > {
  $$LoansTableTableManager(_$AppDatabase db, $LoansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<int> principal = const Value.absent(),
                Value<int> installmentAmount = const Value.absent(),
                Value<int> tenorMonths = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<int> remainingBalance = const Value.absent(),
                Value<LoanStatus> status = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => LoansCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                principal: principal,
                installmentAmount: installmentAmount,
                tenorMonths: tenorMonths,
                startDate: startDate,
                remainingBalance: remainingBalance,
                status: status,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int employeeId,
                required int principal,
                required int installmentAmount,
                required int tenorMonths,
                required DateTime startDate,
                required int remainingBalance,
                required LoanStatus status,
                Value<String> note = const Value.absent(),
              }) => LoansCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                employeeId: employeeId,
                principal: principal,
                installmentAmount: installmentAmount,
                tenorMonths: tenorMonths,
                startDate: startDate,
                remainingBalance: remainingBalance,
                status: status,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoansTable, Loan>(table),
                  $$LoansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({employeeId = false, loanInstallmentsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (loanInstallmentsRefs) db.loanInstallments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (employeeId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.employeeId,
                            referencedTable: $$LoansTableReferences
                                ._employeeIdTable(db),
                            referencedColumn: $$LoansTableReferences
                                ._employeeIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (loanInstallmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          Loan,
                          $LoansTable,
                          LoanInstallment,
                          $LoanInstallmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$LoansTableReferences
                              ._loanInstallmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LoansTableReferences(
                                db,
                                table,
                                p0,
                              ).loanInstallmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'loan_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LoansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoansTable,
      Loan,
      $$LoansTableFilterComposer,
      $$LoansTableOrderingComposer,
      $$LoansTableAnnotationComposer,
      $$LoansTableCreateCompanionBuilder,
      $$LoansTableUpdateCompanionBuilder,
      (Loan, $$LoansTableReferences),
      Loan,
      PrefetchHooks Function({bool employeeId, bool loanInstallmentsRefs})
    >;
typedef $$PayrollPeriodsTableCreateCompanionBuilder =
    PayrollPeriodsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int year,
      required int month,
      required DateTime startDate,
      required DateTime endDate,
      required int workDays,
      Value<PeriodStatus> status,
      Value<int> totalGross,
      Value<int> totalNet,
      Value<int> employeeCount,
      Value<int?> approvedBy,
      Value<DateTime?> approvedAt,
      Value<DateTime?> paidAt,
    });
typedef $$PayrollPeriodsTableUpdateCompanionBuilder =
    PayrollPeriodsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> year,
      Value<int> month,
      Value<DateTime> startDate,
      Value<DateTime> endDate,
      Value<int> workDays,
      Value<PeriodStatus> status,
      Value<int> totalGross,
      Value<int> totalNet,
      Value<int> employeeCount,
      Value<int?> approvedBy,
      Value<DateTime?> approvedAt,
      Value<DateTime?> paidAt,
    });

final class $$PayrollPeriodsTableReferences
    extends BaseReferences<_$AppDatabase, $PayrollPeriodsTable, PayrollPeriod> {
  $$PayrollPeriodsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AppUsersTable _approvedByTable(_$AppDatabase db) =>
      db.appUsers.createAlias('payroll_periods__approved_by__app_users__id');

  $$AppUsersTableProcessedTableManager? get approvedBy {
    final $_column = $_itemColumn<int>('approved_by');
    if ($_column == null) return null;
    final manager = $$AppUsersTableTableManager(
      $_db,
      $_db.appUsers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_approvedByTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$LoanInstallmentsTable, List<LoanInstallment>>
  _loanInstallmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.loanInstallments,
    aliasName: 'payroll_periods__id__loan_installments__period_id',
  );

  $$LoanInstallmentsTableProcessedTableManager get loanInstallmentsRefs {
    final manager = $$LoanInstallmentsTableTableManager(
      $_db,
      $_db.loanInstallments,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _loanInstallmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayslipsTable, List<Payslip>> _payslipsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payslips,
    aliasName: 'payroll_periods__id__payslips__period_id',
  );

  $$PayslipsTableProcessedTableManager get payslipsRefs {
    final manager = $$PayslipsTableTableManager(
      $_db,
      $_db.payslips,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_payslipsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayrollAdjustmentsTable, List<PayrollAdjustment>>
  _payrollAdjustmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payrollAdjustments,
        aliasName: 'payroll_periods__id__payroll_adjustments__period_id',
      );

  $$PayrollAdjustmentsTableProcessedTableManager get payrollAdjustmentsRefs {
    final manager = $$PayrollAdjustmentsTableTableManager(
      $_db,
      $_db.payrollAdjustments,
    ).filter((f) => f.periodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payrollAdjustmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PayrollPeriodsTableFilterComposer
    extends Composer<_$AppDatabase, $PayrollPeriodsTable> {
  $$PayrollPeriodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workDays => $composableBuilder(
    column: $table.workDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PeriodStatus, PeriodStatus, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get totalGross => $composableBuilder(
    column: $table.totalGross,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalNet => $composableBuilder(
    column: $table.totalNet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get employeeCount => $composableBuilder(
    column: $table.employeeCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AppUsersTableFilterComposer get approvedBy {
    final $$AppUsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.approvedBy,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableFilterComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> loanInstallmentsRefs(
    Expression<bool> Function($$LoanInstallmentsTableFilterComposer f) f,
  ) {
    final $$LoanInstallmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loanInstallments,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoanInstallmentsTableFilterComposer(
            $db: $db,
            $table: $db.loanInstallments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payslipsRefs(
    Expression<bool> Function($$PayslipsTableFilterComposer f) f,
  ) {
    final $$PayslipsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslips,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipsTableFilterComposer(
            $db: $db,
            $table: $db.payslips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payrollAdjustmentsRefs(
    Expression<bool> Function($$PayrollAdjustmentsTableFilterComposer f) f,
  ) {
    final $$PayrollAdjustmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payrollAdjustments,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollAdjustmentsTableFilterComposer(
            $db: $db,
            $table: $db.payrollAdjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PayrollPeriodsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayrollPeriodsTable> {
  $$PayrollPeriodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get month => $composableBuilder(
    column: $table.month,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endDate => $composableBuilder(
    column: $table.endDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workDays => $composableBuilder(
    column: $table.workDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalGross => $composableBuilder(
    column: $table.totalGross,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalNet => $composableBuilder(
    column: $table.totalNet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get employeeCount => $composableBuilder(
    column: $table.employeeCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AppUsersTableOrderingComposer get approvedBy {
    final $$AppUsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.approvedBy,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableOrderingComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayrollPeriodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayrollPeriodsTable> {
  $$PayrollPeriodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<int> get month =>
      $composableBuilder(column: $table.month, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<int> get workDays =>
      $composableBuilder(column: $table.workDays, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PeriodStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get totalGross => $composableBuilder(
    column: $table.totalGross,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalNet =>
      $composableBuilder(column: $table.totalNet, builder: (column) => column);

  GeneratedColumn<int> get employeeCount => $composableBuilder(
    column: $table.employeeCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  $$AppUsersTableAnnotationComposer get approvedBy {
    final $$AppUsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.approvedBy,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableAnnotationComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> loanInstallmentsRefs<T extends Object>(
    Expression<T> Function($$LoanInstallmentsTableAnnotationComposer a) f,
  ) {
    final $$LoanInstallmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.loanInstallments,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoanInstallmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.loanInstallments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payslipsRefs<T extends Object>(
    Expression<T> Function($$PayslipsTableAnnotationComposer a) f,
  ) {
    final $$PayslipsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslips,
      getReferencedColumn: (t) => t.periodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipsTableAnnotationComposer(
            $db: $db,
            $table: $db.payslips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payrollAdjustmentsRefs<T extends Object>(
    Expression<T> Function($$PayrollAdjustmentsTableAnnotationComposer a) f,
  ) {
    final $$PayrollAdjustmentsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payrollAdjustments,
          getReferencedColumn: (t) => t.periodId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayrollAdjustmentsTableAnnotationComposer(
                $db: $db,
                $table: $db.payrollAdjustments,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PayrollPeriodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayrollPeriodsTable,
          PayrollPeriod,
          $$PayrollPeriodsTableFilterComposer,
          $$PayrollPeriodsTableOrderingComposer,
          $$PayrollPeriodsTableAnnotationComposer,
          $$PayrollPeriodsTableCreateCompanionBuilder,
          $$PayrollPeriodsTableUpdateCompanionBuilder,
          (PayrollPeriod, $$PayrollPeriodsTableReferences),
          PayrollPeriod,
          PrefetchHooks Function({
            bool approvedBy,
            bool loanInstallmentsRefs,
            bool payslipsRefs,
            bool payrollAdjustmentsRefs,
          })
        > {
  $$PayrollPeriodsTableTableManager(
    _$AppDatabase db,
    $PayrollPeriodsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayrollPeriodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayrollPeriodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayrollPeriodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> year = const Value.absent(),
                Value<int> month = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<int> workDays = const Value.absent(),
                Value<PeriodStatus> status = const Value.absent(),
                Value<int> totalGross = const Value.absent(),
                Value<int> totalNet = const Value.absent(),
                Value<int> employeeCount = const Value.absent(),
                Value<int?> approvedBy = const Value.absent(),
                Value<DateTime?> approvedAt = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
              }) => PayrollPeriodsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                year: year,
                month: month,
                startDate: startDate,
                endDate: endDate,
                workDays: workDays,
                status: status,
                totalGross: totalGross,
                totalNet: totalNet,
                employeeCount: employeeCount,
                approvedBy: approvedBy,
                approvedAt: approvedAt,
                paidAt: paidAt,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int year,
                required int month,
                required DateTime startDate,
                required DateTime endDate,
                required int workDays,
                Value<PeriodStatus> status = const Value.absent(),
                Value<int> totalGross = const Value.absent(),
                Value<int> totalNet = const Value.absent(),
                Value<int> employeeCount = const Value.absent(),
                Value<int?> approvedBy = const Value.absent(),
                Value<DateTime?> approvedAt = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
              }) => PayrollPeriodsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                year: year,
                month: month,
                startDate: startDate,
                endDate: endDate,
                workDays: workDays,
                status: status,
                totalGross: totalGross,
                totalNet: totalNet,
                employeeCount: employeeCount,
                approvedBy: approvedBy,
                approvedAt: approvedAt,
                paidAt: paidAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PayrollPeriodsTable, PayrollPeriod>(table),
                  $$PayrollPeriodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                approvedBy = false,
                loanInstallmentsRefs = false,
                payslipsRefs = false,
                payrollAdjustmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (loanInstallmentsRefs) db.loanInstallments,
                    if (payslipsRefs) db.payslips,
                    if (payrollAdjustmentsRefs) db.payrollAdjustments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (approvedBy) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.approvedBy,
                            referencedTable: $$PayrollPeriodsTableReferences
                                ._approvedByTable(db),
                            referencedColumn: $$PayrollPeriodsTableReferences
                                ._approvedByTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (loanInstallmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          PayrollPeriod,
                          $PayrollPeriodsTable,
                          LoanInstallment,
                          $LoanInstallmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PayrollPeriodsTableReferences
                              ._loanInstallmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PayrollPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).loanInstallmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'period_id',
                          typedResults: items,
                        ),
                      if (payslipsRefs)
                        await $_getPrefetchedDataByColumns<
                          PayrollPeriod,
                          $PayrollPeriodsTable,
                          Payslip,
                          $PayslipsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PayrollPeriodsTableReferences
                              ._payslipsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PayrollPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).payslipsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'period_id',
                          typedResults: items,
                        ),
                      if (payrollAdjustmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          PayrollPeriod,
                          $PayrollPeriodsTable,
                          PayrollAdjustment,
                          $PayrollAdjustmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PayrollPeriodsTableReferences
                              ._payrollAdjustmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PayrollPeriodsTableReferences(
                                db,
                                table,
                                p0,
                              ).payrollAdjustmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'period_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PayrollPeriodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayrollPeriodsTable,
      PayrollPeriod,
      $$PayrollPeriodsTableFilterComposer,
      $$PayrollPeriodsTableOrderingComposer,
      $$PayrollPeriodsTableAnnotationComposer,
      $$PayrollPeriodsTableCreateCompanionBuilder,
      $$PayrollPeriodsTableUpdateCompanionBuilder,
      (PayrollPeriod, $$PayrollPeriodsTableReferences),
      PayrollPeriod,
      PrefetchHooks Function({
        bool approvedBy,
        bool loanInstallmentsRefs,
        bool payslipsRefs,
        bool payrollAdjustmentsRefs,
      })
    >;
typedef $$LoanInstallmentsTableCreateCompanionBuilder =
    LoanInstallmentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int loanId,
      required int periodId,
      required int amount,
      Value<DateTime?> paidAt,
    });
typedef $$LoanInstallmentsTableUpdateCompanionBuilder =
    LoanInstallmentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> loanId,
      Value<int> periodId,
      Value<int> amount,
      Value<DateTime?> paidAt,
    });

final class $$LoanInstallmentsTableReferences
    extends
        BaseReferences<_$AppDatabase, $LoanInstallmentsTable, LoanInstallment> {
  $$LoanInstallmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $LoansTable _loanIdTable(_$AppDatabase db) =>
      db.loans.createAlias('loan_installments__loan_id__loans__id');

  $$LoansTableProcessedTableManager get loanId {
    final $_column = $_itemColumn<int>('loan_id')!;

    final manager = $$LoansTableTableManager(
      $_db,
      $_db.loans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_loanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PayrollPeriodsTable _periodIdTable(_$AppDatabase db) => db
      .payrollPeriods
      .createAlias('loan_installments__period_id__payroll_periods__id');

  $$PayrollPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<int>('period_id')!;

    final manager = $$PayrollPeriodsTableTableManager(
      $_db,
      $_db.payrollPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LoanInstallmentsTableFilterComposer
    extends Composer<_$AppDatabase, $LoanInstallmentsTable> {
  $$LoanInstallmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  $$LoansTableFilterComposer get loanId {
    final $$LoansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loanId,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableFilterComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PayrollPeriodsTableFilterComposer get periodId {
    final $$PayrollPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoanInstallmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoanInstallmentsTable> {
  $$LoanInstallmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$LoansTableOrderingComposer get loanId {
    final $$LoansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loanId,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableOrderingComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PayrollPeriodsTableOrderingComposer get periodId {
    final $$PayrollPeriodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableOrderingComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoanInstallmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoanInstallmentsTable> {
  $$LoanInstallmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  $$LoansTableAnnotationComposer get loanId {
    final $$LoansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.loanId,
      referencedTable: $db.loans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LoansTableAnnotationComposer(
            $db: $db,
            $table: $db.loans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PayrollPeriodsTableAnnotationComposer get periodId {
    final $$PayrollPeriodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableAnnotationComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LoanInstallmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoanInstallmentsTable,
          LoanInstallment,
          $$LoanInstallmentsTableFilterComposer,
          $$LoanInstallmentsTableOrderingComposer,
          $$LoanInstallmentsTableAnnotationComposer,
          $$LoanInstallmentsTableCreateCompanionBuilder,
          $$LoanInstallmentsTableUpdateCompanionBuilder,
          (LoanInstallment, $$LoanInstallmentsTableReferences),
          LoanInstallment,
          PrefetchHooks Function({bool loanId, bool periodId})
        > {
  $$LoanInstallmentsTableTableManager(
    _$AppDatabase db,
    $LoanInstallmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoanInstallmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoanInstallmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoanInstallmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> loanId = const Value.absent(),
                Value<int> periodId = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<DateTime?> paidAt = const Value.absent(),
              }) => LoanInstallmentsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                loanId: loanId,
                periodId: periodId,
                amount: amount,
                paidAt: paidAt,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int loanId,
                required int periodId,
                required int amount,
                Value<DateTime?> paidAt = const Value.absent(),
              }) => LoanInstallmentsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                loanId: loanId,
                periodId: periodId,
                amount: amount,
                paidAt: paidAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LoanInstallmentsTable, LoanInstallment>(table),
                  $$LoanInstallmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({loanId = false, periodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (loanId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.loanId,
                        referencedTable: $$LoanInstallmentsTableReferences
                            ._loanIdTable(db),
                        referencedColumn: $$LoanInstallmentsTableReferences
                            ._loanIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (periodId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.periodId,
                        referencedTable: $$LoanInstallmentsTableReferences
                            ._periodIdTable(db),
                        referencedColumn: $$LoanInstallmentsTableReferences
                            ._periodIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LoanInstallmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoanInstallmentsTable,
      LoanInstallment,
      $$LoanInstallmentsTableFilterComposer,
      $$LoanInstallmentsTableOrderingComposer,
      $$LoanInstallmentsTableAnnotationComposer,
      $$LoanInstallmentsTableCreateCompanionBuilder,
      $$LoanInstallmentsTableUpdateCompanionBuilder,
      (LoanInstallment, $$LoanInstallmentsTableReferences),
      LoanInstallment,
      PrefetchHooks Function({bool loanId, bool periodId})
    >;
typedef $$PayslipsTableCreateCompanionBuilder = PayslipsCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required int periodId,
  required int employeeId,
  required int baseSalarySnapshot,
  required int grossIncome,
  required int totalEarnings,
  required int totalDeductions,
  required int bpjsEmployee,
  required int bpjsEmployer,
  required int taxAmount,
  required int netPay,
  required String employeeNameSnapshot,
  required String employeeCodeSnapshot,
  required String departmentSnapshot,
  required String positionSnapshot,
  required PtkpStatus ptkpSnapshot,
  Value<bool> hasWarning,
});
typedef $$PayslipsTableUpdateCompanionBuilder = PayslipsCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<int> periodId,
  Value<int> employeeId,
  Value<int> baseSalarySnapshot,
  Value<int> grossIncome,
  Value<int> totalEarnings,
  Value<int> totalDeductions,
  Value<int> bpjsEmployee,
  Value<int> bpjsEmployer,
  Value<int> taxAmount,
  Value<int> netPay,
  Value<String> employeeNameSnapshot,
  Value<String> employeeCodeSnapshot,
  Value<String> departmentSnapshot,
  Value<String> positionSnapshot,
  Value<PtkpStatus> ptkpSnapshot,
  Value<bool> hasWarning,
});

final class $$PayslipsTableReferences
    extends BaseReferences<_$AppDatabase, $PayslipsTable, Payslip> {
  $$PayslipsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PayrollPeriodsTable _periodIdTable(_$AppDatabase db) =>
      db.payrollPeriods.createAlias('payslips__period_id__payroll_periods__id');

  $$PayrollPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<int>('period_id')!;

    final manager = $$PayrollPeriodsTableTableManager(
      $_db,
      $_db.payrollPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EmployeesTable _employeeIdTable(_$AppDatabase db) =>
      db.employees.createAlias('payslips__employee_id__employees__id');

  $$EmployeesTableProcessedTableManager get employeeId {
    final $_column = $_itemColumn<int>('employee_id')!;

    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PayslipItemsTable, List<PayslipItem>>
  _payslipItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.payslipItems,
    aliasName: 'payslips__id__payslip_items__payslip_id',
  );

  $$PayslipItemsTableProcessedTableManager get payslipItemsRefs {
    final manager = $$PayslipItemsTableTableManager(
      $_db,
      $_db.payslipItems,
    ).filter((f) => f.payslipId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_payslipItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PayslipsTableFilterComposer
    extends Composer<_$AppDatabase, $PayslipsTable> {
  $$PayslipsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseSalarySnapshot => $composableBuilder(
    column: $table.baseSalarySnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grossIncome => $composableBuilder(
    column: $table.grossIncome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalEarnings => $composableBuilder(
    column: $table.totalEarnings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalDeductions => $composableBuilder(
    column: $table.totalDeductions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bpjsEmployee => $composableBuilder(
    column: $table.bpjsEmployee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bpjsEmployer => $composableBuilder(
    column: $table.bpjsEmployer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get taxAmount => $composableBuilder(
    column: $table.taxAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netPay => $composableBuilder(
    column: $table.netPay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeNameSnapshot => $composableBuilder(
    column: $table.employeeNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get employeeCodeSnapshot => $composableBuilder(
    column: $table.employeeCodeSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departmentSnapshot => $composableBuilder(
    column: $table.departmentSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get positionSnapshot => $composableBuilder(
    column: $table.positionSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PtkpStatus, PtkpStatus, String>
  get ptkpSnapshot => $composableBuilder(
    column: $table.ptkpSnapshot,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get hasWarning => $composableBuilder(
    column: $table.hasWarning,
    builder: (column) => ColumnFilters(column),
  );

  $$PayrollPeriodsTableFilterComposer get periodId {
    final $$PayrollPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EmployeesTableFilterComposer get employeeId {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> payslipItemsRefs(
    Expression<bool> Function($$PayslipItemsTableFilterComposer f) f,
  ) {
    final $$PayslipItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslipItems,
      getReferencedColumn: (t) => t.payslipId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipItemsTableFilterComposer(
            $db: $db,
            $table: $db.payslipItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PayslipsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayslipsTable> {
  $$PayslipsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseSalarySnapshot => $composableBuilder(
    column: $table.baseSalarySnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grossIncome => $composableBuilder(
    column: $table.grossIncome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalEarnings => $composableBuilder(
    column: $table.totalEarnings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalDeductions => $composableBuilder(
    column: $table.totalDeductions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bpjsEmployee => $composableBuilder(
    column: $table.bpjsEmployee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bpjsEmployer => $composableBuilder(
    column: $table.bpjsEmployer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get taxAmount => $composableBuilder(
    column: $table.taxAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netPay => $composableBuilder(
    column: $table.netPay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeNameSnapshot => $composableBuilder(
    column: $table.employeeNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get employeeCodeSnapshot => $composableBuilder(
    column: $table.employeeCodeSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departmentSnapshot => $composableBuilder(
    column: $table.departmentSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get positionSnapshot => $composableBuilder(
    column: $table.positionSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ptkpSnapshot => $composableBuilder(
    column: $table.ptkpSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasWarning => $composableBuilder(
    column: $table.hasWarning,
    builder: (column) => ColumnOrderings(column),
  );

  $$PayrollPeriodsTableOrderingComposer get periodId {
    final $$PayrollPeriodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableOrderingComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EmployeesTableOrderingComposer get employeeId {
    final $$EmployeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableOrderingComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayslipsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayslipsTable> {
  $$PayslipsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get baseSalarySnapshot => $composableBuilder(
    column: $table.baseSalarySnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grossIncome => $composableBuilder(
    column: $table.grossIncome,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalEarnings => $composableBuilder(
    column: $table.totalEarnings,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalDeductions => $composableBuilder(
    column: $table.totalDeductions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bpjsEmployee => $composableBuilder(
    column: $table.bpjsEmployee,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bpjsEmployer => $composableBuilder(
    column: $table.bpjsEmployer,
    builder: (column) => column,
  );

  GeneratedColumn<int> get taxAmount =>
      $composableBuilder(column: $table.taxAmount, builder: (column) => column);

  GeneratedColumn<int> get netPay =>
      $composableBuilder(column: $table.netPay, builder: (column) => column);

  GeneratedColumn<String> get employeeNameSnapshot => $composableBuilder(
    column: $table.employeeNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get employeeCodeSnapshot => $composableBuilder(
    column: $table.employeeCodeSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get departmentSnapshot => $composableBuilder(
    column: $table.departmentSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get positionSnapshot => $composableBuilder(
    column: $table.positionSnapshot,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<PtkpStatus, String> get ptkpSnapshot =>
      $composableBuilder(
        column: $table.ptkpSnapshot,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get hasWarning => $composableBuilder(
    column: $table.hasWarning,
    builder: (column) => column,
  );

  $$PayrollPeriodsTableAnnotationComposer get periodId {
    final $$PayrollPeriodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableAnnotationComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EmployeesTableAnnotationComposer get employeeId {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> payslipItemsRefs<T extends Object>(
    Expression<T> Function($$PayslipItemsTableAnnotationComposer a) f,
  ) {
    final $$PayslipItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payslipItems,
      getReferencedColumn: (t) => t.payslipId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.payslipItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PayslipsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayslipsTable,
          Payslip,
          $$PayslipsTableFilterComposer,
          $$PayslipsTableOrderingComposer,
          $$PayslipsTableAnnotationComposer,
          $$PayslipsTableCreateCompanionBuilder,
          $$PayslipsTableUpdateCompanionBuilder,
          (Payslip, $$PayslipsTableReferences),
          Payslip,
          PrefetchHooks Function({
            bool periodId,
            bool employeeId,
            bool payslipItemsRefs,
          })
        > {
  $$PayslipsTableTableManager(_$AppDatabase db, $PayslipsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayslipsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayslipsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayslipsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> periodId = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<int> baseSalarySnapshot = const Value.absent(),
                Value<int> grossIncome = const Value.absent(),
                Value<int> totalEarnings = const Value.absent(),
                Value<int> totalDeductions = const Value.absent(),
                Value<int> bpjsEmployee = const Value.absent(),
                Value<int> bpjsEmployer = const Value.absent(),
                Value<int> taxAmount = const Value.absent(),
                Value<int> netPay = const Value.absent(),
                Value<String> employeeNameSnapshot = const Value.absent(),
                Value<String> employeeCodeSnapshot = const Value.absent(),
                Value<String> departmentSnapshot = const Value.absent(),
                Value<String> positionSnapshot = const Value.absent(),
                Value<PtkpStatus> ptkpSnapshot = const Value.absent(),
                Value<bool> hasWarning = const Value.absent(),
              }) => PayslipsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                periodId: periodId,
                employeeId: employeeId,
                baseSalarySnapshot: baseSalarySnapshot,
                grossIncome: grossIncome,
                totalEarnings: totalEarnings,
                totalDeductions: totalDeductions,
                bpjsEmployee: bpjsEmployee,
                bpjsEmployer: bpjsEmployer,
                taxAmount: taxAmount,
                netPay: netPay,
                employeeNameSnapshot: employeeNameSnapshot,
                employeeCodeSnapshot: employeeCodeSnapshot,
                departmentSnapshot: departmentSnapshot,
                positionSnapshot: positionSnapshot,
                ptkpSnapshot: ptkpSnapshot,
                hasWarning: hasWarning,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int periodId,
                required int employeeId,
                required int baseSalarySnapshot,
                required int grossIncome,
                required int totalEarnings,
                required int totalDeductions,
                required int bpjsEmployee,
                required int bpjsEmployer,
                required int taxAmount,
                required int netPay,
                required String employeeNameSnapshot,
                required String employeeCodeSnapshot,
                required String departmentSnapshot,
                required String positionSnapshot,
                required PtkpStatus ptkpSnapshot,
                Value<bool> hasWarning = const Value.absent(),
              }) => PayslipsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                periodId: periodId,
                employeeId: employeeId,
                baseSalarySnapshot: baseSalarySnapshot,
                grossIncome: grossIncome,
                totalEarnings: totalEarnings,
                totalDeductions: totalDeductions,
                bpjsEmployee: bpjsEmployee,
                bpjsEmployer: bpjsEmployer,
                taxAmount: taxAmount,
                netPay: netPay,
                employeeNameSnapshot: employeeNameSnapshot,
                employeeCodeSnapshot: employeeCodeSnapshot,
                departmentSnapshot: departmentSnapshot,
                positionSnapshot: positionSnapshot,
                ptkpSnapshot: ptkpSnapshot,
                hasWarning: hasWarning,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PayslipsTable, Payslip>(table),
                  $$PayslipsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                periodId = false,
                employeeId = false,
                payslipItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (payslipItemsRefs) db.payslipItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (periodId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.periodId,
                            referencedTable: $$PayslipsTableReferences
                                ._periodIdTable(db),
                            referencedColumn: $$PayslipsTableReferences
                                ._periodIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (employeeId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.employeeId,
                            referencedTable: $$PayslipsTableReferences
                                ._employeeIdTable(db),
                            referencedColumn: $$PayslipsTableReferences
                                ._employeeIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (payslipItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Payslip,
                          $PayslipsTable,
                          PayslipItem,
                          $PayslipItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PayslipsTableReferences
                              ._payslipItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PayslipsTableReferences(
                                db,
                                table,
                                p0,
                              ).payslipItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'payslip_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PayslipsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayslipsTable,
      Payslip,
      $$PayslipsTableFilterComposer,
      $$PayslipsTableOrderingComposer,
      $$PayslipsTableAnnotationComposer,
      $$PayslipsTableCreateCompanionBuilder,
      $$PayslipsTableUpdateCompanionBuilder,
      (Payslip, $$PayslipsTableReferences),
      Payslip,
      PrefetchHooks Function({
        bool periodId,
        bool employeeId,
        bool payslipItemsRefs,
      })
    >;
typedef $$PayslipItemsTableCreateCompanionBuilder =
    PayslipItemsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int payslipId,
      required PayslipItemKind kind,
      required String label,
      required int amount,
      required int sortOrder,
      Value<int?> componentId,
    });
typedef $$PayslipItemsTableUpdateCompanionBuilder =
    PayslipItemsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> payslipId,
      Value<PayslipItemKind> kind,
      Value<String> label,
      Value<int> amount,
      Value<int> sortOrder,
      Value<int?> componentId,
    });

final class $$PayslipItemsTableReferences
    extends BaseReferences<_$AppDatabase, $PayslipItemsTable, PayslipItem> {
  $$PayslipItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PayslipsTable _payslipIdTable(_$AppDatabase db) =>
      db.payslips.createAlias('payslip_items__payslip_id__payslips__id');

  $$PayslipsTableProcessedTableManager get payslipId {
    final $_column = $_itemColumn<int>('payslip_id')!;

    final manager = $$PayslipsTableTableManager(
      $_db,
      $_db.payslips,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_payslipIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SalaryComponentsTable _componentIdTable(_$AppDatabase db) => db
      .salaryComponents
      .createAlias('payslip_items__component_id__salary_components__id');

  $$SalaryComponentsTableProcessedTableManager? get componentId {
    final $_column = $_itemColumn<int>('component_id');
    if ($_column == null) return null;
    final manager = $$SalaryComponentsTableTableManager(
      $_db,
      $_db.salaryComponents,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_componentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PayslipItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PayslipItemsTable> {
  $$PayslipItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PayslipItemKind, PayslipItemKind, String>
  get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$PayslipsTableFilterComposer get payslipId {
    final $$PayslipsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payslipId,
      referencedTable: $db.payslips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipsTableFilterComposer(
            $db: $db,
            $table: $db.payslips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryComponentsTableFilterComposer get componentId {
    final $$SalaryComponentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.salaryComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryComponentsTableFilterComposer(
            $db: $db,
            $table: $db.salaryComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayslipItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayslipItemsTable> {
  $$PayslipItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$PayslipsTableOrderingComposer get payslipId {
    final $$PayslipsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payslipId,
      referencedTable: $db.payslips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipsTableOrderingComposer(
            $db: $db,
            $table: $db.payslips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryComponentsTableOrderingComposer get componentId {
    final $$SalaryComponentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.salaryComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryComponentsTableOrderingComposer(
            $db: $db,
            $table: $db.salaryComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayslipItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayslipItemsTable> {
  $$PayslipItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PayslipItemKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  $$PayslipsTableAnnotationComposer get payslipId {
    final $$PayslipsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payslipId,
      referencedTable: $db.payslips,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayslipsTableAnnotationComposer(
            $db: $db,
            $table: $db.payslips,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SalaryComponentsTableAnnotationComposer get componentId {
    final $$SalaryComponentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.componentId,
      referencedTable: $db.salaryComponents,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalaryComponentsTableAnnotationComposer(
            $db: $db,
            $table: $db.salaryComponents,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayslipItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayslipItemsTable,
          PayslipItem,
          $$PayslipItemsTableFilterComposer,
          $$PayslipItemsTableOrderingComposer,
          $$PayslipItemsTableAnnotationComposer,
          $$PayslipItemsTableCreateCompanionBuilder,
          $$PayslipItemsTableUpdateCompanionBuilder,
          (PayslipItem, $$PayslipItemsTableReferences),
          PayslipItem,
          PrefetchHooks Function({bool payslipId, bool componentId})
        > {
  $$PayslipItemsTableTableManager(_$AppDatabase db, $PayslipItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayslipItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayslipItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayslipItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> payslipId = const Value.absent(),
                Value<PayslipItemKind> kind = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int?> componentId = const Value.absent(),
              }) => PayslipItemsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                payslipId: payslipId,
                kind: kind,
                label: label,
                amount: amount,
                sortOrder: sortOrder,
                componentId: componentId,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int payslipId,
                required PayslipItemKind kind,
                required String label,
                required int amount,
                required int sortOrder,
                Value<int?> componentId = const Value.absent(),
              }) => PayslipItemsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                payslipId: payslipId,
                kind: kind,
                label: label,
                amount: amount,
                sortOrder: sortOrder,
                componentId: componentId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PayslipItemsTable, PayslipItem>(table),
                  $$PayslipItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({payslipId = false, componentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (payslipId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.payslipId,
                        referencedTable: $$PayslipItemsTableReferences
                            ._payslipIdTable(db),
                        referencedColumn: $$PayslipItemsTableReferences
                            ._payslipIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (componentId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.componentId,
                        referencedTable: $$PayslipItemsTableReferences
                            ._componentIdTable(db),
                        referencedColumn: $$PayslipItemsTableReferences
                            ._componentIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PayslipItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayslipItemsTable,
      PayslipItem,
      $$PayslipItemsTableFilterComposer,
      $$PayslipItemsTableOrderingComposer,
      $$PayslipItemsTableAnnotationComposer,
      $$PayslipItemsTableCreateCompanionBuilder,
      $$PayslipItemsTableUpdateCompanionBuilder,
      (PayslipItem, $$PayslipItemsTableReferences),
      PayslipItem,
      PrefetchHooks Function({bool payslipId, bool componentId})
    >;
typedef $$PayrollAdjustmentsTableCreateCompanionBuilder =
    PayrollAdjustmentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required int periodId,
      required int employeeId,
      required AdjustmentType type,
      required String label,
      required int amount,
      required String reason,
      required int createdBy,
    });
typedef $$PayrollAdjustmentsTableUpdateCompanionBuilder =
    PayrollAdjustmentsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<int> periodId,
      Value<int> employeeId,
      Value<AdjustmentType> type,
      Value<String> label,
      Value<int> amount,
      Value<String> reason,
      Value<int> createdBy,
    });

final class $$PayrollAdjustmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PayrollAdjustmentsTable,
          PayrollAdjustment
        > {
  $$PayrollAdjustmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PayrollPeriodsTable _periodIdTable(_$AppDatabase db) => db
      .payrollPeriods
      .createAlias('payroll_adjustments__period_id__payroll_periods__id');

  $$PayrollPeriodsTableProcessedTableManager get periodId {
    final $_column = $_itemColumn<int>('period_id')!;

    final manager = $$PayrollPeriodsTableTableManager(
      $_db,
      $_db.payrollPeriods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_periodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $EmployeesTable _employeeIdTable(_$AppDatabase db) => db.employees
      .createAlias('payroll_adjustments__employee_id__employees__id');

  $$EmployeesTableProcessedTableManager get employeeId {
    final $_column = $_itemColumn<int>('employee_id')!;

    final manager = $$EmployeesTableTableManager(
      $_db,
      $_db.employees,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_employeeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AppUsersTable _createdByTable(_$AppDatabase db) =>
      db.appUsers.createAlias('payroll_adjustments__created_by__app_users__id');

  $$AppUsersTableProcessedTableManager get createdBy {
    final $_column = $_itemColumn<int>('created_by')!;

    final manager = $$AppUsersTableTableManager(
      $_db,
      $_db.appUsers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_createdByTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PayrollAdjustmentsTableFilterComposer
    extends Composer<_$AppDatabase, $PayrollAdjustmentsTable> {
  $$PayrollAdjustmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AdjustmentType, AdjustmentType, String>
  get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  $$PayrollPeriodsTableFilterComposer get periodId {
    final $$PayrollPeriodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableFilterComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EmployeesTableFilterComposer get employeeId {
    final $$EmployeesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableFilterComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AppUsersTableFilterComposer get createdBy {
    final $$AppUsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdBy,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableFilterComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayrollAdjustmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayrollAdjustmentsTable> {
  $$PayrollAdjustmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  $$PayrollPeriodsTableOrderingComposer get periodId {
    final $$PayrollPeriodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableOrderingComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EmployeesTableOrderingComposer get employeeId {
    final $$EmployeesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableOrderingComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AppUsersTableOrderingComposer get createdBy {
    final $$AppUsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdBy,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableOrderingComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayrollAdjustmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayrollAdjustmentsTable> {
  $$PayrollAdjustmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AdjustmentType, String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  $$PayrollPeriodsTableAnnotationComposer get periodId {
    final $$PayrollPeriodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.periodId,
      referencedTable: $db.payrollPeriods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayrollPeriodsTableAnnotationComposer(
            $db: $db,
            $table: $db.payrollPeriods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$EmployeesTableAnnotationComposer get employeeId {
    final $$EmployeesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.employeeId,
      referencedTable: $db.employees,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EmployeesTableAnnotationComposer(
            $db: $db,
            $table: $db.employees,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AppUsersTableAnnotationComposer get createdBy {
    final $$AppUsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.createdBy,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableAnnotationComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayrollAdjustmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayrollAdjustmentsTable,
          PayrollAdjustment,
          $$PayrollAdjustmentsTableFilterComposer,
          $$PayrollAdjustmentsTableOrderingComposer,
          $$PayrollAdjustmentsTableAnnotationComposer,
          $$PayrollAdjustmentsTableCreateCompanionBuilder,
          $$PayrollAdjustmentsTableUpdateCompanionBuilder,
          (PayrollAdjustment, $$PayrollAdjustmentsTableReferences),
          PayrollAdjustment,
          PrefetchHooks Function({
            bool periodId,
            bool employeeId,
            bool createdBy,
          })
        > {
  $$PayrollAdjustmentsTableTableManager(
    _$AppDatabase db,
    $PayrollAdjustmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayrollAdjustmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayrollAdjustmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayrollAdjustmentsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> periodId = const Value.absent(),
                Value<int> employeeId = const Value.absent(),
                Value<AdjustmentType> type = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> amount = const Value.absent(),
                Value<String> reason = const Value.absent(),
                Value<int> createdBy = const Value.absent(),
              }) => PayrollAdjustmentsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                periodId: periodId,
                employeeId: employeeId,
                type: type,
                label: label,
                amount: amount,
                reason: reason,
                createdBy: createdBy,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int periodId,
                required int employeeId,
                required AdjustmentType type,
                required String label,
                required int amount,
                required String reason,
                required int createdBy,
              }) => PayrollAdjustmentsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                periodId: periodId,
                employeeId: employeeId,
                type: type,
                label: label,
                amount: amount,
                reason: reason,
                createdBy: createdBy,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PayrollAdjustmentsTable, PayrollAdjustment>(
                    table,
                  ),
                  $$PayrollAdjustmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({periodId = false, employeeId = false, createdBy = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (periodId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.periodId,
                            referencedTable: $$PayrollAdjustmentsTableReferences
                                ._periodIdTable(db),
                            referencedColumn:
                                $$PayrollAdjustmentsTableReferences
                                    ._periodIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (employeeId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.employeeId,
                            referencedTable: $$PayrollAdjustmentsTableReferences
                                ._employeeIdTable(db),
                            referencedColumn:
                                $$PayrollAdjustmentsTableReferences
                                    ._employeeIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (createdBy) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.createdBy,
                            referencedTable: $$PayrollAdjustmentsTableReferences
                                ._createdByTable(db),
                            referencedColumn:
                                $$PayrollAdjustmentsTableReferences
                                    ._createdByTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$PayrollAdjustmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayrollAdjustmentsTable,
      PayrollAdjustment,
      $$PayrollAdjustmentsTableFilterComposer,
      $$PayrollAdjustmentsTableOrderingComposer,
      $$PayrollAdjustmentsTableAnnotationComposer,
      $$PayrollAdjustmentsTableCreateCompanionBuilder,
      $$PayrollAdjustmentsTableUpdateCompanionBuilder,
      (PayrollAdjustment, $$PayrollAdjustmentsTableReferences),
      PayrollAdjustment,
      PrefetchHooks Function({bool periodId, bool employeeId, bool createdBy})
    >;
typedef $$TaxBracketTersTableCreateCompanionBuilder =
    TaxBracketTersCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required String category,
      required int minIncome,
      required int maxIncome,
      required int rateBp,
    });
typedef $$TaxBracketTersTableUpdateCompanionBuilder =
    TaxBracketTersCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<String> category,
      Value<int> minIncome,
      Value<int> maxIncome,
      Value<int> rateBp,
    });

class $$TaxBracketTersTableFilterComposer
    extends Composer<_$AppDatabase, $TaxBracketTersTable> {
  $$TaxBracketTersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get minIncome => $composableBuilder(
    column: $table.minIncome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxIncome => $composableBuilder(
    column: $table.maxIncome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rateBp => $composableBuilder(
    column: $table.rateBp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TaxBracketTersTableOrderingComposer
    extends Composer<_$AppDatabase, $TaxBracketTersTable> {
  $$TaxBracketTersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minIncome => $composableBuilder(
    column: $table.minIncome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxIncome => $composableBuilder(
    column: $table.maxIncome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rateBp => $composableBuilder(
    column: $table.rateBp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TaxBracketTersTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaxBracketTersTable> {
  $$TaxBracketTersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get minIncome =>
      $composableBuilder(column: $table.minIncome, builder: (column) => column);

  GeneratedColumn<int> get maxIncome =>
      $composableBuilder(column: $table.maxIncome, builder: (column) => column);

  GeneratedColumn<int> get rateBp =>
      $composableBuilder(column: $table.rateBp, builder: (column) => column);
}

class $$TaxBracketTersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaxBracketTersTable,
          TaxBracketTer,
          $$TaxBracketTersTableFilterComposer,
          $$TaxBracketTersTableOrderingComposer,
          $$TaxBracketTersTableAnnotationComposer,
          $$TaxBracketTersTableCreateCompanionBuilder,
          $$TaxBracketTersTableUpdateCompanionBuilder,
          (
            TaxBracketTer,
            BaseReferences<_$AppDatabase, $TaxBracketTersTable, TaxBracketTer>,
          ),
          TaxBracketTer,
          PrefetchHooks Function()
        > {
  $$TaxBracketTersTableTableManager(
    _$AppDatabase db,
    $TaxBracketTersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaxBracketTersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaxBracketTersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaxBracketTersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> minIncome = const Value.absent(),
                Value<int> maxIncome = const Value.absent(),
                Value<int> rateBp = const Value.absent(),
              }) => TaxBracketTersCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                category: category,
                minIncome: minIncome,
                maxIncome: maxIncome,
                rateBp: rateBp,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String category,
                required int minIncome,
                required int maxIncome,
                required int rateBp,
              }) => TaxBracketTersCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                category: category,
                minIncome: minIncome,
                maxIncome: maxIncome,
                rateBp: rateBp,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TaxBracketTersTable, TaxBracketTer>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $TaxBracketTersTable,
                    TaxBracketTer
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TaxBracketTersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaxBracketTersTable,
      TaxBracketTer,
      $$TaxBracketTersTableFilterComposer,
      $$TaxBracketTersTableOrderingComposer,
      $$TaxBracketTersTableAnnotationComposer,
      $$TaxBracketTersTableCreateCompanionBuilder,
      $$TaxBracketTersTableUpdateCompanionBuilder,
      (
        TaxBracketTer,
        BaseReferences<_$AppDatabase, $TaxBracketTersTable, TaxBracketTer>,
      ),
      TaxBracketTer,
      PrefetchHooks Function()
    >;
typedef $$PtkpRatesTableCreateCompanionBuilder = PtkpRatesCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required PtkpStatus status,
  required int annualAmount,
  required String terCategory,
});
typedef $$PtkpRatesTableUpdateCompanionBuilder = PtkpRatesCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<PtkpStatus> status,
  Value<int> annualAmount,
  Value<String> terCategory,
});

class $$PtkpRatesTableFilterComposer
    extends Composer<_$AppDatabase, $PtkpRatesTable> {
  $$PtkpRatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<PtkpStatus, PtkpStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get annualAmount => $composableBuilder(
    column: $table.annualAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get terCategory => $composableBuilder(
    column: $table.terCategory,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PtkpRatesTableOrderingComposer
    extends Composer<_$AppDatabase, $PtkpRatesTable> {
  $$PtkpRatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get annualAmount => $composableBuilder(
    column: $table.annualAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get terCategory => $composableBuilder(
    column: $table.terCategory,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PtkpRatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PtkpRatesTable> {
  $$PtkpRatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PtkpStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get annualAmount => $composableBuilder(
    column: $table.annualAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get terCategory => $composableBuilder(
    column: $table.terCategory,
    builder: (column) => column,
  );
}

class $$PtkpRatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PtkpRatesTable,
          PtkpRate,
          $$PtkpRatesTableFilterComposer,
          $$PtkpRatesTableOrderingComposer,
          $$PtkpRatesTableAnnotationComposer,
          $$PtkpRatesTableCreateCompanionBuilder,
          $$PtkpRatesTableUpdateCompanionBuilder,
          (PtkpRate, BaseReferences<_$AppDatabase, $PtkpRatesTable, PtkpRate>),
          PtkpRate,
          PrefetchHooks Function()
        > {
  $$PtkpRatesTableTableManager(_$AppDatabase db, $PtkpRatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PtkpRatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PtkpRatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PtkpRatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<PtkpStatus> status = const Value.absent(),
                Value<int> annualAmount = const Value.absent(),
                Value<String> terCategory = const Value.absent(),
              }) => PtkpRatesCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                status: status,
                annualAmount: annualAmount,
                terCategory: terCategory,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required PtkpStatus status,
                required int annualAmount,
                required String terCategory,
              }) => PtkpRatesCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                status: status,
                annualAmount: annualAmount,
                terCategory: terCategory,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PtkpRatesTable, PtkpRate>(table),
                  BaseReferences<_$AppDatabase, $PtkpRatesTable, PtkpRate>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PtkpRatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PtkpRatesTable,
      PtkpRate,
      $$PtkpRatesTableFilterComposer,
      $$PtkpRatesTableOrderingComposer,
      $$PtkpRatesTableAnnotationComposer,
      $$PtkpRatesTableCreateCompanionBuilder,
      $$PtkpRatesTableUpdateCompanionBuilder,
      (PtkpRate, BaseReferences<_$AppDatabase, $PtkpRatesTable, PtkpRate>),
      PtkpRate,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      required String key,
      required String value,
      Value<String> description,
      Value<int> rowid,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<String> key,
      Value<String> value,
      Value<String> description,
      Value<int> rowid,
    });

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (
            AppSetting,
            BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
          ),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                key: key,
                value: value,
                description: description,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                required String key,
                required String value,
                Value<String> description = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                key: key,
                value: value,
                description: description,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppSettingsTable, AppSetting>(table),
                  BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (
        AppSetting,
        BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>,
      ),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$BpjsConfigsTableCreateCompanionBuilder =
    BpjsConfigsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      required String code,
      required int employeeRateBp,
      required int employerRateBp,
      required int salaryCap,
      required DateTime effectiveFrom,
    });
typedef $$BpjsConfigsTableUpdateCompanionBuilder =
    BpjsConfigsCompanion Function({
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> id,
      Value<String> code,
      Value<int> employeeRateBp,
      Value<int> employerRateBp,
      Value<int> salaryCap,
      Value<DateTime> effectiveFrom,
    });

class $$BpjsConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $BpjsConfigsTable> {
  $$BpjsConfigsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get employeeRateBp => $composableBuilder(
    column: $table.employeeRateBp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get employerRateBp => $composableBuilder(
    column: $table.employerRateBp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get salaryCap => $composableBuilder(
    column: $table.salaryCap,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BpjsConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $BpjsConfigsTable> {
  $$BpjsConfigsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get employeeRateBp => $composableBuilder(
    column: $table.employeeRateBp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get employerRateBp => $composableBuilder(
    column: $table.employerRateBp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salaryCap => $composableBuilder(
    column: $table.salaryCap,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BpjsConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BpjsConfigsTable> {
  $$BpjsConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get employeeRateBp => $composableBuilder(
    column: $table.employeeRateBp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get employerRateBp => $composableBuilder(
    column: $table.employerRateBp,
    builder: (column) => column,
  );

  GeneratedColumn<int> get salaryCap =>
      $composableBuilder(column: $table.salaryCap, builder: (column) => column);

  GeneratedColumn<DateTime> get effectiveFrom => $composableBuilder(
    column: $table.effectiveFrom,
    builder: (column) => column,
  );
}

class $$BpjsConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BpjsConfigsTable,
          BpjsConfig,
          $$BpjsConfigsTableFilterComposer,
          $$BpjsConfigsTableOrderingComposer,
          $$BpjsConfigsTableAnnotationComposer,
          $$BpjsConfigsTableCreateCompanionBuilder,
          $$BpjsConfigsTableUpdateCompanionBuilder,
          (
            BpjsConfig,
            BaseReferences<_$AppDatabase, $BpjsConfigsTable, BpjsConfig>,
          ),
          BpjsConfig,
          PrefetchHooks Function()
        > {
  $$BpjsConfigsTableTableManager(_$AppDatabase db, $BpjsConfigsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BpjsConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BpjsConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BpjsConfigsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<int> employeeRateBp = const Value.absent(),
                Value<int> employerRateBp = const Value.absent(),
                Value<int> salaryCap = const Value.absent(),
                Value<DateTime> effectiveFrom = const Value.absent(),
              }) => BpjsConfigsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                code: code,
                employeeRateBp: employeeRateBp,
                employerRateBp: employerRateBp,
                salaryCap: salaryCap,
                effectiveFrom: effectiveFrom,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required String code,
                required int employeeRateBp,
                required int employerRateBp,
                required int salaryCap,
                required DateTime effectiveFrom,
              }) => BpjsConfigsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                code: code,
                employeeRateBp: employeeRateBp,
                employerRateBp: employerRateBp,
                salaryCap: salaryCap,
                effectiveFrom: effectiveFrom,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BpjsConfigsTable, BpjsConfig>(table),
                  BaseReferences<_$AppDatabase, $BpjsConfigsTable, BpjsConfig>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BpjsConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BpjsConfigsTable,
      BpjsConfig,
      $$BpjsConfigsTableFilterComposer,
      $$BpjsConfigsTableOrderingComposer,
      $$BpjsConfigsTableAnnotationComposer,
      $$BpjsConfigsTableCreateCompanionBuilder,
      $$BpjsConfigsTableUpdateCompanionBuilder,
      (
        BpjsConfig,
        BaseReferences<_$AppDatabase, $BpjsConfigsTable, BpjsConfig>,
      ),
      BpjsConfig,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  required int userId,
  required AuditAction action,
  required String entityType,
  required int entityId,
  Value<String> detail,
});
typedef $$AuditLogsTableUpdateCompanionBuilder = AuditLogsCompanion Function({
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> id,
  Value<int> userId,
  Value<AuditAction> action,
  Value<String> entityType,
  Value<int> entityId,
  Value<String> detail,
});

final class $$AuditLogsTableReferences
    extends BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog> {
  $$AuditLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AppUsersTable _userIdTable(_$AppDatabase db) =>
      db.appUsers.createAlias('audit_logs__user_id__app_users__id');

  $$AppUsersTableProcessedTableManager get userId {
    final $_column = $_itemColumn<int>('user_id')!;

    final manager = $$AppUsersTableTableManager(
      $_db,
      $_db.appUsers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_userIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<AuditAction, AuditAction, String> get action =>
      $composableBuilder(
        column: $table.action,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  $$AppUsersTableFilterComposer get userId {
    final $$AppUsersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableFilterComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  $$AppUsersTableOrderingComposer get userId {
    final $$AppUsersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableOrderingComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AuditAction, String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  $$AppUsersTableAnnotationComposer get userId {
    final $$AppUsersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.userId,
      referencedTable: $db.appUsers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppUsersTableAnnotationComposer(
            $db: $db,
            $table: $db.appUsers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AuditLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTable,
          AuditLog,
          $$AuditLogsTableFilterComposer,
          $$AuditLogsTableOrderingComposer,
          $$AuditLogsTableAnnotationComposer,
          $$AuditLogsTableCreateCompanionBuilder,
          $$AuditLogsTableUpdateCompanionBuilder,
          (AuditLog, $$AuditLogsTableReferences),
          AuditLog,
          PrefetchHooks Function({bool userId})
        > {
  $$AuditLogsTableTableManager(_$AppDatabase db, $AuditLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<AuditAction> action = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<int> entityId = const Value.absent(),
                Value<String> detail = const Value.absent(),
              }) => AuditLogsCompanion(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                userId: userId,
                action: action,
                entityType: entityType,
                entityId: entityId,
                detail: detail,
              ),
          createCompanionCallback:
              ({
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> id = const Value.absent(),
                required int userId,
                required AuditAction action,
                required String entityType,
                required int entityId,
                Value<String> detail = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                createdAt: createdAt,
                updatedAt: updatedAt,
                id: id,
                userId: userId,
                action: action,
                entityType: entityType,
                entityId: entityId,
                detail: detail,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLog>(table),
                  $$AuditLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (userId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.userId,
                        referencedTable: $$AuditLogsTableReferences
                            ._userIdTable(db),
                        referencedColumn: $$AuditLogsTableReferences
                            ._userIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AuditLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTable,
      AuditLog,
      $$AuditLogsTableFilterComposer,
      $$AuditLogsTableOrderingComposer,
      $$AuditLogsTableAnnotationComposer,
      $$AuditLogsTableCreateCompanionBuilder,
      $$AuditLogsTableUpdateCompanionBuilder,
      (AuditLog, $$AuditLogsTableReferences),
      AuditLog,
      PrefetchHooks Function({bool userId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CompaniesTableTableManager get companies =>
      $$CompaniesTableTableManager(_db, _db.companies);
  $$AppUsersTableTableManager get appUsers =>
      $$AppUsersTableTableManager(_db, _db.appUsers);
  $$DepartmentsTableTableManager get departments =>
      $$DepartmentsTableTableManager(_db, _db.departments);
  $$PositionsTableTableManager get positions =>
      $$PositionsTableTableManager(_db, _db.positions);
  $$EmployeesTableTableManager get employees =>
      $$EmployeesTableTableManager(_db, _db.employees);
  $$SalaryHistoriesTableTableManager get salaryHistories =>
      $$SalaryHistoriesTableTableManager(_db, _db.salaryHistories);
  $$SalaryComponentsTableTableManager get salaryComponents =>
      $$SalaryComponentsTableTableManager(_db, _db.salaryComponents);
  $$EmployeeComponentsTableTableManager get employeeComponents =>
      $$EmployeeComponentsTableTableManager(_db, _db.employeeComponents);
  $$AttendanceSummariesTableTableManager get attendanceSummaries =>
      $$AttendanceSummariesTableTableManager(_db, _db.attendanceSummaries);
  $$OvertimeEntriesTableTableManager get overtimeEntries =>
      $$OvertimeEntriesTableTableManager(_db, _db.overtimeEntries);
  $$LoansTableTableManager get loans =>
      $$LoansTableTableManager(_db, _db.loans);
  $$PayrollPeriodsTableTableManager get payrollPeriods =>
      $$PayrollPeriodsTableTableManager(_db, _db.payrollPeriods);
  $$LoanInstallmentsTableTableManager get loanInstallments =>
      $$LoanInstallmentsTableTableManager(_db, _db.loanInstallments);
  $$PayslipsTableTableManager get payslips =>
      $$PayslipsTableTableManager(_db, _db.payslips);
  $$PayslipItemsTableTableManager get payslipItems =>
      $$PayslipItemsTableTableManager(_db, _db.payslipItems);
  $$PayrollAdjustmentsTableTableManager get payrollAdjustments =>
      $$PayrollAdjustmentsTableTableManager(_db, _db.payrollAdjustments);
  $$TaxBracketTersTableTableManager get taxBracketTers =>
      $$TaxBracketTersTableTableManager(_db, _db.taxBracketTers);
  $$PtkpRatesTableTableManager get ptkpRates =>
      $$PtkpRatesTableTableManager(_db, _db.ptkpRates);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$BpjsConfigsTableTableManager get bpjsConfigs =>
      $$BpjsConfigsTableTableManager(_db, _db.bpjsConfigs);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
}
