// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CompaniesTable extends Companies
    with TableInfo<$CompaniesTable, CompanyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompaniesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _legalNameMeta = const VerificationMeta(
    'legalName',
  );
  @override
  late final GeneratedColumn<String> legalName = GeneratedColumn<String>(
    'legal_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tradeNameMeta = const VerificationMeta(
    'tradeName',
  );
  @override
  late final GeneratedColumn<String> tradeName = GeneratedColumn<String>(
    'trade_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cnpjMeta = const VerificationMeta('cnpj');
  @override
  late final GeneratedColumn<String> cnpj = GeneratedColumn<String>(
    'cnpj',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateRegistrationMeta = const VerificationMeta(
    'stateRegistration',
  );
  @override
  late final GeneratedColumn<String> stateRegistration =
      GeneratedColumn<String>(
        'state_registration',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _addressStreetMeta = const VerificationMeta(
    'addressStreet',
  );
  @override
  late final GeneratedColumn<String> addressStreet = GeneratedColumn<String>(
    'address_street',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressNumberMeta = const VerificationMeta(
    'addressNumber',
  );
  @override
  late final GeneratedColumn<String> addressNumber = GeneratedColumn<String>(
    'address_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressComplementMeta = const VerificationMeta(
    'addressComplement',
  );
  @override
  late final GeneratedColumn<String> addressComplement =
      GeneratedColumn<String>(
        'address_complement',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _addressDistrictMeta = const VerificationMeta(
    'addressDistrict',
  );
  @override
  late final GeneratedColumn<String> addressDistrict = GeneratedColumn<String>(
    'address_district',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressCityMeta = const VerificationMeta(
    'addressCity',
  );
  @override
  late final GeneratedColumn<String> addressCity = GeneratedColumn<String>(
    'address_city',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressStateMeta = const VerificationMeta(
    'addressState',
  );
  @override
  late final GeneratedColumn<String> addressState = GeneratedColumn<String>(
    'address_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressPostalCodeMeta = const VerificationMeta(
    'addressPostalCode',
  );
  @override
  late final GeneratedColumn<String> addressPostalCode =
      GeneratedColumn<String>(
        'address_postal_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _legalRepNameMeta = const VerificationMeta(
    'legalRepName',
  );
  @override
  late final GeneratedColumn<String> legalRepName = GeneratedColumn<String>(
    'legal_rep_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _legalRepCpfMeta = const VerificationMeta(
    'legalRepCpf',
  );
  @override
  late final GeneratedColumn<String> legalRepCpf = GeneratedColumn<String>(
    'legal_rep_cpf',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _legalRepPhoneMeta = const VerificationMeta(
    'legalRepPhone',
  );
  @override
  late final GeneratedColumn<String> legalRepPhone = GeneratedColumn<String>(
    'legal_rep_phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _legalRepEmailMeta = const VerificationMeta(
    'legalRepEmail',
  );
  @override
  late final GeneratedColumn<String> legalRepEmail = GeneratedColumn<String>(
    'legal_rep_email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    legalName,
    tradeName,
    cnpj,
    stateRegistration,
    addressStreet,
    addressNumber,
    addressComplement,
    addressDistrict,
    addressCity,
    addressState,
    addressPostalCode,
    phone,
    email,
    legalRepName,
    legalRepCpf,
    legalRepPhone,
    legalRepEmail,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'companies';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompanyRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('legal_name')) {
      context.handle(
        _legalNameMeta,
        legalName.isAcceptableOrUnknown(data['legal_name']!, _legalNameMeta),
      );
    } else if (isInserting) {
      context.missing(_legalNameMeta);
    }
    if (data.containsKey('trade_name')) {
      context.handle(
        _tradeNameMeta,
        tradeName.isAcceptableOrUnknown(data['trade_name']!, _tradeNameMeta),
      );
    }
    if (data.containsKey('cnpj')) {
      context.handle(
        _cnpjMeta,
        cnpj.isAcceptableOrUnknown(data['cnpj']!, _cnpjMeta),
      );
    }
    if (data.containsKey('state_registration')) {
      context.handle(
        _stateRegistrationMeta,
        stateRegistration.isAcceptableOrUnknown(
          data['state_registration']!,
          _stateRegistrationMeta,
        ),
      );
    }
    if (data.containsKey('address_street')) {
      context.handle(
        _addressStreetMeta,
        addressStreet.isAcceptableOrUnknown(
          data['address_street']!,
          _addressStreetMeta,
        ),
      );
    }
    if (data.containsKey('address_number')) {
      context.handle(
        _addressNumberMeta,
        addressNumber.isAcceptableOrUnknown(
          data['address_number']!,
          _addressNumberMeta,
        ),
      );
    }
    if (data.containsKey('address_complement')) {
      context.handle(
        _addressComplementMeta,
        addressComplement.isAcceptableOrUnknown(
          data['address_complement']!,
          _addressComplementMeta,
        ),
      );
    }
    if (data.containsKey('address_district')) {
      context.handle(
        _addressDistrictMeta,
        addressDistrict.isAcceptableOrUnknown(
          data['address_district']!,
          _addressDistrictMeta,
        ),
      );
    }
    if (data.containsKey('address_city')) {
      context.handle(
        _addressCityMeta,
        addressCity.isAcceptableOrUnknown(
          data['address_city']!,
          _addressCityMeta,
        ),
      );
    }
    if (data.containsKey('address_state')) {
      context.handle(
        _addressStateMeta,
        addressState.isAcceptableOrUnknown(
          data['address_state']!,
          _addressStateMeta,
        ),
      );
    }
    if (data.containsKey('address_postal_code')) {
      context.handle(
        _addressPostalCodeMeta,
        addressPostalCode.isAcceptableOrUnknown(
          data['address_postal_code']!,
          _addressPostalCodeMeta,
        ),
      );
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
    if (data.containsKey('legal_rep_name')) {
      context.handle(
        _legalRepNameMeta,
        legalRepName.isAcceptableOrUnknown(
          data['legal_rep_name']!,
          _legalRepNameMeta,
        ),
      );
    }
    if (data.containsKey('legal_rep_cpf')) {
      context.handle(
        _legalRepCpfMeta,
        legalRepCpf.isAcceptableOrUnknown(
          data['legal_rep_cpf']!,
          _legalRepCpfMeta,
        ),
      );
    }
    if (data.containsKey('legal_rep_phone')) {
      context.handle(
        _legalRepPhoneMeta,
        legalRepPhone.isAcceptableOrUnknown(
          data['legal_rep_phone']!,
          _legalRepPhoneMeta,
        ),
      );
    }
    if (data.containsKey('legal_rep_email')) {
      context.handle(
        _legalRepEmailMeta,
        legalRepEmail.isAcceptableOrUnknown(
          data['legal_rep_email']!,
          _legalRepEmailMeta,
        ),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CompanyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompanyRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      legalName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_name'],
      )!,
      tradeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}trade_name'],
      ),
      cnpj: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cnpj'],
      ),
      stateRegistration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state_registration'],
      ),
      addressStreet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_street'],
      ),
      addressNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_number'],
      ),
      addressComplement: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_complement'],
      ),
      addressDistrict: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_district'],
      ),
      addressCity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_city'],
      ),
      addressState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_state'],
      ),
      addressPostalCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address_postal_code'],
      ),
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      legalRepName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_rep_name'],
      ),
      legalRepCpf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_rep_cpf'],
      ),
      legalRepPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_rep_phone'],
      ),
      legalRepEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}legal_rep_email'],
      ),
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $CompaniesTable createAlias(String alias) {
    return $CompaniesTable(attachedDatabase, alias);
  }
}

class CompanyRow extends DataClass implements Insertable<CompanyRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String legalName;
  final String? tradeName;
  final String? cnpj;
  final String? stateRegistration;
  final String? addressStreet;
  final String? addressNumber;
  final String? addressComplement;
  final String? addressDistrict;
  final String? addressCity;

  /// `BrazilianState.code`.
  final String? addressState;
  final String? addressPostalCode;
  final String? phone;
  final String? email;
  final String? legalRepName;
  final String? legalRepCpf;
  final String? legalRepPhone;
  final String? legalRepEmail;
  final DateTime? archivedAt;
  const CompanyRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.legalName,
    this.tradeName,
    this.cnpj,
    this.stateRegistration,
    this.addressStreet,
    this.addressNumber,
    this.addressComplement,
    this.addressDistrict,
    this.addressCity,
    this.addressState,
    this.addressPostalCode,
    this.phone,
    this.email,
    this.legalRepName,
    this.legalRepCpf,
    this.legalRepPhone,
    this.legalRepEmail,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['legal_name'] = Variable<String>(legalName);
    if (!nullToAbsent || tradeName != null) {
      map['trade_name'] = Variable<String>(tradeName);
    }
    if (!nullToAbsent || cnpj != null) {
      map['cnpj'] = Variable<String>(cnpj);
    }
    if (!nullToAbsent || stateRegistration != null) {
      map['state_registration'] = Variable<String>(stateRegistration);
    }
    if (!nullToAbsent || addressStreet != null) {
      map['address_street'] = Variable<String>(addressStreet);
    }
    if (!nullToAbsent || addressNumber != null) {
      map['address_number'] = Variable<String>(addressNumber);
    }
    if (!nullToAbsent || addressComplement != null) {
      map['address_complement'] = Variable<String>(addressComplement);
    }
    if (!nullToAbsent || addressDistrict != null) {
      map['address_district'] = Variable<String>(addressDistrict);
    }
    if (!nullToAbsent || addressCity != null) {
      map['address_city'] = Variable<String>(addressCity);
    }
    if (!nullToAbsent || addressState != null) {
      map['address_state'] = Variable<String>(addressState);
    }
    if (!nullToAbsent || addressPostalCode != null) {
      map['address_postal_code'] = Variable<String>(addressPostalCode);
    }
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || legalRepName != null) {
      map['legal_rep_name'] = Variable<String>(legalRepName);
    }
    if (!nullToAbsent || legalRepCpf != null) {
      map['legal_rep_cpf'] = Variable<String>(legalRepCpf);
    }
    if (!nullToAbsent || legalRepPhone != null) {
      map['legal_rep_phone'] = Variable<String>(legalRepPhone);
    }
    if (!nullToAbsent || legalRepEmail != null) {
      map['legal_rep_email'] = Variable<String>(legalRepEmail);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  CompaniesCompanion toCompanion(bool nullToAbsent) {
    return CompaniesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      legalName: Value(legalName),
      tradeName: tradeName == null && nullToAbsent
          ? const Value.absent()
          : Value(tradeName),
      cnpj: cnpj == null && nullToAbsent ? const Value.absent() : Value(cnpj),
      stateRegistration: stateRegistration == null && nullToAbsent
          ? const Value.absent()
          : Value(stateRegistration),
      addressStreet: addressStreet == null && nullToAbsent
          ? const Value.absent()
          : Value(addressStreet),
      addressNumber: addressNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(addressNumber),
      addressComplement: addressComplement == null && nullToAbsent
          ? const Value.absent()
          : Value(addressComplement),
      addressDistrict: addressDistrict == null && nullToAbsent
          ? const Value.absent()
          : Value(addressDistrict),
      addressCity: addressCity == null && nullToAbsent
          ? const Value.absent()
          : Value(addressCity),
      addressState: addressState == null && nullToAbsent
          ? const Value.absent()
          : Value(addressState),
      addressPostalCode: addressPostalCode == null && nullToAbsent
          ? const Value.absent()
          : Value(addressPostalCode),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      legalRepName: legalRepName == null && nullToAbsent
          ? const Value.absent()
          : Value(legalRepName),
      legalRepCpf: legalRepCpf == null && nullToAbsent
          ? const Value.absent()
          : Value(legalRepCpf),
      legalRepPhone: legalRepPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(legalRepPhone),
      legalRepEmail: legalRepEmail == null && nullToAbsent
          ? const Value.absent()
          : Value(legalRepEmail),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory CompanyRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompanyRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      legalName: serializer.fromJson<String>(json['legalName']),
      tradeName: serializer.fromJson<String?>(json['tradeName']),
      cnpj: serializer.fromJson<String?>(json['cnpj']),
      stateRegistration: serializer.fromJson<String?>(
        json['stateRegistration'],
      ),
      addressStreet: serializer.fromJson<String?>(json['addressStreet']),
      addressNumber: serializer.fromJson<String?>(json['addressNumber']),
      addressComplement: serializer.fromJson<String?>(
        json['addressComplement'],
      ),
      addressDistrict: serializer.fromJson<String?>(json['addressDistrict']),
      addressCity: serializer.fromJson<String?>(json['addressCity']),
      addressState: serializer.fromJson<String?>(json['addressState']),
      addressPostalCode: serializer.fromJson<String?>(
        json['addressPostalCode'],
      ),
      phone: serializer.fromJson<String?>(json['phone']),
      email: serializer.fromJson<String?>(json['email']),
      legalRepName: serializer.fromJson<String?>(json['legalRepName']),
      legalRepCpf: serializer.fromJson<String?>(json['legalRepCpf']),
      legalRepPhone: serializer.fromJson<String?>(json['legalRepPhone']),
      legalRepEmail: serializer.fromJson<String?>(json['legalRepEmail']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'legalName': serializer.toJson<String>(legalName),
      'tradeName': serializer.toJson<String?>(tradeName),
      'cnpj': serializer.toJson<String?>(cnpj),
      'stateRegistration': serializer.toJson<String?>(stateRegistration),
      'addressStreet': serializer.toJson<String?>(addressStreet),
      'addressNumber': serializer.toJson<String?>(addressNumber),
      'addressComplement': serializer.toJson<String?>(addressComplement),
      'addressDistrict': serializer.toJson<String?>(addressDistrict),
      'addressCity': serializer.toJson<String?>(addressCity),
      'addressState': serializer.toJson<String?>(addressState),
      'addressPostalCode': serializer.toJson<String?>(addressPostalCode),
      'phone': serializer.toJson<String?>(phone),
      'email': serializer.toJson<String?>(email),
      'legalRepName': serializer.toJson<String?>(legalRepName),
      'legalRepCpf': serializer.toJson<String?>(legalRepCpf),
      'legalRepPhone': serializer.toJson<String?>(legalRepPhone),
      'legalRepEmail': serializer.toJson<String?>(legalRepEmail),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  CompanyRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? legalName,
    Value<String?> tradeName = const Value.absent(),
    Value<String?> cnpj = const Value.absent(),
    Value<String?> stateRegistration = const Value.absent(),
    Value<String?> addressStreet = const Value.absent(),
    Value<String?> addressNumber = const Value.absent(),
    Value<String?> addressComplement = const Value.absent(),
    Value<String?> addressDistrict = const Value.absent(),
    Value<String?> addressCity = const Value.absent(),
    Value<String?> addressState = const Value.absent(),
    Value<String?> addressPostalCode = const Value.absent(),
    Value<String?> phone = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> legalRepName = const Value.absent(),
    Value<String?> legalRepCpf = const Value.absent(),
    Value<String?> legalRepPhone = const Value.absent(),
    Value<String?> legalRepEmail = const Value.absent(),
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => CompanyRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    legalName: legalName ?? this.legalName,
    tradeName: tradeName.present ? tradeName.value : this.tradeName,
    cnpj: cnpj.present ? cnpj.value : this.cnpj,
    stateRegistration: stateRegistration.present
        ? stateRegistration.value
        : this.stateRegistration,
    addressStreet: addressStreet.present
        ? addressStreet.value
        : this.addressStreet,
    addressNumber: addressNumber.present
        ? addressNumber.value
        : this.addressNumber,
    addressComplement: addressComplement.present
        ? addressComplement.value
        : this.addressComplement,
    addressDistrict: addressDistrict.present
        ? addressDistrict.value
        : this.addressDistrict,
    addressCity: addressCity.present ? addressCity.value : this.addressCity,
    addressState: addressState.present ? addressState.value : this.addressState,
    addressPostalCode: addressPostalCode.present
        ? addressPostalCode.value
        : this.addressPostalCode,
    phone: phone.present ? phone.value : this.phone,
    email: email.present ? email.value : this.email,
    legalRepName: legalRepName.present ? legalRepName.value : this.legalRepName,
    legalRepCpf: legalRepCpf.present ? legalRepCpf.value : this.legalRepCpf,
    legalRepPhone: legalRepPhone.present
        ? legalRepPhone.value
        : this.legalRepPhone,
    legalRepEmail: legalRepEmail.present
        ? legalRepEmail.value
        : this.legalRepEmail,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  CompanyRow copyWithCompanion(CompaniesCompanion data) {
    return CompanyRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      legalName: data.legalName.present ? data.legalName.value : this.legalName,
      tradeName: data.tradeName.present ? data.tradeName.value : this.tradeName,
      cnpj: data.cnpj.present ? data.cnpj.value : this.cnpj,
      stateRegistration: data.stateRegistration.present
          ? data.stateRegistration.value
          : this.stateRegistration,
      addressStreet: data.addressStreet.present
          ? data.addressStreet.value
          : this.addressStreet,
      addressNumber: data.addressNumber.present
          ? data.addressNumber.value
          : this.addressNumber,
      addressComplement: data.addressComplement.present
          ? data.addressComplement.value
          : this.addressComplement,
      addressDistrict: data.addressDistrict.present
          ? data.addressDistrict.value
          : this.addressDistrict,
      addressCity: data.addressCity.present
          ? data.addressCity.value
          : this.addressCity,
      addressState: data.addressState.present
          ? data.addressState.value
          : this.addressState,
      addressPostalCode: data.addressPostalCode.present
          ? data.addressPostalCode.value
          : this.addressPostalCode,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      legalRepName: data.legalRepName.present
          ? data.legalRepName.value
          : this.legalRepName,
      legalRepCpf: data.legalRepCpf.present
          ? data.legalRepCpf.value
          : this.legalRepCpf,
      legalRepPhone: data.legalRepPhone.present
          ? data.legalRepPhone.value
          : this.legalRepPhone,
      legalRepEmail: data.legalRepEmail.present
          ? data.legalRepEmail.value
          : this.legalRepEmail,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompanyRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('legalName: $legalName, ')
          ..write('tradeName: $tradeName, ')
          ..write('cnpj: $cnpj, ')
          ..write('stateRegistration: $stateRegistration, ')
          ..write('addressStreet: $addressStreet, ')
          ..write('addressNumber: $addressNumber, ')
          ..write('addressComplement: $addressComplement, ')
          ..write('addressDistrict: $addressDistrict, ')
          ..write('addressCity: $addressCity, ')
          ..write('addressState: $addressState, ')
          ..write('addressPostalCode: $addressPostalCode, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('legalRepName: $legalRepName, ')
          ..write('legalRepCpf: $legalRepCpf, ')
          ..write('legalRepPhone: $legalRepPhone, ')
          ..write('legalRepEmail: $legalRepEmail, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    createdAt,
    updatedAt,
    deletedAt,
    legalName,
    tradeName,
    cnpj,
    stateRegistration,
    addressStreet,
    addressNumber,
    addressComplement,
    addressDistrict,
    addressCity,
    addressState,
    addressPostalCode,
    phone,
    email,
    legalRepName,
    legalRepCpf,
    legalRepPhone,
    legalRepEmail,
    archivedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompanyRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.legalName == this.legalName &&
          other.tradeName == this.tradeName &&
          other.cnpj == this.cnpj &&
          other.stateRegistration == this.stateRegistration &&
          other.addressStreet == this.addressStreet &&
          other.addressNumber == this.addressNumber &&
          other.addressComplement == this.addressComplement &&
          other.addressDistrict == this.addressDistrict &&
          other.addressCity == this.addressCity &&
          other.addressState == this.addressState &&
          other.addressPostalCode == this.addressPostalCode &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.legalRepName == this.legalRepName &&
          other.legalRepCpf == this.legalRepCpf &&
          other.legalRepPhone == this.legalRepPhone &&
          other.legalRepEmail == this.legalRepEmail &&
          other.archivedAt == this.archivedAt);
}

class CompaniesCompanion extends UpdateCompanion<CompanyRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> legalName;
  final Value<String?> tradeName;
  final Value<String?> cnpj;
  final Value<String?> stateRegistration;
  final Value<String?> addressStreet;
  final Value<String?> addressNumber;
  final Value<String?> addressComplement;
  final Value<String?> addressDistrict;
  final Value<String?> addressCity;
  final Value<String?> addressState;
  final Value<String?> addressPostalCode;
  final Value<String?> phone;
  final Value<String?> email;
  final Value<String?> legalRepName;
  final Value<String?> legalRepCpf;
  final Value<String?> legalRepPhone;
  final Value<String?> legalRepEmail;
  final Value<DateTime?> archivedAt;
  final Value<int> rowid;
  const CompaniesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.legalName = const Value.absent(),
    this.tradeName = const Value.absent(),
    this.cnpj = const Value.absent(),
    this.stateRegistration = const Value.absent(),
    this.addressStreet = const Value.absent(),
    this.addressNumber = const Value.absent(),
    this.addressComplement = const Value.absent(),
    this.addressDistrict = const Value.absent(),
    this.addressCity = const Value.absent(),
    this.addressState = const Value.absent(),
    this.addressPostalCode = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.legalRepName = const Value.absent(),
    this.legalRepCpf = const Value.absent(),
    this.legalRepPhone = const Value.absent(),
    this.legalRepEmail = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CompaniesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String legalName,
    this.tradeName = const Value.absent(),
    this.cnpj = const Value.absent(),
    this.stateRegistration = const Value.absent(),
    this.addressStreet = const Value.absent(),
    this.addressNumber = const Value.absent(),
    this.addressComplement = const Value.absent(),
    this.addressDistrict = const Value.absent(),
    this.addressCity = const Value.absent(),
    this.addressState = const Value.absent(),
    this.addressPostalCode = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.legalRepName = const Value.absent(),
    this.legalRepCpf = const Value.absent(),
    this.legalRepPhone = const Value.absent(),
    this.legalRepEmail = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       legalName = Value(legalName);
  static Insertable<CompanyRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? legalName,
    Expression<String>? tradeName,
    Expression<String>? cnpj,
    Expression<String>? stateRegistration,
    Expression<String>? addressStreet,
    Expression<String>? addressNumber,
    Expression<String>? addressComplement,
    Expression<String>? addressDistrict,
    Expression<String>? addressCity,
    Expression<String>? addressState,
    Expression<String>? addressPostalCode,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? legalRepName,
    Expression<String>? legalRepCpf,
    Expression<String>? legalRepPhone,
    Expression<String>? legalRepEmail,
    Expression<DateTime>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (legalName != null) 'legal_name': legalName,
      if (tradeName != null) 'trade_name': tradeName,
      if (cnpj != null) 'cnpj': cnpj,
      if (stateRegistration != null) 'state_registration': stateRegistration,
      if (addressStreet != null) 'address_street': addressStreet,
      if (addressNumber != null) 'address_number': addressNumber,
      if (addressComplement != null) 'address_complement': addressComplement,
      if (addressDistrict != null) 'address_district': addressDistrict,
      if (addressCity != null) 'address_city': addressCity,
      if (addressState != null) 'address_state': addressState,
      if (addressPostalCode != null) 'address_postal_code': addressPostalCode,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (legalRepName != null) 'legal_rep_name': legalRepName,
      if (legalRepCpf != null) 'legal_rep_cpf': legalRepCpf,
      if (legalRepPhone != null) 'legal_rep_phone': legalRepPhone,
      if (legalRepEmail != null) 'legal_rep_email': legalRepEmail,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CompaniesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? legalName,
    Value<String?>? tradeName,
    Value<String?>? cnpj,
    Value<String?>? stateRegistration,
    Value<String?>? addressStreet,
    Value<String?>? addressNumber,
    Value<String?>? addressComplement,
    Value<String?>? addressDistrict,
    Value<String?>? addressCity,
    Value<String?>? addressState,
    Value<String?>? addressPostalCode,
    Value<String?>? phone,
    Value<String?>? email,
    Value<String?>? legalRepName,
    Value<String?>? legalRepCpf,
    Value<String?>? legalRepPhone,
    Value<String?>? legalRepEmail,
    Value<DateTime?>? archivedAt,
    Value<int>? rowid,
  }) {
    return CompaniesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      legalName: legalName ?? this.legalName,
      tradeName: tradeName ?? this.tradeName,
      cnpj: cnpj ?? this.cnpj,
      stateRegistration: stateRegistration ?? this.stateRegistration,
      addressStreet: addressStreet ?? this.addressStreet,
      addressNumber: addressNumber ?? this.addressNumber,
      addressComplement: addressComplement ?? this.addressComplement,
      addressDistrict: addressDistrict ?? this.addressDistrict,
      addressCity: addressCity ?? this.addressCity,
      addressState: addressState ?? this.addressState,
      addressPostalCode: addressPostalCode ?? this.addressPostalCode,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      legalRepName: legalRepName ?? this.legalRepName,
      legalRepCpf: legalRepCpf ?? this.legalRepCpf,
      legalRepPhone: legalRepPhone ?? this.legalRepPhone,
      legalRepEmail: legalRepEmail ?? this.legalRepEmail,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (legalName.present) {
      map['legal_name'] = Variable<String>(legalName.value);
    }
    if (tradeName.present) {
      map['trade_name'] = Variable<String>(tradeName.value);
    }
    if (cnpj.present) {
      map['cnpj'] = Variable<String>(cnpj.value);
    }
    if (stateRegistration.present) {
      map['state_registration'] = Variable<String>(stateRegistration.value);
    }
    if (addressStreet.present) {
      map['address_street'] = Variable<String>(addressStreet.value);
    }
    if (addressNumber.present) {
      map['address_number'] = Variable<String>(addressNumber.value);
    }
    if (addressComplement.present) {
      map['address_complement'] = Variable<String>(addressComplement.value);
    }
    if (addressDistrict.present) {
      map['address_district'] = Variable<String>(addressDistrict.value);
    }
    if (addressCity.present) {
      map['address_city'] = Variable<String>(addressCity.value);
    }
    if (addressState.present) {
      map['address_state'] = Variable<String>(addressState.value);
    }
    if (addressPostalCode.present) {
      map['address_postal_code'] = Variable<String>(addressPostalCode.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (legalRepName.present) {
      map['legal_rep_name'] = Variable<String>(legalRepName.value);
    }
    if (legalRepCpf.present) {
      map['legal_rep_cpf'] = Variable<String>(legalRepCpf.value);
    }
    if (legalRepPhone.present) {
      map['legal_rep_phone'] = Variable<String>(legalRepPhone.value);
    }
    if (legalRepEmail.present) {
      map['legal_rep_email'] = Variable<String>(legalRepEmail.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompaniesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('legalName: $legalName, ')
          ..write('tradeName: $tradeName, ')
          ..write('cnpj: $cnpj, ')
          ..write('stateRegistration: $stateRegistration, ')
          ..write('addressStreet: $addressStreet, ')
          ..write('addressNumber: $addressNumber, ')
          ..write('addressComplement: $addressComplement, ')
          ..write('addressDistrict: $addressDistrict, ')
          ..write('addressCity: $addressCity, ')
          ..write('addressState: $addressState, ')
          ..write('addressPostalCode: $addressPostalCode, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('legalRepName: $legalRepName, ')
          ..write('legalRepCpf: $legalRepCpf, ')
          ..write('legalRepPhone: $legalRepPhone, ')
          ..write('legalRepEmail: $legalRepEmail, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CompanyModulesTable extends CompanyModules
    with TableInfo<$CompanyModulesTable, CompanyModuleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompanyModulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyIdMeta = const VerificationMeta(
    'companyId',
  );
  @override
  late final GeneratedColumn<String> companyId = GeneratedColumn<String>(
    'company_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES companies (id)',
    ),
  );
  static const VerificationMeta _moduleTypeMeta = const VerificationMeta(
    'moduleType',
  );
  @override
  late final GeneratedColumn<String> moduleType = GeneratedColumn<String>(
    'module_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    moduleType,
    enabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'company_modules';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompanyModuleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('company_id')) {
      context.handle(
        _companyIdMeta,
        companyId.isAcceptableOrUnknown(data['company_id']!, _companyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_companyIdMeta);
    }
    if (data.containsKey('module_type')) {
      context.handle(
        _moduleTypeMeta,
        moduleType.isAcceptableOrUnknown(data['module_type']!, _moduleTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleTypeMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    } else if (isInserting) {
      context.missing(_enabledMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {companyId, moduleType},
  ];
  @override
  CompanyModuleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompanyModuleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      companyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_id'],
      )!,
      moduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module_type'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
    );
  }

  @override
  $CompanyModulesTable createAlias(String alias) {
    return $CompanyModulesTable(attachedDatabase, alias);
  }
}

class CompanyModuleRow extends DataClass
    implements Insertable<CompanyModuleRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String companyId;

  /// `ModuleType.code`.
  final String moduleType;
  final bool enabled;
  const CompanyModuleRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.companyId,
    required this.moduleType,
    required this.enabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['company_id'] = Variable<String>(companyId);
    map['module_type'] = Variable<String>(moduleType);
    map['enabled'] = Variable<bool>(enabled);
    return map;
  }

  CompanyModulesCompanion toCompanion(bool nullToAbsent) {
    return CompanyModulesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      companyId: Value(companyId),
      moduleType: Value(moduleType),
      enabled: Value(enabled),
    );
  }

  factory CompanyModuleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompanyModuleRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      companyId: serializer.fromJson<String>(json['companyId']),
      moduleType: serializer.fromJson<String>(json['moduleType']),
      enabled: serializer.fromJson<bool>(json['enabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'companyId': serializer.toJson<String>(companyId),
      'moduleType': serializer.toJson<String>(moduleType),
      'enabled': serializer.toJson<bool>(enabled),
    };
  }

  CompanyModuleRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? companyId,
    String? moduleType,
    bool? enabled,
  }) => CompanyModuleRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    companyId: companyId ?? this.companyId,
    moduleType: moduleType ?? this.moduleType,
    enabled: enabled ?? this.enabled,
  );
  CompanyModuleRow copyWithCompanion(CompanyModulesCompanion data) {
    return CompanyModuleRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      companyId: data.companyId.present ? data.companyId.value : this.companyId,
      moduleType: data.moduleType.present
          ? data.moduleType.value
          : this.moduleType,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompanyModuleRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('moduleType: $moduleType, ')
          ..write('enabled: $enabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    moduleType,
    enabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompanyModuleRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.companyId == this.companyId &&
          other.moduleType == this.moduleType &&
          other.enabled == this.enabled);
}

class CompanyModulesCompanion extends UpdateCompanion<CompanyModuleRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> companyId;
  final Value<String> moduleType;
  final Value<bool> enabled;
  final Value<int> rowid;
  const CompanyModulesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.companyId = const Value.absent(),
    this.moduleType = const Value.absent(),
    this.enabled = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CompanyModulesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String companyId,
    required String moduleType,
    required bool enabled,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       companyId = Value(companyId),
       moduleType = Value(moduleType),
       enabled = Value(enabled);
  static Insertable<CompanyModuleRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? companyId,
    Expression<String>? moduleType,
    Expression<bool>? enabled,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (companyId != null) 'company_id': companyId,
      if (moduleType != null) 'module_type': moduleType,
      if (enabled != null) 'enabled': enabled,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CompanyModulesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? companyId,
    Value<String>? moduleType,
    Value<bool>? enabled,
    Value<int>? rowid,
  }) {
    return CompanyModulesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      companyId: companyId ?? this.companyId,
      moduleType: moduleType ?? this.moduleType,
      enabled: enabled ?? this.enabled,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (companyId.present) {
      map['company_id'] = Variable<String>(companyId.value);
    }
    if (moduleType.present) {
      map['module_type'] = Variable<String>(moduleType.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompanyModulesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('moduleType: $moduleType, ')
          ..write('enabled: $enabled, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CompanyAuthoritiesTable extends CompanyAuthorities
    with TableInfo<$CompanyAuthoritiesTable, CompanyAuthorityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CompanyAuthoritiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyIdMeta = const VerificationMeta(
    'companyId',
  );
  @override
  late final GeneratedColumn<String> companyId = GeneratedColumn<String>(
    'company_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES companies (id)',
    ),
  );
  static const VerificationMeta _authorityMeta = const VerificationMeta(
    'authority',
  );
  @override
  late final GeneratedColumn<String> authority = GeneratedColumn<String>(
    'authority',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _registrationNumberMeta =
      const VerificationMeta('registrationNumber');
  @override
  late final GeneratedColumn<String> registrationNumber =
      GeneratedColumn<String>(
        'registration_number',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> validUntil =
      GeneratedColumn<String>(
        'valid_until',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>(
        $CompanyAuthoritiesTable.$convertervalidUntiln,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    authority,
    status,
    registrationNumber,
    validUntil,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'company_authorities';
  @override
  VerificationContext validateIntegrity(
    Insertable<CompanyAuthorityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('company_id')) {
      context.handle(
        _companyIdMeta,
        companyId.isAcceptableOrUnknown(data['company_id']!, _companyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_companyIdMeta);
    }
    if (data.containsKey('authority')) {
      context.handle(
        _authorityMeta,
        authority.isAcceptableOrUnknown(data['authority']!, _authorityMeta),
      );
    } else if (isInserting) {
      context.missing(_authorityMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('registration_number')) {
      context.handle(
        _registrationNumberMeta,
        registrationNumber.isAcceptableOrUnknown(
          data['registration_number']!,
          _registrationNumberMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {companyId, authority},
  ];
  @override
  CompanyAuthorityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CompanyAuthorityRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      companyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_id'],
      )!,
      authority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}authority'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      registrationNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}registration_number'],
      ),
      validUntil: $CompanyAuthoritiesTable.$convertervalidUntiln.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}valid_until'],
        ),
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $CompanyAuthoritiesTable createAlias(String alias) {
    return $CompanyAuthoritiesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertervalidUntil =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $convertervalidUntiln =
      NullAwareTypeConverter.wrap($convertervalidUntil);
}

class CompanyAuthorityRow extends DataClass
    implements Insertable<CompanyAuthorityRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String companyId;

  /// `Authority.code`.
  final String authority;

  /// `RegistrationStatus.code`.
  final String status;
  final String? registrationNumber;
  final DateTime? validUntil;
  final String? notes;
  const CompanyAuthorityRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.companyId,
    required this.authority,
    required this.status,
    this.registrationNumber,
    this.validUntil,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['company_id'] = Variable<String>(companyId);
    map['authority'] = Variable<String>(authority);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || registrationNumber != null) {
      map['registration_number'] = Variable<String>(registrationNumber);
    }
    if (!nullToAbsent || validUntil != null) {
      map['valid_until'] = Variable<String>(
        $CompanyAuthoritiesTable.$convertervalidUntiln.toSql(validUntil),
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CompanyAuthoritiesCompanion toCompanion(bool nullToAbsent) {
    return CompanyAuthoritiesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      companyId: Value(companyId),
      authority: Value(authority),
      status: Value(status),
      registrationNumber: registrationNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(registrationNumber),
      validUntil: validUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(validUntil),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory CompanyAuthorityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CompanyAuthorityRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      companyId: serializer.fromJson<String>(json['companyId']),
      authority: serializer.fromJson<String>(json['authority']),
      status: serializer.fromJson<String>(json['status']),
      registrationNumber: serializer.fromJson<String?>(
        json['registrationNumber'],
      ),
      validUntil: serializer.fromJson<DateTime?>(json['validUntil']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'companyId': serializer.toJson<String>(companyId),
      'authority': serializer.toJson<String>(authority),
      'status': serializer.toJson<String>(status),
      'registrationNumber': serializer.toJson<String?>(registrationNumber),
      'validUntil': serializer.toJson<DateTime?>(validUntil),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  CompanyAuthorityRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? companyId,
    String? authority,
    String? status,
    Value<String?> registrationNumber = const Value.absent(),
    Value<DateTime?> validUntil = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => CompanyAuthorityRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    companyId: companyId ?? this.companyId,
    authority: authority ?? this.authority,
    status: status ?? this.status,
    registrationNumber: registrationNumber.present
        ? registrationNumber.value
        : this.registrationNumber,
    validUntil: validUntil.present ? validUntil.value : this.validUntil,
    notes: notes.present ? notes.value : this.notes,
  );
  CompanyAuthorityRow copyWithCompanion(CompanyAuthoritiesCompanion data) {
    return CompanyAuthorityRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      companyId: data.companyId.present ? data.companyId.value : this.companyId,
      authority: data.authority.present ? data.authority.value : this.authority,
      status: data.status.present ? data.status.value : this.status,
      registrationNumber: data.registrationNumber.present
          ? data.registrationNumber.value
          : this.registrationNumber,
      validUntil: data.validUntil.present
          ? data.validUntil.value
          : this.validUntil,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CompanyAuthorityRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('authority: $authority, ')
          ..write('status: $status, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('validUntil: $validUntil, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    authority,
    status,
    registrationNumber,
    validUntil,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CompanyAuthorityRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.companyId == this.companyId &&
          other.authority == this.authority &&
          other.status == this.status &&
          other.registrationNumber == this.registrationNumber &&
          other.validUntil == this.validUntil &&
          other.notes == this.notes);
}

class CompanyAuthoritiesCompanion extends UpdateCompanion<CompanyAuthorityRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> companyId;
  final Value<String> authority;
  final Value<String> status;
  final Value<String?> registrationNumber;
  final Value<DateTime?> validUntil;
  final Value<String?> notes;
  final Value<int> rowid;
  const CompanyAuthoritiesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.companyId = const Value.absent(),
    this.authority = const Value.absent(),
    this.status = const Value.absent(),
    this.registrationNumber = const Value.absent(),
    this.validUntil = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CompanyAuthoritiesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String companyId,
    required String authority,
    required String status,
    this.registrationNumber = const Value.absent(),
    this.validUntil = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       companyId = Value(companyId),
       authority = Value(authority),
       status = Value(status);
  static Insertable<CompanyAuthorityRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? companyId,
    Expression<String>? authority,
    Expression<String>? status,
    Expression<String>? registrationNumber,
    Expression<String>? validUntil,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (companyId != null) 'company_id': companyId,
      if (authority != null) 'authority': authority,
      if (status != null) 'status': status,
      if (registrationNumber != null) 'registration_number': registrationNumber,
      if (validUntil != null) 'valid_until': validUntil,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CompanyAuthoritiesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? companyId,
    Value<String>? authority,
    Value<String>? status,
    Value<String?>? registrationNumber,
    Value<DateTime?>? validUntil,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return CompanyAuthoritiesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      companyId: companyId ?? this.companyId,
      authority: authority ?? this.authority,
      status: status ?? this.status,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      validUntil: validUntil ?? this.validUntil,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (companyId.present) {
      map['company_id'] = Variable<String>(companyId.value);
    }
    if (authority.present) {
      map['authority'] = Variable<String>(authority.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (registrationNumber.present) {
      map['registration_number'] = Variable<String>(registrationNumber.value);
    }
    if (validUntil.present) {
      map['valid_until'] = Variable<String>(
        $CompanyAuthoritiesTable.$convertervalidUntiln.toSql(validUntil.value),
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CompanyAuthoritiesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('authority: $authority, ')
          ..write('status: $status, ')
          ..write('registrationNumber: $registrationNumber, ')
          ..write('validUntil: $validUntil, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeadlinesTable extends Deadlines
    with TableInfo<$DeadlinesTable, DeadlineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeadlinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyIdMeta = const VerificationMeta(
    'companyId',
  );
  @override
  late final GeneratedColumn<String> companyId = GeneratedColumn<String>(
    'company_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES companies (id)',
    ),
  );
  static const VerificationMeta _moduleMeta = const VerificationMeta('module');
  @override
  late final GeneratedColumn<String> module = GeneratedColumn<String>(
    'module',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _authorityMeta = const VerificationMeta(
    'authority',
  );
  @override
  late final GeneratedColumn<String> authority = GeneratedColumn<String>(
    'authority',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> dueDate =
      GeneratedColumn<String>(
        'due_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($DeadlinesTable.$converterdueDate);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> completedOn =
      GeneratedColumn<String>(
        'completed_on',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($DeadlinesTable.$convertercompletedOnn);
  static const VerificationMeta _previousDeadlineIdMeta =
      const VerificationMeta('previousDeadlineId');
  @override
  late final GeneratedColumn<String> previousDeadlineId =
      GeneratedColumn<String>(
        'previous_deadline_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES deadlines (id)',
        ),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    module,
    category,
    authority,
    title,
    dueDate,
    status,
    completedOn,
    previousDeadlineId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deadlines';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeadlineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('company_id')) {
      context.handle(
        _companyIdMeta,
        companyId.isAcceptableOrUnknown(data['company_id']!, _companyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_companyIdMeta);
    }
    if (data.containsKey('module')) {
      context.handle(
        _moduleMeta,
        module.isAcceptableOrUnknown(data['module']!, _moduleMeta),
      );
    } else if (isInserting) {
      context.missing(_moduleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('authority')) {
      context.handle(
        _authorityMeta,
        authority.isAcceptableOrUnknown(data['authority']!, _authorityMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('previous_deadline_id')) {
      context.handle(
        _previousDeadlineIdMeta,
        previousDeadlineId.isAcceptableOrUnknown(
          data['previous_deadline_id']!,
          _previousDeadlineIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeadlineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeadlineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      companyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_id'],
      )!,
      module: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}module'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      authority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}authority'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      dueDate: $DeadlinesTable.$converterdueDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}due_date'],
        )!,
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      completedOn: $DeadlinesTable.$convertercompletedOnn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}completed_on'],
        ),
      ),
      previousDeadlineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}previous_deadline_id'],
      ),
    );
  }

  @override
  $DeadlinesTable createAlias(String alias) {
    return $DeadlinesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdueDate =
      const DateOnlyConverter();
  static TypeConverter<DateTime, String> $convertercompletedOn =
      const DateOnlyConverter();
  static TypeConverter<DateTime?, String?> $convertercompletedOnn =
      NullAwareTypeConverter.wrap($convertercompletedOn);
}

class DeadlineRow extends DataClass implements Insertable<DeadlineRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String companyId;

  /// `ModuleType.code`.
  final String module;

  /// `DeadlineCategory.code`.
  final String category;

  /// `Authority.code`.
  final String? authority;
  final String title;
  final DateTime dueDate;

  /// `DeadlineStatus.code`.
  final String status;
  final DateTime? completedOn;
  final String? previousDeadlineId;
  const DeadlineRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.companyId,
    required this.module,
    required this.category,
    this.authority,
    required this.title,
    required this.dueDate,
    required this.status,
    this.completedOn,
    this.previousDeadlineId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['company_id'] = Variable<String>(companyId);
    map['module'] = Variable<String>(module);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || authority != null) {
      map['authority'] = Variable<String>(authority);
    }
    map['title'] = Variable<String>(title);
    {
      map['due_date'] = Variable<String>(
        $DeadlinesTable.$converterdueDate.toSql(dueDate),
      );
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || completedOn != null) {
      map['completed_on'] = Variable<String>(
        $DeadlinesTable.$convertercompletedOnn.toSql(completedOn),
      );
    }
    if (!nullToAbsent || previousDeadlineId != null) {
      map['previous_deadline_id'] = Variable<String>(previousDeadlineId);
    }
    return map;
  }

  DeadlinesCompanion toCompanion(bool nullToAbsent) {
    return DeadlinesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      companyId: Value(companyId),
      module: Value(module),
      category: Value(category),
      authority: authority == null && nullToAbsent
          ? const Value.absent()
          : Value(authority),
      title: Value(title),
      dueDate: Value(dueDate),
      status: Value(status),
      completedOn: completedOn == null && nullToAbsent
          ? const Value.absent()
          : Value(completedOn),
      previousDeadlineId: previousDeadlineId == null && nullToAbsent
          ? const Value.absent()
          : Value(previousDeadlineId),
    );
  }

  factory DeadlineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeadlineRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      companyId: serializer.fromJson<String>(json['companyId']),
      module: serializer.fromJson<String>(json['module']),
      category: serializer.fromJson<String>(json['category']),
      authority: serializer.fromJson<String?>(json['authority']),
      title: serializer.fromJson<String>(json['title']),
      dueDate: serializer.fromJson<DateTime>(json['dueDate']),
      status: serializer.fromJson<String>(json['status']),
      completedOn: serializer.fromJson<DateTime?>(json['completedOn']),
      previousDeadlineId: serializer.fromJson<String?>(
        json['previousDeadlineId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'companyId': serializer.toJson<String>(companyId),
      'module': serializer.toJson<String>(module),
      'category': serializer.toJson<String>(category),
      'authority': serializer.toJson<String?>(authority),
      'title': serializer.toJson<String>(title),
      'dueDate': serializer.toJson<DateTime>(dueDate),
      'status': serializer.toJson<String>(status),
      'completedOn': serializer.toJson<DateTime?>(completedOn),
      'previousDeadlineId': serializer.toJson<String?>(previousDeadlineId),
    };
  }

  DeadlineRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? companyId,
    String? module,
    String? category,
    Value<String?> authority = const Value.absent(),
    String? title,
    DateTime? dueDate,
    String? status,
    Value<DateTime?> completedOn = const Value.absent(),
    Value<String?> previousDeadlineId = const Value.absent(),
  }) => DeadlineRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    companyId: companyId ?? this.companyId,
    module: module ?? this.module,
    category: category ?? this.category,
    authority: authority.present ? authority.value : this.authority,
    title: title ?? this.title,
    dueDate: dueDate ?? this.dueDate,
    status: status ?? this.status,
    completedOn: completedOn.present ? completedOn.value : this.completedOn,
    previousDeadlineId: previousDeadlineId.present
        ? previousDeadlineId.value
        : this.previousDeadlineId,
  );
  DeadlineRow copyWithCompanion(DeadlinesCompanion data) {
    return DeadlineRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      companyId: data.companyId.present ? data.companyId.value : this.companyId,
      module: data.module.present ? data.module.value : this.module,
      category: data.category.present ? data.category.value : this.category,
      authority: data.authority.present ? data.authority.value : this.authority,
      title: data.title.present ? data.title.value : this.title,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      status: data.status.present ? data.status.value : this.status,
      completedOn: data.completedOn.present
          ? data.completedOn.value
          : this.completedOn,
      previousDeadlineId: data.previousDeadlineId.present
          ? data.previousDeadlineId.value
          : this.previousDeadlineId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeadlineRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('module: $module, ')
          ..write('category: $category, ')
          ..write('authority: $authority, ')
          ..write('title: $title, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('completedOn: $completedOn, ')
          ..write('previousDeadlineId: $previousDeadlineId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    module,
    category,
    authority,
    title,
    dueDate,
    status,
    completedOn,
    previousDeadlineId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeadlineRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.companyId == this.companyId &&
          other.module == this.module &&
          other.category == this.category &&
          other.authority == this.authority &&
          other.title == this.title &&
          other.dueDate == this.dueDate &&
          other.status == this.status &&
          other.completedOn == this.completedOn &&
          other.previousDeadlineId == this.previousDeadlineId);
}

class DeadlinesCompanion extends UpdateCompanion<DeadlineRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> companyId;
  final Value<String> module;
  final Value<String> category;
  final Value<String?> authority;
  final Value<String> title;
  final Value<DateTime> dueDate;
  final Value<String> status;
  final Value<DateTime?> completedOn;
  final Value<String?> previousDeadlineId;
  final Value<int> rowid;
  const DeadlinesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.companyId = const Value.absent(),
    this.module = const Value.absent(),
    this.category = const Value.absent(),
    this.authority = const Value.absent(),
    this.title = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.status = const Value.absent(),
    this.completedOn = const Value.absent(),
    this.previousDeadlineId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeadlinesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String companyId,
    required String module,
    required String category,
    this.authority = const Value.absent(),
    required String title,
    required DateTime dueDate,
    required String status,
    this.completedOn = const Value.absent(),
    this.previousDeadlineId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       companyId = Value(companyId),
       module = Value(module),
       category = Value(category),
       title = Value(title),
       dueDate = Value(dueDate),
       status = Value(status);
  static Insertable<DeadlineRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? companyId,
    Expression<String>? module,
    Expression<String>? category,
    Expression<String>? authority,
    Expression<String>? title,
    Expression<String>? dueDate,
    Expression<String>? status,
    Expression<String>? completedOn,
    Expression<String>? previousDeadlineId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (companyId != null) 'company_id': companyId,
      if (module != null) 'module': module,
      if (category != null) 'category': category,
      if (authority != null) 'authority': authority,
      if (title != null) 'title': title,
      if (dueDate != null) 'due_date': dueDate,
      if (status != null) 'status': status,
      if (completedOn != null) 'completed_on': completedOn,
      if (previousDeadlineId != null)
        'previous_deadline_id': previousDeadlineId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeadlinesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? companyId,
    Value<String>? module,
    Value<String>? category,
    Value<String?>? authority,
    Value<String>? title,
    Value<DateTime>? dueDate,
    Value<String>? status,
    Value<DateTime?>? completedOn,
    Value<String?>? previousDeadlineId,
    Value<int>? rowid,
  }) {
    return DeadlinesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      companyId: companyId ?? this.companyId,
      module: module ?? this.module,
      category: category ?? this.category,
      authority: authority ?? this.authority,
      title: title ?? this.title,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      completedOn: completedOn ?? this.completedOn,
      previousDeadlineId: previousDeadlineId ?? this.previousDeadlineId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (companyId.present) {
      map['company_id'] = Variable<String>(companyId.value);
    }
    if (module.present) {
      map['module'] = Variable<String>(module.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (authority.present) {
      map['authority'] = Variable<String>(authority.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(
        $DeadlinesTable.$converterdueDate.toSql(dueDate.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (completedOn.present) {
      map['completed_on'] = Variable<String>(
        $DeadlinesTable.$convertercompletedOnn.toSql(completedOn.value),
      );
    }
    if (previousDeadlineId.present) {
      map['previous_deadline_id'] = Variable<String>(previousDeadlineId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeadlinesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('module: $module, ')
          ..write('category: $category, ')
          ..write('authority: $authority, ')
          ..write('title: $title, ')
          ..write('dueDate: $dueDate, ')
          ..write('status: $status, ')
          ..write('completedOn: $completedOn, ')
          ..write('previousDeadlineId: $previousDeadlineId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeadlineRemindersTable extends DeadlineReminders
    with TableInfo<$DeadlineRemindersTable, DeadlineReminderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeadlineRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deadlineIdMeta = const VerificationMeta(
    'deadlineId',
  );
  @override
  late final GeneratedColumn<String> deadlineId = GeneratedColumn<String>(
    'deadline_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES deadlines (id)',
    ),
  );
  static const VerificationMeta _daysBeforeMeta = const VerificationMeta(
    'daysBefore',
  );
  @override
  late final GeneratedColumn<int> daysBefore = GeneratedColumn<int>(
    'days_before',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    deadlineId,
    daysBefore,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deadline_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<DeadlineReminderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('deadline_id')) {
      context.handle(
        _deadlineIdMeta,
        deadlineId.isAcceptableOrUnknown(data['deadline_id']!, _deadlineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deadlineIdMeta);
    }
    if (data.containsKey('days_before')) {
      context.handle(
        _daysBeforeMeta,
        daysBefore.isAcceptableOrUnknown(data['days_before']!, _daysBeforeMeta),
      );
    } else if (isInserting) {
      context.missing(_daysBeforeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {deadlineId, daysBefore},
  ];
  @override
  DeadlineReminderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeadlineReminderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      deadlineId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deadline_id'],
      )!,
      daysBefore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}days_before'],
      )!,
    );
  }

  @override
  $DeadlineRemindersTable createAlias(String alias) {
    return $DeadlineRemindersTable(attachedDatabase, alias);
  }
}

class DeadlineReminderRow extends DataClass
    implements Insertable<DeadlineReminderRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String deadlineId;

  /// Dias antes do vencimento.
  final int daysBefore;
  const DeadlineReminderRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.deadlineId,
    required this.daysBefore,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['deadline_id'] = Variable<String>(deadlineId);
    map['days_before'] = Variable<int>(daysBefore);
    return map;
  }

  DeadlineRemindersCompanion toCompanion(bool nullToAbsent) {
    return DeadlineRemindersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      deadlineId: Value(deadlineId),
      daysBefore: Value(daysBefore),
    );
  }

  factory DeadlineReminderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeadlineReminderRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      deadlineId: serializer.fromJson<String>(json['deadlineId']),
      daysBefore: serializer.fromJson<int>(json['daysBefore']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'deadlineId': serializer.toJson<String>(deadlineId),
      'daysBefore': serializer.toJson<int>(daysBefore),
    };
  }

  DeadlineReminderRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? deadlineId,
    int? daysBefore,
  }) => DeadlineReminderRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    deadlineId: deadlineId ?? this.deadlineId,
    daysBefore: daysBefore ?? this.daysBefore,
  );
  DeadlineReminderRow copyWithCompanion(DeadlineRemindersCompanion data) {
    return DeadlineReminderRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      deadlineId: data.deadlineId.present
          ? data.deadlineId.value
          : this.deadlineId,
      daysBefore: data.daysBefore.present
          ? data.daysBefore.value
          : this.daysBefore,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeadlineReminderRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deadlineId: $deadlineId, ')
          ..write('daysBefore: $daysBefore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, createdAt, updatedAt, deletedAt, deadlineId, daysBefore);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeadlineReminderRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.deadlineId == this.deadlineId &&
          other.daysBefore == this.daysBefore);
}

class DeadlineRemindersCompanion extends UpdateCompanion<DeadlineReminderRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> deadlineId;
  final Value<int> daysBefore;
  final Value<int> rowid;
  const DeadlineRemindersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.deadlineId = const Value.absent(),
    this.daysBefore = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeadlineRemindersCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String deadlineId,
    required int daysBefore,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       deadlineId = Value(deadlineId),
       daysBefore = Value(daysBefore);
  static Insertable<DeadlineReminderRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? deadlineId,
    Expression<int>? daysBefore,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (deadlineId != null) 'deadline_id': deadlineId,
      if (daysBefore != null) 'days_before': daysBefore,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeadlineRemindersCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? deadlineId,
    Value<int>? daysBefore,
    Value<int>? rowid,
  }) {
    return DeadlineRemindersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      deadlineId: deadlineId ?? this.deadlineId,
      daysBefore: daysBefore ?? this.daysBefore,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (deadlineId.present) {
      map['deadline_id'] = Variable<String>(deadlineId.value);
    }
    if (daysBefore.present) {
      map['days_before'] = Variable<int>(daysBefore.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeadlineRemindersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('deadlineId: $deadlineId, ')
          ..write('daysBefore: $daysBefore, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreatmentStationsTable extends TreatmentStations
    with TableInfo<$TreatmentStationsTable, TreatmentStationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreatmentStationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyIdMeta = const VerificationMeta(
    'companyId',
  );
  @override
  late final GeneratedColumn<String> companyId = GeneratedColumn<String>(
    'company_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES companies (id)',
    ),
  );
  static const VerificationMeta _contextMeta = const VerificationMeta(
    'context',
  );
  @override
  late final GeneratedColumn<String> context = GeneratedColumn<String>(
    'context',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    context,
    name,
    frequency,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treatment_stations';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreatmentStationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('company_id')) {
      context.handle(
        _companyIdMeta,
        companyId.isAcceptableOrUnknown(data['company_id']!, _companyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_companyIdMeta);
    }
    if (data.containsKey('context')) {
      context.handle(
        _contextMeta,
        this.context.isAcceptableOrUnknown(data['context']!, _contextMeta),
      );
    } else if (isInserting) {
      context.missing(_contextMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreatmentStationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreatmentStationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      companyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_id'],
      )!,
      context: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $TreatmentStationsTable createAlias(String alias) {
    return $TreatmentStationsTable(attachedDatabase, alias);
  }
}

class TreatmentStationRow extends DataClass
    implements Insertable<TreatmentStationRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String companyId;

  /// Tipo: `MeasurementContext.code` (`effluent` ou `water`).
  final String context;
  final String name;

  /// `MeasurementFrequency.code`; os parâmetros da estação repetem.
  final String frequency;
  final DateTime? archivedAt;
  const TreatmentStationRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.companyId,
    required this.context,
    required this.name,
    required this.frequency,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['company_id'] = Variable<String>(companyId);
    map['context'] = Variable<String>(context);
    map['name'] = Variable<String>(name);
    map['frequency'] = Variable<String>(frequency);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  TreatmentStationsCompanion toCompanion(bool nullToAbsent) {
    return TreatmentStationsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      companyId: Value(companyId),
      context: Value(context),
      name: Value(name),
      frequency: Value(frequency),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory TreatmentStationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreatmentStationRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      companyId: serializer.fromJson<String>(json['companyId']),
      context: serializer.fromJson<String>(json['context']),
      name: serializer.fromJson<String>(json['name']),
      frequency: serializer.fromJson<String>(json['frequency']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'companyId': serializer.toJson<String>(companyId),
      'context': serializer.toJson<String>(context),
      'name': serializer.toJson<String>(name),
      'frequency': serializer.toJson<String>(frequency),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  TreatmentStationRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? companyId,
    String? context,
    String? name,
    String? frequency,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => TreatmentStationRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    companyId: companyId ?? this.companyId,
    context: context ?? this.context,
    name: name ?? this.name,
    frequency: frequency ?? this.frequency,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  TreatmentStationRow copyWithCompanion(TreatmentStationsCompanion data) {
    return TreatmentStationRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      companyId: data.companyId.present ? data.companyId.value : this.companyId,
      context: data.context.present ? data.context.value : this.context,
      name: data.name.present ? data.name.value : this.name,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentStationRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('context: $context, ')
          ..write('name: $name, ')
          ..write('frequency: $frequency, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    context,
    name,
    frequency,
    archivedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreatmentStationRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.companyId == this.companyId &&
          other.context == this.context &&
          other.name == this.name &&
          other.frequency == this.frequency &&
          other.archivedAt == this.archivedAt);
}

class TreatmentStationsCompanion extends UpdateCompanion<TreatmentStationRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> companyId;
  final Value<String> context;
  final Value<String> name;
  final Value<String> frequency;
  final Value<DateTime?> archivedAt;
  final Value<int> rowid;
  const TreatmentStationsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.companyId = const Value.absent(),
    this.context = const Value.absent(),
    this.name = const Value.absent(),
    this.frequency = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TreatmentStationsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String companyId,
    required String context,
    required String name,
    required String frequency,
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       companyId = Value(companyId),
       context = Value(context),
       name = Value(name),
       frequency = Value(frequency);
  static Insertable<TreatmentStationRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? companyId,
    Expression<String>? context,
    Expression<String>? name,
    Expression<String>? frequency,
    Expression<DateTime>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (companyId != null) 'company_id': companyId,
      if (context != null) 'context': context,
      if (name != null) 'name': name,
      if (frequency != null) 'frequency': frequency,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TreatmentStationsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? companyId,
    Value<String>? context,
    Value<String>? name,
    Value<String>? frequency,
    Value<DateTime?>? archivedAt,
    Value<int>? rowid,
  }) {
    return TreatmentStationsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      companyId: companyId ?? this.companyId,
      context: context ?? this.context,
      name: name ?? this.name,
      frequency: frequency ?? this.frequency,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (companyId.present) {
      map['company_id'] = Variable<String>(companyId.value);
    }
    if (context.present) {
      map['context'] = Variable<String>(context.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentStationsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('context: $context, ')
          ..write('name: $name, ')
          ..write('frequency: $frequency, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TreatmentStationSchedulesTable extends TreatmentStationSchedules
    with
        TableInfo<
          $TreatmentStationSchedulesTable,
          TreatmentStationScheduleRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TreatmentStationSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stationIdMeta = const VerificationMeta(
    'stationId',
  );
  @override
  late final GeneratedColumn<String> stationId = GeneratedColumn<String>(
    'station_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES treatment_stations (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> startDate =
      GeneratedColumn<String>(
        'start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $TreatmentStationSchedulesTable.$converterstartDate,
      );
  static const VerificationMeta _weekdaysMeta = const VerificationMeta(
    'weekdays',
  );
  @override
  late final GeneratedColumn<int> weekdays = GeneratedColumn<int>(
    'weekdays',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    stationId,
    startDate,
    weekdays,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'treatment_station_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<TreatmentStationScheduleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('station_id')) {
      context.handle(
        _stationIdMeta,
        stationId.isAcceptableOrUnknown(data['station_id']!, _stationIdMeta),
      );
    } else if (isInserting) {
      context.missing(_stationIdMeta);
    }
    if (data.containsKey('weekdays')) {
      context.handle(
        _weekdaysMeta,
        weekdays.isAcceptableOrUnknown(data['weekdays']!, _weekdaysMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdaysMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TreatmentStationScheduleRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TreatmentStationScheduleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      stationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}station_id'],
      )!,
      startDate: $TreatmentStationSchedulesTable.$converterstartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}start_date'],
        )!,
      ),
      weekdays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays'],
      )!,
    );
  }

  @override
  $TreatmentStationSchedulesTable createAlias(String alias) {
    return $TreatmentStationSchedulesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterstartDate =
      const DateOnlyConverter();
}

class TreatmentStationScheduleRow extends DataClass
    implements Insertable<TreatmentStationScheduleRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String stationId;
  final DateTime startDate;

  /// `Weekdays.mask`.
  final int weekdays;
  const TreatmentStationScheduleRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.stationId,
    required this.startDate,
    required this.weekdays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['station_id'] = Variable<String>(stationId);
    {
      map['start_date'] = Variable<String>(
        $TreatmentStationSchedulesTable.$converterstartDate.toSql(startDate),
      );
    }
    map['weekdays'] = Variable<int>(weekdays);
    return map;
  }

  TreatmentStationSchedulesCompanion toCompanion(bool nullToAbsent) {
    return TreatmentStationSchedulesCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      stationId: Value(stationId),
      startDate: Value(startDate),
      weekdays: Value(weekdays),
    );
  }

  factory TreatmentStationScheduleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TreatmentStationScheduleRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      stationId: serializer.fromJson<String>(json['stationId']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      weekdays: serializer.fromJson<int>(json['weekdays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'stationId': serializer.toJson<String>(stationId),
      'startDate': serializer.toJson<DateTime>(startDate),
      'weekdays': serializer.toJson<int>(weekdays),
    };
  }

  TreatmentStationScheduleRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? stationId,
    DateTime? startDate,
    int? weekdays,
  }) => TreatmentStationScheduleRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    stationId: stationId ?? this.stationId,
    startDate: startDate ?? this.startDate,
    weekdays: weekdays ?? this.weekdays,
  );
  TreatmentStationScheduleRow copyWithCompanion(
    TreatmentStationSchedulesCompanion data,
  ) {
    return TreatmentStationScheduleRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      stationId: data.stationId.present ? data.stationId.value : this.stationId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      weekdays: data.weekdays.present ? data.weekdays.value : this.weekdays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentStationScheduleRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('stationId: $stationId, ')
          ..write('startDate: $startDate, ')
          ..write('weekdays: $weekdays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    stationId,
    startDate,
    weekdays,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TreatmentStationScheduleRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.stationId == this.stationId &&
          other.startDate == this.startDate &&
          other.weekdays == this.weekdays);
}

class TreatmentStationSchedulesCompanion
    extends UpdateCompanion<TreatmentStationScheduleRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> stationId;
  final Value<DateTime> startDate;
  final Value<int> weekdays;
  final Value<int> rowid;
  const TreatmentStationSchedulesCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.stationId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TreatmentStationSchedulesCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String stationId,
    required DateTime startDate,
    required int weekdays,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       stationId = Value(stationId),
       startDate = Value(startDate),
       weekdays = Value(weekdays);
  static Insertable<TreatmentStationScheduleRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? stationId,
    Expression<String>? startDate,
    Expression<int>? weekdays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (stationId != null) 'station_id': stationId,
      if (startDate != null) 'start_date': startDate,
      if (weekdays != null) 'weekdays': weekdays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TreatmentStationSchedulesCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? stationId,
    Value<DateTime>? startDate,
    Value<int>? weekdays,
    Value<int>? rowid,
  }) {
    return TreatmentStationSchedulesCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      stationId: stationId ?? this.stationId,
      startDate: startDate ?? this.startDate,
      weekdays: weekdays ?? this.weekdays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (stationId.present) {
      map['station_id'] = Variable<String>(stationId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(
        $TreatmentStationSchedulesTable.$converterstartDate.toSql(
          startDate.value,
        ),
      );
    }
    if (weekdays.present) {
      map['weekdays'] = Variable<int>(weekdays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TreatmentStationSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('stationId: $stationId, ')
          ..write('startDate: $startDate, ')
          ..write('weekdays: $weekdays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementParametersTable extends MeasurementParameters
    with TableInfo<$MeasurementParametersTable, MeasurementParameterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementParametersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyIdMeta = const VerificationMeta(
    'companyId',
  );
  @override
  late final GeneratedColumn<String> companyId = GeneratedColumn<String>(
    'company_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES companies (id)',
    ),
  );
  static const VerificationMeta _contextMeta = const VerificationMeta(
    'context',
  );
  @override
  late final GeneratedColumn<String> context = GeneratedColumn<String>(
    'context',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> startDate =
      GeneratedColumn<String>(
        'start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $MeasurementParametersTable.$converterstartDate,
      );
  static const VerificationMeta _limitMinMeta = const VerificationMeta(
    'limitMin',
  );
  @override
  late final GeneratedColumn<double> limitMin = GeneratedColumn<double>(
    'limit_min',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _limitMaxMeta = const VerificationMeta(
    'limitMax',
  );
  @override
  late final GeneratedColumn<double> limitMax = GeneratedColumn<double>(
    'limit_max',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wasteClassMeta = const VerificationMeta(
    'wasteClass',
  );
  @override
  late final GeneratedColumn<String> wasteClass = GeneratedColumn<String>(
    'waste_class',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stationIdMeta = const VerificationMeta(
    'stationId',
  );
  @override
  late final GeneratedColumn<String> stationId = GeneratedColumn<String>(
    'station_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES treatment_stations (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    context,
    name,
    unit,
    frequency,
    position,
    startDate,
    limitMin,
    limitMax,
    archivedAt,
    wasteClass,
    stationId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurement_parameters';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeasurementParameterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('company_id')) {
      context.handle(
        _companyIdMeta,
        companyId.isAcceptableOrUnknown(data['company_id']!, _companyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_companyIdMeta);
    }
    if (data.containsKey('context')) {
      context.handle(
        _contextMeta,
        this.context.isAcceptableOrUnknown(data['context']!, _contextMeta),
      );
    } else if (isInserting) {
      context.missing(_contextMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('limit_min')) {
      context.handle(
        _limitMinMeta,
        limitMin.isAcceptableOrUnknown(data['limit_min']!, _limitMinMeta),
      );
    }
    if (data.containsKey('limit_max')) {
      context.handle(
        _limitMaxMeta,
        limitMax.isAcceptableOrUnknown(data['limit_max']!, _limitMaxMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('waste_class')) {
      context.handle(
        _wasteClassMeta,
        wasteClass.isAcceptableOrUnknown(data['waste_class']!, _wasteClassMeta),
      );
    }
    if (data.containsKey('station_id')) {
      context.handle(
        _stationIdMeta,
        stationId.isAcceptableOrUnknown(data['station_id']!, _stationIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeasurementParameterRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeasurementParameterRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      companyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_id'],
      )!,
      context: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      startDate: $MeasurementParametersTable.$converterstartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}start_date'],
        )!,
      ),
      limitMin: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}limit_min'],
      ),
      limitMax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}limit_max'],
      ),
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
      wasteClass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}waste_class'],
      ),
      stationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}station_id'],
      ),
    );
  }

  @override
  $MeasurementParametersTable createAlias(String alias) {
    return $MeasurementParametersTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterstartDate =
      const DateOnlyConverter();
}

class MeasurementParameterRow extends DataClass
    implements Insertable<MeasurementParameterRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String companyId;

  /// `MeasurementContext.code`.
  final String context;
  final String name;
  final String? unit;

  /// `MeasurementFrequency.code`.
  final String frequency;
  final int position;
  final DateTime startDate;
  final double? limitMin;
  final double? limitMax;
  final DateTime? archivedAt;

  /// `WasteClass.code`; só no contexto `waste` (v4, task 016).
  final String? wasteClass;

  /// Estação do parâmetro; só nos contextos `effluent` e `water` (v5,
  /// task 017).
  final String? stationId;
  const MeasurementParameterRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.companyId,
    required this.context,
    required this.name,
    this.unit,
    required this.frequency,
    required this.position,
    required this.startDate,
    this.limitMin,
    this.limitMax,
    this.archivedAt,
    this.wasteClass,
    this.stationId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['company_id'] = Variable<String>(companyId);
    map['context'] = Variable<String>(context);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    map['frequency'] = Variable<String>(frequency);
    map['position'] = Variable<int>(position);
    {
      map['start_date'] = Variable<String>(
        $MeasurementParametersTable.$converterstartDate.toSql(startDate),
      );
    }
    if (!nullToAbsent || limitMin != null) {
      map['limit_min'] = Variable<double>(limitMin);
    }
    if (!nullToAbsent || limitMax != null) {
      map['limit_max'] = Variable<double>(limitMax);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    if (!nullToAbsent || wasteClass != null) {
      map['waste_class'] = Variable<String>(wasteClass);
    }
    if (!nullToAbsent || stationId != null) {
      map['station_id'] = Variable<String>(stationId);
    }
    return map;
  }

  MeasurementParametersCompanion toCompanion(bool nullToAbsent) {
    return MeasurementParametersCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      companyId: Value(companyId),
      context: Value(context),
      name: Value(name),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      frequency: Value(frequency),
      position: Value(position),
      startDate: Value(startDate),
      limitMin: limitMin == null && nullToAbsent
          ? const Value.absent()
          : Value(limitMin),
      limitMax: limitMax == null && nullToAbsent
          ? const Value.absent()
          : Value(limitMax),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      wasteClass: wasteClass == null && nullToAbsent
          ? const Value.absent()
          : Value(wasteClass),
      stationId: stationId == null && nullToAbsent
          ? const Value.absent()
          : Value(stationId),
    );
  }

  factory MeasurementParameterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeasurementParameterRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      companyId: serializer.fromJson<String>(json['companyId']),
      context: serializer.fromJson<String>(json['context']),
      name: serializer.fromJson<String>(json['name']),
      unit: serializer.fromJson<String?>(json['unit']),
      frequency: serializer.fromJson<String>(json['frequency']),
      position: serializer.fromJson<int>(json['position']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      limitMin: serializer.fromJson<double?>(json['limitMin']),
      limitMax: serializer.fromJson<double?>(json['limitMax']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      wasteClass: serializer.fromJson<String?>(json['wasteClass']),
      stationId: serializer.fromJson<String?>(json['stationId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'companyId': serializer.toJson<String>(companyId),
      'context': serializer.toJson<String>(context),
      'name': serializer.toJson<String>(name),
      'unit': serializer.toJson<String?>(unit),
      'frequency': serializer.toJson<String>(frequency),
      'position': serializer.toJson<int>(position),
      'startDate': serializer.toJson<DateTime>(startDate),
      'limitMin': serializer.toJson<double?>(limitMin),
      'limitMax': serializer.toJson<double?>(limitMax),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'wasteClass': serializer.toJson<String?>(wasteClass),
      'stationId': serializer.toJson<String?>(stationId),
    };
  }

  MeasurementParameterRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? companyId,
    String? context,
    String? name,
    Value<String?> unit = const Value.absent(),
    String? frequency,
    int? position,
    DateTime? startDate,
    Value<double?> limitMin = const Value.absent(),
    Value<double?> limitMax = const Value.absent(),
    Value<DateTime?> archivedAt = const Value.absent(),
    Value<String?> wasteClass = const Value.absent(),
    Value<String?> stationId = const Value.absent(),
  }) => MeasurementParameterRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    companyId: companyId ?? this.companyId,
    context: context ?? this.context,
    name: name ?? this.name,
    unit: unit.present ? unit.value : this.unit,
    frequency: frequency ?? this.frequency,
    position: position ?? this.position,
    startDate: startDate ?? this.startDate,
    limitMin: limitMin.present ? limitMin.value : this.limitMin,
    limitMax: limitMax.present ? limitMax.value : this.limitMax,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    wasteClass: wasteClass.present ? wasteClass.value : this.wasteClass,
    stationId: stationId.present ? stationId.value : this.stationId,
  );
  MeasurementParameterRow copyWithCompanion(
    MeasurementParametersCompanion data,
  ) {
    return MeasurementParameterRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      companyId: data.companyId.present ? data.companyId.value : this.companyId,
      context: data.context.present ? data.context.value : this.context,
      name: data.name.present ? data.name.value : this.name,
      unit: data.unit.present ? data.unit.value : this.unit,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      position: data.position.present ? data.position.value : this.position,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      limitMin: data.limitMin.present ? data.limitMin.value : this.limitMin,
      limitMax: data.limitMax.present ? data.limitMax.value : this.limitMax,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      wasteClass: data.wasteClass.present
          ? data.wasteClass.value
          : this.wasteClass,
      stationId: data.stationId.present ? data.stationId.value : this.stationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementParameterRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('context: $context, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('frequency: $frequency, ')
          ..write('position: $position, ')
          ..write('startDate: $startDate, ')
          ..write('limitMin: $limitMin, ')
          ..write('limitMax: $limitMax, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('wasteClass: $wasteClass, ')
          ..write('stationId: $stationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    context,
    name,
    unit,
    frequency,
    position,
    startDate,
    limitMin,
    limitMax,
    archivedAt,
    wasteClass,
    stationId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeasurementParameterRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.companyId == this.companyId &&
          other.context == this.context &&
          other.name == this.name &&
          other.unit == this.unit &&
          other.frequency == this.frequency &&
          other.position == this.position &&
          other.startDate == this.startDate &&
          other.limitMin == this.limitMin &&
          other.limitMax == this.limitMax &&
          other.archivedAt == this.archivedAt &&
          other.wasteClass == this.wasteClass &&
          other.stationId == this.stationId);
}

class MeasurementParametersCompanion
    extends UpdateCompanion<MeasurementParameterRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> companyId;
  final Value<String> context;
  final Value<String> name;
  final Value<String?> unit;
  final Value<String> frequency;
  final Value<int> position;
  final Value<DateTime> startDate;
  final Value<double?> limitMin;
  final Value<double?> limitMax;
  final Value<DateTime?> archivedAt;
  final Value<String?> wasteClass;
  final Value<String?> stationId;
  final Value<int> rowid;
  const MeasurementParametersCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.companyId = const Value.absent(),
    this.context = const Value.absent(),
    this.name = const Value.absent(),
    this.unit = const Value.absent(),
    this.frequency = const Value.absent(),
    this.position = const Value.absent(),
    this.startDate = const Value.absent(),
    this.limitMin = const Value.absent(),
    this.limitMax = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.wasteClass = const Value.absent(),
    this.stationId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementParametersCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String companyId,
    required String context,
    required String name,
    this.unit = const Value.absent(),
    required String frequency,
    required int position,
    required DateTime startDate,
    this.limitMin = const Value.absent(),
    this.limitMax = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.wasteClass = const Value.absent(),
    this.stationId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       companyId = Value(companyId),
       context = Value(context),
       name = Value(name),
       frequency = Value(frequency),
       position = Value(position),
       startDate = Value(startDate);
  static Insertable<MeasurementParameterRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? companyId,
    Expression<String>? context,
    Expression<String>? name,
    Expression<String>? unit,
    Expression<String>? frequency,
    Expression<int>? position,
    Expression<String>? startDate,
    Expression<double>? limitMin,
    Expression<double>? limitMax,
    Expression<DateTime>? archivedAt,
    Expression<String>? wasteClass,
    Expression<String>? stationId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (companyId != null) 'company_id': companyId,
      if (context != null) 'context': context,
      if (name != null) 'name': name,
      if (unit != null) 'unit': unit,
      if (frequency != null) 'frequency': frequency,
      if (position != null) 'position': position,
      if (startDate != null) 'start_date': startDate,
      if (limitMin != null) 'limit_min': limitMin,
      if (limitMax != null) 'limit_max': limitMax,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (wasteClass != null) 'waste_class': wasteClass,
      if (stationId != null) 'station_id': stationId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementParametersCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? companyId,
    Value<String>? context,
    Value<String>? name,
    Value<String?>? unit,
    Value<String>? frequency,
    Value<int>? position,
    Value<DateTime>? startDate,
    Value<double?>? limitMin,
    Value<double?>? limitMax,
    Value<DateTime?>? archivedAt,
    Value<String?>? wasteClass,
    Value<String?>? stationId,
    Value<int>? rowid,
  }) {
    return MeasurementParametersCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      companyId: companyId ?? this.companyId,
      context: context ?? this.context,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      frequency: frequency ?? this.frequency,
      position: position ?? this.position,
      startDate: startDate ?? this.startDate,
      limitMin: limitMin ?? this.limitMin,
      limitMax: limitMax ?? this.limitMax,
      archivedAt: archivedAt ?? this.archivedAt,
      wasteClass: wasteClass ?? this.wasteClass,
      stationId: stationId ?? this.stationId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (companyId.present) {
      map['company_id'] = Variable<String>(companyId.value);
    }
    if (context.present) {
      map['context'] = Variable<String>(context.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(
        $MeasurementParametersTable.$converterstartDate.toSql(startDate.value),
      );
    }
    if (limitMin.present) {
      map['limit_min'] = Variable<double>(limitMin.value);
    }
    if (limitMax.present) {
      map['limit_max'] = Variable<double>(limitMax.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (wasteClass.present) {
      map['waste_class'] = Variable<String>(wasteClass.value);
    }
    if (stationId.present) {
      map['station_id'] = Variable<String>(stationId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementParametersCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('context: $context, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('frequency: $frequency, ')
          ..write('position: $position, ')
          ..write('startDate: $startDate, ')
          ..write('limitMin: $limitMin, ')
          ..write('limitMax: $limitMax, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('wasteClass: $wasteClass, ')
          ..write('stationId: $stationId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MeasurementsTable extends Measurements
    with TableInfo<$MeasurementsTable, MeasurementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MeasurementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parameterIdMeta = const VerificationMeta(
    'parameterId',
  );
  @override
  late final GeneratedColumn<String> parameterId = GeneratedColumn<String>(
    'parameter_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES measurement_parameters (id)',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> periodStart =
      GeneratedColumn<String>(
        'period_start',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($MeasurementsTable.$converterperiodStart);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<double> value = GeneratedColumn<double>(
    'value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storedValueMeta = const VerificationMeta(
    'storedValue',
  );
  @override
  late final GeneratedColumn<double> storedValue = GeneratedColumn<double>(
    'stored_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    parameterId,
    periodStart,
    value,
    note,
    storedValue,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<MeasurementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('parameter_id')) {
      context.handle(
        _parameterIdMeta,
        parameterId.isAcceptableOrUnknown(
          data['parameter_id']!,
          _parameterIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parameterIdMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('stored_value')) {
      context.handle(
        _storedValueMeta,
        storedValue.isAcceptableOrUnknown(
          data['stored_value']!,
          _storedValueMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MeasurementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MeasurementRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      parameterId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parameter_id'],
      )!,
      periodStart: $MeasurementsTable.$converterperiodStart.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}period_start'],
        )!,
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}value'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      storedValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stored_value'],
      ),
    );
  }

  @override
  $MeasurementsTable createAlias(String alias) {
    return $MeasurementsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterperiodStart =
      const DateOnlyConverter();
}

class MeasurementRow extends DataClass implements Insertable<MeasurementRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String parameterId;

  /// Início do período (`MeasurementPeriod.start`).
  final DateTime periodStart;

  /// `null` = sem medição no período, com justificativa em [note].
  final double? value;
  final String? note;

  /// Quantidade armazenada; só no contexto `waste` (v4, task 016).
  final double? storedValue;
  const MeasurementRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.parameterId,
    required this.periodStart,
    this.value,
    this.note,
    this.storedValue,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['parameter_id'] = Variable<String>(parameterId);
    {
      map['period_start'] = Variable<String>(
        $MeasurementsTable.$converterperiodStart.toSql(periodStart),
      );
    }
    if (!nullToAbsent || value != null) {
      map['value'] = Variable<double>(value);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || storedValue != null) {
      map['stored_value'] = Variable<double>(storedValue);
    }
    return map;
  }

  MeasurementsCompanion toCompanion(bool nullToAbsent) {
    return MeasurementsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      parameterId: Value(parameterId),
      periodStart: Value(periodStart),
      value: value == null && nullToAbsent
          ? const Value.absent()
          : Value(value),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      storedValue: storedValue == null && nullToAbsent
          ? const Value.absent()
          : Value(storedValue),
    );
  }

  factory MeasurementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MeasurementRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      parameterId: serializer.fromJson<String>(json['parameterId']),
      periodStart: serializer.fromJson<DateTime>(json['periodStart']),
      value: serializer.fromJson<double?>(json['value']),
      note: serializer.fromJson<String?>(json['note']),
      storedValue: serializer.fromJson<double?>(json['storedValue']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'parameterId': serializer.toJson<String>(parameterId),
      'periodStart': serializer.toJson<DateTime>(periodStart),
      'value': serializer.toJson<double?>(value),
      'note': serializer.toJson<String?>(note),
      'storedValue': serializer.toJson<double?>(storedValue),
    };
  }

  MeasurementRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? parameterId,
    DateTime? periodStart,
    Value<double?> value = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<double?> storedValue = const Value.absent(),
  }) => MeasurementRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    parameterId: parameterId ?? this.parameterId,
    periodStart: periodStart ?? this.periodStart,
    value: value.present ? value.value : this.value,
    note: note.present ? note.value : this.note,
    storedValue: storedValue.present ? storedValue.value : this.storedValue,
  );
  MeasurementRow copyWithCompanion(MeasurementsCompanion data) {
    return MeasurementRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      parameterId: data.parameterId.present
          ? data.parameterId.value
          : this.parameterId,
      periodStart: data.periodStart.present
          ? data.periodStart.value
          : this.periodStart,
      value: data.value.present ? data.value.value : this.value,
      note: data.note.present ? data.note.value : this.note,
      storedValue: data.storedValue.present
          ? data.storedValue.value
          : this.storedValue,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('parameterId: $parameterId, ')
          ..write('periodStart: $periodStart, ')
          ..write('value: $value, ')
          ..write('note: $note, ')
          ..write('storedValue: $storedValue')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    parameterId,
    periodStart,
    value,
    note,
    storedValue,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MeasurementRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.parameterId == this.parameterId &&
          other.periodStart == this.periodStart &&
          other.value == this.value &&
          other.note == this.note &&
          other.storedValue == this.storedValue);
}

class MeasurementsCompanion extends UpdateCompanion<MeasurementRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> parameterId;
  final Value<DateTime> periodStart;
  final Value<double?> value;
  final Value<String?> note;
  final Value<double?> storedValue;
  final Value<int> rowid;
  const MeasurementsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.parameterId = const Value.absent(),
    this.periodStart = const Value.absent(),
    this.value = const Value.absent(),
    this.note = const Value.absent(),
    this.storedValue = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MeasurementsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String parameterId,
    required DateTime periodStart,
    this.value = const Value.absent(),
    this.note = const Value.absent(),
    this.storedValue = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       parameterId = Value(parameterId),
       periodStart = Value(periodStart);
  static Insertable<MeasurementRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? parameterId,
    Expression<String>? periodStart,
    Expression<double>? value,
    Expression<String>? note,
    Expression<double>? storedValue,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (parameterId != null) 'parameter_id': parameterId,
      if (periodStart != null) 'period_start': periodStart,
      if (value != null) 'value': value,
      if (note != null) 'note': note,
      if (storedValue != null) 'stored_value': storedValue,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MeasurementsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? parameterId,
    Value<DateTime>? periodStart,
    Value<double?>? value,
    Value<String?>? note,
    Value<double?>? storedValue,
    Value<int>? rowid,
  }) {
    return MeasurementsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      parameterId: parameterId ?? this.parameterId,
      periodStart: periodStart ?? this.periodStart,
      value: value ?? this.value,
      note: note ?? this.note,
      storedValue: storedValue ?? this.storedValue,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (parameterId.present) {
      map['parameter_id'] = Variable<String>(parameterId.value);
    }
    if (periodStart.present) {
      map['period_start'] = Variable<String>(
        $MeasurementsTable.$converterperiodStart.toSql(periodStart.value),
      );
    }
    if (value.present) {
      map['value'] = Variable<double>(value.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (storedValue.present) {
      map['stored_value'] = Variable<double>(storedValue.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MeasurementsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('parameterId: $parameterId, ')
          ..write('periodStart: $periodStart, ')
          ..write('value: $value, ')
          ..write('note: $note, ')
          ..write('storedValue: $storedValue, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ControlledProductsTable extends ControlledProducts
    with TableInfo<$ControlledProductsTable, ControlledProductRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ControlledProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _companyIdMeta = const VerificationMeta(
    'companyId',
  );
  @override
  late final GeneratedColumn<String> companyId = GeneratedColumn<String>(
    'company_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES companies (id)',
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
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorityMeta = const VerificationMeta(
    'authority',
  );
  @override
  late final GeneratedColumn<String> authority = GeneratedColumn<String>(
    'authority',
    aliasedName,
    false,
    check: () => authority.isIn(const ['federal_police', 'army']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    name,
    unit,
    authority,
    archivedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'controlled_products';
  @override
  VerificationContext validateIntegrity(
    Insertable<ControlledProductRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('company_id')) {
      context.handle(
        _companyIdMeta,
        companyId.isAcceptableOrUnknown(data['company_id']!, _companyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_companyIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('authority')) {
      context.handle(
        _authorityMeta,
        authority.isAcceptableOrUnknown(data['authority']!, _authorityMeta),
      );
    } else if (isInserting) {
      context.missing(_authorityMeta);
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ControlledProductRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ControlledProductRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      companyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      authority: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}authority'],
      )!,
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
    );
  }

  @override
  $ControlledProductsTable createAlias(String alias) {
    return $ControlledProductsTable(attachedDatabase, alias);
  }
}

class ControlledProductRow extends DataClass
    implements Insertable<ControlledProductRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String companyId;
  final String name;
  final String unit;
  final String authority;
  final DateTime? archivedAt;
  const ControlledProductRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.companyId,
    required this.name,
    required this.unit,
    required this.authority,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['company_id'] = Variable<String>(companyId);
    map['name'] = Variable<String>(name);
    map['unit'] = Variable<String>(unit);
    map['authority'] = Variable<String>(authority);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  ControlledProductsCompanion toCompanion(bool nullToAbsent) {
    return ControlledProductsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      companyId: Value(companyId),
      name: Value(name),
      unit: Value(unit),
      authority: Value(authority),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
    );
  }

  factory ControlledProductRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ControlledProductRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      companyId: serializer.fromJson<String>(json['companyId']),
      name: serializer.fromJson<String>(json['name']),
      unit: serializer.fromJson<String>(json['unit']),
      authority: serializer.fromJson<String>(json['authority']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'companyId': serializer.toJson<String>(companyId),
      'name': serializer.toJson<String>(name),
      'unit': serializer.toJson<String>(unit),
      'authority': serializer.toJson<String>(authority),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  ControlledProductRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? companyId,
    String? name,
    String? unit,
    String? authority,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => ControlledProductRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    companyId: companyId ?? this.companyId,
    name: name ?? this.name,
    unit: unit ?? this.unit,
    authority: authority ?? this.authority,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  ControlledProductRow copyWithCompanion(ControlledProductsCompanion data) {
    return ControlledProductRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      companyId: data.companyId.present ? data.companyId.value : this.companyId,
      name: data.name.present ? data.name.value : this.name,
      unit: data.unit.present ? data.unit.value : this.unit,
      authority: data.authority.present ? data.authority.value : this.authority,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ControlledProductRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('authority: $authority, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    companyId,
    name,
    unit,
    authority,
    archivedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlledProductRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.companyId == this.companyId &&
          other.name == this.name &&
          other.unit == this.unit &&
          other.authority == this.authority &&
          other.archivedAt == this.archivedAt);
}

class ControlledProductsCompanion
    extends UpdateCompanion<ControlledProductRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> companyId;
  final Value<String> name;
  final Value<String> unit;
  final Value<String> authority;
  final Value<DateTime?> archivedAt;
  final Value<int> rowid;
  const ControlledProductsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.companyId = const Value.absent(),
    this.name = const Value.absent(),
    this.unit = const Value.absent(),
    this.authority = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ControlledProductsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String companyId,
    required String name,
    required String unit,
    required String authority,
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       companyId = Value(companyId),
       name = Value(name),
       unit = Value(unit),
       authority = Value(authority);
  static Insertable<ControlledProductRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? companyId,
    Expression<String>? name,
    Expression<String>? unit,
    Expression<String>? authority,
    Expression<DateTime>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (companyId != null) 'company_id': companyId,
      if (name != null) 'name': name,
      if (unit != null) 'unit': unit,
      if (authority != null) 'authority': authority,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ControlledProductsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? companyId,
    Value<String>? name,
    Value<String>? unit,
    Value<String>? authority,
    Value<DateTime?>? archivedAt,
    Value<int>? rowid,
  }) {
    return ControlledProductsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      companyId: companyId ?? this.companyId,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      authority: authority ?? this.authority,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (companyId.present) {
      map['company_id'] = Variable<String>(companyId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (authority.present) {
      map['authority'] = Variable<String>(authority.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ControlledProductsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('companyId: $companyId, ')
          ..write('name: $name, ')
          ..write('unit: $unit, ')
          ..write('authority: $authority, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ControlledProductMovementsTable extends ControlledProductMovements
    with
        TableInfo<
          $ControlledProductMovementsTable,
          ControlledProductMovementRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ControlledProductMovementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<String> productId = GeneratedColumn<String>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES controlled_products (id)',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> date =
      GeneratedColumn<String>(
        'date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $ControlledProductMovementsTable.$converterdate,
      );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milliunitsMeta = const VerificationMeta(
    'milliunits',
  );
  @override
  late final GeneratedColumn<int> milliunits = GeneratedColumn<int>(
    'milliunits',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _invoiceNumberMeta = const VerificationMeta(
    'invoiceNumber',
  );
  @override
  late final GeneratedColumn<String> invoiceNumber = GeneratedColumn<String>(
    'invoice_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    createdAt,
    updatedAt,
    deletedAt,
    productId,
    type,
    date,
    position,
    milliunits,
    invoiceNumber,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'controlled_product_movements';
  @override
  VerificationContext validateIntegrity(
    Insertable<ControlledProductMovementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('milliunits')) {
      context.handle(
        _milliunitsMeta,
        milliunits.isAcceptableOrUnknown(data['milliunits']!, _milliunitsMeta),
      );
    } else if (isInserting) {
      context.missing(_milliunitsMeta);
    }
    if (data.containsKey('invoice_number')) {
      context.handle(
        _invoiceNumberMeta,
        invoiceNumber.isAcceptableOrUnknown(
          data['invoice_number']!,
          _invoiceNumberMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {productId, date, position},
  ];
  @override
  ControlledProductMovementRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ControlledProductMovementRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}product_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      date: $ControlledProductMovementsTable.$converterdate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}date'],
        )!,
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      milliunits: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}milliunits'],
      )!,
      invoiceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_number'],
      ),
    );
  }

  @override
  $ControlledProductMovementsTable createAlias(String alias) {
    return $ControlledProductMovementsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterdate =
      const DateOnlyConverter();
}

class ControlledProductMovementRow extends DataClass
    implements Insertable<ControlledProductMovementRow> {
  final String id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String productId;
  final String type;
  final DateTime date;
  final int position;
  final int milliunits;
  final String? invoiceNumber;
  const ControlledProductMovementRow({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.productId,
    required this.type,
    required this.date,
    required this.position,
    required this.milliunits,
    this.invoiceNumber,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['product_id'] = Variable<String>(productId);
    map['type'] = Variable<String>(type);
    {
      map['date'] = Variable<String>(
        $ControlledProductMovementsTable.$converterdate.toSql(date),
      );
    }
    map['position'] = Variable<int>(position);
    map['milliunits'] = Variable<int>(milliunits);
    if (!nullToAbsent || invoiceNumber != null) {
      map['invoice_number'] = Variable<String>(invoiceNumber);
    }
    return map;
  }

  ControlledProductMovementsCompanion toCompanion(bool nullToAbsent) {
    return ControlledProductMovementsCompanion(
      id: Value(id),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      productId: Value(productId),
      type: Value(type),
      date: Value(date),
      position: Value(position),
      milliunits: Value(milliunits),
      invoiceNumber: invoiceNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceNumber),
    );
  }

  factory ControlledProductMovementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ControlledProductMovementRow(
      id: serializer.fromJson<String>(json['id']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      productId: serializer.fromJson<String>(json['productId']),
      type: serializer.fromJson<String>(json['type']),
      date: serializer.fromJson<DateTime>(json['date']),
      position: serializer.fromJson<int>(json['position']),
      milliunits: serializer.fromJson<int>(json['milliunits']),
      invoiceNumber: serializer.fromJson<String?>(json['invoiceNumber']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'productId': serializer.toJson<String>(productId),
      'type': serializer.toJson<String>(type),
      'date': serializer.toJson<DateTime>(date),
      'position': serializer.toJson<int>(position),
      'milliunits': serializer.toJson<int>(milliunits),
      'invoiceNumber': serializer.toJson<String?>(invoiceNumber),
    };
  }

  ControlledProductMovementRow copyWith({
    String? id,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? productId,
    String? type,
    DateTime? date,
    int? position,
    int? milliunits,
    Value<String?> invoiceNumber = const Value.absent(),
  }) => ControlledProductMovementRow(
    id: id ?? this.id,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    productId: productId ?? this.productId,
    type: type ?? this.type,
    date: date ?? this.date,
    position: position ?? this.position,
    milliunits: milliunits ?? this.milliunits,
    invoiceNumber: invoiceNumber.present
        ? invoiceNumber.value
        : this.invoiceNumber,
  );
  ControlledProductMovementRow copyWithCompanion(
    ControlledProductMovementsCompanion data,
  ) {
    return ControlledProductMovementRow(
      id: data.id.present ? data.id.value : this.id,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      productId: data.productId.present ? data.productId.value : this.productId,
      type: data.type.present ? data.type.value : this.type,
      date: data.date.present ? data.date.value : this.date,
      position: data.position.present ? data.position.value : this.position,
      milliunits: data.milliunits.present
          ? data.milliunits.value
          : this.milliunits,
      invoiceNumber: data.invoiceNumber.present
          ? data.invoiceNumber.value
          : this.invoiceNumber,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ControlledProductMovementRow(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('productId: $productId, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('position: $position, ')
          ..write('milliunits: $milliunits, ')
          ..write('invoiceNumber: $invoiceNumber')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    createdAt,
    updatedAt,
    deletedAt,
    productId,
    type,
    date,
    position,
    milliunits,
    invoiceNumber,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ControlledProductMovementRow &&
          other.id == this.id &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.productId == this.productId &&
          other.type == this.type &&
          other.date == this.date &&
          other.position == this.position &&
          other.milliunits == this.milliunits &&
          other.invoiceNumber == this.invoiceNumber);
}

class ControlledProductMovementsCompanion
    extends UpdateCompanion<ControlledProductMovementRow> {
  final Value<String> id;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> productId;
  final Value<String> type;
  final Value<DateTime> date;
  final Value<int> position;
  final Value<int> milliunits;
  final Value<String?> invoiceNumber;
  final Value<int> rowid;
  const ControlledProductMovementsCompanion({
    this.id = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.productId = const Value.absent(),
    this.type = const Value.absent(),
    this.date = const Value.absent(),
    this.position = const Value.absent(),
    this.milliunits = const Value.absent(),
    this.invoiceNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ControlledProductMovementsCompanion.insert({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    required String productId,
    required String type,
    required DateTime date,
    required int position,
    required int milliunits,
    this.invoiceNumber = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt),
       productId = Value(productId),
       type = Value(type),
       date = Value(date),
       position = Value(position),
       milliunits = Value(milliunits);
  static Insertable<ControlledProductMovementRow> custom({
    Expression<String>? id,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? productId,
    Expression<String>? type,
    Expression<String>? date,
    Expression<int>? position,
    Expression<int>? milliunits,
    Expression<String>? invoiceNumber,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (productId != null) 'product_id': productId,
      if (type != null) 'type': type,
      if (date != null) 'date': date,
      if (position != null) 'position': position,
      if (milliunits != null) 'milliunits': milliunits,
      if (invoiceNumber != null) 'invoice_number': invoiceNumber,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ControlledProductMovementsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? productId,
    Value<String>? type,
    Value<DateTime>? date,
    Value<int>? position,
    Value<int>? milliunits,
    Value<String?>? invoiceNumber,
    Value<int>? rowid,
  }) {
    return ControlledProductMovementsCompanion(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      productId: productId ?? this.productId,
      type: type ?? this.type,
      date: date ?? this.date,
      position: position ?? this.position,
      milliunits: milliunits ?? this.milliunits,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<String>(productId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(
        $ControlledProductMovementsTable.$converterdate.toSql(date.value),
      );
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (milliunits.present) {
      map['milliunits'] = Variable<int>(milliunits.value);
    }
    if (invoiceNumber.present) {
      map['invoice_number'] = Variable<String>(invoiceNumber.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ControlledProductMovementsCompanion(')
          ..write('id: $id, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('productId: $productId, ')
          ..write('type: $type, ')
          ..write('date: $date, ')
          ..write('position: $position, ')
          ..write('milliunits: $milliunits, ')
          ..write('invoiceNumber: $invoiceNumber, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CompaniesTable companies = $CompaniesTable(this);
  late final $CompanyModulesTable companyModules = $CompanyModulesTable(this);
  late final $CompanyAuthoritiesTable companyAuthorities =
      $CompanyAuthoritiesTable(this);
  late final $DeadlinesTable deadlines = $DeadlinesTable(this);
  late final $DeadlineRemindersTable deadlineReminders =
      $DeadlineRemindersTable(this);
  late final $TreatmentStationsTable treatmentStations =
      $TreatmentStationsTable(this);
  late final $TreatmentStationSchedulesTable treatmentStationSchedules =
      $TreatmentStationSchedulesTable(this);
  late final $MeasurementParametersTable measurementParameters =
      $MeasurementParametersTable(this);
  late final $MeasurementsTable measurements = $MeasurementsTable(this);
  late final $ControlledProductsTable controlledProducts =
      $ControlledProductsTable(this);
  late final $ControlledProductMovementsTable controlledProductMovements =
      $ControlledProductMovementsTable(this);
  late final Index companiesCnpjActive = Index(
    'companies_cnpj_active',
    'CREATE UNIQUE INDEX companies_cnpj_active ON companies (cnpj) WHERE cnpj IS NOT NULL AND deleted_at IS NULL',
  );
  late final Index deadlinesCompanyDue = Index(
    'deadlines_company_due',
    'CREATE INDEX deadlines_company_due ON deadlines (company_id, due_date) WHERE deleted_at IS NULL',
  );
  late final Index deadlinesStatusDue = Index(
    'deadlines_status_due',
    'CREATE INDEX deadlines_status_due ON deadlines (status, due_date) WHERE deleted_at IS NULL',
  );
  late final Index deadlinesPreviousLive = Index(
    'deadlines_previous_live',
    'CREATE UNIQUE INDEX deadlines_previous_live ON deadlines (previous_deadline_id) WHERE previous_deadline_id IS NOT NULL AND deleted_at IS NULL',
  );
  late final Index treatmentStationsCompany = Index(
    'treatment_stations_company',
    'CREATE INDEX treatment_stations_company ON treatment_stations (company_id, context) WHERE deleted_at IS NULL',
  );
  late final Index treatmentStationSchedulesStationStart = Index(
    'treatment_station_schedules_station_start',
    'CREATE UNIQUE INDEX treatment_station_schedules_station_start ON treatment_station_schedules (station_id, start_date) WHERE deleted_at IS NULL',
  );
  late final Index measurementParametersCompanyContext = Index(
    'measurement_parameters_company_context',
    'CREATE INDEX measurement_parameters_company_context ON measurement_parameters (company_id, context, position) WHERE deleted_at IS NULL',
  );
  late final Index measurementsParameterPeriodLive = Index(
    'measurements_parameter_period_live',
    'CREATE UNIQUE INDEX measurements_parameter_period_live ON measurements (parameter_id, period_start) WHERE deleted_at IS NULL',
  );
  late final Index controlledProductsCompany = Index(
    'controlled_products_company',
    'CREATE INDEX controlled_products_company ON controlled_products (company_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    companies,
    companyModules,
    companyAuthorities,
    deadlines,
    deadlineReminders,
    treatmentStations,
    treatmentStationSchedules,
    measurementParameters,
    measurements,
    controlledProducts,
    controlledProductMovements,
    companiesCnpjActive,
    deadlinesCompanyDue,
    deadlinesStatusDue,
    deadlinesPreviousLive,
    treatmentStationsCompany,
    treatmentStationSchedulesStationStart,
    measurementParametersCompanyContext,
    measurementsParameterPeriodLive,
    controlledProductsCompany,
  ];
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$CompaniesTableCreateCompanionBuilder = CompaniesCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String legalName,
  Value<String?> tradeName,
  Value<String?> cnpj,
  Value<String?> stateRegistration,
  Value<String?> addressStreet,
  Value<String?> addressNumber,
  Value<String?> addressComplement,
  Value<String?> addressDistrict,
  Value<String?> addressCity,
  Value<String?> addressState,
  Value<String?> addressPostalCode,
  Value<String?> phone,
  Value<String?> email,
  Value<String?> legalRepName,
  Value<String?> legalRepCpf,
  Value<String?> legalRepPhone,
  Value<String?> legalRepEmail,
  Value<DateTime?> archivedAt,
  Value<int> rowid,
});
typedef $$CompaniesTableUpdateCompanionBuilder = CompaniesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> legalName,
  Value<String?> tradeName,
  Value<String?> cnpj,
  Value<String?> stateRegistration,
  Value<String?> addressStreet,
  Value<String?> addressNumber,
  Value<String?> addressComplement,
  Value<String?> addressDistrict,
  Value<String?> addressCity,
  Value<String?> addressState,
  Value<String?> addressPostalCode,
  Value<String?> phone,
  Value<String?> email,
  Value<String?> legalRepName,
  Value<String?> legalRepCpf,
  Value<String?> legalRepPhone,
  Value<String?> legalRepEmail,
  Value<DateTime?> archivedAt,
  Value<int> rowid,
});

final class $$CompaniesTableReferences
    extends BaseReferences<_$AppDatabase, $CompaniesTable, CompanyRow> {
  $$CompaniesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CompanyModulesTable, List<CompanyModuleRow>>
  _companyModulesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.companyModules,
    aliasName: 'companies__id__company_modules__company_id',
  );

  $$CompanyModulesTableProcessedTableManager get companyModulesRefs {
    final manager = $$CompanyModulesTableTableManager(
      $_db,
      $_db.companyModules,
    ).filter((f) => f.companyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_companyModulesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $CompanyAuthoritiesTable,
    List<CompanyAuthorityRow>
  >
  _companyAuthoritiesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.companyAuthorities,
        aliasName: 'companies__id__company_authorities__company_id',
      );

  $$CompanyAuthoritiesTableProcessedTableManager get companyAuthoritiesRefs {
    final manager = $$CompanyAuthoritiesTableTableManager(
      $_db,
      $_db.companyAuthorities,
    ).filter((f) => f.companyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _companyAuthoritiesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DeadlinesTable, List<DeadlineRow>>
  _deadlinesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.deadlines,
    aliasName: 'companies__id__deadlines__company_id',
  );

  $$DeadlinesTableProcessedTableManager get deadlinesRefs {
    final manager = $$DeadlinesTableTableManager(
      $_db,
      $_db.deadlines,
    ).filter((f) => f.companyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_deadlinesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TreatmentStationsTable, List<TreatmentStationRow>>
  _treatmentStationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.treatmentStations,
        aliasName: 'companies__id__treatment_stations__company_id',
      );

  $$TreatmentStationsTableProcessedTableManager get treatmentStationsRefs {
    final manager = $$TreatmentStationsTableTableManager(
      $_db,
      $_db.treatmentStations,
    ).filter((f) => f.companyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _treatmentStationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MeasurementParametersTable,
    List<MeasurementParameterRow>
  >
  _measurementParametersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.measurementParameters,
        aliasName: 'companies__id__measurement_parameters__company_id',
      );

  $$MeasurementParametersTableProcessedTableManager
  get measurementParametersRefs {
    final manager = $$MeasurementParametersTableTableManager(
      $_db,
      $_db.measurementParameters,
    ).filter((f) => f.companyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _measurementParametersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ControlledProductsTable,
    List<ControlledProductRow>
  >
  _controlledProductsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.controlledProducts,
        aliasName: 'companies__id__controlled_products__company_id',
      );

  $$ControlledProductsTableProcessedTableManager get controlledProductsRefs {
    final manager = $$ControlledProductsTableTableManager(
      $_db,
      $_db.controlledProducts,
    ).filter((f) => f.companyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _controlledProductsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CompaniesTableFilterComposer
    extends Composer<_$AppDatabase, $CompaniesTable> {
  $$CompaniesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalName => $composableBuilder(
    column: $table.legalName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tradeName => $composableBuilder(
    column: $table.tradeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cnpj => $composableBuilder(
    column: $table.cnpj,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateRegistration => $composableBuilder(
    column: $table.stateRegistration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressStreet => $composableBuilder(
    column: $table.addressStreet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressNumber => $composableBuilder(
    column: $table.addressNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressComplement => $composableBuilder(
    column: $table.addressComplement,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressDistrict => $composableBuilder(
    column: $table.addressDistrict,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressCity => $composableBuilder(
    column: $table.addressCity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressState => $composableBuilder(
    column: $table.addressState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addressPostalCode => $composableBuilder(
    column: $table.addressPostalCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalRepName => $composableBuilder(
    column: $table.legalRepName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalRepCpf => $composableBuilder(
    column: $table.legalRepCpf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalRepPhone => $composableBuilder(
    column: $table.legalRepPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get legalRepEmail => $composableBuilder(
    column: $table.legalRepEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> companyModulesRefs(
    Expression<bool> Function($$CompanyModulesTableFilterComposer f) f,
  ) {
    final $$CompanyModulesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.companyModules,
      getReferencedColumn: (t) => t.companyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompanyModulesTableFilterComposer(
            $db: $db,
            $table: $db.companyModules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> companyAuthoritiesRefs(
    Expression<bool> Function($$CompanyAuthoritiesTableFilterComposer f) f,
  ) {
    final $$CompanyAuthoritiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.companyAuthorities,
      getReferencedColumn: (t) => t.companyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompanyAuthoritiesTableFilterComposer(
            $db: $db,
            $table: $db.companyAuthorities,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> deadlinesRefs(
    Expression<bool> Function($$DeadlinesTableFilterComposer f) f,
  ) {
    final $$DeadlinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.companyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableFilterComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> treatmentStationsRefs(
    Expression<bool> Function($$TreatmentStationsTableFilterComposer f) f,
  ) {
    final $$TreatmentStationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.treatmentStations,
      getReferencedColumn: (t) => t.companyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreatmentStationsTableFilterComposer(
            $db: $db,
            $table: $db.treatmentStations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> measurementParametersRefs(
    Expression<bool> Function($$MeasurementParametersTableFilterComposer f) f,
  ) {
    final $$MeasurementParametersTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.measurementParameters,
          getReferencedColumn: (t) => t.companyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementParametersTableFilterComposer(
                $db: $db,
                $table: $db.measurementParameters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> controlledProductsRefs(
    Expression<bool> Function($$ControlledProductsTableFilterComposer f) f,
  ) {
    final $$ControlledProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.controlledProducts,
      getReferencedColumn: (t) => t.companyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ControlledProductsTableFilterComposer(
            $db: $db,
            $table: $db.controlledProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legalName => $composableBuilder(
    column: $table.legalName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tradeName => $composableBuilder(
    column: $table.tradeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cnpj => $composableBuilder(
    column: $table.cnpj,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateRegistration => $composableBuilder(
    column: $table.stateRegistration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressStreet => $composableBuilder(
    column: $table.addressStreet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressNumber => $composableBuilder(
    column: $table.addressNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressComplement => $composableBuilder(
    column: $table.addressComplement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressDistrict => $composableBuilder(
    column: $table.addressDistrict,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressCity => $composableBuilder(
    column: $table.addressCity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressState => $composableBuilder(
    column: $table.addressState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addressPostalCode => $composableBuilder(
    column: $table.addressPostalCode,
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

  ColumnOrderings<String> get legalRepName => $composableBuilder(
    column: $table.legalRepName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legalRepCpf => $composableBuilder(
    column: $table.legalRepCpf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legalRepPhone => $composableBuilder(
    column: $table.legalRepPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get legalRepEmail => $composableBuilder(
    column: $table.legalRepEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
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
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get legalName =>
      $composableBuilder(column: $table.legalName, builder: (column) => column);

  GeneratedColumn<String> get tradeName =>
      $composableBuilder(column: $table.tradeName, builder: (column) => column);

  GeneratedColumn<String> get cnpj =>
      $composableBuilder(column: $table.cnpj, builder: (column) => column);

  GeneratedColumn<String> get stateRegistration => $composableBuilder(
    column: $table.stateRegistration,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressStreet => $composableBuilder(
    column: $table.addressStreet,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressNumber => $composableBuilder(
    column: $table.addressNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressComplement => $composableBuilder(
    column: $table.addressComplement,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressDistrict => $composableBuilder(
    column: $table.addressDistrict,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressCity => $composableBuilder(
    column: $table.addressCity,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressState => $composableBuilder(
    column: $table.addressState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get addressPostalCode => $composableBuilder(
    column: $table.addressPostalCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get legalRepName => $composableBuilder(
    column: $table.legalRepName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get legalRepCpf => $composableBuilder(
    column: $table.legalRepCpf,
    builder: (column) => column,
  );

  GeneratedColumn<String> get legalRepPhone => $composableBuilder(
    column: $table.legalRepPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get legalRepEmail => $composableBuilder(
    column: $table.legalRepEmail,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  Expression<T> companyModulesRefs<T extends Object>(
    Expression<T> Function($$CompanyModulesTableAnnotationComposer a) f,
  ) {
    final $$CompanyModulesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.companyModules,
      getReferencedColumn: (t) => t.companyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompanyModulesTableAnnotationComposer(
            $db: $db,
            $table: $db.companyModules,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> companyAuthoritiesRefs<T extends Object>(
    Expression<T> Function($$CompanyAuthoritiesTableAnnotationComposer a) f,
  ) {
    final $$CompanyAuthoritiesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.companyAuthorities,
          getReferencedColumn: (t) => t.companyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$CompanyAuthoritiesTableAnnotationComposer(
                $db: $db,
                $table: $db.companyAuthorities,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> deadlinesRefs<T extends Object>(
    Expression<T> Function($$DeadlinesTableAnnotationComposer a) f,
  ) {
    final $$DeadlinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.companyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableAnnotationComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> treatmentStationsRefs<T extends Object>(
    Expression<T> Function($$TreatmentStationsTableAnnotationComposer a) f,
  ) {
    final $$TreatmentStationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.treatmentStations,
          getReferencedColumn: (t) => t.companyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TreatmentStationsTableAnnotationComposer(
                $db: $db,
                $table: $db.treatmentStations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> measurementParametersRefs<T extends Object>(
    Expression<T> Function($$MeasurementParametersTableAnnotationComposer a) f,
  ) {
    final $$MeasurementParametersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.measurementParameters,
          getReferencedColumn: (t) => t.companyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementParametersTableAnnotationComposer(
                $db: $db,
                $table: $db.measurementParameters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> controlledProductsRefs<T extends Object>(
    Expression<T> Function($$ControlledProductsTableAnnotationComposer a) f,
  ) {
    final $$ControlledProductsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.controlledProducts,
          getReferencedColumn: (t) => t.companyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ControlledProductsTableAnnotationComposer(
                $db: $db,
                $table: $db.controlledProducts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$CompaniesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompaniesTable,
          CompanyRow,
          $$CompaniesTableFilterComposer,
          $$CompaniesTableOrderingComposer,
          $$CompaniesTableAnnotationComposer,
          $$CompaniesTableCreateCompanionBuilder,
          $$CompaniesTableUpdateCompanionBuilder,
          (CompanyRow, $$CompaniesTableReferences),
          CompanyRow,
          PrefetchHooks Function({
            bool companyModulesRefs,
            bool companyAuthoritiesRefs,
            bool deadlinesRefs,
            bool treatmentStationsRefs,
            bool measurementParametersRefs,
            bool controlledProductsRefs,
          })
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
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> legalName = const Value.absent(),
                Value<String?> tradeName = const Value.absent(),
                Value<String?> cnpj = const Value.absent(),
                Value<String?> stateRegistration = const Value.absent(),
                Value<String?> addressStreet = const Value.absent(),
                Value<String?> addressNumber = const Value.absent(),
                Value<String?> addressComplement = const Value.absent(),
                Value<String?> addressDistrict = const Value.absent(),
                Value<String?> addressCity = const Value.absent(),
                Value<String?> addressState = const Value.absent(),
                Value<String?> addressPostalCode = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> legalRepName = const Value.absent(),
                Value<String?> legalRepCpf = const Value.absent(),
                Value<String?> legalRepPhone = const Value.absent(),
                Value<String?> legalRepEmail = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompaniesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                legalName: legalName,
                tradeName: tradeName,
                cnpj: cnpj,
                stateRegistration: stateRegistration,
                addressStreet: addressStreet,
                addressNumber: addressNumber,
                addressComplement: addressComplement,
                addressDistrict: addressDistrict,
                addressCity: addressCity,
                addressState: addressState,
                addressPostalCode: addressPostalCode,
                phone: phone,
                email: email,
                legalRepName: legalRepName,
                legalRepCpf: legalRepCpf,
                legalRepPhone: legalRepPhone,
                legalRepEmail: legalRepEmail,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String legalName,
                Value<String?> tradeName = const Value.absent(),
                Value<String?> cnpj = const Value.absent(),
                Value<String?> stateRegistration = const Value.absent(),
                Value<String?> addressStreet = const Value.absent(),
                Value<String?> addressNumber = const Value.absent(),
                Value<String?> addressComplement = const Value.absent(),
                Value<String?> addressDistrict = const Value.absent(),
                Value<String?> addressCity = const Value.absent(),
                Value<String?> addressState = const Value.absent(),
                Value<String?> addressPostalCode = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> legalRepName = const Value.absent(),
                Value<String?> legalRepCpf = const Value.absent(),
                Value<String?> legalRepPhone = const Value.absent(),
                Value<String?> legalRepEmail = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompaniesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                legalName: legalName,
                tradeName: tradeName,
                cnpj: cnpj,
                stateRegistration: stateRegistration,
                addressStreet: addressStreet,
                addressNumber: addressNumber,
                addressComplement: addressComplement,
                addressDistrict: addressDistrict,
                addressCity: addressCity,
                addressState: addressState,
                addressPostalCode: addressPostalCode,
                phone: phone,
                email: email,
                legalRepName: legalRepName,
                legalRepCpf: legalRepCpf,
                legalRepPhone: legalRepPhone,
                legalRepEmail: legalRepEmail,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CompaniesTable, CompanyRow>(table),
                  $$CompaniesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                companyModulesRefs = false,
                companyAuthoritiesRefs = false,
                deadlinesRefs = false,
                treatmentStationsRefs = false,
                measurementParametersRefs = false,
                controlledProductsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (companyModulesRefs) db.companyModules,
                    if (companyAuthoritiesRefs) db.companyAuthorities,
                    if (deadlinesRefs) db.deadlines,
                    if (treatmentStationsRefs) db.treatmentStations,
                    if (measurementParametersRefs) db.measurementParameters,
                    if (controlledProductsRefs) db.controlledProducts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (companyModulesRefs)
                        await $_getPrefetchedData<
                          CompanyRow,
                          $CompaniesTable,
                          CompanyModuleRow
                        >(
                          currentTable: table,
                          referencedTable: $$CompaniesTableReferences
                              ._companyModulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CompaniesTableReferences(
                                db,
                                table,
                                p0,
                              ).companyModulesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.companyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (companyAuthoritiesRefs)
                        await $_getPrefetchedData<
                          CompanyRow,
                          $CompaniesTable,
                          CompanyAuthorityRow
                        >(
                          currentTable: table,
                          referencedTable: $$CompaniesTableReferences
                              ._companyAuthoritiesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CompaniesTableReferences(
                                db,
                                table,
                                p0,
                              ).companyAuthoritiesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.companyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (deadlinesRefs)
                        await $_getPrefetchedData<
                          CompanyRow,
                          $CompaniesTable,
                          DeadlineRow
                        >(
                          currentTable: table,
                          referencedTable: $$CompaniesTableReferences
                              ._deadlinesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CompaniesTableReferences(
                                db,
                                table,
                                p0,
                              ).deadlinesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.companyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (treatmentStationsRefs)
                        await $_getPrefetchedData<
                          CompanyRow,
                          $CompaniesTable,
                          TreatmentStationRow
                        >(
                          currentTable: table,
                          referencedTable: $$CompaniesTableReferences
                              ._treatmentStationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CompaniesTableReferences(
                                db,
                                table,
                                p0,
                              ).treatmentStationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.companyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (measurementParametersRefs)
                        await $_getPrefetchedData<
                          CompanyRow,
                          $CompaniesTable,
                          MeasurementParameterRow
                        >(
                          currentTable: table,
                          referencedTable: $$CompaniesTableReferences
                              ._measurementParametersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CompaniesTableReferences(
                                db,
                                table,
                                p0,
                              ).measurementParametersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.companyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (controlledProductsRefs)
                        await $_getPrefetchedData<
                          CompanyRow,
                          $CompaniesTable,
                          ControlledProductRow
                        >(
                          currentTable: table,
                          referencedTable: $$CompaniesTableReferences
                              ._controlledProductsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CompaniesTableReferences(
                                db,
                                table,
                                p0,
                              ).controlledProductsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.companyId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CompaniesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompaniesTable,
      CompanyRow,
      $$CompaniesTableFilterComposer,
      $$CompaniesTableOrderingComposer,
      $$CompaniesTableAnnotationComposer,
      $$CompaniesTableCreateCompanionBuilder,
      $$CompaniesTableUpdateCompanionBuilder,
      (CompanyRow, $$CompaniesTableReferences),
      CompanyRow,
      PrefetchHooks Function({
        bool companyModulesRefs,
        bool companyAuthoritiesRefs,
        bool deadlinesRefs,
        bool treatmentStationsRefs,
        bool measurementParametersRefs,
        bool controlledProductsRefs,
      })
    >;
typedef $$CompanyModulesTableCreateCompanionBuilder =
    CompanyModulesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String companyId,
      required String moduleType,
      required bool enabled,
      Value<int> rowid,
    });
typedef $$CompanyModulesTableUpdateCompanionBuilder =
    CompanyModulesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> companyId,
      Value<String> moduleType,
      Value<bool> enabled,
      Value<int> rowid,
    });

final class $$CompanyModulesTableReferences
    extends
        BaseReferences<_$AppDatabase, $CompanyModulesTable, CompanyModuleRow> {
  $$CompanyModulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CompaniesTable _companyIdTable(_$AppDatabase db) =>
      db.companies.createAlias('company_modules__company_id__companies__id');

  $$CompaniesTableProcessedTableManager get companyId {
    final $_column = $_itemColumn<String>('company_id')!;

    final manager = $$CompaniesTableTableManager(
      $_db,
      $_db.companies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_companyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CompanyModulesTableFilterComposer
    extends Composer<_$AppDatabase, $CompanyModulesTable> {
  $$CompanyModulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get moduleType => $composableBuilder(
    column: $table.moduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  $$CompaniesTableFilterComposer get companyId {
    final $$CompaniesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableFilterComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompanyModulesTableOrderingComposer
    extends Composer<_$AppDatabase, $CompanyModulesTable> {
  $$CompanyModulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get moduleType => $composableBuilder(
    column: $table.moduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$CompaniesTableOrderingComposer get companyId {
    final $$CompaniesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableOrderingComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompanyModulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompanyModulesTable> {
  $$CompanyModulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get moduleType => $composableBuilder(
    column: $table.moduleType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  $$CompaniesTableAnnotationComposer get companyId {
    final $$CompaniesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableAnnotationComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompanyModulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompanyModulesTable,
          CompanyModuleRow,
          $$CompanyModulesTableFilterComposer,
          $$CompanyModulesTableOrderingComposer,
          $$CompanyModulesTableAnnotationComposer,
          $$CompanyModulesTableCreateCompanionBuilder,
          $$CompanyModulesTableUpdateCompanionBuilder,
          (CompanyModuleRow, $$CompanyModulesTableReferences),
          CompanyModuleRow,
          PrefetchHooks Function({bool companyId})
        > {
  $$CompanyModulesTableTableManager(
    _$AppDatabase db,
    $CompanyModulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompanyModulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompanyModulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompanyModulesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> companyId = const Value.absent(),
                Value<String> moduleType = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompanyModulesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                moduleType: moduleType,
                enabled: enabled,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String companyId,
                required String moduleType,
                required bool enabled,
                Value<int> rowid = const Value.absent(),
              }) => CompanyModulesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                moduleType: moduleType,
                enabled: enabled,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CompanyModulesTable, CompanyModuleRow>(table),
                  $$CompanyModulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({companyId = false}) {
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
                    if (companyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.companyId,
                        referencedTable: $$CompanyModulesTableReferences
                            ._companyIdTable(db),
                        referencedColumn: $$CompanyModulesTableReferences
                            ._companyIdTable(db)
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

typedef $$CompanyModulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompanyModulesTable,
      CompanyModuleRow,
      $$CompanyModulesTableFilterComposer,
      $$CompanyModulesTableOrderingComposer,
      $$CompanyModulesTableAnnotationComposer,
      $$CompanyModulesTableCreateCompanionBuilder,
      $$CompanyModulesTableUpdateCompanionBuilder,
      (CompanyModuleRow, $$CompanyModulesTableReferences),
      CompanyModuleRow,
      PrefetchHooks Function({bool companyId})
    >;
typedef $$CompanyAuthoritiesTableCreateCompanionBuilder =
    CompanyAuthoritiesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String companyId,
      required String authority,
      required String status,
      Value<String?> registrationNumber,
      Value<DateTime?> validUntil,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$CompanyAuthoritiesTableUpdateCompanionBuilder =
    CompanyAuthoritiesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> companyId,
      Value<String> authority,
      Value<String> status,
      Value<String?> registrationNumber,
      Value<DateTime?> validUntil,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$CompanyAuthoritiesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CompanyAuthoritiesTable,
          CompanyAuthorityRow
        > {
  $$CompanyAuthoritiesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CompaniesTable _companyIdTable(_$AppDatabase db) => db.companies
      .createAlias('company_authorities__company_id__companies__id');

  $$CompaniesTableProcessedTableManager get companyId {
    final $_column = $_itemColumn<String>('company_id')!;

    final manager = $$CompaniesTableTableManager(
      $_db,
      $_db.companies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_companyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CompanyAuthoritiesTableFilterComposer
    extends Composer<_$AppDatabase, $CompanyAuthoritiesTable> {
  $$CompanyAuthoritiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get validUntil =>
      $composableBuilder(
        column: $table.validUntil,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$CompaniesTableFilterComposer get companyId {
    final $$CompaniesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableFilterComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompanyAuthoritiesTableOrderingComposer
    extends Composer<_$AppDatabase, $CompanyAuthoritiesTable> {
  $$CompanyAuthoritiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get validUntil => $composableBuilder(
    column: $table.validUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$CompaniesTableOrderingComposer get companyId {
    final $$CompaniesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableOrderingComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompanyAuthoritiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CompanyAuthoritiesTable> {
  $$CompanyAuthoritiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get authority =>
      $composableBuilder(column: $table.authority, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get registrationNumber => $composableBuilder(
    column: $table.registrationNumber,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DateTime?, String> get validUntil =>
      $composableBuilder(
        column: $table.validUntil,
        builder: (column) => column,
      );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$CompaniesTableAnnotationComposer get companyId {
    final $$CompaniesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableAnnotationComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CompanyAuthoritiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CompanyAuthoritiesTable,
          CompanyAuthorityRow,
          $$CompanyAuthoritiesTableFilterComposer,
          $$CompanyAuthoritiesTableOrderingComposer,
          $$CompanyAuthoritiesTableAnnotationComposer,
          $$CompanyAuthoritiesTableCreateCompanionBuilder,
          $$CompanyAuthoritiesTableUpdateCompanionBuilder,
          (CompanyAuthorityRow, $$CompanyAuthoritiesTableReferences),
          CompanyAuthorityRow,
          PrefetchHooks Function({bool companyId})
        > {
  $$CompanyAuthoritiesTableTableManager(
    _$AppDatabase db,
    $CompanyAuthoritiesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CompanyAuthoritiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CompanyAuthoritiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CompanyAuthoritiesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> companyId = const Value.absent(),
                Value<String> authority = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> registrationNumber = const Value.absent(),
                Value<DateTime?> validUntil = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompanyAuthoritiesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                authority: authority,
                status: status,
                registrationNumber: registrationNumber,
                validUntil: validUntil,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String companyId,
                required String authority,
                required String status,
                Value<String?> registrationNumber = const Value.absent(),
                Value<DateTime?> validUntil = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CompanyAuthoritiesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                authority: authority,
                status: status,
                registrationNumber: registrationNumber,
                validUntil: validUntil,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CompanyAuthoritiesTable, CompanyAuthorityRow>(
                    table,
                  ),
                  $$CompanyAuthoritiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({companyId = false}) {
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
                    if (companyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.companyId,
                        referencedTable: $$CompanyAuthoritiesTableReferences
                            ._companyIdTable(db),
                        referencedColumn: $$CompanyAuthoritiesTableReferences
                            ._companyIdTable(db)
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

typedef $$CompanyAuthoritiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CompanyAuthoritiesTable,
      CompanyAuthorityRow,
      $$CompanyAuthoritiesTableFilterComposer,
      $$CompanyAuthoritiesTableOrderingComposer,
      $$CompanyAuthoritiesTableAnnotationComposer,
      $$CompanyAuthoritiesTableCreateCompanionBuilder,
      $$CompanyAuthoritiesTableUpdateCompanionBuilder,
      (CompanyAuthorityRow, $$CompanyAuthoritiesTableReferences),
      CompanyAuthorityRow,
      PrefetchHooks Function({bool companyId})
    >;
typedef $$DeadlinesTableCreateCompanionBuilder = DeadlinesCompanion Function({
  required String id,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  required String companyId,
  required String module,
  required String category,
  Value<String?> authority,
  required String title,
  required DateTime dueDate,
  required String status,
  Value<DateTime?> completedOn,
  Value<String?> previousDeadlineId,
  Value<int> rowid,
});
typedef $$DeadlinesTableUpdateCompanionBuilder = DeadlinesCompanion Function({
  Value<String> id,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> companyId,
  Value<String> module,
  Value<String> category,
  Value<String?> authority,
  Value<String> title,
  Value<DateTime> dueDate,
  Value<String> status,
  Value<DateTime?> completedOn,
  Value<String?> previousDeadlineId,
  Value<int> rowid,
});

final class $$DeadlinesTableReferences
    extends BaseReferences<_$AppDatabase, $DeadlinesTable, DeadlineRow> {
  $$DeadlinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CompaniesTable _companyIdTable(_$AppDatabase db) =>
      db.companies.createAlias('deadlines__company_id__companies__id');

  $$CompaniesTableProcessedTableManager get companyId {
    final $_column = $_itemColumn<String>('company_id')!;

    final manager = $$CompaniesTableTableManager(
      $_db,
      $_db.companies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_companyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $DeadlinesTable _previousDeadlineIdTable(_$AppDatabase db) => db
      .deadlines
      .createAlias('deadlines__previous_deadline_id__deadlines__id');

  $$DeadlinesTableProcessedTableManager? get previousDeadlineId {
    final $_column = $_itemColumn<String>('previous_deadline_id');
    if ($_column == null) return null;
    final manager = $$DeadlinesTableTableManager(
      $_db,
      $_db.deadlines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_previousDeadlineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DeadlineRemindersTable, List<DeadlineReminderRow>>
  _deadlineRemindersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.deadlineReminders,
        aliasName: 'deadlines__id__deadline_reminders__deadline_id',
      );

  $$DeadlineRemindersTableProcessedTableManager get deadlineRemindersRefs {
    final manager = $$DeadlineRemindersTableTableManager(
      $_db,
      $_db.deadlineReminders,
    ).filter((f) => f.deadlineId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _deadlineRemindersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$DeadlinesTableFilterComposer
    extends Composer<_$AppDatabase, $DeadlinesTable> {
  $$DeadlinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get module => $composableBuilder(
    column: $table.module,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get dueDate =>
      $composableBuilder(
        column: $table.dueDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get completedOn =>
      $composableBuilder(
        column: $table.completedOn,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  $$CompaniesTableFilterComposer get companyId {
    final $$CompaniesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableFilterComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeadlinesTableFilterComposer get previousDeadlineId {
    final $$DeadlinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousDeadlineId,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableFilterComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> deadlineRemindersRefs(
    Expression<bool> Function($$DeadlineRemindersTableFilterComposer f) f,
  ) {
    final $$DeadlineRemindersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deadlineReminders,
      getReferencedColumn: (t) => t.deadlineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlineRemindersTableFilterComposer(
            $db: $db,
            $table: $db.deadlineReminders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$DeadlinesTableOrderingComposer
    extends Composer<_$AppDatabase, $DeadlinesTable> {
  $$DeadlinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get module => $composableBuilder(
    column: $table.module,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get completedOn => $composableBuilder(
    column: $table.completedOn,
    builder: (column) => ColumnOrderings(column),
  );

  $$CompaniesTableOrderingComposer get companyId {
    final $$CompaniesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableOrderingComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeadlinesTableOrderingComposer get previousDeadlineId {
    final $$DeadlinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousDeadlineId,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableOrderingComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeadlinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeadlinesTable> {
  $$DeadlinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get module =>
      $composableBuilder(column: $table.module, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get authority =>
      $composableBuilder(column: $table.authority, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get completedOn =>
      $composableBuilder(
        column: $table.completedOn,
        builder: (column) => column,
      );

  $$CompaniesTableAnnotationComposer get companyId {
    final $$CompaniesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableAnnotationComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$DeadlinesTableAnnotationComposer get previousDeadlineId {
    final $$DeadlinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.previousDeadlineId,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableAnnotationComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> deadlineRemindersRefs<T extends Object>(
    Expression<T> Function($$DeadlineRemindersTableAnnotationComposer a) f,
  ) {
    final $$DeadlineRemindersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.deadlineReminders,
          getReferencedColumn: (t) => t.deadlineId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DeadlineRemindersTableAnnotationComposer(
                $db: $db,
                $table: $db.deadlineReminders,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$DeadlinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeadlinesTable,
          DeadlineRow,
          $$DeadlinesTableFilterComposer,
          $$DeadlinesTableOrderingComposer,
          $$DeadlinesTableAnnotationComposer,
          $$DeadlinesTableCreateCompanionBuilder,
          $$DeadlinesTableUpdateCompanionBuilder,
          (DeadlineRow, $$DeadlinesTableReferences),
          DeadlineRow,
          PrefetchHooks Function({
            bool companyId,
            bool previousDeadlineId,
            bool deadlineRemindersRefs,
          })
        > {
  $$DeadlinesTableTableManager(_$AppDatabase db, $DeadlinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeadlinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeadlinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeadlinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> companyId = const Value.absent(),
                Value<String> module = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> authority = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<DateTime> dueDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> completedOn = const Value.absent(),
                Value<String?> previousDeadlineId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeadlinesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                module: module,
                category: category,
                authority: authority,
                title: title,
                dueDate: dueDate,
                status: status,
                completedOn: completedOn,
                previousDeadlineId: previousDeadlineId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String companyId,
                required String module,
                required String category,
                Value<String?> authority = const Value.absent(),
                required String title,
                required DateTime dueDate,
                required String status,
                Value<DateTime?> completedOn = const Value.absent(),
                Value<String?> previousDeadlineId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeadlinesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                module: module,
                category: category,
                authority: authority,
                title: title,
                dueDate: dueDate,
                status: status,
                completedOn: completedOn,
                previousDeadlineId: previousDeadlineId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeadlinesTable, DeadlineRow>(table),
                  $$DeadlinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                companyId = false,
                previousDeadlineId = false,
                deadlineRemindersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (deadlineRemindersRefs) db.deadlineReminders,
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
                        if (companyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.companyId,
                            referencedTable: $$DeadlinesTableReferences
                                ._companyIdTable(db),
                            referencedColumn: $$DeadlinesTableReferences
                                ._companyIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (previousDeadlineId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.previousDeadlineId,
                            referencedTable: $$DeadlinesTableReferences
                                ._previousDeadlineIdTable(db),
                            referencedColumn: $$DeadlinesTableReferences
                                ._previousDeadlineIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (deadlineRemindersRefs)
                        await $_getPrefetchedData<
                          DeadlineRow,
                          $DeadlinesTable,
                          DeadlineReminderRow
                        >(
                          currentTable: table,
                          referencedTable: $$DeadlinesTableReferences
                              ._deadlineRemindersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$DeadlinesTableReferences(
                                db,
                                table,
                                p0,
                              ).deadlineRemindersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.deadlineId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$DeadlinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeadlinesTable,
      DeadlineRow,
      $$DeadlinesTableFilterComposer,
      $$DeadlinesTableOrderingComposer,
      $$DeadlinesTableAnnotationComposer,
      $$DeadlinesTableCreateCompanionBuilder,
      $$DeadlinesTableUpdateCompanionBuilder,
      (DeadlineRow, $$DeadlinesTableReferences),
      DeadlineRow,
      PrefetchHooks Function({
        bool companyId,
        bool previousDeadlineId,
        bool deadlineRemindersRefs,
      })
    >;
typedef $$DeadlineRemindersTableCreateCompanionBuilder =
    DeadlineRemindersCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String deadlineId,
      required int daysBefore,
      Value<int> rowid,
    });
typedef $$DeadlineRemindersTableUpdateCompanionBuilder =
    DeadlineRemindersCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> deadlineId,
      Value<int> daysBefore,
      Value<int> rowid,
    });

final class $$DeadlineRemindersTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DeadlineRemindersTable,
          DeadlineReminderRow
        > {
  $$DeadlineRemindersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $DeadlinesTable _deadlineIdTable(_$AppDatabase db) => db.deadlines
      .createAlias('deadline_reminders__deadline_id__deadlines__id');

  $$DeadlinesTableProcessedTableManager get deadlineId {
    final $_column = $_itemColumn<String>('deadline_id')!;

    final manager = $$DeadlinesTableTableManager(
      $_db,
      $_db.deadlines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_deadlineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DeadlineRemindersTableFilterComposer
    extends Composer<_$AppDatabase, $DeadlineRemindersTable> {
  $$DeadlineRemindersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get daysBefore => $composableBuilder(
    column: $table.daysBefore,
    builder: (column) => ColumnFilters(column),
  );

  $$DeadlinesTableFilterComposer get deadlineId {
    final $$DeadlinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deadlineId,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableFilterComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeadlineRemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $DeadlineRemindersTable> {
  $$DeadlineRemindersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get daysBefore => $composableBuilder(
    column: $table.daysBefore,
    builder: (column) => ColumnOrderings(column),
  );

  $$DeadlinesTableOrderingComposer get deadlineId {
    final $$DeadlinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deadlineId,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableOrderingComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeadlineRemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $DeadlineRemindersTable> {
  $$DeadlineRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get daysBefore => $composableBuilder(
    column: $table.daysBefore,
    builder: (column) => column,
  );

  $$DeadlinesTableAnnotationComposer get deadlineId {
    final $$DeadlinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.deadlineId,
      referencedTable: $db.deadlines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DeadlinesTableAnnotationComposer(
            $db: $db,
            $table: $db.deadlines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeadlineRemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeadlineRemindersTable,
          DeadlineReminderRow,
          $$DeadlineRemindersTableFilterComposer,
          $$DeadlineRemindersTableOrderingComposer,
          $$DeadlineRemindersTableAnnotationComposer,
          $$DeadlineRemindersTableCreateCompanionBuilder,
          $$DeadlineRemindersTableUpdateCompanionBuilder,
          (DeadlineReminderRow, $$DeadlineRemindersTableReferences),
          DeadlineReminderRow,
          PrefetchHooks Function({bool deadlineId})
        > {
  $$DeadlineRemindersTableTableManager(
    _$AppDatabase db,
    $DeadlineRemindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DeadlineRemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DeadlineRemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DeadlineRemindersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> deadlineId = const Value.absent(),
                Value<int> daysBefore = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeadlineRemindersCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deadlineId: deadlineId,
                daysBefore: daysBefore,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String deadlineId,
                required int daysBefore,
                Value<int> rowid = const Value.absent(),
              }) => DeadlineRemindersCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                deadlineId: deadlineId,
                daysBefore: daysBefore,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DeadlineRemindersTable, DeadlineReminderRow>(
                    table,
                  ),
                  $$DeadlineRemindersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({deadlineId = false}) {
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
                    if (deadlineId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.deadlineId,
                        referencedTable: $$DeadlineRemindersTableReferences
                            ._deadlineIdTable(db),
                        referencedColumn: $$DeadlineRemindersTableReferences
                            ._deadlineIdTable(db)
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

typedef $$DeadlineRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeadlineRemindersTable,
      DeadlineReminderRow,
      $$DeadlineRemindersTableFilterComposer,
      $$DeadlineRemindersTableOrderingComposer,
      $$DeadlineRemindersTableAnnotationComposer,
      $$DeadlineRemindersTableCreateCompanionBuilder,
      $$DeadlineRemindersTableUpdateCompanionBuilder,
      (DeadlineReminderRow, $$DeadlineRemindersTableReferences),
      DeadlineReminderRow,
      PrefetchHooks Function({bool deadlineId})
    >;
typedef $$TreatmentStationsTableCreateCompanionBuilder =
    TreatmentStationsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String companyId,
      required String context,
      required String name,
      required String frequency,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });
typedef $$TreatmentStationsTableUpdateCompanionBuilder =
    TreatmentStationsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> companyId,
      Value<String> context,
      Value<String> name,
      Value<String> frequency,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });

final class $$TreatmentStationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TreatmentStationsTable,
          TreatmentStationRow
        > {
  $$TreatmentStationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CompaniesTable _companyIdTable(_$AppDatabase db) =>
      db.companies.createAlias('treatment_stations__company_id__companies__id');

  $$CompaniesTableProcessedTableManager get companyId {
    final $_column = $_itemColumn<String>('company_id')!;

    final manager = $$CompaniesTableTableManager(
      $_db,
      $_db.companies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_companyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $TreatmentStationSchedulesTable,
    List<TreatmentStationScheduleRow>
  >
  _treatmentStationSchedulesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.treatmentStationSchedules,
        aliasName:
            'treatment_stations__id__treatment_station_schedules__station_id',
      );

  $$TreatmentStationSchedulesTableProcessedTableManager
  get treatmentStationSchedulesRefs {
    final manager = $$TreatmentStationSchedulesTableTableManager(
      $_db,
      $_db.treatmentStationSchedules,
    ).filter((f) => f.stationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _treatmentStationSchedulesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MeasurementParametersTable,
    List<MeasurementParameterRow>
  >
  _measurementParametersRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.measurementParameters,
        aliasName: 'treatment_stations__id__measurement_parameters__station_id',
      );

  $$MeasurementParametersTableProcessedTableManager
  get measurementParametersRefs {
    final manager = $$MeasurementParametersTableTableManager(
      $_db,
      $_db.measurementParameters,
    ).filter((f) => f.stationId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _measurementParametersRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TreatmentStationsTableFilterComposer
    extends Composer<_$AppDatabase, $TreatmentStationsTable> {
  $$TreatmentStationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get context => $composableBuilder(
    column: $table.context,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CompaniesTableFilterComposer get companyId {
    final $$CompaniesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableFilterComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> treatmentStationSchedulesRefs(
    Expression<bool> Function($$TreatmentStationSchedulesTableFilterComposer f)
    f,
  ) {
    final $$TreatmentStationSchedulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.treatmentStationSchedules,
          getReferencedColumn: (t) => t.stationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TreatmentStationSchedulesTableFilterComposer(
                $db: $db,
                $table: $db.treatmentStationSchedules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> measurementParametersRefs(
    Expression<bool> Function($$MeasurementParametersTableFilterComposer f) f,
  ) {
    final $$MeasurementParametersTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.measurementParameters,
          getReferencedColumn: (t) => t.stationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementParametersTableFilterComposer(
                $db: $db,
                $table: $db.measurementParameters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TreatmentStationsTableOrderingComposer
    extends Composer<_$AppDatabase, $TreatmentStationsTable> {
  $$TreatmentStationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get context => $composableBuilder(
    column: $table.context,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CompaniesTableOrderingComposer get companyId {
    final $$CompaniesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableOrderingComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TreatmentStationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreatmentStationsTable> {
  $$TreatmentStationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get context =>
      $composableBuilder(column: $table.context, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  $$CompaniesTableAnnotationComposer get companyId {
    final $$CompaniesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableAnnotationComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> treatmentStationSchedulesRefs<T extends Object>(
    Expression<T> Function($$TreatmentStationSchedulesTableAnnotationComposer a)
    f,
  ) {
    final $$TreatmentStationSchedulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.treatmentStationSchedules,
          getReferencedColumn: (t) => t.stationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TreatmentStationSchedulesTableAnnotationComposer(
                $db: $db,
                $table: $db.treatmentStationSchedules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> measurementParametersRefs<T extends Object>(
    Expression<T> Function($$MeasurementParametersTableAnnotationComposer a) f,
  ) {
    final $$MeasurementParametersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.measurementParameters,
          getReferencedColumn: (t) => t.stationId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementParametersTableAnnotationComposer(
                $db: $db,
                $table: $db.measurementParameters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$TreatmentStationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreatmentStationsTable,
          TreatmentStationRow,
          $$TreatmentStationsTableFilterComposer,
          $$TreatmentStationsTableOrderingComposer,
          $$TreatmentStationsTableAnnotationComposer,
          $$TreatmentStationsTableCreateCompanionBuilder,
          $$TreatmentStationsTableUpdateCompanionBuilder,
          (TreatmentStationRow, $$TreatmentStationsTableReferences),
          TreatmentStationRow,
          PrefetchHooks Function({
            bool companyId,
            bool treatmentStationSchedulesRefs,
            bool measurementParametersRefs,
          })
        > {
  $$TreatmentStationsTableTableManager(
    _$AppDatabase db,
    $TreatmentStationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreatmentStationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TreatmentStationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TreatmentStationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> companyId = const Value.absent(),
                Value<String> context = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatmentStationsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                context: context,
                name: name,
                frequency: frequency,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String companyId,
                required String context,
                required String name,
                required String frequency,
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatmentStationsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                context: context,
                name: name,
                frequency: frequency,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TreatmentStationsTable, TreatmentStationRow>(
                    table,
                  ),
                  $$TreatmentStationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                companyId = false,
                treatmentStationSchedulesRefs = false,
                measurementParametersRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (treatmentStationSchedulesRefs)
                      db.treatmentStationSchedules,
                    if (measurementParametersRefs) db.measurementParameters,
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
                        if (companyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.companyId,
                            referencedTable: $$TreatmentStationsTableReferences
                                ._companyIdTable(db),
                            referencedColumn: $$TreatmentStationsTableReferences
                                ._companyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (treatmentStationSchedulesRefs)
                        await $_getPrefetchedData<
                          TreatmentStationRow,
                          $TreatmentStationsTable,
                          TreatmentStationScheduleRow
                        >(
                          currentTable: table,
                          referencedTable: $$TreatmentStationsTableReferences
                              ._treatmentStationSchedulesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TreatmentStationsTableReferences(
                                db,
                                table,
                                p0,
                              ).treatmentStationSchedulesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.stationId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (measurementParametersRefs)
                        await $_getPrefetchedData<
                          TreatmentStationRow,
                          $TreatmentStationsTable,
                          MeasurementParameterRow
                        >(
                          currentTable: table,
                          referencedTable: $$TreatmentStationsTableReferences
                              ._measurementParametersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$TreatmentStationsTableReferences(
                                db,
                                table,
                                p0,
                              ).measurementParametersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.stationId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$TreatmentStationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreatmentStationsTable,
      TreatmentStationRow,
      $$TreatmentStationsTableFilterComposer,
      $$TreatmentStationsTableOrderingComposer,
      $$TreatmentStationsTableAnnotationComposer,
      $$TreatmentStationsTableCreateCompanionBuilder,
      $$TreatmentStationsTableUpdateCompanionBuilder,
      (TreatmentStationRow, $$TreatmentStationsTableReferences),
      TreatmentStationRow,
      PrefetchHooks Function({
        bool companyId,
        bool treatmentStationSchedulesRefs,
        bool measurementParametersRefs,
      })
    >;
typedef $$TreatmentStationSchedulesTableCreateCompanionBuilder =
    TreatmentStationSchedulesCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String stationId,
      required DateTime startDate,
      required int weekdays,
      Value<int> rowid,
    });
typedef $$TreatmentStationSchedulesTableUpdateCompanionBuilder =
    TreatmentStationSchedulesCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> stationId,
      Value<DateTime> startDate,
      Value<int> weekdays,
      Value<int> rowid,
    });

final class $$TreatmentStationSchedulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TreatmentStationSchedulesTable,
          TreatmentStationScheduleRow
        > {
  $$TreatmentStationSchedulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TreatmentStationsTable _stationIdTable(_$AppDatabase db) =>
      db.treatmentStations.createAlias(
        'treatment_station_schedules__station_id__treatment_stations__id',
      );

  $$TreatmentStationsTableProcessedTableManager get stationId {
    final $_column = $_itemColumn<String>('station_id')!;

    final manager = $$TreatmentStationsTableTableManager(
      $_db,
      $_db.treatmentStations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_stationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TreatmentStationSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $TreatmentStationSchedulesTable> {
  $$TreatmentStationSchedulesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get startDate =>
      $composableBuilder(
        column: $table.startDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnFilters(column),
  );

  $$TreatmentStationsTableFilterComposer get stationId {
    final $$TreatmentStationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.treatmentStations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreatmentStationsTableFilterComposer(
            $db: $db,
            $table: $db.treatmentStations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TreatmentStationSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $TreatmentStationSchedulesTable> {
  $$TreatmentStationSchedulesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnOrderings(column),
  );

  $$TreatmentStationsTableOrderingComposer get stationId {
    final $$TreatmentStationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.treatmentStations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreatmentStationsTableOrderingComposer(
            $db: $db,
            $table: $db.treatmentStations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TreatmentStationSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TreatmentStationSchedulesTable> {
  $$TreatmentStationSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<int> get weekdays =>
      $composableBuilder(column: $table.weekdays, builder: (column) => column);

  $$TreatmentStationsTableAnnotationComposer get stationId {
    final $$TreatmentStationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.stationId,
          referencedTable: $db.treatmentStations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TreatmentStationsTableAnnotationComposer(
                $db: $db,
                $table: $db.treatmentStations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$TreatmentStationSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TreatmentStationSchedulesTable,
          TreatmentStationScheduleRow,
          $$TreatmentStationSchedulesTableFilterComposer,
          $$TreatmentStationSchedulesTableOrderingComposer,
          $$TreatmentStationSchedulesTableAnnotationComposer,
          $$TreatmentStationSchedulesTableCreateCompanionBuilder,
          $$TreatmentStationSchedulesTableUpdateCompanionBuilder,
          (
            TreatmentStationScheduleRow,
            $$TreatmentStationSchedulesTableReferences,
          ),
          TreatmentStationScheduleRow,
          PrefetchHooks Function({bool stationId})
        > {
  $$TreatmentStationSchedulesTableTableManager(
    _$AppDatabase db,
    $TreatmentStationSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TreatmentStationSchedulesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$TreatmentStationSchedulesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$TreatmentStationSchedulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> stationId = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<int> weekdays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TreatmentStationSchedulesCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                stationId: stationId,
                startDate: startDate,
                weekdays: weekdays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String stationId,
                required DateTime startDate,
                required int weekdays,
                Value<int> rowid = const Value.absent(),
              }) => TreatmentStationSchedulesCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                stationId: stationId,
                startDate: startDate,
                weekdays: weekdays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $TreatmentStationSchedulesTable,
                    TreatmentStationScheduleRow
                  >(table),
                  $$TreatmentStationSchedulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({stationId = false}) {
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
                    if (stationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.stationId,
                        referencedTable:
                            $$TreatmentStationSchedulesTableReferences
                                ._stationIdTable(db),
                        referencedColumn:
                            $$TreatmentStationSchedulesTableReferences
                                ._stationIdTable(db)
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

typedef $$TreatmentStationSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TreatmentStationSchedulesTable,
      TreatmentStationScheduleRow,
      $$TreatmentStationSchedulesTableFilterComposer,
      $$TreatmentStationSchedulesTableOrderingComposer,
      $$TreatmentStationSchedulesTableAnnotationComposer,
      $$TreatmentStationSchedulesTableCreateCompanionBuilder,
      $$TreatmentStationSchedulesTableUpdateCompanionBuilder,
      (TreatmentStationScheduleRow, $$TreatmentStationSchedulesTableReferences),
      TreatmentStationScheduleRow,
      PrefetchHooks Function({bool stationId})
    >;
typedef $$MeasurementParametersTableCreateCompanionBuilder =
    MeasurementParametersCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String companyId,
      required String context,
      required String name,
      Value<String?> unit,
      required String frequency,
      required int position,
      required DateTime startDate,
      Value<double?> limitMin,
      Value<double?> limitMax,
      Value<DateTime?> archivedAt,
      Value<String?> wasteClass,
      Value<String?> stationId,
      Value<int> rowid,
    });
typedef $$MeasurementParametersTableUpdateCompanionBuilder =
    MeasurementParametersCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> companyId,
      Value<String> context,
      Value<String> name,
      Value<String?> unit,
      Value<String> frequency,
      Value<int> position,
      Value<DateTime> startDate,
      Value<double?> limitMin,
      Value<double?> limitMax,
      Value<DateTime?> archivedAt,
      Value<String?> wasteClass,
      Value<String?> stationId,
      Value<int> rowid,
    });

final class $$MeasurementParametersTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MeasurementParametersTable,
          MeasurementParameterRow
        > {
  $$MeasurementParametersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CompaniesTable _companyIdTable(_$AppDatabase db) => db.companies
      .createAlias('measurement_parameters__company_id__companies__id');

  $$CompaniesTableProcessedTableManager get companyId {
    final $_column = $_itemColumn<String>('company_id')!;

    final manager = $$CompaniesTableTableManager(
      $_db,
      $_db.companies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_companyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $TreatmentStationsTable _stationIdTable(_$AppDatabase db) =>
      db.treatmentStations.createAlias(
        'measurement_parameters__station_id__treatment_stations__id',
      );

  $$TreatmentStationsTableProcessedTableManager? get stationId {
    final $_column = $_itemColumn<String>('station_id');
    if ($_column == null) return null;
    final manager = $$TreatmentStationsTableTableManager(
      $_db,
      $_db.treatmentStations,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_stationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MeasurementsTable, List<MeasurementRow>>
  _measurementsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.measurements,
    aliasName: 'measurement_parameters__id__measurements__parameter_id',
  );

  $$MeasurementsTableProcessedTableManager get measurementsRefs {
    final manager = $$MeasurementsTableTableManager(
      $_db,
      $_db.measurements,
    ).filter((f) => f.parameterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_measurementsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MeasurementParametersTableFilterComposer
    extends Composer<_$AppDatabase, $MeasurementParametersTable> {
  $$MeasurementParametersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get context => $composableBuilder(
    column: $table.context,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get startDate =>
      $composableBuilder(
        column: $table.startDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get limitMin => $composableBuilder(
    column: $table.limitMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get limitMax => $composableBuilder(
    column: $table.limitMax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wasteClass => $composableBuilder(
    column: $table.wasteClass,
    builder: (column) => ColumnFilters(column),
  );

  $$CompaniesTableFilterComposer get companyId {
    final $$CompaniesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableFilterComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TreatmentStationsTableFilterComposer get stationId {
    final $$TreatmentStationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.treatmentStations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreatmentStationsTableFilterComposer(
            $db: $db,
            $table: $db.treatmentStations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> measurementsRefs(
    Expression<bool> Function($$MeasurementsTableFilterComposer f) f,
  ) {
    final $$MeasurementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.measurements,
      getReferencedColumn: (t) => t.parameterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MeasurementsTableFilterComposer(
            $db: $db,
            $table: $db.measurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MeasurementParametersTableOrderingComposer
    extends Composer<_$AppDatabase, $MeasurementParametersTable> {
  $$MeasurementParametersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get context => $composableBuilder(
    column: $table.context,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get limitMin => $composableBuilder(
    column: $table.limitMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get limitMax => $composableBuilder(
    column: $table.limitMax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wasteClass => $composableBuilder(
    column: $table.wasteClass,
    builder: (column) => ColumnOrderings(column),
  );

  $$CompaniesTableOrderingComposer get companyId {
    final $$CompaniesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableOrderingComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TreatmentStationsTableOrderingComposer get stationId {
    final $$TreatmentStationsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.stationId,
      referencedTable: $db.treatmentStations,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TreatmentStationsTableOrderingComposer(
            $db: $db,
            $table: $db.treatmentStations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MeasurementParametersTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeasurementParametersTable> {
  $$MeasurementParametersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get context =>
      $composableBuilder(column: $table.context, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<double> get limitMin =>
      $composableBuilder(column: $table.limitMin, builder: (column) => column);

  GeneratedColumn<double> get limitMax =>
      $composableBuilder(column: $table.limitMax, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get wasteClass => $composableBuilder(
    column: $table.wasteClass,
    builder: (column) => column,
  );

  $$CompaniesTableAnnotationComposer get companyId {
    final $$CompaniesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableAnnotationComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$TreatmentStationsTableAnnotationComposer get stationId {
    final $$TreatmentStationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.stationId,
          referencedTable: $db.treatmentStations,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$TreatmentStationsTableAnnotationComposer(
                $db: $db,
                $table: $db.treatmentStations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  Expression<T> measurementsRefs<T extends Object>(
    Expression<T> Function($$MeasurementsTableAnnotationComposer a) f,
  ) {
    final $$MeasurementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.measurements,
      getReferencedColumn: (t) => t.parameterId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MeasurementsTableAnnotationComposer(
            $db: $db,
            $table: $db.measurements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MeasurementParametersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeasurementParametersTable,
          MeasurementParameterRow,
          $$MeasurementParametersTableFilterComposer,
          $$MeasurementParametersTableOrderingComposer,
          $$MeasurementParametersTableAnnotationComposer,
          $$MeasurementParametersTableCreateCompanionBuilder,
          $$MeasurementParametersTableUpdateCompanionBuilder,
          (MeasurementParameterRow, $$MeasurementParametersTableReferences),
          MeasurementParameterRow,
          PrefetchHooks Function({
            bool companyId,
            bool stationId,
            bool measurementsRefs,
          })
        > {
  $$MeasurementParametersTableTableManager(
    _$AppDatabase db,
    $MeasurementParametersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementParametersTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MeasurementParametersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MeasurementParametersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> companyId = const Value.absent(),
                Value<String> context = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<double?> limitMin = const Value.absent(),
                Value<double?> limitMax = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<String?> wasteClass = const Value.absent(),
                Value<String?> stationId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementParametersCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                context: context,
                name: name,
                unit: unit,
                frequency: frequency,
                position: position,
                startDate: startDate,
                limitMin: limitMin,
                limitMax: limitMax,
                archivedAt: archivedAt,
                wasteClass: wasteClass,
                stationId: stationId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String companyId,
                required String context,
                required String name,
                Value<String?> unit = const Value.absent(),
                required String frequency,
                required int position,
                required DateTime startDate,
                Value<double?> limitMin = const Value.absent(),
                Value<double?> limitMax = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<String?> wasteClass = const Value.absent(),
                Value<String?> stationId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementParametersCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                context: context,
                name: name,
                unit: unit,
                frequency: frequency,
                position: position,
                startDate: startDate,
                limitMin: limitMin,
                limitMax: limitMax,
                archivedAt: archivedAt,
                wasteClass: wasteClass,
                stationId: stationId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MeasurementParametersTable,
                    MeasurementParameterRow
                  >(table),
                  $$MeasurementParametersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                companyId = false,
                stationId = false,
                measurementsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (measurementsRefs) db.measurements,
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
                        if (companyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.companyId,
                            referencedTable:
                                $$MeasurementParametersTableReferences
                                    ._companyIdTable(db),
                            referencedColumn:
                                $$MeasurementParametersTableReferences
                                    ._companyIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (stationId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.stationId,
                            referencedTable:
                                $$MeasurementParametersTableReferences
                                    ._stationIdTable(db),
                            referencedColumn:
                                $$MeasurementParametersTableReferences
                                    ._stationIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (measurementsRefs)
                        await $_getPrefetchedData<
                          MeasurementParameterRow,
                          $MeasurementParametersTable,
                          MeasurementRow
                        >(
                          currentTable: table,
                          referencedTable:
                              $$MeasurementParametersTableReferences
                                  ._measurementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MeasurementParametersTableReferences(
                                db,
                                table,
                                p0,
                              ).measurementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.parameterId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MeasurementParametersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeasurementParametersTable,
      MeasurementParameterRow,
      $$MeasurementParametersTableFilterComposer,
      $$MeasurementParametersTableOrderingComposer,
      $$MeasurementParametersTableAnnotationComposer,
      $$MeasurementParametersTableCreateCompanionBuilder,
      $$MeasurementParametersTableUpdateCompanionBuilder,
      (MeasurementParameterRow, $$MeasurementParametersTableReferences),
      MeasurementParameterRow,
      PrefetchHooks Function({
        bool companyId,
        bool stationId,
        bool measurementsRefs,
      })
    >;
typedef $$MeasurementsTableCreateCompanionBuilder =
    MeasurementsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String parameterId,
      required DateTime periodStart,
      Value<double?> value,
      Value<String?> note,
      Value<double?> storedValue,
      Value<int> rowid,
    });
typedef $$MeasurementsTableUpdateCompanionBuilder =
    MeasurementsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> parameterId,
      Value<DateTime> periodStart,
      Value<double?> value,
      Value<String?> note,
      Value<double?> storedValue,
      Value<int> rowid,
    });

final class $$MeasurementsTableReferences
    extends BaseReferences<_$AppDatabase, $MeasurementsTable, MeasurementRow> {
  $$MeasurementsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MeasurementParametersTable _parameterIdTable(_$AppDatabase db) => db
      .measurementParameters
      .createAlias('measurements__parameter_id__measurement_parameters__id');

  $$MeasurementParametersTableProcessedTableManager get parameterId {
    final $_column = $_itemColumn<String>('parameter_id')!;

    final manager = $$MeasurementParametersTableTableManager(
      $_db,
      $_db.measurementParameters,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parameterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get periodStart =>
      $composableBuilder(
        column: $table.periodStart,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get storedValue => $composableBuilder(
    column: $table.storedValue,
    builder: (column) => ColumnFilters(column),
  );

  $$MeasurementParametersTableFilterComposer get parameterId {
    final $$MeasurementParametersTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.parameterId,
          referencedTable: $db.measurementParameters,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementParametersTableFilterComposer(
                $db: $db,
                $table: $db.measurementParameters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get periodStart => $composableBuilder(
    column: $table.periodStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get storedValue => $composableBuilder(
    column: $table.storedValue,
    builder: (column) => ColumnOrderings(column),
  );

  $$MeasurementParametersTableOrderingComposer get parameterId {
    final $$MeasurementParametersTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.parameterId,
          referencedTable: $db.measurementParameters,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementParametersTableOrderingComposer(
                $db: $db,
                $table: $db.measurementParameters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MeasurementsTable> {
  $$MeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get periodStart =>
      $composableBuilder(
        column: $table.periodStart,
        builder: (column) => column,
      );

  GeneratedColumn<double> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<double> get storedValue => $composableBuilder(
    column: $table.storedValue,
    builder: (column) => column,
  );

  $$MeasurementParametersTableAnnotationComposer get parameterId {
    final $$MeasurementParametersTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.parameterId,
          referencedTable: $db.measurementParameters,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MeasurementParametersTableAnnotationComposer(
                $db: $db,
                $table: $db.measurementParameters,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MeasurementsTable,
          MeasurementRow,
          $$MeasurementsTableFilterComposer,
          $$MeasurementsTableOrderingComposer,
          $$MeasurementsTableAnnotationComposer,
          $$MeasurementsTableCreateCompanionBuilder,
          $$MeasurementsTableUpdateCompanionBuilder,
          (MeasurementRow, $$MeasurementsTableReferences),
          MeasurementRow,
          PrefetchHooks Function({bool parameterId})
        > {
  $$MeasurementsTableTableManager(_$AppDatabase db, $MeasurementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MeasurementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> parameterId = const Value.absent(),
                Value<DateTime> periodStart = const Value.absent(),
                Value<double?> value = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<double?> storedValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                parameterId: parameterId,
                periodStart: periodStart,
                value: value,
                note: note,
                storedValue: storedValue,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String parameterId,
                required DateTime periodStart,
                Value<double?> value = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<double?> storedValue = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MeasurementsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                parameterId: parameterId,
                periodStart: periodStart,
                value: value,
                note: note,
                storedValue: storedValue,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MeasurementsTable, MeasurementRow>(table),
                  $$MeasurementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({parameterId = false}) {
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
                    if (parameterId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.parameterId,
                        referencedTable: $$MeasurementsTableReferences
                            ._parameterIdTable(db),
                        referencedColumn: $$MeasurementsTableReferences
                            ._parameterIdTable(db)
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

typedef $$MeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MeasurementsTable,
      MeasurementRow,
      $$MeasurementsTableFilterComposer,
      $$MeasurementsTableOrderingComposer,
      $$MeasurementsTableAnnotationComposer,
      $$MeasurementsTableCreateCompanionBuilder,
      $$MeasurementsTableUpdateCompanionBuilder,
      (MeasurementRow, $$MeasurementsTableReferences),
      MeasurementRow,
      PrefetchHooks Function({bool parameterId})
    >;
typedef $$ControlledProductsTableCreateCompanionBuilder =
    ControlledProductsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String companyId,
      required String name,
      required String unit,
      required String authority,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });
typedef $$ControlledProductsTableUpdateCompanionBuilder =
    ControlledProductsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> companyId,
      Value<String> name,
      Value<String> unit,
      Value<String> authority,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });

final class $$ControlledProductsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ControlledProductsTable,
          ControlledProductRow
        > {
  $$ControlledProductsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CompaniesTable _companyIdTable(_$AppDatabase db) => db.companies
      .createAlias('controlled_products__company_id__companies__id');

  $$CompaniesTableProcessedTableManager get companyId {
    final $_column = $_itemColumn<String>('company_id')!;

    final manager = $$CompaniesTableTableManager(
      $_db,
      $_db.companies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_companyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $ControlledProductMovementsTable,
    List<ControlledProductMovementRow>
  >
  _controlledProductMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.controlledProductMovements,
        aliasName:
            'controlled_products__id__controlled_product_movements__product_id',
      );

  $$ControlledProductMovementsTableProcessedTableManager
  get controlledProductMovementsRefs {
    final manager = $$ControlledProductMovementsTableTableManager(
      $_db,
      $_db.controlledProductMovements,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _controlledProductMovementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ControlledProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ControlledProductsTable> {
  $$ControlledProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CompaniesTableFilterComposer get companyId {
    final $$CompaniesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableFilterComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> controlledProductMovementsRefs(
    Expression<bool> Function($$ControlledProductMovementsTableFilterComposer f)
    f,
  ) {
    final $$ControlledProductMovementsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.controlledProductMovements,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ControlledProductMovementsTableFilterComposer(
                $db: $db,
                $table: $db.controlledProductMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ControlledProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ControlledProductsTable> {
  $$ControlledProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authority => $composableBuilder(
    column: $table.authority,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CompaniesTableOrderingComposer get companyId {
    final $$CompaniesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableOrderingComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ControlledProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ControlledProductsTable> {
  $$ControlledProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get authority =>
      $composableBuilder(column: $table.authority, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  $$CompaniesTableAnnotationComposer get companyId {
    final $$CompaniesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.companyId,
      referencedTable: $db.companies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CompaniesTableAnnotationComposer(
            $db: $db,
            $table: $db.companies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> controlledProductMovementsRefs<T extends Object>(
    Expression<T> Function(
      $$ControlledProductMovementsTableAnnotationComposer a,
    )
    f,
  ) {
    final $$ControlledProductMovementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.controlledProductMovements,
          getReferencedColumn: (t) => t.productId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ControlledProductMovementsTableAnnotationComposer(
                $db: $db,
                $table: $db.controlledProductMovements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ControlledProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ControlledProductsTable,
          ControlledProductRow,
          $$ControlledProductsTableFilterComposer,
          $$ControlledProductsTableOrderingComposer,
          $$ControlledProductsTableAnnotationComposer,
          $$ControlledProductsTableCreateCompanionBuilder,
          $$ControlledProductsTableUpdateCompanionBuilder,
          (ControlledProductRow, $$ControlledProductsTableReferences),
          ControlledProductRow,
          PrefetchHooks Function({
            bool companyId,
            bool controlledProductMovementsRefs,
          })
        > {
  $$ControlledProductsTableTableManager(
    _$AppDatabase db,
    $ControlledProductsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ControlledProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ControlledProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ControlledProductsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> companyId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String> authority = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ControlledProductsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                name: name,
                unit: unit,
                authority: authority,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String companyId,
                required String name,
                required String unit,
                required String authority,
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ControlledProductsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                companyId: companyId,
                name: name,
                unit: unit,
                authority: authority,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ControlledProductsTable, ControlledProductRow>(
                    table,
                  ),
                  $$ControlledProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({companyId = false, controlledProductMovementsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (controlledProductMovementsRefs)
                      db.controlledProductMovements,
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
                        if (companyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.companyId,
                            referencedTable: $$ControlledProductsTableReferences
                                ._companyIdTable(db),
                            referencedColumn:
                                $$ControlledProductsTableReferences
                                    ._companyIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (controlledProductMovementsRefs)
                        await $_getPrefetchedData<
                          ControlledProductRow,
                          $ControlledProductsTable,
                          ControlledProductMovementRow
                        >(
                          currentTable: table,
                          referencedTable: $$ControlledProductsTableReferences
                              ._controlledProductMovementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ControlledProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).controlledProductMovementsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.productId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ControlledProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ControlledProductsTable,
      ControlledProductRow,
      $$ControlledProductsTableFilterComposer,
      $$ControlledProductsTableOrderingComposer,
      $$ControlledProductsTableAnnotationComposer,
      $$ControlledProductsTableCreateCompanionBuilder,
      $$ControlledProductsTableUpdateCompanionBuilder,
      (ControlledProductRow, $$ControlledProductsTableReferences),
      ControlledProductRow,
      PrefetchHooks Function({
        bool companyId,
        bool controlledProductMovementsRefs,
      })
    >;
typedef $$ControlledProductMovementsTableCreateCompanionBuilder =
    ControlledProductMovementsCompanion Function({
      required String id,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      required String productId,
      required String type,
      required DateTime date,
      required int position,
      required int milliunits,
      Value<String?> invoiceNumber,
      Value<int> rowid,
    });
typedef $$ControlledProductMovementsTableUpdateCompanionBuilder =
    ControlledProductMovementsCompanion Function({
      Value<String> id,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<String> productId,
      Value<String> type,
      Value<DateTime> date,
      Value<int> position,
      Value<int> milliunits,
      Value<String?> invoiceNumber,
      Value<int> rowid,
    });

final class $$ControlledProductMovementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ControlledProductMovementsTable,
          ControlledProductMovementRow
        > {
  $$ControlledProductMovementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ControlledProductsTable _productIdTable(_$AppDatabase db) =>
      db.controlledProducts.createAlias(
        'controlled_product_movements__product_id__controlled_products__id',
      );

  $$ControlledProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<String>('product_id')!;

    final manager = $$ControlledProductsTableTableManager(
      $_db,
      $_db.controlledProducts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ControlledProductMovementsTableFilterComposer
    extends Composer<_$AppDatabase, $ControlledProductMovementsTable> {
  $$ControlledProductMovementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get date =>
      $composableBuilder(
        column: $table.date,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get milliunits => $composableBuilder(
    column: $table.milliunits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnFilters(column),
  );

  $$ControlledProductsTableFilterComposer get productId {
    final $$ControlledProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.controlledProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ControlledProductsTableFilterComposer(
            $db: $db,
            $table: $db.controlledProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ControlledProductMovementsTableOrderingComposer
    extends Composer<_$AppDatabase, $ControlledProductMovementsTable> {
  $$ControlledProductMovementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get milliunits => $composableBuilder(
    column: $table.milliunits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  $$ControlledProductsTableOrderingComposer get productId {
    final $$ControlledProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.controlledProducts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ControlledProductsTableOrderingComposer(
            $db: $db,
            $table: $db.controlledProducts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ControlledProductMovementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ControlledProductMovementsTable> {
  $$ControlledProductMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get milliunits => $composableBuilder(
    column: $table.milliunits,
    builder: (column) => column,
  );

  GeneratedColumn<String> get invoiceNumber => $composableBuilder(
    column: $table.invoiceNumber,
    builder: (column) => column,
  );

  $$ControlledProductsTableAnnotationComposer get productId {
    final $$ControlledProductsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.productId,
          referencedTable: $db.controlledProducts,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ControlledProductsTableAnnotationComposer(
                $db: $db,
                $table: $db.controlledProducts,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ControlledProductMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ControlledProductMovementsTable,
          ControlledProductMovementRow,
          $$ControlledProductMovementsTableFilterComposer,
          $$ControlledProductMovementsTableOrderingComposer,
          $$ControlledProductMovementsTableAnnotationComposer,
          $$ControlledProductMovementsTableCreateCompanionBuilder,
          $$ControlledProductMovementsTableUpdateCompanionBuilder,
          (
            ControlledProductMovementRow,
            $$ControlledProductMovementsTableReferences,
          ),
          ControlledProductMovementRow,
          PrefetchHooks Function({bool productId})
        > {
  $$ControlledProductMovementsTableTableManager(
    _$AppDatabase db,
    $ControlledProductMovementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ControlledProductMovementsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ControlledProductMovementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ControlledProductMovementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> productId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> milliunits = const Value.absent(),
                Value<String?> invoiceNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ControlledProductMovementsCompanion(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                productId: productId,
                type: type,
                date: date,
                position: position,
                milliunits: milliunits,
                invoiceNumber: invoiceNumber,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                required String productId,
                required String type,
                required DateTime date,
                required int position,
                required int milliunits,
                Value<String?> invoiceNumber = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ControlledProductMovementsCompanion.insert(
                id: id,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                productId: productId,
                type: type,
                date: date,
                position: position,
                milliunits: milliunits,
                invoiceNumber: invoiceNumber,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ControlledProductMovementsTable,
                    ControlledProductMovementRow
                  >(table),
                  $$ControlledProductMovementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({productId = false}) {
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
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable:
                            $$ControlledProductMovementsTableReferences
                                ._productIdTable(db),
                        referencedColumn:
                            $$ControlledProductMovementsTableReferences
                                ._productIdTable(db)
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

typedef $$ControlledProductMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ControlledProductMovementsTable,
      ControlledProductMovementRow,
      $$ControlledProductMovementsTableFilterComposer,
      $$ControlledProductMovementsTableOrderingComposer,
      $$ControlledProductMovementsTableAnnotationComposer,
      $$ControlledProductMovementsTableCreateCompanionBuilder,
      $$ControlledProductMovementsTableUpdateCompanionBuilder,
      (
        ControlledProductMovementRow,
        $$ControlledProductMovementsTableReferences,
      ),
      ControlledProductMovementRow,
      PrefetchHooks Function({bool productId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CompaniesTableTableManager get companies =>
      $$CompaniesTableTableManager(_db, _db.companies);
  $$CompanyModulesTableTableManager get companyModules =>
      $$CompanyModulesTableTableManager(_db, _db.companyModules);
  $$CompanyAuthoritiesTableTableManager get companyAuthorities =>
      $$CompanyAuthoritiesTableTableManager(_db, _db.companyAuthorities);
  $$DeadlinesTableTableManager get deadlines =>
      $$DeadlinesTableTableManager(_db, _db.deadlines);
  $$DeadlineRemindersTableTableManager get deadlineReminders =>
      $$DeadlineRemindersTableTableManager(_db, _db.deadlineReminders);
  $$TreatmentStationsTableTableManager get treatmentStations =>
      $$TreatmentStationsTableTableManager(_db, _db.treatmentStations);
  $$TreatmentStationSchedulesTableTableManager get treatmentStationSchedules =>
      $$TreatmentStationSchedulesTableTableManager(
        _db,
        _db.treatmentStationSchedules,
      );
  $$MeasurementParametersTableTableManager get measurementParameters =>
      $$MeasurementParametersTableTableManager(_db, _db.measurementParameters);
  $$MeasurementsTableTableManager get measurements =>
      $$MeasurementsTableTableManager(_db, _db.measurements);
  $$ControlledProductsTableTableManager get controlledProducts =>
      $$ControlledProductsTableTableManager(_db, _db.controlledProducts);
  $$ControlledProductMovementsTableTableManager
  get controlledProductMovements =>
      $$ControlledProductMovementsTableTableManager(
        _db,
        _db.controlledProductMovements,
      );
}
