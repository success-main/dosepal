// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _dateOfBirthIsoMeta = const VerificationMeta(
    'dateOfBirthIso',
  );
  @override
  late final GeneratedColumn<String> dateOfBirthIso = GeneratedColumn<String>(
    'date_of_birth_iso',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ageRangeMeta = const VerificationMeta(
    'ageRange',
  );
  @override
  late final GeneratedColumn<String> ageRange = GeneratedColumn<String>(
    'age_range',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoUrlMeta = const VerificationMeta(
    'photoUrl',
  );
  @override
  late final GeneratedColumn<String> photoUrl = GeneratedColumn<String>(
    'photo_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _preferredLanguageMeta = const VerificationMeta(
    'preferredLanguage',
  );
  @override
  late final GeneratedColumn<String> preferredLanguage =
      GeneratedColumn<String>(
        'preferred_language',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('en'),
      );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UTC'),
  );
  static const VerificationMeta _emergencyContactNameMeta =
      const VerificationMeta('emergencyContactName');
  @override
  late final GeneratedColumn<String> emergencyContactName =
      GeneratedColumn<String>(
        'emergency_contact_name',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _emergencyContactPhoneMeta =
      const VerificationMeta('emergencyContactPhone');
  @override
  late final GeneratedColumn<String> emergencyContactPhone =
      GeneratedColumn<String>(
        'emergency_contact_phone',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _healthcareProviderMeta =
      const VerificationMeta('healthcareProvider');
  @override
  late final GeneratedColumn<String> healthcareProvider =
      GeneratedColumn<String>(
        'healthcare_provider',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _pharmacyDetailsMeta = const VerificationMeta(
    'pharmacyDetails',
  );
  @override
  late final GeneratedColumn<String> pharmacyDetails = GeneratedColumn<String>(
    'pharmacy_details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isLocalOfflineOnlyMeta =
      const VerificationMeta('isLocalOfflineOnly');
  @override
  late final GeneratedColumn<bool> isLocalOfflineOnly = GeneratedColumn<bool>(
    'is_local_offline_only',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_local_offline_only" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    uid,
    email,
    fullName,
    dateOfBirthIso,
    ageRange,
    photoUrl,
    preferredLanguage,
    timezone,
    emergencyContactName,
    emergencyContactPhone,
    healthcareProvider,
    pharmacyDetails,
    isLocalOfflineOnly,
    onboardingCompleted,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('date_of_birth_iso')) {
      context.handle(
        _dateOfBirthIsoMeta,
        dateOfBirthIso.isAcceptableOrUnknown(
          data['date_of_birth_iso']!,
          _dateOfBirthIsoMeta,
        ),
      );
    }
    if (data.containsKey('age_range')) {
      context.handle(
        _ageRangeMeta,
        ageRange.isAcceptableOrUnknown(data['age_range']!, _ageRangeMeta),
      );
    }
    if (data.containsKey('photo_url')) {
      context.handle(
        _photoUrlMeta,
        photoUrl.isAcceptableOrUnknown(data['photo_url']!, _photoUrlMeta),
      );
    }
    if (data.containsKey('preferred_language')) {
      context.handle(
        _preferredLanguageMeta,
        preferredLanguage.isAcceptableOrUnknown(
          data['preferred_language']!,
          _preferredLanguageMeta,
        ),
      );
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    }
    if (data.containsKey('emergency_contact_name')) {
      context.handle(
        _emergencyContactNameMeta,
        emergencyContactName.isAcceptableOrUnknown(
          data['emergency_contact_name']!,
          _emergencyContactNameMeta,
        ),
      );
    }
    if (data.containsKey('emergency_contact_phone')) {
      context.handle(
        _emergencyContactPhoneMeta,
        emergencyContactPhone.isAcceptableOrUnknown(
          data['emergency_contact_phone']!,
          _emergencyContactPhoneMeta,
        ),
      );
    }
    if (data.containsKey('healthcare_provider')) {
      context.handle(
        _healthcareProviderMeta,
        healthcareProvider.isAcceptableOrUnknown(
          data['healthcare_provider']!,
          _healthcareProviderMeta,
        ),
      );
    }
    if (data.containsKey('pharmacy_details')) {
      context.handle(
        _pharmacyDetailsMeta,
        pharmacyDetails.isAcceptableOrUnknown(
          data['pharmacy_details']!,
          _pharmacyDetailsMeta,
        ),
      );
    }
    if (data.containsKey('is_local_offline_only')) {
      context.handle(
        _isLocalOfflineOnlyMeta,
        isLocalOfflineOnly.isAcceptableOrUnknown(
          data['is_local_offline_only']!,
          _isLocalOfflineOnlyMeta,
        ),
      );
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid};
  @override
  UserProfile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfile(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      dateOfBirthIso: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_of_birth_iso'],
      ),
      ageRange: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}age_range'],
      ),
      photoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_url'],
      ),
      preferredLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_language'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      emergencyContactName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact_name'],
      ),
      emergencyContactPhone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emergency_contact_phone'],
      ),
      healthcareProvider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}healthcare_provider'],
      ),
      pharmacyDetails: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pharmacy_details'],
      ),
      isLocalOfflineOnly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_local_offline_only'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfile extends DataClass implements Insertable<UserProfile> {
  final String uid;
  final String? email;
  final String fullName;
  final String? dateOfBirthIso;
  final String? ageRange;
  final String? photoUrl;
  final String preferredLanguage;
  final String timezone;
  final String? emergencyContactName;
  final String? emergencyContactPhone;
  final String? healthcareProvider;
  final String? pharmacyDetails;
  final bool isLocalOfflineOnly;
  final bool onboardingCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  const UserProfile({
    required this.uid,
    this.email,
    required this.fullName,
    this.dateOfBirthIso,
    this.ageRange,
    this.photoUrl,
    required this.preferredLanguage,
    required this.timezone,
    this.emergencyContactName,
    this.emergencyContactPhone,
    this.healthcareProvider,
    this.pharmacyDetails,
    required this.isLocalOfflineOnly,
    required this.onboardingCompleted,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['full_name'] = Variable<String>(fullName);
    if (!nullToAbsent || dateOfBirthIso != null) {
      map['date_of_birth_iso'] = Variable<String>(dateOfBirthIso);
    }
    if (!nullToAbsent || ageRange != null) {
      map['age_range'] = Variable<String>(ageRange);
    }
    if (!nullToAbsent || photoUrl != null) {
      map['photo_url'] = Variable<String>(photoUrl);
    }
    map['preferred_language'] = Variable<String>(preferredLanguage);
    map['timezone'] = Variable<String>(timezone);
    if (!nullToAbsent || emergencyContactName != null) {
      map['emergency_contact_name'] = Variable<String>(emergencyContactName);
    }
    if (!nullToAbsent || emergencyContactPhone != null) {
      map['emergency_contact_phone'] = Variable<String>(emergencyContactPhone);
    }
    if (!nullToAbsent || healthcareProvider != null) {
      map['healthcare_provider'] = Variable<String>(healthcareProvider);
    }
    if (!nullToAbsent || pharmacyDetails != null) {
      map['pharmacy_details'] = Variable<String>(pharmacyDetails);
    }
    map['is_local_offline_only'] = Variable<bool>(isLocalOfflineOnly);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      uid: Value(uid),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      fullName: Value(fullName),
      dateOfBirthIso: dateOfBirthIso == null && nullToAbsent
          ? const Value.absent()
          : Value(dateOfBirthIso),
      ageRange: ageRange == null && nullToAbsent
          ? const Value.absent()
          : Value(ageRange),
      photoUrl: photoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(photoUrl),
      preferredLanguage: Value(preferredLanguage),
      timezone: Value(timezone),
      emergencyContactName: emergencyContactName == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyContactName),
      emergencyContactPhone: emergencyContactPhone == null && nullToAbsent
          ? const Value.absent()
          : Value(emergencyContactPhone),
      healthcareProvider: healthcareProvider == null && nullToAbsent
          ? const Value.absent()
          : Value(healthcareProvider),
      pharmacyDetails: pharmacyDetails == null && nullToAbsent
          ? const Value.absent()
          : Value(pharmacyDetails),
      isLocalOfflineOnly: Value(isLocalOfflineOnly),
      onboardingCompleted: Value(onboardingCompleted),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfile(
      uid: serializer.fromJson<String>(json['uid']),
      email: serializer.fromJson<String?>(json['email']),
      fullName: serializer.fromJson<String>(json['fullName']),
      dateOfBirthIso: serializer.fromJson<String?>(json['dateOfBirthIso']),
      ageRange: serializer.fromJson<String?>(json['ageRange']),
      photoUrl: serializer.fromJson<String?>(json['photoUrl']),
      preferredLanguage: serializer.fromJson<String>(json['preferredLanguage']),
      timezone: serializer.fromJson<String>(json['timezone']),
      emergencyContactName: serializer.fromJson<String?>(
        json['emergencyContactName'],
      ),
      emergencyContactPhone: serializer.fromJson<String?>(
        json['emergencyContactPhone'],
      ),
      healthcareProvider: serializer.fromJson<String?>(
        json['healthcareProvider'],
      ),
      pharmacyDetails: serializer.fromJson<String?>(json['pharmacyDetails']),
      isLocalOfflineOnly: serializer.fromJson<bool>(json['isLocalOfflineOnly']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'email': serializer.toJson<String?>(email),
      'fullName': serializer.toJson<String>(fullName),
      'dateOfBirthIso': serializer.toJson<String?>(dateOfBirthIso),
      'ageRange': serializer.toJson<String?>(ageRange),
      'photoUrl': serializer.toJson<String?>(photoUrl),
      'preferredLanguage': serializer.toJson<String>(preferredLanguage),
      'timezone': serializer.toJson<String>(timezone),
      'emergencyContactName': serializer.toJson<String?>(emergencyContactName),
      'emergencyContactPhone': serializer.toJson<String?>(
        emergencyContactPhone,
      ),
      'healthcareProvider': serializer.toJson<String?>(healthcareProvider),
      'pharmacyDetails': serializer.toJson<String?>(pharmacyDetails),
      'isLocalOfflineOnly': serializer.toJson<bool>(isLocalOfflineOnly),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfile copyWith({
    String? uid,
    Value<String?> email = const Value.absent(),
    String? fullName,
    Value<String?> dateOfBirthIso = const Value.absent(),
    Value<String?> ageRange = const Value.absent(),
    Value<String?> photoUrl = const Value.absent(),
    String? preferredLanguage,
    String? timezone,
    Value<String?> emergencyContactName = const Value.absent(),
    Value<String?> emergencyContactPhone = const Value.absent(),
    Value<String?> healthcareProvider = const Value.absent(),
    Value<String?> pharmacyDetails = const Value.absent(),
    bool? isLocalOfflineOnly,
    bool? onboardingCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => UserProfile(
    uid: uid ?? this.uid,
    email: email.present ? email.value : this.email,
    fullName: fullName ?? this.fullName,
    dateOfBirthIso: dateOfBirthIso.present
        ? dateOfBirthIso.value
        : this.dateOfBirthIso,
    ageRange: ageRange.present ? ageRange.value : this.ageRange,
    photoUrl: photoUrl.present ? photoUrl.value : this.photoUrl,
    preferredLanguage: preferredLanguage ?? this.preferredLanguage,
    timezone: timezone ?? this.timezone,
    emergencyContactName: emergencyContactName.present
        ? emergencyContactName.value
        : this.emergencyContactName,
    emergencyContactPhone: emergencyContactPhone.present
        ? emergencyContactPhone.value
        : this.emergencyContactPhone,
    healthcareProvider: healthcareProvider.present
        ? healthcareProvider.value
        : this.healthcareProvider,
    pharmacyDetails: pharmacyDetails.present
        ? pharmacyDetails.value
        : this.pharmacyDetails,
    isLocalOfflineOnly: isLocalOfflineOnly ?? this.isLocalOfflineOnly,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfile copyWithCompanion(UserProfilesCompanion data) {
    return UserProfile(
      uid: data.uid.present ? data.uid.value : this.uid,
      email: data.email.present ? data.email.value : this.email,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      dateOfBirthIso: data.dateOfBirthIso.present
          ? data.dateOfBirthIso.value
          : this.dateOfBirthIso,
      ageRange: data.ageRange.present ? data.ageRange.value : this.ageRange,
      photoUrl: data.photoUrl.present ? data.photoUrl.value : this.photoUrl,
      preferredLanguage: data.preferredLanguage.present
          ? data.preferredLanguage.value
          : this.preferredLanguage,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      emergencyContactName: data.emergencyContactName.present
          ? data.emergencyContactName.value
          : this.emergencyContactName,
      emergencyContactPhone: data.emergencyContactPhone.present
          ? data.emergencyContactPhone.value
          : this.emergencyContactPhone,
      healthcareProvider: data.healthcareProvider.present
          ? data.healthcareProvider.value
          : this.healthcareProvider,
      pharmacyDetails: data.pharmacyDetails.present
          ? data.pharmacyDetails.value
          : this.pharmacyDetails,
      isLocalOfflineOnly: data.isLocalOfflineOnly.present
          ? data.isLocalOfflineOnly.value
          : this.isLocalOfflineOnly,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfile(')
          ..write('uid: $uid, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirthIso: $dateOfBirthIso, ')
          ..write('ageRange: $ageRange, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('preferredLanguage: $preferredLanguage, ')
          ..write('timezone: $timezone, ')
          ..write('emergencyContactName: $emergencyContactName, ')
          ..write('emergencyContactPhone: $emergencyContactPhone, ')
          ..write('healthcareProvider: $healthcareProvider, ')
          ..write('pharmacyDetails: $pharmacyDetails, ')
          ..write('isLocalOfflineOnly: $isLocalOfflineOnly, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uid,
    email,
    fullName,
    dateOfBirthIso,
    ageRange,
    photoUrl,
    preferredLanguage,
    timezone,
    emergencyContactName,
    emergencyContactPhone,
    healthcareProvider,
    pharmacyDetails,
    isLocalOfflineOnly,
    onboardingCompleted,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfile &&
          other.uid == this.uid &&
          other.email == this.email &&
          other.fullName == this.fullName &&
          other.dateOfBirthIso == this.dateOfBirthIso &&
          other.ageRange == this.ageRange &&
          other.photoUrl == this.photoUrl &&
          other.preferredLanguage == this.preferredLanguage &&
          other.timezone == this.timezone &&
          other.emergencyContactName == this.emergencyContactName &&
          other.emergencyContactPhone == this.emergencyContactPhone &&
          other.healthcareProvider == this.healthcareProvider &&
          other.pharmacyDetails == this.pharmacyDetails &&
          other.isLocalOfflineOnly == this.isLocalOfflineOnly &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfile> {
  final Value<String> uid;
  final Value<String?> email;
  final Value<String> fullName;
  final Value<String?> dateOfBirthIso;
  final Value<String?> ageRange;
  final Value<String?> photoUrl;
  final Value<String> preferredLanguage;
  final Value<String> timezone;
  final Value<String?> emergencyContactName;
  final Value<String?> emergencyContactPhone;
  final Value<String?> healthcareProvider;
  final Value<String?> pharmacyDetails;
  final Value<bool> isLocalOfflineOnly;
  final Value<bool> onboardingCompleted;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserProfilesCompanion({
    this.uid = const Value.absent(),
    this.email = const Value.absent(),
    this.fullName = const Value.absent(),
    this.dateOfBirthIso = const Value.absent(),
    this.ageRange = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.preferredLanguage = const Value.absent(),
    this.timezone = const Value.absent(),
    this.emergencyContactName = const Value.absent(),
    this.emergencyContactPhone = const Value.absent(),
    this.healthcareProvider = const Value.absent(),
    this.pharmacyDetails = const Value.absent(),
    this.isLocalOfflineOnly = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    required String uid,
    this.email = const Value.absent(),
    required String fullName,
    this.dateOfBirthIso = const Value.absent(),
    this.ageRange = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.preferredLanguage = const Value.absent(),
    this.timezone = const Value.absent(),
    this.emergencyContactName = const Value.absent(),
    this.emergencyContactPhone = const Value.absent(),
    this.healthcareProvider = const Value.absent(),
    this.pharmacyDetails = const Value.absent(),
    this.isLocalOfflineOnly = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       fullName = Value(fullName),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<UserProfile> custom({
    Expression<String>? uid,
    Expression<String>? email,
    Expression<String>? fullName,
    Expression<String>? dateOfBirthIso,
    Expression<String>? ageRange,
    Expression<String>? photoUrl,
    Expression<String>? preferredLanguage,
    Expression<String>? timezone,
    Expression<String>? emergencyContactName,
    Expression<String>? emergencyContactPhone,
    Expression<String>? healthcareProvider,
    Expression<String>? pharmacyDetails,
    Expression<bool>? isLocalOfflineOnly,
    Expression<bool>? onboardingCompleted,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (email != null) 'email': email,
      if (fullName != null) 'full_name': fullName,
      if (dateOfBirthIso != null) 'date_of_birth_iso': dateOfBirthIso,
      if (ageRange != null) 'age_range': ageRange,
      if (photoUrl != null) 'photo_url': photoUrl,
      if (preferredLanguage != null) 'preferred_language': preferredLanguage,
      if (timezone != null) 'timezone': timezone,
      if (emergencyContactName != null)
        'emergency_contact_name': emergencyContactName,
      if (emergencyContactPhone != null)
        'emergency_contact_phone': emergencyContactPhone,
      if (healthcareProvider != null) 'healthcare_provider': healthcareProvider,
      if (pharmacyDetails != null) 'pharmacy_details': pharmacyDetails,
      if (isLocalOfflineOnly != null)
        'is_local_offline_only': isLocalOfflineOnly,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserProfilesCompanion copyWith({
    Value<String>? uid,
    Value<String?>? email,
    Value<String>? fullName,
    Value<String?>? dateOfBirthIso,
    Value<String?>? ageRange,
    Value<String?>? photoUrl,
    Value<String>? preferredLanguage,
    Value<String>? timezone,
    Value<String?>? emergencyContactName,
    Value<String?>? emergencyContactPhone,
    Value<String?>? healthcareProvider,
    Value<String?>? pharmacyDetails,
    Value<bool>? isLocalOfflineOnly,
    Value<bool>? onboardingCompleted,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserProfilesCompanion(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      dateOfBirthIso: dateOfBirthIso ?? this.dateOfBirthIso,
      ageRange: ageRange ?? this.ageRange,
      photoUrl: photoUrl ?? this.photoUrl,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      timezone: timezone ?? this.timezone,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone:
          emergencyContactPhone ?? this.emergencyContactPhone,
      healthcareProvider: healthcareProvider ?? this.healthcareProvider,
      pharmacyDetails: pharmacyDetails ?? this.pharmacyDetails,
      isLocalOfflineOnly: isLocalOfflineOnly ?? this.isLocalOfflineOnly,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (dateOfBirthIso.present) {
      map['date_of_birth_iso'] = Variable<String>(dateOfBirthIso.value);
    }
    if (ageRange.present) {
      map['age_range'] = Variable<String>(ageRange.value);
    }
    if (photoUrl.present) {
      map['photo_url'] = Variable<String>(photoUrl.value);
    }
    if (preferredLanguage.present) {
      map['preferred_language'] = Variable<String>(preferredLanguage.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (emergencyContactName.present) {
      map['emergency_contact_name'] = Variable<String>(
        emergencyContactName.value,
      );
    }
    if (emergencyContactPhone.present) {
      map['emergency_contact_phone'] = Variable<String>(
        emergencyContactPhone.value,
      );
    }
    if (healthcareProvider.present) {
      map['healthcare_provider'] = Variable<String>(healthcareProvider.value);
    }
    if (pharmacyDetails.present) {
      map['pharmacy_details'] = Variable<String>(pharmacyDetails.value);
    }
    if (isLocalOfflineOnly.present) {
      map['is_local_offline_only'] = Variable<bool>(isLocalOfflineOnly.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('uid: $uid, ')
          ..write('email: $email, ')
          ..write('fullName: $fullName, ')
          ..write('dateOfBirthIso: $dateOfBirthIso, ')
          ..write('ageRange: $ageRange, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('preferredLanguage: $preferredLanguage, ')
          ..write('timezone: $timezone, ')
          ..write('emergencyContactName: $emergencyContactName, ')
          ..write('emergencyContactPhone: $emergencyContactPhone, ')
          ..write('healthcareProvider: $healthcareProvider, ')
          ..write('pharmacyDetails: $pharmacyDetails, ')
          ..write('isLocalOfflineOnly: $isLocalOfflineOnly, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserSettingsTable extends UserSettings
    with TableInfo<$UserSettingsTable, UserSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _textScaleFactorMeta = const VerificationMeta(
    'textScaleFactor',
  );
  @override
  late final GeneratedColumn<double> textScaleFactor = GeneratedColumn<double>(
    'text_scale_factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _highContrastMeta = const VerificationMeta(
    'highContrast',
  );
  @override
  late final GeneratedColumn<bool> highContrast = GeneratedColumn<bool>(
    'high_contrast',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("high_contrast" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reducedMotionMeta = const VerificationMeta(
    'reducedMotion',
  );
  @override
  late final GeneratedColumn<bool> reducedMotion = GeneratedColumn<bool>(
    'reduced_motion',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reduced_motion" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _preferredReminderSoundMeta =
      const VerificationMeta('preferredReminderSound');
  @override
  late final GeneratedColumn<String> preferredReminderSound =
      GeneratedColumn<String>(
        'preferred_reminder_sound',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('DosePal Gentle Chime'),
      );
  static const VerificationMeta _voicePreferenceMeta = const VerificationMeta(
    'voicePreference',
  );
  @override
  late final GeneratedColumn<String> voicePreference = GeneratedColumn<String>(
    'voice_preference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Warm Neutral (Default)'),
  );
  static const VerificationMeta _speakingSpeedMeta = const VerificationMeta(
    'speakingSpeed',
  );
  @override
  late final GeneratedColumn<double> speakingSpeed = GeneratedColumn<double>(
    'speaking_speed',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _voiceVolumeMeta = const VerificationMeta(
    'voiceVolume',
  );
  @override
  late final GeneratedColumn<double> voiceVolume = GeneratedColumn<double>(
    'voice_volume',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _voiceCallEnabledMeta = const VerificationMeta(
    'voiceCallEnabled',
  );
  @override
  late final GeneratedColumn<bool> voiceCallEnabled = GeneratedColumn<bool>(
    'voice_call_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("voice_call_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _privacyModeMeta = const VerificationMeta(
    'privacyMode',
  );
  @override
  late final GeneratedColumn<bool> privacyMode = GeneratedColumn<bool>(
    'privacy_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("privacy_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _vibrationEnabledMeta = const VerificationMeta(
    'vibrationEnabled',
  );
  @override
  late final GeneratedColumn<bool> vibrationEnabled = GeneratedColumn<bool>(
    'vibration_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("vibration_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _quietHoursStartMeta = const VerificationMeta(
    'quietHoursStart',
  );
  @override
  late final GeneratedColumn<String> quietHoursStart = GeneratedColumn<String>(
    'quiet_hours_start',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quietHoursEndMeta = const VerificationMeta(
    'quietHoursEnd',
  );
  @override
  late final GeneratedColumn<String> quietHoursEnd = GeneratedColumn<String>(
    'quiet_hours_end',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retryNotificationEnabledMeta =
      const VerificationMeta('retryNotificationEnabled');
  @override
  late final GeneratedColumn<bool> retryNotificationEnabled =
      GeneratedColumn<bool>(
        'retry_notification_enabled',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("retry_notification_enabled" IN (0, 1))',
        ),
        defaultValue: const Constant(true),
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
  @override
  List<GeneratedColumn> get $columns => [
    uid,
    themeMode,
    textScaleFactor,
    highContrast,
    reducedMotion,
    preferredReminderSound,
    voicePreference,
    speakingSpeed,
    voiceVolume,
    voiceCallEnabled,
    privacyMode,
    vibrationEnabled,
    quietHoursStart,
    quietHoursEnd,
    retryNotificationEnabled,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('text_scale_factor')) {
      context.handle(
        _textScaleFactorMeta,
        textScaleFactor.isAcceptableOrUnknown(
          data['text_scale_factor']!,
          _textScaleFactorMeta,
        ),
      );
    }
    if (data.containsKey('high_contrast')) {
      context.handle(
        _highContrastMeta,
        highContrast.isAcceptableOrUnknown(
          data['high_contrast']!,
          _highContrastMeta,
        ),
      );
    }
    if (data.containsKey('reduced_motion')) {
      context.handle(
        _reducedMotionMeta,
        reducedMotion.isAcceptableOrUnknown(
          data['reduced_motion']!,
          _reducedMotionMeta,
        ),
      );
    }
    if (data.containsKey('preferred_reminder_sound')) {
      context.handle(
        _preferredReminderSoundMeta,
        preferredReminderSound.isAcceptableOrUnknown(
          data['preferred_reminder_sound']!,
          _preferredReminderSoundMeta,
        ),
      );
    }
    if (data.containsKey('voice_preference')) {
      context.handle(
        _voicePreferenceMeta,
        voicePreference.isAcceptableOrUnknown(
          data['voice_preference']!,
          _voicePreferenceMeta,
        ),
      );
    }
    if (data.containsKey('speaking_speed')) {
      context.handle(
        _speakingSpeedMeta,
        speakingSpeed.isAcceptableOrUnknown(
          data['speaking_speed']!,
          _speakingSpeedMeta,
        ),
      );
    }
    if (data.containsKey('voice_volume')) {
      context.handle(
        _voiceVolumeMeta,
        voiceVolume.isAcceptableOrUnknown(
          data['voice_volume']!,
          _voiceVolumeMeta,
        ),
      );
    }
    if (data.containsKey('voice_call_enabled')) {
      context.handle(
        _voiceCallEnabledMeta,
        voiceCallEnabled.isAcceptableOrUnknown(
          data['voice_call_enabled']!,
          _voiceCallEnabledMeta,
        ),
      );
    }
    if (data.containsKey('privacy_mode')) {
      context.handle(
        _privacyModeMeta,
        privacyMode.isAcceptableOrUnknown(
          data['privacy_mode']!,
          _privacyModeMeta,
        ),
      );
    }
    if (data.containsKey('vibration_enabled')) {
      context.handle(
        _vibrationEnabledMeta,
        vibrationEnabled.isAcceptableOrUnknown(
          data['vibration_enabled']!,
          _vibrationEnabledMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_start')) {
      context.handle(
        _quietHoursStartMeta,
        quietHoursStart.isAcceptableOrUnknown(
          data['quiet_hours_start']!,
          _quietHoursStartMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_end')) {
      context.handle(
        _quietHoursEndMeta,
        quietHoursEnd.isAcceptableOrUnknown(
          data['quiet_hours_end']!,
          _quietHoursEndMeta,
        ),
      );
    }
    if (data.containsKey('retry_notification_enabled')) {
      context.handle(
        _retryNotificationEnabledMeta,
        retryNotificationEnabled.isAcceptableOrUnknown(
          data['retry_notification_enabled']!,
          _retryNotificationEnabledMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uid};
  @override
  UserSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserSetting(
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      textScaleFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}text_scale_factor'],
      )!,
      highContrast: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}high_contrast'],
      )!,
      reducedMotion: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reduced_motion'],
      )!,
      preferredReminderSound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preferred_reminder_sound'],
      )!,
      voicePreference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voice_preference'],
      )!,
      speakingSpeed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speaking_speed'],
      )!,
      voiceVolume: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}voice_volume'],
      )!,
      voiceCallEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}voice_call_enabled'],
      )!,
      privacyMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}privacy_mode'],
      )!,
      vibrationEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}vibration_enabled'],
      )!,
      quietHoursStart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiet_hours_start'],
      ),
      quietHoursEnd: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quiet_hours_end'],
      ),
      retryNotificationEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retry_notification_enabled'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserSettingsTable createAlias(String alias) {
    return $UserSettingsTable(attachedDatabase, alias);
  }
}

class UserSetting extends DataClass implements Insertable<UserSetting> {
  final String uid;
  final String themeMode;
  final double textScaleFactor;
  final bool highContrast;
  final bool reducedMotion;
  final String preferredReminderSound;
  final String voicePreference;
  final double speakingSpeed;
  final double voiceVolume;
  final bool voiceCallEnabled;
  final bool privacyMode;
  final bool vibrationEnabled;
  final String? quietHoursStart;
  final String? quietHoursEnd;
  final bool retryNotificationEnabled;
  final DateTime updatedAt;
  const UserSetting({
    required this.uid,
    required this.themeMode,
    required this.textScaleFactor,
    required this.highContrast,
    required this.reducedMotion,
    required this.preferredReminderSound,
    required this.voicePreference,
    required this.speakingSpeed,
    required this.voiceVolume,
    required this.voiceCallEnabled,
    required this.privacyMode,
    required this.vibrationEnabled,
    this.quietHoursStart,
    this.quietHoursEnd,
    required this.retryNotificationEnabled,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uid'] = Variable<String>(uid);
    map['theme_mode'] = Variable<String>(themeMode);
    map['text_scale_factor'] = Variable<double>(textScaleFactor);
    map['high_contrast'] = Variable<bool>(highContrast);
    map['reduced_motion'] = Variable<bool>(reducedMotion);
    map['preferred_reminder_sound'] = Variable<String>(preferredReminderSound);
    map['voice_preference'] = Variable<String>(voicePreference);
    map['speaking_speed'] = Variable<double>(speakingSpeed);
    map['voice_volume'] = Variable<double>(voiceVolume);
    map['voice_call_enabled'] = Variable<bool>(voiceCallEnabled);
    map['privacy_mode'] = Variable<bool>(privacyMode);
    map['vibration_enabled'] = Variable<bool>(vibrationEnabled);
    if (!nullToAbsent || quietHoursStart != null) {
      map['quiet_hours_start'] = Variable<String>(quietHoursStart);
    }
    if (!nullToAbsent || quietHoursEnd != null) {
      map['quiet_hours_end'] = Variable<String>(quietHoursEnd);
    }
    map['retry_notification_enabled'] = Variable<bool>(
      retryNotificationEnabled,
    );
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserSettingsCompanion toCompanion(bool nullToAbsent) {
    return UserSettingsCompanion(
      uid: Value(uid),
      themeMode: Value(themeMode),
      textScaleFactor: Value(textScaleFactor),
      highContrast: Value(highContrast),
      reducedMotion: Value(reducedMotion),
      preferredReminderSound: Value(preferredReminderSound),
      voicePreference: Value(voicePreference),
      speakingSpeed: Value(speakingSpeed),
      voiceVolume: Value(voiceVolume),
      voiceCallEnabled: Value(voiceCallEnabled),
      privacyMode: Value(privacyMode),
      vibrationEnabled: Value(vibrationEnabled),
      quietHoursStart: quietHoursStart == null && nullToAbsent
          ? const Value.absent()
          : Value(quietHoursStart),
      quietHoursEnd: quietHoursEnd == null && nullToAbsent
          ? const Value.absent()
          : Value(quietHoursEnd),
      retryNotificationEnabled: Value(retryNotificationEnabled),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserSetting(
      uid: serializer.fromJson<String>(json['uid']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      textScaleFactor: serializer.fromJson<double>(json['textScaleFactor']),
      highContrast: serializer.fromJson<bool>(json['highContrast']),
      reducedMotion: serializer.fromJson<bool>(json['reducedMotion']),
      preferredReminderSound: serializer.fromJson<String>(
        json['preferredReminderSound'],
      ),
      voicePreference: serializer.fromJson<String>(json['voicePreference']),
      speakingSpeed: serializer.fromJson<double>(json['speakingSpeed']),
      voiceVolume: serializer.fromJson<double>(json['voiceVolume']),
      voiceCallEnabled: serializer.fromJson<bool>(json['voiceCallEnabled']),
      privacyMode: serializer.fromJson<bool>(json['privacyMode']),
      vibrationEnabled: serializer.fromJson<bool>(json['vibrationEnabled']),
      quietHoursStart: serializer.fromJson<String?>(json['quietHoursStart']),
      quietHoursEnd: serializer.fromJson<String?>(json['quietHoursEnd']),
      retryNotificationEnabled: serializer.fromJson<bool>(
        json['retryNotificationEnabled'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uid': serializer.toJson<String>(uid),
      'themeMode': serializer.toJson<String>(themeMode),
      'textScaleFactor': serializer.toJson<double>(textScaleFactor),
      'highContrast': serializer.toJson<bool>(highContrast),
      'reducedMotion': serializer.toJson<bool>(reducedMotion),
      'preferredReminderSound': serializer.toJson<String>(
        preferredReminderSound,
      ),
      'voicePreference': serializer.toJson<String>(voicePreference),
      'speakingSpeed': serializer.toJson<double>(speakingSpeed),
      'voiceVolume': serializer.toJson<double>(voiceVolume),
      'voiceCallEnabled': serializer.toJson<bool>(voiceCallEnabled),
      'privacyMode': serializer.toJson<bool>(privacyMode),
      'vibrationEnabled': serializer.toJson<bool>(vibrationEnabled),
      'quietHoursStart': serializer.toJson<String?>(quietHoursStart),
      'quietHoursEnd': serializer.toJson<String?>(quietHoursEnd),
      'retryNotificationEnabled': serializer.toJson<bool>(
        retryNotificationEnabled,
      ),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserSetting copyWith({
    String? uid,
    String? themeMode,
    double? textScaleFactor,
    bool? highContrast,
    bool? reducedMotion,
    String? preferredReminderSound,
    String? voicePreference,
    double? speakingSpeed,
    double? voiceVolume,
    bool? voiceCallEnabled,
    bool? privacyMode,
    bool? vibrationEnabled,
    Value<String?> quietHoursStart = const Value.absent(),
    Value<String?> quietHoursEnd = const Value.absent(),
    bool? retryNotificationEnabled,
    DateTime? updatedAt,
  }) => UserSetting(
    uid: uid ?? this.uid,
    themeMode: themeMode ?? this.themeMode,
    textScaleFactor: textScaleFactor ?? this.textScaleFactor,
    highContrast: highContrast ?? this.highContrast,
    reducedMotion: reducedMotion ?? this.reducedMotion,
    preferredReminderSound:
        preferredReminderSound ?? this.preferredReminderSound,
    voicePreference: voicePreference ?? this.voicePreference,
    speakingSpeed: speakingSpeed ?? this.speakingSpeed,
    voiceVolume: voiceVolume ?? this.voiceVolume,
    voiceCallEnabled: voiceCallEnabled ?? this.voiceCallEnabled,
    privacyMode: privacyMode ?? this.privacyMode,
    vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
    quietHoursStart: quietHoursStart.present
        ? quietHoursStart.value
        : this.quietHoursStart,
    quietHoursEnd: quietHoursEnd.present
        ? quietHoursEnd.value
        : this.quietHoursEnd,
    retryNotificationEnabled:
        retryNotificationEnabled ?? this.retryNotificationEnabled,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserSetting copyWithCompanion(UserSettingsCompanion data) {
    return UserSetting(
      uid: data.uid.present ? data.uid.value : this.uid,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      textScaleFactor: data.textScaleFactor.present
          ? data.textScaleFactor.value
          : this.textScaleFactor,
      highContrast: data.highContrast.present
          ? data.highContrast.value
          : this.highContrast,
      reducedMotion: data.reducedMotion.present
          ? data.reducedMotion.value
          : this.reducedMotion,
      preferredReminderSound: data.preferredReminderSound.present
          ? data.preferredReminderSound.value
          : this.preferredReminderSound,
      voicePreference: data.voicePreference.present
          ? data.voicePreference.value
          : this.voicePreference,
      speakingSpeed: data.speakingSpeed.present
          ? data.speakingSpeed.value
          : this.speakingSpeed,
      voiceVolume: data.voiceVolume.present
          ? data.voiceVolume.value
          : this.voiceVolume,
      voiceCallEnabled: data.voiceCallEnabled.present
          ? data.voiceCallEnabled.value
          : this.voiceCallEnabled,
      privacyMode: data.privacyMode.present
          ? data.privacyMode.value
          : this.privacyMode,
      vibrationEnabled: data.vibrationEnabled.present
          ? data.vibrationEnabled.value
          : this.vibrationEnabled,
      quietHoursStart: data.quietHoursStart.present
          ? data.quietHoursStart.value
          : this.quietHoursStart,
      quietHoursEnd: data.quietHoursEnd.present
          ? data.quietHoursEnd.value
          : this.quietHoursEnd,
      retryNotificationEnabled: data.retryNotificationEnabled.present
          ? data.retryNotificationEnabled.value
          : this.retryNotificationEnabled,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserSetting(')
          ..write('uid: $uid, ')
          ..write('themeMode: $themeMode, ')
          ..write('textScaleFactor: $textScaleFactor, ')
          ..write('highContrast: $highContrast, ')
          ..write('reducedMotion: $reducedMotion, ')
          ..write('preferredReminderSound: $preferredReminderSound, ')
          ..write('voicePreference: $voicePreference, ')
          ..write('speakingSpeed: $speakingSpeed, ')
          ..write('voiceVolume: $voiceVolume, ')
          ..write('voiceCallEnabled: $voiceCallEnabled, ')
          ..write('privacyMode: $privacyMode, ')
          ..write('vibrationEnabled: $vibrationEnabled, ')
          ..write('quietHoursStart: $quietHoursStart, ')
          ..write('quietHoursEnd: $quietHoursEnd, ')
          ..write('retryNotificationEnabled: $retryNotificationEnabled, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uid,
    themeMode,
    textScaleFactor,
    highContrast,
    reducedMotion,
    preferredReminderSound,
    voicePreference,
    speakingSpeed,
    voiceVolume,
    voiceCallEnabled,
    privacyMode,
    vibrationEnabled,
    quietHoursStart,
    quietHoursEnd,
    retryNotificationEnabled,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserSetting &&
          other.uid == this.uid &&
          other.themeMode == this.themeMode &&
          other.textScaleFactor == this.textScaleFactor &&
          other.highContrast == this.highContrast &&
          other.reducedMotion == this.reducedMotion &&
          other.preferredReminderSound == this.preferredReminderSound &&
          other.voicePreference == this.voicePreference &&
          other.speakingSpeed == this.speakingSpeed &&
          other.voiceVolume == this.voiceVolume &&
          other.voiceCallEnabled == this.voiceCallEnabled &&
          other.privacyMode == this.privacyMode &&
          other.vibrationEnabled == this.vibrationEnabled &&
          other.quietHoursStart == this.quietHoursStart &&
          other.quietHoursEnd == this.quietHoursEnd &&
          other.retryNotificationEnabled == this.retryNotificationEnabled &&
          other.updatedAt == this.updatedAt);
}

class UserSettingsCompanion extends UpdateCompanion<UserSetting> {
  final Value<String> uid;
  final Value<String> themeMode;
  final Value<double> textScaleFactor;
  final Value<bool> highContrast;
  final Value<bool> reducedMotion;
  final Value<String> preferredReminderSound;
  final Value<String> voicePreference;
  final Value<double> speakingSpeed;
  final Value<double> voiceVolume;
  final Value<bool> voiceCallEnabled;
  final Value<bool> privacyMode;
  final Value<bool> vibrationEnabled;
  final Value<String?> quietHoursStart;
  final Value<String?> quietHoursEnd;
  final Value<bool> retryNotificationEnabled;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const UserSettingsCompanion({
    this.uid = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.textScaleFactor = const Value.absent(),
    this.highContrast = const Value.absent(),
    this.reducedMotion = const Value.absent(),
    this.preferredReminderSound = const Value.absent(),
    this.voicePreference = const Value.absent(),
    this.speakingSpeed = const Value.absent(),
    this.voiceVolume = const Value.absent(),
    this.voiceCallEnabled = const Value.absent(),
    this.privacyMode = const Value.absent(),
    this.vibrationEnabled = const Value.absent(),
    this.quietHoursStart = const Value.absent(),
    this.quietHoursEnd = const Value.absent(),
    this.retryNotificationEnabled = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UserSettingsCompanion.insert({
    required String uid,
    this.themeMode = const Value.absent(),
    this.textScaleFactor = const Value.absent(),
    this.highContrast = const Value.absent(),
    this.reducedMotion = const Value.absent(),
    this.preferredReminderSound = const Value.absent(),
    this.voicePreference = const Value.absent(),
    this.speakingSpeed = const Value.absent(),
    this.voiceVolume = const Value.absent(),
    this.voiceCallEnabled = const Value.absent(),
    this.privacyMode = const Value.absent(),
    this.vibrationEnabled = const Value.absent(),
    this.quietHoursStart = const Value.absent(),
    this.quietHoursEnd = const Value.absent(),
    this.retryNotificationEnabled = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : uid = Value(uid),
       updatedAt = Value(updatedAt);
  static Insertable<UserSetting> custom({
    Expression<String>? uid,
    Expression<String>? themeMode,
    Expression<double>? textScaleFactor,
    Expression<bool>? highContrast,
    Expression<bool>? reducedMotion,
    Expression<String>? preferredReminderSound,
    Expression<String>? voicePreference,
    Expression<double>? speakingSpeed,
    Expression<double>? voiceVolume,
    Expression<bool>? voiceCallEnabled,
    Expression<bool>? privacyMode,
    Expression<bool>? vibrationEnabled,
    Expression<String>? quietHoursStart,
    Expression<String>? quietHoursEnd,
    Expression<bool>? retryNotificationEnabled,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uid != null) 'uid': uid,
      if (themeMode != null) 'theme_mode': themeMode,
      if (textScaleFactor != null) 'text_scale_factor': textScaleFactor,
      if (highContrast != null) 'high_contrast': highContrast,
      if (reducedMotion != null) 'reduced_motion': reducedMotion,
      if (preferredReminderSound != null)
        'preferred_reminder_sound': preferredReminderSound,
      if (voicePreference != null) 'voice_preference': voicePreference,
      if (speakingSpeed != null) 'speaking_speed': speakingSpeed,
      if (voiceVolume != null) 'voice_volume': voiceVolume,
      if (voiceCallEnabled != null) 'voice_call_enabled': voiceCallEnabled,
      if (privacyMode != null) 'privacy_mode': privacyMode,
      if (vibrationEnabled != null) 'vibration_enabled': vibrationEnabled,
      if (quietHoursStart != null) 'quiet_hours_start': quietHoursStart,
      if (quietHoursEnd != null) 'quiet_hours_end': quietHoursEnd,
      if (retryNotificationEnabled != null)
        'retry_notification_enabled': retryNotificationEnabled,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UserSettingsCompanion copyWith({
    Value<String>? uid,
    Value<String>? themeMode,
    Value<double>? textScaleFactor,
    Value<bool>? highContrast,
    Value<bool>? reducedMotion,
    Value<String>? preferredReminderSound,
    Value<String>? voicePreference,
    Value<double>? speakingSpeed,
    Value<double>? voiceVolume,
    Value<bool>? voiceCallEnabled,
    Value<bool>? privacyMode,
    Value<bool>? vibrationEnabled,
    Value<String?>? quietHoursStart,
    Value<String?>? quietHoursEnd,
    Value<bool>? retryNotificationEnabled,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return UserSettingsCompanion(
      uid: uid ?? this.uid,
      themeMode: themeMode ?? this.themeMode,
      textScaleFactor: textScaleFactor ?? this.textScaleFactor,
      highContrast: highContrast ?? this.highContrast,
      reducedMotion: reducedMotion ?? this.reducedMotion,
      preferredReminderSound:
          preferredReminderSound ?? this.preferredReminderSound,
      voicePreference: voicePreference ?? this.voicePreference,
      speakingSpeed: speakingSpeed ?? this.speakingSpeed,
      voiceVolume: voiceVolume ?? this.voiceVolume,
      voiceCallEnabled: voiceCallEnabled ?? this.voiceCallEnabled,
      privacyMode: privacyMode ?? this.privacyMode,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      quietHoursStart: quietHoursStart ?? this.quietHoursStart,
      quietHoursEnd: quietHoursEnd ?? this.quietHoursEnd,
      retryNotificationEnabled:
          retryNotificationEnabled ?? this.retryNotificationEnabled,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (textScaleFactor.present) {
      map['text_scale_factor'] = Variable<double>(textScaleFactor.value);
    }
    if (highContrast.present) {
      map['high_contrast'] = Variable<bool>(highContrast.value);
    }
    if (reducedMotion.present) {
      map['reduced_motion'] = Variable<bool>(reducedMotion.value);
    }
    if (preferredReminderSound.present) {
      map['preferred_reminder_sound'] = Variable<String>(
        preferredReminderSound.value,
      );
    }
    if (voicePreference.present) {
      map['voice_preference'] = Variable<String>(voicePreference.value);
    }
    if (speakingSpeed.present) {
      map['speaking_speed'] = Variable<double>(speakingSpeed.value);
    }
    if (voiceVolume.present) {
      map['voice_volume'] = Variable<double>(voiceVolume.value);
    }
    if (voiceCallEnabled.present) {
      map['voice_call_enabled'] = Variable<bool>(voiceCallEnabled.value);
    }
    if (privacyMode.present) {
      map['privacy_mode'] = Variable<bool>(privacyMode.value);
    }
    if (vibrationEnabled.present) {
      map['vibration_enabled'] = Variable<bool>(vibrationEnabled.value);
    }
    if (quietHoursStart.present) {
      map['quiet_hours_start'] = Variable<String>(quietHoursStart.value);
    }
    if (quietHoursEnd.present) {
      map['quiet_hours_end'] = Variable<String>(quietHoursEnd.value);
    }
    if (retryNotificationEnabled.present) {
      map['retry_notification_enabled'] = Variable<bool>(
        retryNotificationEnabled.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserSettingsCompanion(')
          ..write('uid: $uid, ')
          ..write('themeMode: $themeMode, ')
          ..write('textScaleFactor: $textScaleFactor, ')
          ..write('highContrast: $highContrast, ')
          ..write('reducedMotion: $reducedMotion, ')
          ..write('preferredReminderSound: $preferredReminderSound, ')
          ..write('voicePreference: $voicePreference, ')
          ..write('speakingSpeed: $speakingSpeed, ')
          ..write('voiceVolume: $voiceVolume, ')
          ..write('voiceCallEnabled: $voiceCallEnabled, ')
          ..write('privacyMode: $privacyMode, ')
          ..write('vibrationEnabled: $vibrationEnabled, ')
          ..write('quietHoursStart: $quietHoursStart, ')
          ..write('quietHoursEnd: $quietHoursEnd, ')
          ..write('retryNotificationEnabled: $retryNotificationEnabled, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HealthConditionsTable extends HealthConditions
    with TableInfo<$HealthConditionsTable, HealthCondition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HealthConditionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    name,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'health_conditions';
  @override
  VerificationContext validateIntegrity(
    Insertable<HealthCondition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HealthCondition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HealthCondition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HealthConditionsTable createAlias(String alias) {
    return $HealthConditionsTable(attachedDatabase, alias);
  }
}

class HealthCondition extends DataClass implements Insertable<HealthCondition> {
  final String id;
  final String uid;
  final String name;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const HealthCondition({
    required this.id,
    required this.uid,
    required this.name,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  HealthConditionsCompanion toCompanion(bool nullToAbsent) {
    return HealthConditionsCompanion(
      id: Value(id),
      uid: Value(uid),
      name: Value(name),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory HealthCondition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HealthCondition(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      name: serializer.fromJson<String>(json['name']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'name': serializer.toJson<String>(name),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  HealthCondition copyWith({
    String? id,
    String? uid,
    String? name,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => HealthCondition(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    name: name ?? this.name,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HealthCondition copyWithCompanion(HealthConditionsCompanion data) {
    return HealthCondition(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      name: data.name.present ? data.name.value : this.name,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HealthCondition(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, uid, name, notes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HealthCondition &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.name == this.name &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class HealthConditionsCompanion extends UpdateCompanion<HealthCondition> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> name;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const HealthConditionsCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.name = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HealthConditionsCompanion.insert({
    required String id,
    required String uid,
    required String name,
    this.notes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HealthCondition> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? name,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (name != null) 'name': name,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HealthConditionsCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? name,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return HealthConditionsCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      name: name ?? this.name,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HealthConditionsCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AllergiesTable extends Allergies
    with TableInfo<$AllergiesTable, Allergy> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AllergiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _substanceMeta = const VerificationMeta(
    'substance',
  );
  @override
  late final GeneratedColumn<String> substance = GeneratedColumn<String>(
    'substance',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reactionNotesMeta = const VerificationMeta(
    'reactionNotes',
  );
  @override
  late final GeneratedColumn<String> reactionNotes = GeneratedColumn<String>(
    'reaction_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    substance,
    reactionNotes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'allergies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Allergy> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('substance')) {
      context.handle(
        _substanceMeta,
        substance.isAcceptableOrUnknown(data['substance']!, _substanceMeta),
      );
    } else if (isInserting) {
      context.missing(_substanceMeta);
    }
    if (data.containsKey('reaction_notes')) {
      context.handle(
        _reactionNotesMeta,
        reactionNotes.isAcceptableOrUnknown(
          data['reaction_notes']!,
          _reactionNotesMeta,
        ),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Allergy map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Allergy(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      substance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}substance'],
      )!,
      reactionNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reaction_notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AllergiesTable createAlias(String alias) {
    return $AllergiesTable(attachedDatabase, alias);
  }
}

class Allergy extends DataClass implements Insertable<Allergy> {
  final String id;
  final String uid;
  final String substance;
  final String? reactionNotes;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Allergy({
    required this.id,
    required this.uid,
    required this.substance,
    this.reactionNotes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['substance'] = Variable<String>(substance);
    if (!nullToAbsent || reactionNotes != null) {
      map['reaction_notes'] = Variable<String>(reactionNotes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AllergiesCompanion toCompanion(bool nullToAbsent) {
    return AllergiesCompanion(
      id: Value(id),
      uid: Value(uid),
      substance: Value(substance),
      reactionNotes: reactionNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(reactionNotes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Allergy.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Allergy(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      substance: serializer.fromJson<String>(json['substance']),
      reactionNotes: serializer.fromJson<String?>(json['reactionNotes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'substance': serializer.toJson<String>(substance),
      'reactionNotes': serializer.toJson<String?>(reactionNotes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Allergy copyWith({
    String? id,
    String? uid,
    String? substance,
    Value<String?> reactionNotes = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Allergy(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    substance: substance ?? this.substance,
    reactionNotes: reactionNotes.present
        ? reactionNotes.value
        : this.reactionNotes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Allergy copyWithCompanion(AllergiesCompanion data) {
    return Allergy(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      substance: data.substance.present ? data.substance.value : this.substance,
      reactionNotes: data.reactionNotes.present
          ? data.reactionNotes.value
          : this.reactionNotes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Allergy(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('substance: $substance, ')
          ..write('reactionNotes: $reactionNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, uid, substance, reactionNotes, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Allergy &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.substance == this.substance &&
          other.reactionNotes == this.reactionNotes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AllergiesCompanion extends UpdateCompanion<Allergy> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> substance;
  final Value<String?> reactionNotes;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AllergiesCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.substance = const Value.absent(),
    this.reactionNotes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AllergiesCompanion.insert({
    required String id,
    required String uid,
    required String substance,
    this.reactionNotes = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       substance = Value(substance),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Allergy> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? substance,
    Expression<String>? reactionNotes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (substance != null) 'substance': substance,
      if (reactionNotes != null) 'reaction_notes': reactionNotes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AllergiesCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? substance,
    Value<String?>? reactionNotes,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AllergiesCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      substance: substance ?? this.substance,
      reactionNotes: reactionNotes ?? this.reactionNotes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (substance.present) {
      map['substance'] = Variable<String>(substance.value);
    }
    if (reactionNotes.present) {
      map['reaction_notes'] = Variable<String>(reactionNotes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AllergiesCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('substance: $substance, ')
          ..write('reactionNotes: $reactionNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VitalRecordsTable extends VitalRecords
    with TableInfo<$VitalRecordsTable, VitalRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VitalRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _primaryValueMeta = const VerificationMeta(
    'primaryValue',
  );
  @override
  late final GeneratedColumn<double> primaryValue = GeneratedColumn<double>(
    'primary_value',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _secondaryValueMeta = const VerificationMeta(
    'secondaryValue',
  );
  @override
  late final GeneratedColumn<double> secondaryValue = GeneratedColumn<double>(
    'secondary_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recordedAtUtcMeta = const VerificationMeta(
    'recordedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAtUtc =
      GeneratedColumn<DateTime>(
        'recorded_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    type,
    primaryValue,
    secondaryValue,
    unit,
    notes,
    recordedAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vital_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<VitalRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('primary_value')) {
      context.handle(
        _primaryValueMeta,
        primaryValue.isAcceptableOrUnknown(
          data['primary_value']!,
          _primaryValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_primaryValueMeta);
    }
    if (data.containsKey('secondary_value')) {
      context.handle(
        _secondaryValueMeta,
        secondaryValue.isAcceptableOrUnknown(
          data['secondary_value']!,
          _secondaryValueMeta,
        ),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('recorded_at_utc')) {
      context.handle(
        _recordedAtUtcMeta,
        recordedAtUtc.isAcceptableOrUnknown(
          data['recorded_at_utc']!,
          _recordedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recordedAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VitalRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VitalRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      primaryValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}primary_value'],
      )!,
      secondaryValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}secondary_value'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      recordedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at_utc'],
      )!,
    );
  }

  @override
  $VitalRecordsTable createAlias(String alias) {
    return $VitalRecordsTable(attachedDatabase, alias);
  }
}

class VitalRecord extends DataClass implements Insertable<VitalRecord> {
  final String id;
  final String uid;
  final String type;
  final double primaryValue;
  final double? secondaryValue;
  final String unit;
  final String? notes;
  final DateTime recordedAtUtc;
  const VitalRecord({
    required this.id,
    required this.uid,
    required this.type,
    required this.primaryValue,
    this.secondaryValue,
    required this.unit,
    this.notes,
    required this.recordedAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['type'] = Variable<String>(type);
    map['primary_value'] = Variable<double>(primaryValue);
    if (!nullToAbsent || secondaryValue != null) {
      map['secondary_value'] = Variable<double>(secondaryValue);
    }
    map['unit'] = Variable<String>(unit);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['recorded_at_utc'] = Variable<DateTime>(recordedAtUtc);
    return map;
  }

  VitalRecordsCompanion toCompanion(bool nullToAbsent) {
    return VitalRecordsCompanion(
      id: Value(id),
      uid: Value(uid),
      type: Value(type),
      primaryValue: Value(primaryValue),
      secondaryValue: secondaryValue == null && nullToAbsent
          ? const Value.absent()
          : Value(secondaryValue),
      unit: Value(unit),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      recordedAtUtc: Value(recordedAtUtc),
    );
  }

  factory VitalRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VitalRecord(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      type: serializer.fromJson<String>(json['type']),
      primaryValue: serializer.fromJson<double>(json['primaryValue']),
      secondaryValue: serializer.fromJson<double?>(json['secondaryValue']),
      unit: serializer.fromJson<String>(json['unit']),
      notes: serializer.fromJson<String?>(json['notes']),
      recordedAtUtc: serializer.fromJson<DateTime>(json['recordedAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'type': serializer.toJson<String>(type),
      'primaryValue': serializer.toJson<double>(primaryValue),
      'secondaryValue': serializer.toJson<double?>(secondaryValue),
      'unit': serializer.toJson<String>(unit),
      'notes': serializer.toJson<String?>(notes),
      'recordedAtUtc': serializer.toJson<DateTime>(recordedAtUtc),
    };
  }

  VitalRecord copyWith({
    String? id,
    String? uid,
    String? type,
    double? primaryValue,
    Value<double?> secondaryValue = const Value.absent(),
    String? unit,
    Value<String?> notes = const Value.absent(),
    DateTime? recordedAtUtc,
  }) => VitalRecord(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    type: type ?? this.type,
    primaryValue: primaryValue ?? this.primaryValue,
    secondaryValue: secondaryValue.present
        ? secondaryValue.value
        : this.secondaryValue,
    unit: unit ?? this.unit,
    notes: notes.present ? notes.value : this.notes,
    recordedAtUtc: recordedAtUtc ?? this.recordedAtUtc,
  );
  VitalRecord copyWithCompanion(VitalRecordsCompanion data) {
    return VitalRecord(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      type: data.type.present ? data.type.value : this.type,
      primaryValue: data.primaryValue.present
          ? data.primaryValue.value
          : this.primaryValue,
      secondaryValue: data.secondaryValue.present
          ? data.secondaryValue.value
          : this.secondaryValue,
      unit: data.unit.present ? data.unit.value : this.unit,
      notes: data.notes.present ? data.notes.value : this.notes,
      recordedAtUtc: data.recordedAtUtc.present
          ? data.recordedAtUtc.value
          : this.recordedAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VitalRecord(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('type: $type, ')
          ..write('primaryValue: $primaryValue, ')
          ..write('secondaryValue: $secondaryValue, ')
          ..write('unit: $unit, ')
          ..write('notes: $notes, ')
          ..write('recordedAtUtc: $recordedAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uid,
    type,
    primaryValue,
    secondaryValue,
    unit,
    notes,
    recordedAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VitalRecord &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.type == this.type &&
          other.primaryValue == this.primaryValue &&
          other.secondaryValue == this.secondaryValue &&
          other.unit == this.unit &&
          other.notes == this.notes &&
          other.recordedAtUtc == this.recordedAtUtc);
}

class VitalRecordsCompanion extends UpdateCompanion<VitalRecord> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> type;
  final Value<double> primaryValue;
  final Value<double?> secondaryValue;
  final Value<String> unit;
  final Value<String?> notes;
  final Value<DateTime> recordedAtUtc;
  final Value<int> rowid;
  const VitalRecordsCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.type = const Value.absent(),
    this.primaryValue = const Value.absent(),
    this.secondaryValue = const Value.absent(),
    this.unit = const Value.absent(),
    this.notes = const Value.absent(),
    this.recordedAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VitalRecordsCompanion.insert({
    required String id,
    required String uid,
    required String type,
    required double primaryValue,
    this.secondaryValue = const Value.absent(),
    required String unit,
    this.notes = const Value.absent(),
    required DateTime recordedAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       type = Value(type),
       primaryValue = Value(primaryValue),
       unit = Value(unit),
       recordedAtUtc = Value(recordedAtUtc);
  static Insertable<VitalRecord> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? type,
    Expression<double>? primaryValue,
    Expression<double>? secondaryValue,
    Expression<String>? unit,
    Expression<String>? notes,
    Expression<DateTime>? recordedAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (type != null) 'type': type,
      if (primaryValue != null) 'primary_value': primaryValue,
      if (secondaryValue != null) 'secondary_value': secondaryValue,
      if (unit != null) 'unit': unit,
      if (notes != null) 'notes': notes,
      if (recordedAtUtc != null) 'recorded_at_utc': recordedAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VitalRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? type,
    Value<double>? primaryValue,
    Value<double?>? secondaryValue,
    Value<String>? unit,
    Value<String?>? notes,
    Value<DateTime>? recordedAtUtc,
    Value<int>? rowid,
  }) {
    return VitalRecordsCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      type: type ?? this.type,
      primaryValue: primaryValue ?? this.primaryValue,
      secondaryValue: secondaryValue ?? this.secondaryValue,
      unit: unit ?? this.unit,
      notes: notes ?? this.notes,
      recordedAtUtc: recordedAtUtc ?? this.recordedAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (primaryValue.present) {
      map['primary_value'] = Variable<double>(primaryValue.value);
    }
    if (secondaryValue.present) {
      map['secondary_value'] = Variable<double>(secondaryValue.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (recordedAtUtc.present) {
      map['recorded_at_utc'] = Variable<DateTime>(recordedAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VitalRecordsCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('type: $type, ')
          ..write('primaryValue: $primaryValue, ')
          ..write('secondaryValue: $secondaryValue, ')
          ..write('unit: $unit, ')
          ..write('notes: $notes, ')
          ..write('recordedAtUtc: $recordedAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationsTable extends Medications
    with TableInfo<$MedicationsTable, Medication> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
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
  static const VerificationMeta _brandNameMeta = const VerificationMeta(
    'brandName',
  );
  @override
  late final GeneratedColumn<String> brandName = GeneratedColumn<String>(
    'brand_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _genericNameMeta = const VerificationMeta(
    'genericName',
  );
  @override
  late final GeneratedColumn<String> genericName = GeneratedColumn<String>(
    'generic_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dosageMeta = const VerificationMeta('dosage');
  @override
  late final GeneratedColumn<String> dosage = GeneratedColumn<String>(
    'dosage',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosageUnitMeta = const VerificationMeta(
    'dosageUnit',
  );
  @override
  late final GeneratedColumn<String> dosageUnit = GeneratedColumn<String>(
    'dosage_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _formMeta = const VerificationMeta('form');
  @override
  late final GeneratedColumn<String> form = GeneratedColumn<String>(
    'form',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _instructionsMeta = const VerificationMeta(
    'instructions',
  );
  @override
  late final GeneratedColumn<String> instructions = GeneratedColumn<String>(
    'instructions',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _voiceScriptMeta = const VerificationMeta(
    'voiceScript',
  );
  @override
  late final GeneratedColumn<String> voiceScript = GeneratedColumn<String>(
    'voice_script',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _audioContentHashMeta = const VerificationMeta(
    'audioContentHash',
  );
  @override
  late final GeneratedColumn<String> audioContentHash = GeneratedColumn<String>(
    'audio_content_hash',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _isOngoingMeta = const VerificationMeta(
    'isOngoing',
  );
  @override
  late final GeneratedColumn<bool> isOngoing = GeneratedColumn<bool>(
    'is_ongoing',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_ongoing" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _isFavouriteMeta = const VerificationMeta(
    'isFavourite',
  );
  @override
  late final GeneratedColumn<bool> isFavourite = GeneratedColumn<bool>(
    'is_favourite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_favourite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _voiceCallEnabledMeta = const VerificationMeta(
    'voiceCallEnabled',
  );
  @override
  late final GeneratedColumn<bool> voiceCallEnabled = GeneratedColumn<bool>(
    'voice_call_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("voice_call_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _audioStoragePathMeta = const VerificationMeta(
    'audioStoragePath',
  );
  @override
  late final GeneratedColumn<String> audioStoragePath = GeneratedColumn<String>(
    'audio_storage_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localAudioCachePathMeta =
      const VerificationMeta('localAudioCachePath');
  @override
  late final GeneratedColumn<String> localAudioCachePath =
      GeneratedColumn<String>(
        'local_audio_cache_path',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _audioVersionMeta = const VerificationMeta(
    'audioVersion',
  );
  @override
  late final GeneratedColumn<int> audioVersion = GeneratedColumn<int>(
    'audio_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _clinicianMeta = const VerificationMeta(
    'clinician',
  );
  @override
  late final GeneratedColumn<String> clinician = GeneratedColumn<String>(
    'clinician',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pharmacyMeta = const VerificationMeta(
    'pharmacy',
  );
  @override
  late final GeneratedColumn<String> pharmacy = GeneratedColumn<String>(
    'pharmacy',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageStoragePathMeta = const VerificationMeta(
    'imageStoragePath',
  );
  @override
  late final GeneratedColumn<String> imageStoragePath = GeneratedColumn<String>(
    'image_storage_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _lastViewedAtMeta = const VerificationMeta(
    'lastViewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastViewedAt = GeneratedColumn<DateTime>(
    'last_viewed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    name,
    brandName,
    genericName,
    category,
    dosage,
    dosageUnit,
    form,
    route,
    instructions,
    voiceScript,
    audioContentHash,
    startDate,
    endDate,
    isOngoing,
    status,
    isFavourite,
    voiceCallEnabled,
    audioStoragePath,
    localAudioCachePath,
    audioVersion,
    clinician,
    pharmacy,
    imageStoragePath,
    notes,
    lastViewedAt,
    archivedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medications';
  @override
  VerificationContext validateIntegrity(
    Insertable<Medication> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('brand_name')) {
      context.handle(
        _brandNameMeta,
        brandName.isAcceptableOrUnknown(data['brand_name']!, _brandNameMeta),
      );
    }
    if (data.containsKey('generic_name')) {
      context.handle(
        _genericNameMeta,
        genericName.isAcceptableOrUnknown(
          data['generic_name']!,
          _genericNameMeta,
        ),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('dosage')) {
      context.handle(
        _dosageMeta,
        dosage.isAcceptableOrUnknown(data['dosage']!, _dosageMeta),
      );
    } else if (isInserting) {
      context.missing(_dosageMeta);
    }
    if (data.containsKey('dosage_unit')) {
      context.handle(
        _dosageUnitMeta,
        dosageUnit.isAcceptableOrUnknown(data['dosage_unit']!, _dosageUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_dosageUnitMeta);
    }
    if (data.containsKey('form')) {
      context.handle(
        _formMeta,
        form.isAcceptableOrUnknown(data['form']!, _formMeta),
      );
    } else if (isInserting) {
      context.missing(_formMeta);
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('instructions')) {
      context.handle(
        _instructionsMeta,
        instructions.isAcceptableOrUnknown(
          data['instructions']!,
          _instructionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_instructionsMeta);
    }
    if (data.containsKey('voice_script')) {
      context.handle(
        _voiceScriptMeta,
        voiceScript.isAcceptableOrUnknown(
          data['voice_script']!,
          _voiceScriptMeta,
        ),
      );
    }
    if (data.containsKey('audio_content_hash')) {
      context.handle(
        _audioContentHashMeta,
        audioContentHash.isAcceptableOrUnknown(
          data['audio_content_hash']!,
          _audioContentHashMeta,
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
    if (data.containsKey('is_ongoing')) {
      context.handle(
        _isOngoingMeta,
        isOngoing.isAcceptableOrUnknown(data['is_ongoing']!, _isOngoingMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('is_favourite')) {
      context.handle(
        _isFavouriteMeta,
        isFavourite.isAcceptableOrUnknown(
          data['is_favourite']!,
          _isFavouriteMeta,
        ),
      );
    }
    if (data.containsKey('voice_call_enabled')) {
      context.handle(
        _voiceCallEnabledMeta,
        voiceCallEnabled.isAcceptableOrUnknown(
          data['voice_call_enabled']!,
          _voiceCallEnabledMeta,
        ),
      );
    }
    if (data.containsKey('audio_storage_path')) {
      context.handle(
        _audioStoragePathMeta,
        audioStoragePath.isAcceptableOrUnknown(
          data['audio_storage_path']!,
          _audioStoragePathMeta,
        ),
      );
    }
    if (data.containsKey('local_audio_cache_path')) {
      context.handle(
        _localAudioCachePathMeta,
        localAudioCachePath.isAcceptableOrUnknown(
          data['local_audio_cache_path']!,
          _localAudioCachePathMeta,
        ),
      );
    }
    if (data.containsKey('audio_version')) {
      context.handle(
        _audioVersionMeta,
        audioVersion.isAcceptableOrUnknown(
          data['audio_version']!,
          _audioVersionMeta,
        ),
      );
    }
    if (data.containsKey('clinician')) {
      context.handle(
        _clinicianMeta,
        clinician.isAcceptableOrUnknown(data['clinician']!, _clinicianMeta),
      );
    }
    if (data.containsKey('pharmacy')) {
      context.handle(
        _pharmacyMeta,
        pharmacy.isAcceptableOrUnknown(data['pharmacy']!, _pharmacyMeta),
      );
    }
    if (data.containsKey('image_storage_path')) {
      context.handle(
        _imageStoragePathMeta,
        imageStoragePath.isAcceptableOrUnknown(
          data['image_storage_path']!,
          _imageStoragePathMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('last_viewed_at')) {
      context.handle(
        _lastViewedAtMeta,
        lastViewedAt.isAcceptableOrUnknown(
          data['last_viewed_at']!,
          _lastViewedAtMeta,
        ),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Medication map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Medication(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      brandName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_name'],
      ),
      genericName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}generic_name'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
      dosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage'],
      )!,
      dosageUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage_unit'],
      )!,
      form: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}form'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      instructions: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions'],
      )!,
      voiceScript: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}voice_script'],
      ),
      audioContentHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_content_hash'],
      ),
      startDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_date'],
      )!,
      endDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_date'],
      ),
      isOngoing: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_ongoing'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      isFavourite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_favourite'],
      )!,
      voiceCallEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}voice_call_enabled'],
      )!,
      audioStoragePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}audio_storage_path'],
      ),
      localAudioCachePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_audio_cache_path'],
      ),
      audioVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}audio_version'],
      )!,
      clinician: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinician'],
      ),
      pharmacy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pharmacy'],
      ),
      imageStoragePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_storage_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      lastViewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_viewed_at'],
      ),
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MedicationsTable createAlias(String alias) {
    return $MedicationsTable(attachedDatabase, alias);
  }
}

class Medication extends DataClass implements Insertable<Medication> {
  final String id;
  final String uid;
  final String name;
  final String? brandName;
  final String? genericName;
  final String? category;
  final String dosage;
  final String dosageUnit;
  final String form;
  final String? route;
  final String instructions;
  final String? voiceScript;
  final String? audioContentHash;
  final DateTime startDate;
  final DateTime? endDate;
  final bool isOngoing;
  final String status;
  final bool isFavourite;
  final bool voiceCallEnabled;
  final String? audioStoragePath;
  final String? localAudioCachePath;
  final int audioVersion;
  final String? clinician;
  final String? pharmacy;
  final String? imageStoragePath;
  final String? notes;
  final DateTime? lastViewedAt;
  final DateTime? archivedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Medication({
    required this.id,
    required this.uid,
    required this.name,
    this.brandName,
    this.genericName,
    this.category,
    required this.dosage,
    required this.dosageUnit,
    required this.form,
    this.route,
    required this.instructions,
    this.voiceScript,
    this.audioContentHash,
    required this.startDate,
    this.endDate,
    required this.isOngoing,
    required this.status,
    required this.isFavourite,
    required this.voiceCallEnabled,
    this.audioStoragePath,
    this.localAudioCachePath,
    required this.audioVersion,
    this.clinician,
    this.pharmacy,
    this.imageStoragePath,
    this.notes,
    this.lastViewedAt,
    this.archivedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || brandName != null) {
      map['brand_name'] = Variable<String>(brandName);
    }
    if (!nullToAbsent || genericName != null) {
      map['generic_name'] = Variable<String>(genericName);
    }
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    map['dosage'] = Variable<String>(dosage);
    map['dosage_unit'] = Variable<String>(dosageUnit);
    map['form'] = Variable<String>(form);
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    map['instructions'] = Variable<String>(instructions);
    if (!nullToAbsent || voiceScript != null) {
      map['voice_script'] = Variable<String>(voiceScript);
    }
    if (!nullToAbsent || audioContentHash != null) {
      map['audio_content_hash'] = Variable<String>(audioContentHash);
    }
    map['start_date'] = Variable<DateTime>(startDate);
    if (!nullToAbsent || endDate != null) {
      map['end_date'] = Variable<DateTime>(endDate);
    }
    map['is_ongoing'] = Variable<bool>(isOngoing);
    map['status'] = Variable<String>(status);
    map['is_favourite'] = Variable<bool>(isFavourite);
    map['voice_call_enabled'] = Variable<bool>(voiceCallEnabled);
    if (!nullToAbsent || audioStoragePath != null) {
      map['audio_storage_path'] = Variable<String>(audioStoragePath);
    }
    if (!nullToAbsent || localAudioCachePath != null) {
      map['local_audio_cache_path'] = Variable<String>(localAudioCachePath);
    }
    map['audio_version'] = Variable<int>(audioVersion);
    if (!nullToAbsent || clinician != null) {
      map['clinician'] = Variable<String>(clinician);
    }
    if (!nullToAbsent || pharmacy != null) {
      map['pharmacy'] = Variable<String>(pharmacy);
    }
    if (!nullToAbsent || imageStoragePath != null) {
      map['image_storage_path'] = Variable<String>(imageStoragePath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || lastViewedAt != null) {
      map['last_viewed_at'] = Variable<DateTime>(lastViewedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MedicationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationsCompanion(
      id: Value(id),
      uid: Value(uid),
      name: Value(name),
      brandName: brandName == null && nullToAbsent
          ? const Value.absent()
          : Value(brandName),
      genericName: genericName == null && nullToAbsent
          ? const Value.absent()
          : Value(genericName),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
      dosage: Value(dosage),
      dosageUnit: Value(dosageUnit),
      form: Value(form),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      instructions: Value(instructions),
      voiceScript: voiceScript == null && nullToAbsent
          ? const Value.absent()
          : Value(voiceScript),
      audioContentHash: audioContentHash == null && nullToAbsent
          ? const Value.absent()
          : Value(audioContentHash),
      startDate: Value(startDate),
      endDate: endDate == null && nullToAbsent
          ? const Value.absent()
          : Value(endDate),
      isOngoing: Value(isOngoing),
      status: Value(status),
      isFavourite: Value(isFavourite),
      voiceCallEnabled: Value(voiceCallEnabled),
      audioStoragePath: audioStoragePath == null && nullToAbsent
          ? const Value.absent()
          : Value(audioStoragePath),
      localAudioCachePath: localAudioCachePath == null && nullToAbsent
          ? const Value.absent()
          : Value(localAudioCachePath),
      audioVersion: Value(audioVersion),
      clinician: clinician == null && nullToAbsent
          ? const Value.absent()
          : Value(clinician),
      pharmacy: pharmacy == null && nullToAbsent
          ? const Value.absent()
          : Value(pharmacy),
      imageStoragePath: imageStoragePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imageStoragePath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      lastViewedAt: lastViewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastViewedAt),
      archivedAt: archivedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(archivedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Medication.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Medication(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      name: serializer.fromJson<String>(json['name']),
      brandName: serializer.fromJson<String?>(json['brandName']),
      genericName: serializer.fromJson<String?>(json['genericName']),
      category: serializer.fromJson<String?>(json['category']),
      dosage: serializer.fromJson<String>(json['dosage']),
      dosageUnit: serializer.fromJson<String>(json['dosageUnit']),
      form: serializer.fromJson<String>(json['form']),
      route: serializer.fromJson<String?>(json['route']),
      instructions: serializer.fromJson<String>(json['instructions']),
      voiceScript: serializer.fromJson<String?>(json['voiceScript']),
      audioContentHash: serializer.fromJson<String?>(json['audioContentHash']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime?>(json['endDate']),
      isOngoing: serializer.fromJson<bool>(json['isOngoing']),
      status: serializer.fromJson<String>(json['status']),
      isFavourite: serializer.fromJson<bool>(json['isFavourite']),
      voiceCallEnabled: serializer.fromJson<bool>(json['voiceCallEnabled']),
      audioStoragePath: serializer.fromJson<String?>(json['audioStoragePath']),
      localAudioCachePath: serializer.fromJson<String?>(
        json['localAudioCachePath'],
      ),
      audioVersion: serializer.fromJson<int>(json['audioVersion']),
      clinician: serializer.fromJson<String?>(json['clinician']),
      pharmacy: serializer.fromJson<String?>(json['pharmacy']),
      imageStoragePath: serializer.fromJson<String?>(json['imageStoragePath']),
      notes: serializer.fromJson<String?>(json['notes']),
      lastViewedAt: serializer.fromJson<DateTime?>(json['lastViewedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'name': serializer.toJson<String>(name),
      'brandName': serializer.toJson<String?>(brandName),
      'genericName': serializer.toJson<String?>(genericName),
      'category': serializer.toJson<String?>(category),
      'dosage': serializer.toJson<String>(dosage),
      'dosageUnit': serializer.toJson<String>(dosageUnit),
      'form': serializer.toJson<String>(form),
      'route': serializer.toJson<String?>(route),
      'instructions': serializer.toJson<String>(instructions),
      'voiceScript': serializer.toJson<String?>(voiceScript),
      'audioContentHash': serializer.toJson<String?>(audioContentHash),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime?>(endDate),
      'isOngoing': serializer.toJson<bool>(isOngoing),
      'status': serializer.toJson<String>(status),
      'isFavourite': serializer.toJson<bool>(isFavourite),
      'voiceCallEnabled': serializer.toJson<bool>(voiceCallEnabled),
      'audioStoragePath': serializer.toJson<String?>(audioStoragePath),
      'localAudioCachePath': serializer.toJson<String?>(localAudioCachePath),
      'audioVersion': serializer.toJson<int>(audioVersion),
      'clinician': serializer.toJson<String?>(clinician),
      'pharmacy': serializer.toJson<String?>(pharmacy),
      'imageStoragePath': serializer.toJson<String?>(imageStoragePath),
      'notes': serializer.toJson<String?>(notes),
      'lastViewedAt': serializer.toJson<DateTime?>(lastViewedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Medication copyWith({
    String? id,
    String? uid,
    String? name,
    Value<String?> brandName = const Value.absent(),
    Value<String?> genericName = const Value.absent(),
    Value<String?> category = const Value.absent(),
    String? dosage,
    String? dosageUnit,
    String? form,
    Value<String?> route = const Value.absent(),
    String? instructions,
    Value<String?> voiceScript = const Value.absent(),
    Value<String?> audioContentHash = const Value.absent(),
    DateTime? startDate,
    Value<DateTime?> endDate = const Value.absent(),
    bool? isOngoing,
    String? status,
    bool? isFavourite,
    bool? voiceCallEnabled,
    Value<String?> audioStoragePath = const Value.absent(),
    Value<String?> localAudioCachePath = const Value.absent(),
    int? audioVersion,
    Value<String?> clinician = const Value.absent(),
    Value<String?> pharmacy = const Value.absent(),
    Value<String?> imageStoragePath = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> lastViewedAt = const Value.absent(),
    Value<DateTime?> archivedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Medication(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    name: name ?? this.name,
    brandName: brandName.present ? brandName.value : this.brandName,
    genericName: genericName.present ? genericName.value : this.genericName,
    category: category.present ? category.value : this.category,
    dosage: dosage ?? this.dosage,
    dosageUnit: dosageUnit ?? this.dosageUnit,
    form: form ?? this.form,
    route: route.present ? route.value : this.route,
    instructions: instructions ?? this.instructions,
    voiceScript: voiceScript.present ? voiceScript.value : this.voiceScript,
    audioContentHash: audioContentHash.present
        ? audioContentHash.value
        : this.audioContentHash,
    startDate: startDate ?? this.startDate,
    endDate: endDate.present ? endDate.value : this.endDate,
    isOngoing: isOngoing ?? this.isOngoing,
    status: status ?? this.status,
    isFavourite: isFavourite ?? this.isFavourite,
    voiceCallEnabled: voiceCallEnabled ?? this.voiceCallEnabled,
    audioStoragePath: audioStoragePath.present
        ? audioStoragePath.value
        : this.audioStoragePath,
    localAudioCachePath: localAudioCachePath.present
        ? localAudioCachePath.value
        : this.localAudioCachePath,
    audioVersion: audioVersion ?? this.audioVersion,
    clinician: clinician.present ? clinician.value : this.clinician,
    pharmacy: pharmacy.present ? pharmacy.value : this.pharmacy,
    imageStoragePath: imageStoragePath.present
        ? imageStoragePath.value
        : this.imageStoragePath,
    notes: notes.present ? notes.value : this.notes,
    lastViewedAt: lastViewedAt.present ? lastViewedAt.value : this.lastViewedAt,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Medication copyWithCompanion(MedicationsCompanion data) {
    return Medication(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      name: data.name.present ? data.name.value : this.name,
      brandName: data.brandName.present ? data.brandName.value : this.brandName,
      genericName: data.genericName.present
          ? data.genericName.value
          : this.genericName,
      category: data.category.present ? data.category.value : this.category,
      dosage: data.dosage.present ? data.dosage.value : this.dosage,
      dosageUnit: data.dosageUnit.present
          ? data.dosageUnit.value
          : this.dosageUnit,
      form: data.form.present ? data.form.value : this.form,
      route: data.route.present ? data.route.value : this.route,
      instructions: data.instructions.present
          ? data.instructions.value
          : this.instructions,
      voiceScript: data.voiceScript.present
          ? data.voiceScript.value
          : this.voiceScript,
      audioContentHash: data.audioContentHash.present
          ? data.audioContentHash.value
          : this.audioContentHash,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      isOngoing: data.isOngoing.present ? data.isOngoing.value : this.isOngoing,
      status: data.status.present ? data.status.value : this.status,
      isFavourite: data.isFavourite.present
          ? data.isFavourite.value
          : this.isFavourite,
      voiceCallEnabled: data.voiceCallEnabled.present
          ? data.voiceCallEnabled.value
          : this.voiceCallEnabled,
      audioStoragePath: data.audioStoragePath.present
          ? data.audioStoragePath.value
          : this.audioStoragePath,
      localAudioCachePath: data.localAudioCachePath.present
          ? data.localAudioCachePath.value
          : this.localAudioCachePath,
      audioVersion: data.audioVersion.present
          ? data.audioVersion.value
          : this.audioVersion,
      clinician: data.clinician.present ? data.clinician.value : this.clinician,
      pharmacy: data.pharmacy.present ? data.pharmacy.value : this.pharmacy,
      imageStoragePath: data.imageStoragePath.present
          ? data.imageStoragePath.value
          : this.imageStoragePath,
      notes: data.notes.present ? data.notes.value : this.notes,
      lastViewedAt: data.lastViewedAt.present
          ? data.lastViewedAt.value
          : this.lastViewedAt,
      archivedAt: data.archivedAt.present
          ? data.archivedAt.value
          : this.archivedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Medication(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('name: $name, ')
          ..write('brandName: $brandName, ')
          ..write('genericName: $genericName, ')
          ..write('category: $category, ')
          ..write('dosage: $dosage, ')
          ..write('dosageUnit: $dosageUnit, ')
          ..write('form: $form, ')
          ..write('route: $route, ')
          ..write('instructions: $instructions, ')
          ..write('voiceScript: $voiceScript, ')
          ..write('audioContentHash: $audioContentHash, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isOngoing: $isOngoing, ')
          ..write('status: $status, ')
          ..write('isFavourite: $isFavourite, ')
          ..write('voiceCallEnabled: $voiceCallEnabled, ')
          ..write('audioStoragePath: $audioStoragePath, ')
          ..write('localAudioCachePath: $localAudioCachePath, ')
          ..write('audioVersion: $audioVersion, ')
          ..write('clinician: $clinician, ')
          ..write('pharmacy: $pharmacy, ')
          ..write('imageStoragePath: $imageStoragePath, ')
          ..write('notes: $notes, ')
          ..write('lastViewedAt: $lastViewedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    uid,
    name,
    brandName,
    genericName,
    category,
    dosage,
    dosageUnit,
    form,
    route,
    instructions,
    voiceScript,
    audioContentHash,
    startDate,
    endDate,
    isOngoing,
    status,
    isFavourite,
    voiceCallEnabled,
    audioStoragePath,
    localAudioCachePath,
    audioVersion,
    clinician,
    pharmacy,
    imageStoragePath,
    notes,
    lastViewedAt,
    archivedAt,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Medication &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.name == this.name &&
          other.brandName == this.brandName &&
          other.genericName == this.genericName &&
          other.category == this.category &&
          other.dosage == this.dosage &&
          other.dosageUnit == this.dosageUnit &&
          other.form == this.form &&
          other.route == this.route &&
          other.instructions == this.instructions &&
          other.voiceScript == this.voiceScript &&
          other.audioContentHash == this.audioContentHash &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.isOngoing == this.isOngoing &&
          other.status == this.status &&
          other.isFavourite == this.isFavourite &&
          other.voiceCallEnabled == this.voiceCallEnabled &&
          other.audioStoragePath == this.audioStoragePath &&
          other.localAudioCachePath == this.localAudioCachePath &&
          other.audioVersion == this.audioVersion &&
          other.clinician == this.clinician &&
          other.pharmacy == this.pharmacy &&
          other.imageStoragePath == this.imageStoragePath &&
          other.notes == this.notes &&
          other.lastViewedAt == this.lastViewedAt &&
          other.archivedAt == this.archivedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MedicationsCompanion extends UpdateCompanion<Medication> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> name;
  final Value<String?> brandName;
  final Value<String?> genericName;
  final Value<String?> category;
  final Value<String> dosage;
  final Value<String> dosageUnit;
  final Value<String> form;
  final Value<String?> route;
  final Value<String> instructions;
  final Value<String?> voiceScript;
  final Value<String?> audioContentHash;
  final Value<DateTime> startDate;
  final Value<DateTime?> endDate;
  final Value<bool> isOngoing;
  final Value<String> status;
  final Value<bool> isFavourite;
  final Value<bool> voiceCallEnabled;
  final Value<String?> audioStoragePath;
  final Value<String?> localAudioCachePath;
  final Value<int> audioVersion;
  final Value<String?> clinician;
  final Value<String?> pharmacy;
  final Value<String?> imageStoragePath;
  final Value<String?> notes;
  final Value<DateTime?> lastViewedAt;
  final Value<DateTime?> archivedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MedicationsCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.name = const Value.absent(),
    this.brandName = const Value.absent(),
    this.genericName = const Value.absent(),
    this.category = const Value.absent(),
    this.dosage = const Value.absent(),
    this.dosageUnit = const Value.absent(),
    this.form = const Value.absent(),
    this.route = const Value.absent(),
    this.instructions = const Value.absent(),
    this.voiceScript = const Value.absent(),
    this.audioContentHash = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.isOngoing = const Value.absent(),
    this.status = const Value.absent(),
    this.isFavourite = const Value.absent(),
    this.voiceCallEnabled = const Value.absent(),
    this.audioStoragePath = const Value.absent(),
    this.localAudioCachePath = const Value.absent(),
    this.audioVersion = const Value.absent(),
    this.clinician = const Value.absent(),
    this.pharmacy = const Value.absent(),
    this.imageStoragePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastViewedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationsCompanion.insert({
    required String id,
    required String uid,
    required String name,
    this.brandName = const Value.absent(),
    this.genericName = const Value.absent(),
    this.category = const Value.absent(),
    required String dosage,
    required String dosageUnit,
    required String form,
    this.route = const Value.absent(),
    required String instructions,
    this.voiceScript = const Value.absent(),
    this.audioContentHash = const Value.absent(),
    required DateTime startDate,
    this.endDate = const Value.absent(),
    this.isOngoing = const Value.absent(),
    this.status = const Value.absent(),
    this.isFavourite = const Value.absent(),
    this.voiceCallEnabled = const Value.absent(),
    this.audioStoragePath = const Value.absent(),
    this.localAudioCachePath = const Value.absent(),
    this.audioVersion = const Value.absent(),
    this.clinician = const Value.absent(),
    this.pharmacy = const Value.absent(),
    this.imageStoragePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.lastViewedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       name = Value(name),
       dosage = Value(dosage),
       dosageUnit = Value(dosageUnit),
       form = Value(form),
       instructions = Value(instructions),
       startDate = Value(startDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Medication> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? name,
    Expression<String>? brandName,
    Expression<String>? genericName,
    Expression<String>? category,
    Expression<String>? dosage,
    Expression<String>? dosageUnit,
    Expression<String>? form,
    Expression<String>? route,
    Expression<String>? instructions,
    Expression<String>? voiceScript,
    Expression<String>? audioContentHash,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<bool>? isOngoing,
    Expression<String>? status,
    Expression<bool>? isFavourite,
    Expression<bool>? voiceCallEnabled,
    Expression<String>? audioStoragePath,
    Expression<String>? localAudioCachePath,
    Expression<int>? audioVersion,
    Expression<String>? clinician,
    Expression<String>? pharmacy,
    Expression<String>? imageStoragePath,
    Expression<String>? notes,
    Expression<DateTime>? lastViewedAt,
    Expression<DateTime>? archivedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (name != null) 'name': name,
      if (brandName != null) 'brand_name': brandName,
      if (genericName != null) 'generic_name': genericName,
      if (category != null) 'category': category,
      if (dosage != null) 'dosage': dosage,
      if (dosageUnit != null) 'dosage_unit': dosageUnit,
      if (form != null) 'form': form,
      if (route != null) 'route': route,
      if (instructions != null) 'instructions': instructions,
      if (voiceScript != null) 'voice_script': voiceScript,
      if (audioContentHash != null) 'audio_content_hash': audioContentHash,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (isOngoing != null) 'is_ongoing': isOngoing,
      if (status != null) 'status': status,
      if (isFavourite != null) 'is_favourite': isFavourite,
      if (voiceCallEnabled != null) 'voice_call_enabled': voiceCallEnabled,
      if (audioStoragePath != null) 'audio_storage_path': audioStoragePath,
      if (localAudioCachePath != null)
        'local_audio_cache_path': localAudioCachePath,
      if (audioVersion != null) 'audio_version': audioVersion,
      if (clinician != null) 'clinician': clinician,
      if (pharmacy != null) 'pharmacy': pharmacy,
      if (imageStoragePath != null) 'image_storage_path': imageStoragePath,
      if (notes != null) 'notes': notes,
      if (lastViewedAt != null) 'last_viewed_at': lastViewedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationsCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? name,
    Value<String?>? brandName,
    Value<String?>? genericName,
    Value<String?>? category,
    Value<String>? dosage,
    Value<String>? dosageUnit,
    Value<String>? form,
    Value<String?>? route,
    Value<String>? instructions,
    Value<String?>? voiceScript,
    Value<String?>? audioContentHash,
    Value<DateTime>? startDate,
    Value<DateTime?>? endDate,
    Value<bool>? isOngoing,
    Value<String>? status,
    Value<bool>? isFavourite,
    Value<bool>? voiceCallEnabled,
    Value<String?>? audioStoragePath,
    Value<String?>? localAudioCachePath,
    Value<int>? audioVersion,
    Value<String?>? clinician,
    Value<String?>? pharmacy,
    Value<String?>? imageStoragePath,
    Value<String?>? notes,
    Value<DateTime?>? lastViewedAt,
    Value<DateTime?>? archivedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MedicationsCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      name: name ?? this.name,
      brandName: brandName ?? this.brandName,
      genericName: genericName ?? this.genericName,
      category: category ?? this.category,
      dosage: dosage ?? this.dosage,
      dosageUnit: dosageUnit ?? this.dosageUnit,
      form: form ?? this.form,
      route: route ?? this.route,
      instructions: instructions ?? this.instructions,
      voiceScript: voiceScript ?? this.voiceScript,
      audioContentHash: audioContentHash ?? this.audioContentHash,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      isOngoing: isOngoing ?? this.isOngoing,
      status: status ?? this.status,
      isFavourite: isFavourite ?? this.isFavourite,
      voiceCallEnabled: voiceCallEnabled ?? this.voiceCallEnabled,
      audioStoragePath: audioStoragePath ?? this.audioStoragePath,
      localAudioCachePath: localAudioCachePath ?? this.localAudioCachePath,
      audioVersion: audioVersion ?? this.audioVersion,
      clinician: clinician ?? this.clinician,
      pharmacy: pharmacy ?? this.pharmacy,
      imageStoragePath: imageStoragePath ?? this.imageStoragePath,
      notes: notes ?? this.notes,
      lastViewedAt: lastViewedAt ?? this.lastViewedAt,
      archivedAt: archivedAt ?? this.archivedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (brandName.present) {
      map['brand_name'] = Variable<String>(brandName.value);
    }
    if (genericName.present) {
      map['generic_name'] = Variable<String>(genericName.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (dosage.present) {
      map['dosage'] = Variable<String>(dosage.value);
    }
    if (dosageUnit.present) {
      map['dosage_unit'] = Variable<String>(dosageUnit.value);
    }
    if (form.present) {
      map['form'] = Variable<String>(form.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (instructions.present) {
      map['instructions'] = Variable<String>(instructions.value);
    }
    if (voiceScript.present) {
      map['voice_script'] = Variable<String>(voiceScript.value);
    }
    if (audioContentHash.present) {
      map['audio_content_hash'] = Variable<String>(audioContentHash.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (isOngoing.present) {
      map['is_ongoing'] = Variable<bool>(isOngoing.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (isFavourite.present) {
      map['is_favourite'] = Variable<bool>(isFavourite.value);
    }
    if (voiceCallEnabled.present) {
      map['voice_call_enabled'] = Variable<bool>(voiceCallEnabled.value);
    }
    if (audioStoragePath.present) {
      map['audio_storage_path'] = Variable<String>(audioStoragePath.value);
    }
    if (localAudioCachePath.present) {
      map['local_audio_cache_path'] = Variable<String>(
        localAudioCachePath.value,
      );
    }
    if (audioVersion.present) {
      map['audio_version'] = Variable<int>(audioVersion.value);
    }
    if (clinician.present) {
      map['clinician'] = Variable<String>(clinician.value);
    }
    if (pharmacy.present) {
      map['pharmacy'] = Variable<String>(pharmacy.value);
    }
    if (imageStoragePath.present) {
      map['image_storage_path'] = Variable<String>(imageStoragePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (lastViewedAt.present) {
      map['last_viewed_at'] = Variable<DateTime>(lastViewedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationsCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('name: $name, ')
          ..write('brandName: $brandName, ')
          ..write('genericName: $genericName, ')
          ..write('category: $category, ')
          ..write('dosage: $dosage, ')
          ..write('dosageUnit: $dosageUnit, ')
          ..write('form: $form, ')
          ..write('route: $route, ')
          ..write('instructions: $instructions, ')
          ..write('voiceScript: $voiceScript, ')
          ..write('audioContentHash: $audioContentHash, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('isOngoing: $isOngoing, ')
          ..write('status: $status, ')
          ..write('isFavourite: $isFavourite, ')
          ..write('voiceCallEnabled: $voiceCallEnabled, ')
          ..write('audioStoragePath: $audioStoragePath, ')
          ..write('localAudioCachePath: $localAudioCachePath, ')
          ..write('audioVersion: $audioVersion, ')
          ..write('clinician: $clinician, ')
          ..write('pharmacy: $pharmacy, ')
          ..write('imageStoragePath: $imageStoragePath, ')
          ..write('notes: $notes, ')
          ..write('lastViewedAt: $lastViewedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderSchedulesTable extends ReminderSchedules
    with TableInfo<$ReminderSchedulesTable, ReminderSchedule> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderSchedulesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleTypeMeta = const VerificationMeta(
    'scheduleType',
  );
  @override
  late final GeneratedColumn<String> scheduleType = GeneratedColumn<String>(
    'schedule_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledTimesJsonMeta =
      const VerificationMeta('scheduledTimesJson');
  @override
  late final GeneratedColumn<String> scheduledTimesJson =
      GeneratedColumn<String>(
        'scheduled_times_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _weekdaysJsonMeta = const VerificationMeta(
    'weekdaysJson',
  );
  @override
  late final GeneratedColumn<String> weekdaysJson = GeneratedColumn<String>(
    'weekdays_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _intervalHoursMeta = const VerificationMeta(
    'intervalHours',
  );
  @override
  late final GeneratedColumn<int> intervalHours = GeneratedColumn<int>(
    'interval_hours',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dayOfMonthMeta = const VerificationMeta(
    'dayOfMonth',
  );
  @override
  late final GeneratedColumn<int> dayOfMonth = GeneratedColumn<int>(
    'day_of_month',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _oneTimeDateUtcMeta = const VerificationMeta(
    'oneTimeDateUtc',
  );
  @override
  late final GeneratedColumn<DateTime> oneTimeDateUtc =
      GeneratedColumn<DateTime>(
        'one_time_date_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _timezoneIdMeta = const VerificationMeta(
    'timezoneId',
  );
  @override
  late final GeneratedColumn<String> timezoneId = GeneratedColumn<String>(
    'timezone_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPausedMeta = const VerificationMeta(
    'isPaused',
  );
  @override
  late final GeneratedColumn<bool> isPaused = GeneratedColumn<bool>(
    'is_paused',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_paused" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nextOccurrenceUtcMeta = const VerificationMeta(
    'nextOccurrenceUtc',
  );
  @override
  late final GeneratedColumn<DateTime> nextOccurrenceUtc =
      GeneratedColumn<DateTime>(
        'next_occurrence_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    medicationId,
    scheduleType,
    scheduledTimesJson,
    weekdaysJson,
    intervalHours,
    dayOfMonth,
    oneTimeDateUtc,
    timezoneId,
    isPaused,
    nextOccurrenceUtc,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderSchedule> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('schedule_type')) {
      context.handle(
        _scheduleTypeMeta,
        scheduleType.isAcceptableOrUnknown(
          data['schedule_type']!,
          _scheduleTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduleTypeMeta);
    }
    if (data.containsKey('scheduled_times_json')) {
      context.handle(
        _scheduledTimesJsonMeta,
        scheduledTimesJson.isAcceptableOrUnknown(
          data['scheduled_times_json']!,
          _scheduledTimesJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledTimesJsonMeta);
    }
    if (data.containsKey('weekdays_json')) {
      context.handle(
        _weekdaysJsonMeta,
        weekdaysJson.isAcceptableOrUnknown(
          data['weekdays_json']!,
          _weekdaysJsonMeta,
        ),
      );
    }
    if (data.containsKey('interval_hours')) {
      context.handle(
        _intervalHoursMeta,
        intervalHours.isAcceptableOrUnknown(
          data['interval_hours']!,
          _intervalHoursMeta,
        ),
      );
    }
    if (data.containsKey('day_of_month')) {
      context.handle(
        _dayOfMonthMeta,
        dayOfMonth.isAcceptableOrUnknown(
          data['day_of_month']!,
          _dayOfMonthMeta,
        ),
      );
    }
    if (data.containsKey('one_time_date_utc')) {
      context.handle(
        _oneTimeDateUtcMeta,
        oneTimeDateUtc.isAcceptableOrUnknown(
          data['one_time_date_utc']!,
          _oneTimeDateUtcMeta,
        ),
      );
    }
    if (data.containsKey('timezone_id')) {
      context.handle(
        _timezoneIdMeta,
        timezoneId.isAcceptableOrUnknown(data['timezone_id']!, _timezoneIdMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneIdMeta);
    }
    if (data.containsKey('is_paused')) {
      context.handle(
        _isPausedMeta,
        isPaused.isAcceptableOrUnknown(data['is_paused']!, _isPausedMeta),
      );
    }
    if (data.containsKey('next_occurrence_utc')) {
      context.handle(
        _nextOccurrenceUtcMeta,
        nextOccurrenceUtc.isAcceptableOrUnknown(
          data['next_occurrence_utc']!,
          _nextOccurrenceUtcMeta,
        ),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReminderSchedule map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderSchedule(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      scheduleType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_type'],
      )!,
      scheduledTimesJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scheduled_times_json'],
      )!,
      weekdaysJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weekdays_json'],
      ),
      intervalHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}interval_hours'],
      ),
      dayOfMonth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_of_month'],
      ),
      oneTimeDateUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}one_time_date_utc'],
      ),
      timezoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone_id'],
      )!,
      isPaused: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_paused'],
      )!,
      nextOccurrenceUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_occurrence_utc'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReminderSchedulesTable createAlias(String alias) {
    return $ReminderSchedulesTable(attachedDatabase, alias);
  }
}

class ReminderSchedule extends DataClass
    implements Insertable<ReminderSchedule> {
  final String id;
  final String uid;
  final String medicationId;
  final String scheduleType;
  final String scheduledTimesJson;
  final String? weekdaysJson;
  final int? intervalHours;
  final int? dayOfMonth;
  final DateTime? oneTimeDateUtc;
  final String timezoneId;
  final bool isPaused;
  final DateTime? nextOccurrenceUtc;
  final DateTime createdAt;
  final DateTime updatedAt;
  const ReminderSchedule({
    required this.id,
    required this.uid,
    required this.medicationId,
    required this.scheduleType,
    required this.scheduledTimesJson,
    this.weekdaysJson,
    this.intervalHours,
    this.dayOfMonth,
    this.oneTimeDateUtc,
    required this.timezoneId,
    required this.isPaused,
    this.nextOccurrenceUtc,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['medication_id'] = Variable<String>(medicationId);
    map['schedule_type'] = Variable<String>(scheduleType);
    map['scheduled_times_json'] = Variable<String>(scheduledTimesJson);
    if (!nullToAbsent || weekdaysJson != null) {
      map['weekdays_json'] = Variable<String>(weekdaysJson);
    }
    if (!nullToAbsent || intervalHours != null) {
      map['interval_hours'] = Variable<int>(intervalHours);
    }
    if (!nullToAbsent || dayOfMonth != null) {
      map['day_of_month'] = Variable<int>(dayOfMonth);
    }
    if (!nullToAbsent || oneTimeDateUtc != null) {
      map['one_time_date_utc'] = Variable<DateTime>(oneTimeDateUtc);
    }
    map['timezone_id'] = Variable<String>(timezoneId);
    map['is_paused'] = Variable<bool>(isPaused);
    if (!nullToAbsent || nextOccurrenceUtc != null) {
      map['next_occurrence_utc'] = Variable<DateTime>(nextOccurrenceUtc);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ReminderSchedulesCompanion toCompanion(bool nullToAbsent) {
    return ReminderSchedulesCompanion(
      id: Value(id),
      uid: Value(uid),
      medicationId: Value(medicationId),
      scheduleType: Value(scheduleType),
      scheduledTimesJson: Value(scheduledTimesJson),
      weekdaysJson: weekdaysJson == null && nullToAbsent
          ? const Value.absent()
          : Value(weekdaysJson),
      intervalHours: intervalHours == null && nullToAbsent
          ? const Value.absent()
          : Value(intervalHours),
      dayOfMonth: dayOfMonth == null && nullToAbsent
          ? const Value.absent()
          : Value(dayOfMonth),
      oneTimeDateUtc: oneTimeDateUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(oneTimeDateUtc),
      timezoneId: Value(timezoneId),
      isPaused: Value(isPaused),
      nextOccurrenceUtc: nextOccurrenceUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(nextOccurrenceUtc),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReminderSchedule.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderSchedule(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      scheduleType: serializer.fromJson<String>(json['scheduleType']),
      scheduledTimesJson: serializer.fromJson<String>(
        json['scheduledTimesJson'],
      ),
      weekdaysJson: serializer.fromJson<String?>(json['weekdaysJson']),
      intervalHours: serializer.fromJson<int?>(json['intervalHours']),
      dayOfMonth: serializer.fromJson<int?>(json['dayOfMonth']),
      oneTimeDateUtc: serializer.fromJson<DateTime?>(json['oneTimeDateUtc']),
      timezoneId: serializer.fromJson<String>(json['timezoneId']),
      isPaused: serializer.fromJson<bool>(json['isPaused']),
      nextOccurrenceUtc: serializer.fromJson<DateTime?>(
        json['nextOccurrenceUtc'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'medicationId': serializer.toJson<String>(medicationId),
      'scheduleType': serializer.toJson<String>(scheduleType),
      'scheduledTimesJson': serializer.toJson<String>(scheduledTimesJson),
      'weekdaysJson': serializer.toJson<String?>(weekdaysJson),
      'intervalHours': serializer.toJson<int?>(intervalHours),
      'dayOfMonth': serializer.toJson<int?>(dayOfMonth),
      'oneTimeDateUtc': serializer.toJson<DateTime?>(oneTimeDateUtc),
      'timezoneId': serializer.toJson<String>(timezoneId),
      'isPaused': serializer.toJson<bool>(isPaused),
      'nextOccurrenceUtc': serializer.toJson<DateTime?>(nextOccurrenceUtc),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ReminderSchedule copyWith({
    String? id,
    String? uid,
    String? medicationId,
    String? scheduleType,
    String? scheduledTimesJson,
    Value<String?> weekdaysJson = const Value.absent(),
    Value<int?> intervalHours = const Value.absent(),
    Value<int?> dayOfMonth = const Value.absent(),
    Value<DateTime?> oneTimeDateUtc = const Value.absent(),
    String? timezoneId,
    bool? isPaused,
    Value<DateTime?> nextOccurrenceUtc = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => ReminderSchedule(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    medicationId: medicationId ?? this.medicationId,
    scheduleType: scheduleType ?? this.scheduleType,
    scheduledTimesJson: scheduledTimesJson ?? this.scheduledTimesJson,
    weekdaysJson: weekdaysJson.present ? weekdaysJson.value : this.weekdaysJson,
    intervalHours: intervalHours.present
        ? intervalHours.value
        : this.intervalHours,
    dayOfMonth: dayOfMonth.present ? dayOfMonth.value : this.dayOfMonth,
    oneTimeDateUtc: oneTimeDateUtc.present
        ? oneTimeDateUtc.value
        : this.oneTimeDateUtc,
    timezoneId: timezoneId ?? this.timezoneId,
    isPaused: isPaused ?? this.isPaused,
    nextOccurrenceUtc: nextOccurrenceUtc.present
        ? nextOccurrenceUtc.value
        : this.nextOccurrenceUtc,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReminderSchedule copyWithCompanion(ReminderSchedulesCompanion data) {
    return ReminderSchedule(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      scheduleType: data.scheduleType.present
          ? data.scheduleType.value
          : this.scheduleType,
      scheduledTimesJson: data.scheduledTimesJson.present
          ? data.scheduledTimesJson.value
          : this.scheduledTimesJson,
      weekdaysJson: data.weekdaysJson.present
          ? data.weekdaysJson.value
          : this.weekdaysJson,
      intervalHours: data.intervalHours.present
          ? data.intervalHours.value
          : this.intervalHours,
      dayOfMonth: data.dayOfMonth.present
          ? data.dayOfMonth.value
          : this.dayOfMonth,
      oneTimeDateUtc: data.oneTimeDateUtc.present
          ? data.oneTimeDateUtc.value
          : this.oneTimeDateUtc,
      timezoneId: data.timezoneId.present
          ? data.timezoneId.value
          : this.timezoneId,
      isPaused: data.isPaused.present ? data.isPaused.value : this.isPaused,
      nextOccurrenceUtc: data.nextOccurrenceUtc.present
          ? data.nextOccurrenceUtc.value
          : this.nextOccurrenceUtc,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderSchedule(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('scheduledTimesJson: $scheduledTimesJson, ')
          ..write('weekdaysJson: $weekdaysJson, ')
          ..write('intervalHours: $intervalHours, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('oneTimeDateUtc: $oneTimeDateUtc, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('isPaused: $isPaused, ')
          ..write('nextOccurrenceUtc: $nextOccurrenceUtc, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uid,
    medicationId,
    scheduleType,
    scheduledTimesJson,
    weekdaysJson,
    intervalHours,
    dayOfMonth,
    oneTimeDateUtc,
    timezoneId,
    isPaused,
    nextOccurrenceUtc,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderSchedule &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.medicationId == this.medicationId &&
          other.scheduleType == this.scheduleType &&
          other.scheduledTimesJson == this.scheduledTimesJson &&
          other.weekdaysJson == this.weekdaysJson &&
          other.intervalHours == this.intervalHours &&
          other.dayOfMonth == this.dayOfMonth &&
          other.oneTimeDateUtc == this.oneTimeDateUtc &&
          other.timezoneId == this.timezoneId &&
          other.isPaused == this.isPaused &&
          other.nextOccurrenceUtc == this.nextOccurrenceUtc &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReminderSchedulesCompanion extends UpdateCompanion<ReminderSchedule> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> medicationId;
  final Value<String> scheduleType;
  final Value<String> scheduledTimesJson;
  final Value<String?> weekdaysJson;
  final Value<int?> intervalHours;
  final Value<int?> dayOfMonth;
  final Value<DateTime?> oneTimeDateUtc;
  final Value<String> timezoneId;
  final Value<bool> isPaused;
  final Value<DateTime?> nextOccurrenceUtc;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ReminderSchedulesCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.scheduleType = const Value.absent(),
    this.scheduledTimesJson = const Value.absent(),
    this.weekdaysJson = const Value.absent(),
    this.intervalHours = const Value.absent(),
    this.dayOfMonth = const Value.absent(),
    this.oneTimeDateUtc = const Value.absent(),
    this.timezoneId = const Value.absent(),
    this.isPaused = const Value.absent(),
    this.nextOccurrenceUtc = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderSchedulesCompanion.insert({
    required String id,
    required String uid,
    required String medicationId,
    required String scheduleType,
    required String scheduledTimesJson,
    this.weekdaysJson = const Value.absent(),
    this.intervalHours = const Value.absent(),
    this.dayOfMonth = const Value.absent(),
    this.oneTimeDateUtc = const Value.absent(),
    required String timezoneId,
    this.isPaused = const Value.absent(),
    this.nextOccurrenceUtc = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       medicationId = Value(medicationId),
       scheduleType = Value(scheduleType),
       scheduledTimesJson = Value(scheduledTimesJson),
       timezoneId = Value(timezoneId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ReminderSchedule> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? medicationId,
    Expression<String>? scheduleType,
    Expression<String>? scheduledTimesJson,
    Expression<String>? weekdaysJson,
    Expression<int>? intervalHours,
    Expression<int>? dayOfMonth,
    Expression<DateTime>? oneTimeDateUtc,
    Expression<String>? timezoneId,
    Expression<bool>? isPaused,
    Expression<DateTime>? nextOccurrenceUtc,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduleType != null) 'schedule_type': scheduleType,
      if (scheduledTimesJson != null)
        'scheduled_times_json': scheduledTimesJson,
      if (weekdaysJson != null) 'weekdays_json': weekdaysJson,
      if (intervalHours != null) 'interval_hours': intervalHours,
      if (dayOfMonth != null) 'day_of_month': dayOfMonth,
      if (oneTimeDateUtc != null) 'one_time_date_utc': oneTimeDateUtc,
      if (timezoneId != null) 'timezone_id': timezoneId,
      if (isPaused != null) 'is_paused': isPaused,
      if (nextOccurrenceUtc != null) 'next_occurrence_utc': nextOccurrenceUtc,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderSchedulesCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? medicationId,
    Value<String>? scheduleType,
    Value<String>? scheduledTimesJson,
    Value<String?>? weekdaysJson,
    Value<int?>? intervalHours,
    Value<int?>? dayOfMonth,
    Value<DateTime?>? oneTimeDateUtc,
    Value<String>? timezoneId,
    Value<bool>? isPaused,
    Value<DateTime?>? nextOccurrenceUtc,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReminderSchedulesCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      medicationId: medicationId ?? this.medicationId,
      scheduleType: scheduleType ?? this.scheduleType,
      scheduledTimesJson: scheduledTimesJson ?? this.scheduledTimesJson,
      weekdaysJson: weekdaysJson ?? this.weekdaysJson,
      intervalHours: intervalHours ?? this.intervalHours,
      dayOfMonth: dayOfMonth ?? this.dayOfMonth,
      oneTimeDateUtc: oneTimeDateUtc ?? this.oneTimeDateUtc,
      timezoneId: timezoneId ?? this.timezoneId,
      isPaused: isPaused ?? this.isPaused,
      nextOccurrenceUtc: nextOccurrenceUtc ?? this.nextOccurrenceUtc,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (scheduleType.present) {
      map['schedule_type'] = Variable<String>(scheduleType.value);
    }
    if (scheduledTimesJson.present) {
      map['scheduled_times_json'] = Variable<String>(scheduledTimesJson.value);
    }
    if (weekdaysJson.present) {
      map['weekdays_json'] = Variable<String>(weekdaysJson.value);
    }
    if (intervalHours.present) {
      map['interval_hours'] = Variable<int>(intervalHours.value);
    }
    if (dayOfMonth.present) {
      map['day_of_month'] = Variable<int>(dayOfMonth.value);
    }
    if (oneTimeDateUtc.present) {
      map['one_time_date_utc'] = Variable<DateTime>(oneTimeDateUtc.value);
    }
    if (timezoneId.present) {
      map['timezone_id'] = Variable<String>(timezoneId.value);
    }
    if (isPaused.present) {
      map['is_paused'] = Variable<bool>(isPaused.value);
    }
    if (nextOccurrenceUtc.present) {
      map['next_occurrence_utc'] = Variable<DateTime>(nextOccurrenceUtc.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderSchedulesCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleType: $scheduleType, ')
          ..write('scheduledTimesJson: $scheduledTimesJson, ')
          ..write('weekdaysJson: $weekdaysJson, ')
          ..write('intervalHours: $intervalHours, ')
          ..write('dayOfMonth: $dayOfMonth, ')
          ..write('oneTimeDateUtc: $oneTimeDateUtc, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('isPaused: $isPaused, ')
          ..write('nextOccurrenceUtc: $nextOccurrenceUtc, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $VoiceRemindersTable extends VoiceReminders
    with TableInfo<$VoiceRemindersTable, VoiceReminder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VoiceRemindersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
    'schedule_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduledUtcMeta = const VerificationMeta(
    'scheduledUtc',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledUtc = GeneratedColumn<DateTime>(
    'scheduled_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timezoneIdMeta = const VerificationMeta(
    'timezoneId',
  );
  @override
  late final GeneratedColumn<String> timezoneId = GeneratedColumn<String>(
    'timezone_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('UTC'),
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptNumberMeta = const VerificationMeta(
    'attemptNumber',
  );
  @override
  late final GeneratedColumn<int> attemptNumber = GeneratedColumn<int>(
    'attempt_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _retryAllowedMeta = const VerificationMeta(
    'retryAllowed',
  );
  @override
  late final GeneratedColumn<bool> retryAllowed = GeneratedColumn<bool>(
    'retry_allowed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retry_allowed" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _retryUsedMeta = const VerificationMeta(
    'retryUsed',
  );
  @override
  late final GeneratedColumn<bool> retryUsed = GeneratedColumn<bool>(
    'retry_used',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("retry_used" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retryScheduledUtcMeta = const VerificationMeta(
    'retryScheduledUtc',
  );
  @override
  late final GeneratedColumn<DateTime> retryScheduledUtc =
      GeneratedColumn<DateTime>(
        'retry_scheduled_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _answeredAtUtcMeta = const VerificationMeta(
    'answeredAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> answeredAtUtc =
      GeneratedColumn<DateTime>(
        'answered_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _declinedAtUtcMeta = const VerificationMeta(
    'declinedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> declinedAtUtc =
      GeneratedColumn<DateTime>(
        'declined_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _closedAtUtcMeta = const VerificationMeta(
    'closedAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> closedAtUtc = GeneratedColumn<DateTime>(
    'closed_at_utc',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _finalOutcomeMeta = const VerificationMeta(
    'finalOutcome',
  );
  @override
  late final GeneratedColumn<String> finalOutcome = GeneratedColumn<String>(
    'final_outcome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ownerDeviceIdMeta = const VerificationMeta(
    'ownerDeviceId',
  );
  @override
  late final GeneratedColumn<String> ownerDeviceId = GeneratedColumn<String>(
    'owner_device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _processedEventIdsJsonMeta =
      const VerificationMeta('processedEventIdsJson');
  @override
  late final GeneratedColumn<String> processedEventIdsJson =
      GeneratedColumn<String>(
        'processed_event_ids_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _medicationNameSnapshotMeta =
      const VerificationMeta('medicationNameSnapshot');
  @override
  late final GeneratedColumn<String> medicationNameSnapshot =
      GeneratedColumn<String>(
        'medication_name_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dosageSummarySnapshotMeta =
      const VerificationMeta('dosageSummarySnapshot');
  @override
  late final GeneratedColumn<String> dosageSummarySnapshot =
      GeneratedColumn<String>(
        'dosage_summary_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _instructionsSnapshotMeta =
      const VerificationMeta('instructionsSnapshot');
  @override
  late final GeneratedColumn<String> instructionsSnapshot =
      GeneratedColumn<String>(
        'instructions_snapshot',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    medicationId,
    scheduleId,
    scheduledUtc,
    timezoneId,
    state,
    attemptNumber,
    retryAllowed,
    retryUsed,
    retryScheduledUtc,
    answeredAtUtc,
    declinedAtUtc,
    closedAtUtc,
    finalOutcome,
    ownerDeviceId,
    processedEventIdsJson,
    medicationNameSnapshot,
    dosageSummarySnapshot,
    instructionsSnapshot,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'voice_reminders';
  @override
  VerificationContext validateIntegrity(
    Insertable<VoiceReminder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_scheduleIdMeta);
    }
    if (data.containsKey('scheduled_utc')) {
      context.handle(
        _scheduledUtcMeta,
        scheduledUtc.isAcceptableOrUnknown(
          data['scheduled_utc']!,
          _scheduledUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_scheduledUtcMeta);
    }
    if (data.containsKey('timezone_id')) {
      context.handle(
        _timezoneIdMeta,
        timezoneId.isAcceptableOrUnknown(data['timezone_id']!, _timezoneIdMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('attempt_number')) {
      context.handle(
        _attemptNumberMeta,
        attemptNumber.isAcceptableOrUnknown(
          data['attempt_number']!,
          _attemptNumberMeta,
        ),
      );
    }
    if (data.containsKey('retry_allowed')) {
      context.handle(
        _retryAllowedMeta,
        retryAllowed.isAcceptableOrUnknown(
          data['retry_allowed']!,
          _retryAllowedMeta,
        ),
      );
    }
    if (data.containsKey('retry_used')) {
      context.handle(
        _retryUsedMeta,
        retryUsed.isAcceptableOrUnknown(data['retry_used']!, _retryUsedMeta),
      );
    }
    if (data.containsKey('retry_scheduled_utc')) {
      context.handle(
        _retryScheduledUtcMeta,
        retryScheduledUtc.isAcceptableOrUnknown(
          data['retry_scheduled_utc']!,
          _retryScheduledUtcMeta,
        ),
      );
    }
    if (data.containsKey('answered_at_utc')) {
      context.handle(
        _answeredAtUtcMeta,
        answeredAtUtc.isAcceptableOrUnknown(
          data['answered_at_utc']!,
          _answeredAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('declined_at_utc')) {
      context.handle(
        _declinedAtUtcMeta,
        declinedAtUtc.isAcceptableOrUnknown(
          data['declined_at_utc']!,
          _declinedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('closed_at_utc')) {
      context.handle(
        _closedAtUtcMeta,
        closedAtUtc.isAcceptableOrUnknown(
          data['closed_at_utc']!,
          _closedAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('final_outcome')) {
      context.handle(
        _finalOutcomeMeta,
        finalOutcome.isAcceptableOrUnknown(
          data['final_outcome']!,
          _finalOutcomeMeta,
        ),
      );
    }
    if (data.containsKey('owner_device_id')) {
      context.handle(
        _ownerDeviceIdMeta,
        ownerDeviceId.isAcceptableOrUnknown(
          data['owner_device_id']!,
          _ownerDeviceIdMeta,
        ),
      );
    }
    if (data.containsKey('processed_event_ids_json')) {
      context.handle(
        _processedEventIdsJsonMeta,
        processedEventIdsJson.isAcceptableOrUnknown(
          data['processed_event_ids_json']!,
          _processedEventIdsJsonMeta,
        ),
      );
    }
    if (data.containsKey('medication_name_snapshot')) {
      context.handle(
        _medicationNameSnapshotMeta,
        medicationNameSnapshot.isAcceptableOrUnknown(
          data['medication_name_snapshot']!,
          _medicationNameSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('dosage_summary_snapshot')) {
      context.handle(
        _dosageSummarySnapshotMeta,
        dosageSummarySnapshot.isAcceptableOrUnknown(
          data['dosage_summary_snapshot']!,
          _dosageSummarySnapshotMeta,
        ),
      );
    }
    if (data.containsKey('instructions_snapshot')) {
      context.handle(
        _instructionsSnapshotMeta,
        instructionsSnapshot.isAcceptableOrUnknown(
          data['instructions_snapshot']!,
          _instructionsSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  VoiceReminder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VoiceReminder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_id'],
      )!,
      scheduledUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_utc'],
      )!,
      timezoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone_id'],
      )!,
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      attemptNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_number'],
      )!,
      retryAllowed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retry_allowed'],
      )!,
      retryUsed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}retry_used'],
      )!,
      retryScheduledUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}retry_scheduled_utc'],
      ),
      answeredAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}answered_at_utc'],
      ),
      declinedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}declined_at_utc'],
      ),
      closedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}closed_at_utc'],
      ),
      finalOutcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}final_outcome'],
      ),
      ownerDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}owner_device_id'],
      ),
      processedEventIdsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}processed_event_ids_json'],
      )!,
      medicationNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_name_snapshot'],
      ),
      dosageSummarySnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage_summary_snapshot'],
      ),
      instructionsSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}instructions_snapshot'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $VoiceRemindersTable createAlias(String alias) {
    return $VoiceRemindersTable(attachedDatabase, alias);
  }
}

class VoiceReminder extends DataClass implements Insertable<VoiceReminder> {
  final String id;
  final String uid;
  final String medicationId;
  final String scheduleId;
  final DateTime scheduledUtc;
  final String timezoneId;
  final String state;
  final int attemptNumber;
  final bool retryAllowed;
  final bool retryUsed;
  final DateTime? retryScheduledUtc;
  final DateTime? answeredAtUtc;
  final DateTime? declinedAtUtc;
  final DateTime? closedAtUtc;
  final String? finalOutcome;
  final String? ownerDeviceId;
  final String processedEventIdsJson;
  final String? medicationNameSnapshot;
  final String? dosageSummarySnapshot;
  final String? instructionsSnapshot;
  final DateTime updatedAt;
  const VoiceReminder({
    required this.id,
    required this.uid,
    required this.medicationId,
    required this.scheduleId,
    required this.scheduledUtc,
    required this.timezoneId,
    required this.state,
    required this.attemptNumber,
    required this.retryAllowed,
    required this.retryUsed,
    this.retryScheduledUtc,
    this.answeredAtUtc,
    this.declinedAtUtc,
    this.closedAtUtc,
    this.finalOutcome,
    this.ownerDeviceId,
    required this.processedEventIdsJson,
    this.medicationNameSnapshot,
    this.dosageSummarySnapshot,
    this.instructionsSnapshot,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['medication_id'] = Variable<String>(medicationId);
    map['schedule_id'] = Variable<String>(scheduleId);
    map['scheduled_utc'] = Variable<DateTime>(scheduledUtc);
    map['timezone_id'] = Variable<String>(timezoneId);
    map['state'] = Variable<String>(state);
    map['attempt_number'] = Variable<int>(attemptNumber);
    map['retry_allowed'] = Variable<bool>(retryAllowed);
    map['retry_used'] = Variable<bool>(retryUsed);
    if (!nullToAbsent || retryScheduledUtc != null) {
      map['retry_scheduled_utc'] = Variable<DateTime>(retryScheduledUtc);
    }
    if (!nullToAbsent || answeredAtUtc != null) {
      map['answered_at_utc'] = Variable<DateTime>(answeredAtUtc);
    }
    if (!nullToAbsent || declinedAtUtc != null) {
      map['declined_at_utc'] = Variable<DateTime>(declinedAtUtc);
    }
    if (!nullToAbsent || closedAtUtc != null) {
      map['closed_at_utc'] = Variable<DateTime>(closedAtUtc);
    }
    if (!nullToAbsent || finalOutcome != null) {
      map['final_outcome'] = Variable<String>(finalOutcome);
    }
    if (!nullToAbsent || ownerDeviceId != null) {
      map['owner_device_id'] = Variable<String>(ownerDeviceId);
    }
    map['processed_event_ids_json'] = Variable<String>(processedEventIdsJson);
    if (!nullToAbsent || medicationNameSnapshot != null) {
      map['medication_name_snapshot'] = Variable<String>(
        medicationNameSnapshot,
      );
    }
    if (!nullToAbsent || dosageSummarySnapshot != null) {
      map['dosage_summary_snapshot'] = Variable<String>(dosageSummarySnapshot);
    }
    if (!nullToAbsent || instructionsSnapshot != null) {
      map['instructions_snapshot'] = Variable<String>(instructionsSnapshot);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  VoiceRemindersCompanion toCompanion(bool nullToAbsent) {
    return VoiceRemindersCompanion(
      id: Value(id),
      uid: Value(uid),
      medicationId: Value(medicationId),
      scheduleId: Value(scheduleId),
      scheduledUtc: Value(scheduledUtc),
      timezoneId: Value(timezoneId),
      state: Value(state),
      attemptNumber: Value(attemptNumber),
      retryAllowed: Value(retryAllowed),
      retryUsed: Value(retryUsed),
      retryScheduledUtc: retryScheduledUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(retryScheduledUtc),
      answeredAtUtc: answeredAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(answeredAtUtc),
      declinedAtUtc: declinedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(declinedAtUtc),
      closedAtUtc: closedAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(closedAtUtc),
      finalOutcome: finalOutcome == null && nullToAbsent
          ? const Value.absent()
          : Value(finalOutcome),
      ownerDeviceId: ownerDeviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(ownerDeviceId),
      processedEventIdsJson: Value(processedEventIdsJson),
      medicationNameSnapshot: medicationNameSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(medicationNameSnapshot),
      dosageSummarySnapshot: dosageSummarySnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(dosageSummarySnapshot),
      instructionsSnapshot: instructionsSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(instructionsSnapshot),
      updatedAt: Value(updatedAt),
    );
  }

  factory VoiceReminder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VoiceReminder(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      scheduleId: serializer.fromJson<String>(json['scheduleId']),
      scheduledUtc: serializer.fromJson<DateTime>(json['scheduledUtc']),
      timezoneId: serializer.fromJson<String>(json['timezoneId']),
      state: serializer.fromJson<String>(json['state']),
      attemptNumber: serializer.fromJson<int>(json['attemptNumber']),
      retryAllowed: serializer.fromJson<bool>(json['retryAllowed']),
      retryUsed: serializer.fromJson<bool>(json['retryUsed']),
      retryScheduledUtc: serializer.fromJson<DateTime?>(
        json['retryScheduledUtc'],
      ),
      answeredAtUtc: serializer.fromJson<DateTime?>(json['answeredAtUtc']),
      declinedAtUtc: serializer.fromJson<DateTime?>(json['declinedAtUtc']),
      closedAtUtc: serializer.fromJson<DateTime?>(json['closedAtUtc']),
      finalOutcome: serializer.fromJson<String?>(json['finalOutcome']),
      ownerDeviceId: serializer.fromJson<String?>(json['ownerDeviceId']),
      processedEventIdsJson: serializer.fromJson<String>(
        json['processedEventIdsJson'],
      ),
      medicationNameSnapshot: serializer.fromJson<String?>(
        json['medicationNameSnapshot'],
      ),
      dosageSummarySnapshot: serializer.fromJson<String?>(
        json['dosageSummarySnapshot'],
      ),
      instructionsSnapshot: serializer.fromJson<String?>(
        json['instructionsSnapshot'],
      ),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'medicationId': serializer.toJson<String>(medicationId),
      'scheduleId': serializer.toJson<String>(scheduleId),
      'scheduledUtc': serializer.toJson<DateTime>(scheduledUtc),
      'timezoneId': serializer.toJson<String>(timezoneId),
      'state': serializer.toJson<String>(state),
      'attemptNumber': serializer.toJson<int>(attemptNumber),
      'retryAllowed': serializer.toJson<bool>(retryAllowed),
      'retryUsed': serializer.toJson<bool>(retryUsed),
      'retryScheduledUtc': serializer.toJson<DateTime?>(retryScheduledUtc),
      'answeredAtUtc': serializer.toJson<DateTime?>(answeredAtUtc),
      'declinedAtUtc': serializer.toJson<DateTime?>(declinedAtUtc),
      'closedAtUtc': serializer.toJson<DateTime?>(closedAtUtc),
      'finalOutcome': serializer.toJson<String?>(finalOutcome),
      'ownerDeviceId': serializer.toJson<String?>(ownerDeviceId),
      'processedEventIdsJson': serializer.toJson<String>(processedEventIdsJson),
      'medicationNameSnapshot': serializer.toJson<String?>(
        medicationNameSnapshot,
      ),
      'dosageSummarySnapshot': serializer.toJson<String?>(
        dosageSummarySnapshot,
      ),
      'instructionsSnapshot': serializer.toJson<String?>(instructionsSnapshot),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  VoiceReminder copyWith({
    String? id,
    String? uid,
    String? medicationId,
    String? scheduleId,
    DateTime? scheduledUtc,
    String? timezoneId,
    String? state,
    int? attemptNumber,
    bool? retryAllowed,
    bool? retryUsed,
    Value<DateTime?> retryScheduledUtc = const Value.absent(),
    Value<DateTime?> answeredAtUtc = const Value.absent(),
    Value<DateTime?> declinedAtUtc = const Value.absent(),
    Value<DateTime?> closedAtUtc = const Value.absent(),
    Value<String?> finalOutcome = const Value.absent(),
    Value<String?> ownerDeviceId = const Value.absent(),
    String? processedEventIdsJson,
    Value<String?> medicationNameSnapshot = const Value.absent(),
    Value<String?> dosageSummarySnapshot = const Value.absent(),
    Value<String?> instructionsSnapshot = const Value.absent(),
    DateTime? updatedAt,
  }) => VoiceReminder(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    medicationId: medicationId ?? this.medicationId,
    scheduleId: scheduleId ?? this.scheduleId,
    scheduledUtc: scheduledUtc ?? this.scheduledUtc,
    timezoneId: timezoneId ?? this.timezoneId,
    state: state ?? this.state,
    attemptNumber: attemptNumber ?? this.attemptNumber,
    retryAllowed: retryAllowed ?? this.retryAllowed,
    retryUsed: retryUsed ?? this.retryUsed,
    retryScheduledUtc: retryScheduledUtc.present
        ? retryScheduledUtc.value
        : this.retryScheduledUtc,
    answeredAtUtc: answeredAtUtc.present
        ? answeredAtUtc.value
        : this.answeredAtUtc,
    declinedAtUtc: declinedAtUtc.present
        ? declinedAtUtc.value
        : this.declinedAtUtc,
    closedAtUtc: closedAtUtc.present ? closedAtUtc.value : this.closedAtUtc,
    finalOutcome: finalOutcome.present ? finalOutcome.value : this.finalOutcome,
    ownerDeviceId: ownerDeviceId.present
        ? ownerDeviceId.value
        : this.ownerDeviceId,
    processedEventIdsJson: processedEventIdsJson ?? this.processedEventIdsJson,
    medicationNameSnapshot: medicationNameSnapshot.present
        ? medicationNameSnapshot.value
        : this.medicationNameSnapshot,
    dosageSummarySnapshot: dosageSummarySnapshot.present
        ? dosageSummarySnapshot.value
        : this.dosageSummarySnapshot,
    instructionsSnapshot: instructionsSnapshot.present
        ? instructionsSnapshot.value
        : this.instructionsSnapshot,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  VoiceReminder copyWithCompanion(VoiceRemindersCompanion data) {
    return VoiceReminder(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      scheduledUtc: data.scheduledUtc.present
          ? data.scheduledUtc.value
          : this.scheduledUtc,
      timezoneId: data.timezoneId.present
          ? data.timezoneId.value
          : this.timezoneId,
      state: data.state.present ? data.state.value : this.state,
      attemptNumber: data.attemptNumber.present
          ? data.attemptNumber.value
          : this.attemptNumber,
      retryAllowed: data.retryAllowed.present
          ? data.retryAllowed.value
          : this.retryAllowed,
      retryUsed: data.retryUsed.present ? data.retryUsed.value : this.retryUsed,
      retryScheduledUtc: data.retryScheduledUtc.present
          ? data.retryScheduledUtc.value
          : this.retryScheduledUtc,
      answeredAtUtc: data.answeredAtUtc.present
          ? data.answeredAtUtc.value
          : this.answeredAtUtc,
      declinedAtUtc: data.declinedAtUtc.present
          ? data.declinedAtUtc.value
          : this.declinedAtUtc,
      closedAtUtc: data.closedAtUtc.present
          ? data.closedAtUtc.value
          : this.closedAtUtc,
      finalOutcome: data.finalOutcome.present
          ? data.finalOutcome.value
          : this.finalOutcome,
      ownerDeviceId: data.ownerDeviceId.present
          ? data.ownerDeviceId.value
          : this.ownerDeviceId,
      processedEventIdsJson: data.processedEventIdsJson.present
          ? data.processedEventIdsJson.value
          : this.processedEventIdsJson,
      medicationNameSnapshot: data.medicationNameSnapshot.present
          ? data.medicationNameSnapshot.value
          : this.medicationNameSnapshot,
      dosageSummarySnapshot: data.dosageSummarySnapshot.present
          ? data.dosageSummarySnapshot.value
          : this.dosageSummarySnapshot,
      instructionsSnapshot: data.instructionsSnapshot.present
          ? data.instructionsSnapshot.value
          : this.instructionsSnapshot,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VoiceReminder(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('scheduledUtc: $scheduledUtc, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('state: $state, ')
          ..write('attemptNumber: $attemptNumber, ')
          ..write('retryAllowed: $retryAllowed, ')
          ..write('retryUsed: $retryUsed, ')
          ..write('retryScheduledUtc: $retryScheduledUtc, ')
          ..write('answeredAtUtc: $answeredAtUtc, ')
          ..write('declinedAtUtc: $declinedAtUtc, ')
          ..write('closedAtUtc: $closedAtUtc, ')
          ..write('finalOutcome: $finalOutcome, ')
          ..write('ownerDeviceId: $ownerDeviceId, ')
          ..write('processedEventIdsJson: $processedEventIdsJson, ')
          ..write('medicationNameSnapshot: $medicationNameSnapshot, ')
          ..write('dosageSummarySnapshot: $dosageSummarySnapshot, ')
          ..write('instructionsSnapshot: $instructionsSnapshot, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    uid,
    medicationId,
    scheduleId,
    scheduledUtc,
    timezoneId,
    state,
    attemptNumber,
    retryAllowed,
    retryUsed,
    retryScheduledUtc,
    answeredAtUtc,
    declinedAtUtc,
    closedAtUtc,
    finalOutcome,
    ownerDeviceId,
    processedEventIdsJson,
    medicationNameSnapshot,
    dosageSummarySnapshot,
    instructionsSnapshot,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VoiceReminder &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.medicationId == this.medicationId &&
          other.scheduleId == this.scheduleId &&
          other.scheduledUtc == this.scheduledUtc &&
          other.timezoneId == this.timezoneId &&
          other.state == this.state &&
          other.attemptNumber == this.attemptNumber &&
          other.retryAllowed == this.retryAllowed &&
          other.retryUsed == this.retryUsed &&
          other.retryScheduledUtc == this.retryScheduledUtc &&
          other.answeredAtUtc == this.answeredAtUtc &&
          other.declinedAtUtc == this.declinedAtUtc &&
          other.closedAtUtc == this.closedAtUtc &&
          other.finalOutcome == this.finalOutcome &&
          other.ownerDeviceId == this.ownerDeviceId &&
          other.processedEventIdsJson == this.processedEventIdsJson &&
          other.medicationNameSnapshot == this.medicationNameSnapshot &&
          other.dosageSummarySnapshot == this.dosageSummarySnapshot &&
          other.instructionsSnapshot == this.instructionsSnapshot &&
          other.updatedAt == this.updatedAt);
}

class VoiceRemindersCompanion extends UpdateCompanion<VoiceReminder> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> medicationId;
  final Value<String> scheduleId;
  final Value<DateTime> scheduledUtc;
  final Value<String> timezoneId;
  final Value<String> state;
  final Value<int> attemptNumber;
  final Value<bool> retryAllowed;
  final Value<bool> retryUsed;
  final Value<DateTime?> retryScheduledUtc;
  final Value<DateTime?> answeredAtUtc;
  final Value<DateTime?> declinedAtUtc;
  final Value<DateTime?> closedAtUtc;
  final Value<String?> finalOutcome;
  final Value<String?> ownerDeviceId;
  final Value<String> processedEventIdsJson;
  final Value<String?> medicationNameSnapshot;
  final Value<String?> dosageSummarySnapshot;
  final Value<String?> instructionsSnapshot;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const VoiceRemindersCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.scheduledUtc = const Value.absent(),
    this.timezoneId = const Value.absent(),
    this.state = const Value.absent(),
    this.attemptNumber = const Value.absent(),
    this.retryAllowed = const Value.absent(),
    this.retryUsed = const Value.absent(),
    this.retryScheduledUtc = const Value.absent(),
    this.answeredAtUtc = const Value.absent(),
    this.declinedAtUtc = const Value.absent(),
    this.closedAtUtc = const Value.absent(),
    this.finalOutcome = const Value.absent(),
    this.ownerDeviceId = const Value.absent(),
    this.processedEventIdsJson = const Value.absent(),
    this.medicationNameSnapshot = const Value.absent(),
    this.dosageSummarySnapshot = const Value.absent(),
    this.instructionsSnapshot = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VoiceRemindersCompanion.insert({
    required String id,
    required String uid,
    required String medicationId,
    required String scheduleId,
    required DateTime scheduledUtc,
    this.timezoneId = const Value.absent(),
    required String state,
    this.attemptNumber = const Value.absent(),
    this.retryAllowed = const Value.absent(),
    this.retryUsed = const Value.absent(),
    this.retryScheduledUtc = const Value.absent(),
    this.answeredAtUtc = const Value.absent(),
    this.declinedAtUtc = const Value.absent(),
    this.closedAtUtc = const Value.absent(),
    this.finalOutcome = const Value.absent(),
    this.ownerDeviceId = const Value.absent(),
    this.processedEventIdsJson = const Value.absent(),
    this.medicationNameSnapshot = const Value.absent(),
    this.dosageSummarySnapshot = const Value.absent(),
    this.instructionsSnapshot = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       medicationId = Value(medicationId),
       scheduleId = Value(scheduleId),
       scheduledUtc = Value(scheduledUtc),
       state = Value(state),
       updatedAt = Value(updatedAt);
  static Insertable<VoiceReminder> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? medicationId,
    Expression<String>? scheduleId,
    Expression<DateTime>? scheduledUtc,
    Expression<String>? timezoneId,
    Expression<String>? state,
    Expression<int>? attemptNumber,
    Expression<bool>? retryAllowed,
    Expression<bool>? retryUsed,
    Expression<DateTime>? retryScheduledUtc,
    Expression<DateTime>? answeredAtUtc,
    Expression<DateTime>? declinedAtUtc,
    Expression<DateTime>? closedAtUtc,
    Expression<String>? finalOutcome,
    Expression<String>? ownerDeviceId,
    Expression<String>? processedEventIdsJson,
    Expression<String>? medicationNameSnapshot,
    Expression<String>? dosageSummarySnapshot,
    Expression<String>? instructionsSnapshot,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (scheduledUtc != null) 'scheduled_utc': scheduledUtc,
      if (timezoneId != null) 'timezone_id': timezoneId,
      if (state != null) 'state': state,
      if (attemptNumber != null) 'attempt_number': attemptNumber,
      if (retryAllowed != null) 'retry_allowed': retryAllowed,
      if (retryUsed != null) 'retry_used': retryUsed,
      if (retryScheduledUtc != null) 'retry_scheduled_utc': retryScheduledUtc,
      if (answeredAtUtc != null) 'answered_at_utc': answeredAtUtc,
      if (declinedAtUtc != null) 'declined_at_utc': declinedAtUtc,
      if (closedAtUtc != null) 'closed_at_utc': closedAtUtc,
      if (finalOutcome != null) 'final_outcome': finalOutcome,
      if (ownerDeviceId != null) 'owner_device_id': ownerDeviceId,
      if (processedEventIdsJson != null)
        'processed_event_ids_json': processedEventIdsJson,
      if (medicationNameSnapshot != null)
        'medication_name_snapshot': medicationNameSnapshot,
      if (dosageSummarySnapshot != null)
        'dosage_summary_snapshot': dosageSummarySnapshot,
      if (instructionsSnapshot != null)
        'instructions_snapshot': instructionsSnapshot,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VoiceRemindersCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? medicationId,
    Value<String>? scheduleId,
    Value<DateTime>? scheduledUtc,
    Value<String>? timezoneId,
    Value<String>? state,
    Value<int>? attemptNumber,
    Value<bool>? retryAllowed,
    Value<bool>? retryUsed,
    Value<DateTime?>? retryScheduledUtc,
    Value<DateTime?>? answeredAtUtc,
    Value<DateTime?>? declinedAtUtc,
    Value<DateTime?>? closedAtUtc,
    Value<String?>? finalOutcome,
    Value<String?>? ownerDeviceId,
    Value<String>? processedEventIdsJson,
    Value<String?>? medicationNameSnapshot,
    Value<String?>? dosageSummarySnapshot,
    Value<String?>? instructionsSnapshot,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return VoiceRemindersCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      medicationId: medicationId ?? this.medicationId,
      scheduleId: scheduleId ?? this.scheduleId,
      scheduledUtc: scheduledUtc ?? this.scheduledUtc,
      timezoneId: timezoneId ?? this.timezoneId,
      state: state ?? this.state,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      retryAllowed: retryAllowed ?? this.retryAllowed,
      retryUsed: retryUsed ?? this.retryUsed,
      retryScheduledUtc: retryScheduledUtc ?? this.retryScheduledUtc,
      answeredAtUtc: answeredAtUtc ?? this.answeredAtUtc,
      declinedAtUtc: declinedAtUtc ?? this.declinedAtUtc,
      closedAtUtc: closedAtUtc ?? this.closedAtUtc,
      finalOutcome: finalOutcome ?? this.finalOutcome,
      ownerDeviceId: ownerDeviceId ?? this.ownerDeviceId,
      processedEventIdsJson:
          processedEventIdsJson ?? this.processedEventIdsJson,
      medicationNameSnapshot:
          medicationNameSnapshot ?? this.medicationNameSnapshot,
      dosageSummarySnapshot:
          dosageSummarySnapshot ?? this.dosageSummarySnapshot,
      instructionsSnapshot: instructionsSnapshot ?? this.instructionsSnapshot,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (scheduledUtc.present) {
      map['scheduled_utc'] = Variable<DateTime>(scheduledUtc.value);
    }
    if (timezoneId.present) {
      map['timezone_id'] = Variable<String>(timezoneId.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (attemptNumber.present) {
      map['attempt_number'] = Variable<int>(attemptNumber.value);
    }
    if (retryAllowed.present) {
      map['retry_allowed'] = Variable<bool>(retryAllowed.value);
    }
    if (retryUsed.present) {
      map['retry_used'] = Variable<bool>(retryUsed.value);
    }
    if (retryScheduledUtc.present) {
      map['retry_scheduled_utc'] = Variable<DateTime>(retryScheduledUtc.value);
    }
    if (answeredAtUtc.present) {
      map['answered_at_utc'] = Variable<DateTime>(answeredAtUtc.value);
    }
    if (declinedAtUtc.present) {
      map['declined_at_utc'] = Variable<DateTime>(declinedAtUtc.value);
    }
    if (closedAtUtc.present) {
      map['closed_at_utc'] = Variable<DateTime>(closedAtUtc.value);
    }
    if (finalOutcome.present) {
      map['final_outcome'] = Variable<String>(finalOutcome.value);
    }
    if (ownerDeviceId.present) {
      map['owner_device_id'] = Variable<String>(ownerDeviceId.value);
    }
    if (processedEventIdsJson.present) {
      map['processed_event_ids_json'] = Variable<String>(
        processedEventIdsJson.value,
      );
    }
    if (medicationNameSnapshot.present) {
      map['medication_name_snapshot'] = Variable<String>(
        medicationNameSnapshot.value,
      );
    }
    if (dosageSummarySnapshot.present) {
      map['dosage_summary_snapshot'] = Variable<String>(
        dosageSummarySnapshot.value,
      );
    }
    if (instructionsSnapshot.present) {
      map['instructions_snapshot'] = Variable<String>(
        instructionsSnapshot.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VoiceRemindersCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('scheduledUtc: $scheduledUtc, ')
          ..write('timezoneId: $timezoneId, ')
          ..write('state: $state, ')
          ..write('attemptNumber: $attemptNumber, ')
          ..write('retryAllowed: $retryAllowed, ')
          ..write('retryUsed: $retryUsed, ')
          ..write('retryScheduledUtc: $retryScheduledUtc, ')
          ..write('answeredAtUtc: $answeredAtUtc, ')
          ..write('declinedAtUtc: $declinedAtUtc, ')
          ..write('closedAtUtc: $closedAtUtc, ')
          ..write('finalOutcome: $finalOutcome, ')
          ..write('ownerDeviceId: $ownerDeviceId, ')
          ..write('processedEventIdsJson: $processedEventIdsJson, ')
          ..write('medicationNameSnapshot: $medicationNameSnapshot, ')
          ..write('dosageSummarySnapshot: $dosageSummarySnapshot, ')
          ..write('instructionsSnapshot: $instructionsSnapshot, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReminderAttemptsTable extends ReminderAttempts
    with TableInfo<$ReminderAttemptsTable, ReminderAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReminderAttemptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _attemptIdMeta = const VerificationMeta(
    'attemptId',
  );
  @override
  late final GeneratedColumn<String> attemptId = GeneratedColumn<String>(
    'attempt_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderIdMeta = const VerificationMeta(
    'reminderId',
  );
  @override
  late final GeneratedColumn<String> reminderId = GeneratedColumn<String>(
    'reminder_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attemptNumberMeta = const VerificationMeta(
    'attemptNumber',
  );
  @override
  late final GeneratedColumn<int> attemptNumber = GeneratedColumn<int>(
    'attempt_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelMeta = const VerificationMeta(
    'channel',
  );
  @override
  late final GeneratedColumn<String> channel = GeneratedColumn<String>(
    'channel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventTimestampUtcMeta = const VerificationMeta(
    'eventTimestampUtc',
  );
  @override
  late final GeneratedColumn<DateTime> eventTimestampUtc =
      GeneratedColumn<DateTime>(
        'event_timestamp_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    attemptId,
    reminderId,
    uid,
    attemptNumber,
    channel,
    outcome,
    eventTimestampUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reminder_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReminderAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('attempt_id')) {
      context.handle(
        _attemptIdMeta,
        attemptId.isAcceptableOrUnknown(data['attempt_id']!, _attemptIdMeta),
      );
    } else if (isInserting) {
      context.missing(_attemptIdMeta);
    }
    if (data.containsKey('reminder_id')) {
      context.handle(
        _reminderIdMeta,
        reminderId.isAcceptableOrUnknown(data['reminder_id']!, _reminderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reminderIdMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('attempt_number')) {
      context.handle(
        _attemptNumberMeta,
        attemptNumber.isAcceptableOrUnknown(
          data['attempt_number']!,
          _attemptNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attemptNumberMeta);
    }
    if (data.containsKey('channel')) {
      context.handle(
        _channelMeta,
        channel.isAcceptableOrUnknown(data['channel']!, _channelMeta),
      );
    } else if (isInserting) {
      context.missing(_channelMeta);
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    } else if (isInserting) {
      context.missing(_outcomeMeta);
    }
    if (data.containsKey('event_timestamp_utc')) {
      context.handle(
        _eventTimestampUtcMeta,
        eventTimestampUtc.isAcceptableOrUnknown(
          data['event_timestamp_utc']!,
          _eventTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eventTimestampUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {attemptId};
  @override
  ReminderAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReminderAttempt(
      attemptId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attempt_id'],
      )!,
      reminderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      attemptNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_number'],
      )!,
      channel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel'],
      )!,
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      )!,
      eventTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}event_timestamp_utc'],
      )!,
    );
  }

  @override
  $ReminderAttemptsTable createAlias(String alias) {
    return $ReminderAttemptsTable(attachedDatabase, alias);
  }
}

class ReminderAttempt extends DataClass implements Insertable<ReminderAttempt> {
  final String attemptId;
  final String reminderId;
  final String uid;
  final int attemptNumber;
  final String channel;
  final String outcome;
  final DateTime eventTimestampUtc;
  const ReminderAttempt({
    required this.attemptId,
    required this.reminderId,
    required this.uid,
    required this.attemptNumber,
    required this.channel,
    required this.outcome,
    required this.eventTimestampUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['attempt_id'] = Variable<String>(attemptId);
    map['reminder_id'] = Variable<String>(reminderId);
    map['uid'] = Variable<String>(uid);
    map['attempt_number'] = Variable<int>(attemptNumber);
    map['channel'] = Variable<String>(channel);
    map['outcome'] = Variable<String>(outcome);
    map['event_timestamp_utc'] = Variable<DateTime>(eventTimestampUtc);
    return map;
  }

  ReminderAttemptsCompanion toCompanion(bool nullToAbsent) {
    return ReminderAttemptsCompanion(
      attemptId: Value(attemptId),
      reminderId: Value(reminderId),
      uid: Value(uid),
      attemptNumber: Value(attemptNumber),
      channel: Value(channel),
      outcome: Value(outcome),
      eventTimestampUtc: Value(eventTimestampUtc),
    );
  }

  factory ReminderAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReminderAttempt(
      attemptId: serializer.fromJson<String>(json['attemptId']),
      reminderId: serializer.fromJson<String>(json['reminderId']),
      uid: serializer.fromJson<String>(json['uid']),
      attemptNumber: serializer.fromJson<int>(json['attemptNumber']),
      channel: serializer.fromJson<String>(json['channel']),
      outcome: serializer.fromJson<String>(json['outcome']),
      eventTimestampUtc: serializer.fromJson<DateTime>(
        json['eventTimestampUtc'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'attemptId': serializer.toJson<String>(attemptId),
      'reminderId': serializer.toJson<String>(reminderId),
      'uid': serializer.toJson<String>(uid),
      'attemptNumber': serializer.toJson<int>(attemptNumber),
      'channel': serializer.toJson<String>(channel),
      'outcome': serializer.toJson<String>(outcome),
      'eventTimestampUtc': serializer.toJson<DateTime>(eventTimestampUtc),
    };
  }

  ReminderAttempt copyWith({
    String? attemptId,
    String? reminderId,
    String? uid,
    int? attemptNumber,
    String? channel,
    String? outcome,
    DateTime? eventTimestampUtc,
  }) => ReminderAttempt(
    attemptId: attemptId ?? this.attemptId,
    reminderId: reminderId ?? this.reminderId,
    uid: uid ?? this.uid,
    attemptNumber: attemptNumber ?? this.attemptNumber,
    channel: channel ?? this.channel,
    outcome: outcome ?? this.outcome,
    eventTimestampUtc: eventTimestampUtc ?? this.eventTimestampUtc,
  );
  ReminderAttempt copyWithCompanion(ReminderAttemptsCompanion data) {
    return ReminderAttempt(
      attemptId: data.attemptId.present ? data.attemptId.value : this.attemptId,
      reminderId: data.reminderId.present
          ? data.reminderId.value
          : this.reminderId,
      uid: data.uid.present ? data.uid.value : this.uid,
      attemptNumber: data.attemptNumber.present
          ? data.attemptNumber.value
          : this.attemptNumber,
      channel: data.channel.present ? data.channel.value : this.channel,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      eventTimestampUtc: data.eventTimestampUtc.present
          ? data.eventTimestampUtc.value
          : this.eventTimestampUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReminderAttempt(')
          ..write('attemptId: $attemptId, ')
          ..write('reminderId: $reminderId, ')
          ..write('uid: $uid, ')
          ..write('attemptNumber: $attemptNumber, ')
          ..write('channel: $channel, ')
          ..write('outcome: $outcome, ')
          ..write('eventTimestampUtc: $eventTimestampUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    attemptId,
    reminderId,
    uid,
    attemptNumber,
    channel,
    outcome,
    eventTimestampUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReminderAttempt &&
          other.attemptId == this.attemptId &&
          other.reminderId == this.reminderId &&
          other.uid == this.uid &&
          other.attemptNumber == this.attemptNumber &&
          other.channel == this.channel &&
          other.outcome == this.outcome &&
          other.eventTimestampUtc == this.eventTimestampUtc);
}

class ReminderAttemptsCompanion extends UpdateCompanion<ReminderAttempt> {
  final Value<String> attemptId;
  final Value<String> reminderId;
  final Value<String> uid;
  final Value<int> attemptNumber;
  final Value<String> channel;
  final Value<String> outcome;
  final Value<DateTime> eventTimestampUtc;
  final Value<int> rowid;
  const ReminderAttemptsCompanion({
    this.attemptId = const Value.absent(),
    this.reminderId = const Value.absent(),
    this.uid = const Value.absent(),
    this.attemptNumber = const Value.absent(),
    this.channel = const Value.absent(),
    this.outcome = const Value.absent(),
    this.eventTimestampUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReminderAttemptsCompanion.insert({
    required String attemptId,
    required String reminderId,
    required String uid,
    required int attemptNumber,
    required String channel,
    required String outcome,
    required DateTime eventTimestampUtc,
    this.rowid = const Value.absent(),
  }) : attemptId = Value(attemptId),
       reminderId = Value(reminderId),
       uid = Value(uid),
       attemptNumber = Value(attemptNumber),
       channel = Value(channel),
       outcome = Value(outcome),
       eventTimestampUtc = Value(eventTimestampUtc);
  static Insertable<ReminderAttempt> custom({
    Expression<String>? attemptId,
    Expression<String>? reminderId,
    Expression<String>? uid,
    Expression<int>? attemptNumber,
    Expression<String>? channel,
    Expression<String>? outcome,
    Expression<DateTime>? eventTimestampUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (attemptId != null) 'attempt_id': attemptId,
      if (reminderId != null) 'reminder_id': reminderId,
      if (uid != null) 'uid': uid,
      if (attemptNumber != null) 'attempt_number': attemptNumber,
      if (channel != null) 'channel': channel,
      if (outcome != null) 'outcome': outcome,
      if (eventTimestampUtc != null) 'event_timestamp_utc': eventTimestampUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReminderAttemptsCompanion copyWith({
    Value<String>? attemptId,
    Value<String>? reminderId,
    Value<String>? uid,
    Value<int>? attemptNumber,
    Value<String>? channel,
    Value<String>? outcome,
    Value<DateTime>? eventTimestampUtc,
    Value<int>? rowid,
  }) {
    return ReminderAttemptsCompanion(
      attemptId: attemptId ?? this.attemptId,
      reminderId: reminderId ?? this.reminderId,
      uid: uid ?? this.uid,
      attemptNumber: attemptNumber ?? this.attemptNumber,
      channel: channel ?? this.channel,
      outcome: outcome ?? this.outcome,
      eventTimestampUtc: eventTimestampUtc ?? this.eventTimestampUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (attemptId.present) {
      map['attempt_id'] = Variable<String>(attemptId.value);
    }
    if (reminderId.present) {
      map['reminder_id'] = Variable<String>(reminderId.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (attemptNumber.present) {
      map['attempt_number'] = Variable<int>(attemptNumber.value);
    }
    if (channel.present) {
      map['channel'] = Variable<String>(channel.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (eventTimestampUtc.present) {
      map['event_timestamp_utc'] = Variable<DateTime>(eventTimestampUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReminderAttemptsCompanion(')
          ..write('attemptId: $attemptId, ')
          ..write('reminderId: $reminderId, ')
          ..write('uid: $uid, ')
          ..write('attemptNumber: $attemptNumber, ')
          ..write('channel: $channel, ')
          ..write('outcome: $outcome, ')
          ..write('eventTimestampUtc: $eventTimestampUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DoseLogsTable extends DoseLogs with TableInfo<$DoseLogsTable, DoseLog> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DoseLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scheduleIdMeta = const VerificationMeta(
    'scheduleId',
  );
  @override
  late final GeneratedColumn<String> scheduleId = GeneratedColumn<String>(
    'schedule_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderIdMeta = const VerificationMeta(
    'reminderId',
  );
  @override
  late final GeneratedColumn<String> reminderId = GeneratedColumn<String>(
    'reminder_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _scheduledForUtcMeta = const VerificationMeta(
    'scheduledForUtc',
  );
  @override
  late final GeneratedColumn<DateTime> scheduledForUtc =
      GeneratedColumn<DateTime>(
        'scheduled_for_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _actualResponseUtcMeta = const VerificationMeta(
    'actualResponseUtc',
  );
  @override
  late final GeneratedColumn<DateTime> actualResponseUtc =
      GeneratedColumn<DateTime>(
        'actual_response_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _eventTimestampUtcMeta = const VerificationMeta(
    'eventTimestampUtc',
  );
  @override
  late final GeneratedColumn<DateTime> eventTimestampUtc =
      GeneratedColumn<DateTime>(
        'event_timestamp_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _isCorrectedMeta = const VerificationMeta(
    'isCorrected',
  );
  @override
  late final GeneratedColumn<bool> isCorrected = GeneratedColumn<bool>(
    'is_corrected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_corrected" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _correctedFromStatusMeta =
      const VerificationMeta('correctedFromStatus');
  @override
  late final GeneratedColumn<String> correctedFromStatus =
      GeneratedColumn<String>(
        'corrected_from_status',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _correctionReasonMeta = const VerificationMeta(
    'correctionReason',
  );
  @override
  late final GeneratedColumn<String> correctionReason = GeneratedColumn<String>(
    'correction_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientMutationIdMeta = const VerificationMeta(
    'clientMutationId',
  );
  @override
  late final GeneratedColumn<String> clientMutationId = GeneratedColumn<String>(
    'client_mutation_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    medicationId,
    scheduleId,
    reminderId,
    deviceId,
    status,
    notes,
    scheduledForUtc,
    actualResponseUtc,
    eventTimestampUtc,
    isCorrected,
    correctedFromStatus,
    correctionReason,
    clientMutationId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dose_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<DoseLog> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('schedule_id')) {
      context.handle(
        _scheduleIdMeta,
        scheduleId.isAcceptableOrUnknown(data['schedule_id']!, _scheduleIdMeta),
      );
    }
    if (data.containsKey('reminder_id')) {
      context.handle(
        _reminderIdMeta,
        reminderId.isAcceptableOrUnknown(data['reminder_id']!, _reminderIdMeta),
      );
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('scheduled_for_utc')) {
      context.handle(
        _scheduledForUtcMeta,
        scheduledForUtc.isAcceptableOrUnknown(
          data['scheduled_for_utc']!,
          _scheduledForUtcMeta,
        ),
      );
    }
    if (data.containsKey('actual_response_utc')) {
      context.handle(
        _actualResponseUtcMeta,
        actualResponseUtc.isAcceptableOrUnknown(
          data['actual_response_utc']!,
          _actualResponseUtcMeta,
        ),
      );
    }
    if (data.containsKey('event_timestamp_utc')) {
      context.handle(
        _eventTimestampUtcMeta,
        eventTimestampUtc.isAcceptableOrUnknown(
          data['event_timestamp_utc']!,
          _eventTimestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_eventTimestampUtcMeta);
    }
    if (data.containsKey('is_corrected')) {
      context.handle(
        _isCorrectedMeta,
        isCorrected.isAcceptableOrUnknown(
          data['is_corrected']!,
          _isCorrectedMeta,
        ),
      );
    }
    if (data.containsKey('corrected_from_status')) {
      context.handle(
        _correctedFromStatusMeta,
        correctedFromStatus.isAcceptableOrUnknown(
          data['corrected_from_status']!,
          _correctedFromStatusMeta,
        ),
      );
    }
    if (data.containsKey('correction_reason')) {
      context.handle(
        _correctionReasonMeta,
        correctionReason.isAcceptableOrUnknown(
          data['correction_reason']!,
          _correctionReasonMeta,
        ),
      );
    }
    if (data.containsKey('client_mutation_id')) {
      context.handle(
        _clientMutationIdMeta,
        clientMutationId.isAcceptableOrUnknown(
          data['client_mutation_id']!,
          _clientMutationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientMutationIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DoseLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DoseLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      scheduleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}schedule_id'],
      ),
      reminderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_id'],
      ),
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      scheduledForUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}scheduled_for_utc'],
      ),
      actualResponseUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}actual_response_utc'],
      ),
      eventTimestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}event_timestamp_utc'],
      )!,
      isCorrected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_corrected'],
      )!,
      correctedFromStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}corrected_from_status'],
      ),
      correctionReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}correction_reason'],
      ),
      clientMutationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_mutation_id'],
      )!,
    );
  }

  @override
  $DoseLogsTable createAlias(String alias) {
    return $DoseLogsTable(attachedDatabase, alias);
  }
}

class DoseLog extends DataClass implements Insertable<DoseLog> {
  final String id;
  final String uid;
  final String medicationId;
  final String? scheduleId;
  final String? reminderId;
  final String? deviceId;
  final String status;
  final String? notes;
  final DateTime? scheduledForUtc;
  final DateTime? actualResponseUtc;
  final DateTime eventTimestampUtc;
  final bool isCorrected;
  final String? correctedFromStatus;
  final String? correctionReason;
  final String clientMutationId;
  const DoseLog({
    required this.id,
    required this.uid,
    required this.medicationId,
    this.scheduleId,
    this.reminderId,
    this.deviceId,
    required this.status,
    this.notes,
    this.scheduledForUtc,
    this.actualResponseUtc,
    required this.eventTimestampUtc,
    required this.isCorrected,
    this.correctedFromStatus,
    this.correctionReason,
    required this.clientMutationId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['medication_id'] = Variable<String>(medicationId);
    if (!nullToAbsent || scheduleId != null) {
      map['schedule_id'] = Variable<String>(scheduleId);
    }
    if (!nullToAbsent || reminderId != null) {
      map['reminder_id'] = Variable<String>(reminderId);
    }
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || scheduledForUtc != null) {
      map['scheduled_for_utc'] = Variable<DateTime>(scheduledForUtc);
    }
    if (!nullToAbsent || actualResponseUtc != null) {
      map['actual_response_utc'] = Variable<DateTime>(actualResponseUtc);
    }
    map['event_timestamp_utc'] = Variable<DateTime>(eventTimestampUtc);
    map['is_corrected'] = Variable<bool>(isCorrected);
    if (!nullToAbsent || correctedFromStatus != null) {
      map['corrected_from_status'] = Variable<String>(correctedFromStatus);
    }
    if (!nullToAbsent || correctionReason != null) {
      map['correction_reason'] = Variable<String>(correctionReason);
    }
    map['client_mutation_id'] = Variable<String>(clientMutationId);
    return map;
  }

  DoseLogsCompanion toCompanion(bool nullToAbsent) {
    return DoseLogsCompanion(
      id: Value(id),
      uid: Value(uid),
      medicationId: Value(medicationId),
      scheduleId: scheduleId == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduleId),
      reminderId: reminderId == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderId),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      scheduledForUtc: scheduledForUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(scheduledForUtc),
      actualResponseUtc: actualResponseUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(actualResponseUtc),
      eventTimestampUtc: Value(eventTimestampUtc),
      isCorrected: Value(isCorrected),
      correctedFromStatus: correctedFromStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(correctedFromStatus),
      correctionReason: correctionReason == null && nullToAbsent
          ? const Value.absent()
          : Value(correctionReason),
      clientMutationId: Value(clientMutationId),
    );
  }

  factory DoseLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DoseLog(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      scheduleId: serializer.fromJson<String?>(json['scheduleId']),
      reminderId: serializer.fromJson<String?>(json['reminderId']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      scheduledForUtc: serializer.fromJson<DateTime?>(json['scheduledForUtc']),
      actualResponseUtc: serializer.fromJson<DateTime?>(
        json['actualResponseUtc'],
      ),
      eventTimestampUtc: serializer.fromJson<DateTime>(
        json['eventTimestampUtc'],
      ),
      isCorrected: serializer.fromJson<bool>(json['isCorrected']),
      correctedFromStatus: serializer.fromJson<String?>(
        json['correctedFromStatus'],
      ),
      correctionReason: serializer.fromJson<String?>(json['correctionReason']),
      clientMutationId: serializer.fromJson<String>(json['clientMutationId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'medicationId': serializer.toJson<String>(medicationId),
      'scheduleId': serializer.toJson<String?>(scheduleId),
      'reminderId': serializer.toJson<String?>(reminderId),
      'deviceId': serializer.toJson<String?>(deviceId),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'scheduledForUtc': serializer.toJson<DateTime?>(scheduledForUtc),
      'actualResponseUtc': serializer.toJson<DateTime?>(actualResponseUtc),
      'eventTimestampUtc': serializer.toJson<DateTime>(eventTimestampUtc),
      'isCorrected': serializer.toJson<bool>(isCorrected),
      'correctedFromStatus': serializer.toJson<String?>(correctedFromStatus),
      'correctionReason': serializer.toJson<String?>(correctionReason),
      'clientMutationId': serializer.toJson<String>(clientMutationId),
    };
  }

  DoseLog copyWith({
    String? id,
    String? uid,
    String? medicationId,
    Value<String?> scheduleId = const Value.absent(),
    Value<String?> reminderId = const Value.absent(),
    Value<String?> deviceId = const Value.absent(),
    String? status,
    Value<String?> notes = const Value.absent(),
    Value<DateTime?> scheduledForUtc = const Value.absent(),
    Value<DateTime?> actualResponseUtc = const Value.absent(),
    DateTime? eventTimestampUtc,
    bool? isCorrected,
    Value<String?> correctedFromStatus = const Value.absent(),
    Value<String?> correctionReason = const Value.absent(),
    String? clientMutationId,
  }) => DoseLog(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    medicationId: medicationId ?? this.medicationId,
    scheduleId: scheduleId.present ? scheduleId.value : this.scheduleId,
    reminderId: reminderId.present ? reminderId.value : this.reminderId,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    scheduledForUtc: scheduledForUtc.present
        ? scheduledForUtc.value
        : this.scheduledForUtc,
    actualResponseUtc: actualResponseUtc.present
        ? actualResponseUtc.value
        : this.actualResponseUtc,
    eventTimestampUtc: eventTimestampUtc ?? this.eventTimestampUtc,
    isCorrected: isCorrected ?? this.isCorrected,
    correctedFromStatus: correctedFromStatus.present
        ? correctedFromStatus.value
        : this.correctedFromStatus,
    correctionReason: correctionReason.present
        ? correctionReason.value
        : this.correctionReason,
    clientMutationId: clientMutationId ?? this.clientMutationId,
  );
  DoseLog copyWithCompanion(DoseLogsCompanion data) {
    return DoseLog(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      scheduleId: data.scheduleId.present
          ? data.scheduleId.value
          : this.scheduleId,
      reminderId: data.reminderId.present
          ? data.reminderId.value
          : this.reminderId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      scheduledForUtc: data.scheduledForUtc.present
          ? data.scheduledForUtc.value
          : this.scheduledForUtc,
      actualResponseUtc: data.actualResponseUtc.present
          ? data.actualResponseUtc.value
          : this.actualResponseUtc,
      eventTimestampUtc: data.eventTimestampUtc.present
          ? data.eventTimestampUtc.value
          : this.eventTimestampUtc,
      isCorrected: data.isCorrected.present
          ? data.isCorrected.value
          : this.isCorrected,
      correctedFromStatus: data.correctedFromStatus.present
          ? data.correctedFromStatus.value
          : this.correctedFromStatus,
      correctionReason: data.correctionReason.present
          ? data.correctionReason.value
          : this.correctionReason,
      clientMutationId: data.clientMutationId.present
          ? data.clientMutationId.value
          : this.clientMutationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DoseLog(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('reminderId: $reminderId, ')
          ..write('deviceId: $deviceId, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('scheduledForUtc: $scheduledForUtc, ')
          ..write('actualResponseUtc: $actualResponseUtc, ')
          ..write('eventTimestampUtc: $eventTimestampUtc, ')
          ..write('isCorrected: $isCorrected, ')
          ..write('correctedFromStatus: $correctedFromStatus, ')
          ..write('correctionReason: $correctionReason, ')
          ..write('clientMutationId: $clientMutationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uid,
    medicationId,
    scheduleId,
    reminderId,
    deviceId,
    status,
    notes,
    scheduledForUtc,
    actualResponseUtc,
    eventTimestampUtc,
    isCorrected,
    correctedFromStatus,
    correctionReason,
    clientMutationId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DoseLog &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.medicationId == this.medicationId &&
          other.scheduleId == this.scheduleId &&
          other.reminderId == this.reminderId &&
          other.deviceId == this.deviceId &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.scheduledForUtc == this.scheduledForUtc &&
          other.actualResponseUtc == this.actualResponseUtc &&
          other.eventTimestampUtc == this.eventTimestampUtc &&
          other.isCorrected == this.isCorrected &&
          other.correctedFromStatus == this.correctedFromStatus &&
          other.correctionReason == this.correctionReason &&
          other.clientMutationId == this.clientMutationId);
}

class DoseLogsCompanion extends UpdateCompanion<DoseLog> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> medicationId;
  final Value<String?> scheduleId;
  final Value<String?> reminderId;
  final Value<String?> deviceId;
  final Value<String> status;
  final Value<String?> notes;
  final Value<DateTime?> scheduledForUtc;
  final Value<DateTime?> actualResponseUtc;
  final Value<DateTime> eventTimestampUtc;
  final Value<bool> isCorrected;
  final Value<String?> correctedFromStatus;
  final Value<String?> correctionReason;
  final Value<String> clientMutationId;
  final Value<int> rowid;
  const DoseLogsCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.scheduleId = const Value.absent(),
    this.reminderId = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.scheduledForUtc = const Value.absent(),
    this.actualResponseUtc = const Value.absent(),
    this.eventTimestampUtc = const Value.absent(),
    this.isCorrected = const Value.absent(),
    this.correctedFromStatus = const Value.absent(),
    this.correctionReason = const Value.absent(),
    this.clientMutationId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DoseLogsCompanion.insert({
    required String id,
    required String uid,
    required String medicationId,
    this.scheduleId = const Value.absent(),
    this.reminderId = const Value.absent(),
    this.deviceId = const Value.absent(),
    required String status,
    this.notes = const Value.absent(),
    this.scheduledForUtc = const Value.absent(),
    this.actualResponseUtc = const Value.absent(),
    required DateTime eventTimestampUtc,
    this.isCorrected = const Value.absent(),
    this.correctedFromStatus = const Value.absent(),
    this.correctionReason = const Value.absent(),
    required String clientMutationId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       medicationId = Value(medicationId),
       status = Value(status),
       eventTimestampUtc = Value(eventTimestampUtc),
       clientMutationId = Value(clientMutationId);
  static Insertable<DoseLog> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? medicationId,
    Expression<String>? scheduleId,
    Expression<String>? reminderId,
    Expression<String>? deviceId,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<DateTime>? scheduledForUtc,
    Expression<DateTime>? actualResponseUtc,
    Expression<DateTime>? eventTimestampUtc,
    Expression<bool>? isCorrected,
    Expression<String>? correctedFromStatus,
    Expression<String>? correctionReason,
    Expression<String>? clientMutationId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (medicationId != null) 'medication_id': medicationId,
      if (scheduleId != null) 'schedule_id': scheduleId,
      if (reminderId != null) 'reminder_id': reminderId,
      if (deviceId != null) 'device_id': deviceId,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (scheduledForUtc != null) 'scheduled_for_utc': scheduledForUtc,
      if (actualResponseUtc != null) 'actual_response_utc': actualResponseUtc,
      if (eventTimestampUtc != null) 'event_timestamp_utc': eventTimestampUtc,
      if (isCorrected != null) 'is_corrected': isCorrected,
      if (correctedFromStatus != null)
        'corrected_from_status': correctedFromStatus,
      if (correctionReason != null) 'correction_reason': correctionReason,
      if (clientMutationId != null) 'client_mutation_id': clientMutationId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DoseLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? medicationId,
    Value<String?>? scheduleId,
    Value<String?>? reminderId,
    Value<String?>? deviceId,
    Value<String>? status,
    Value<String?>? notes,
    Value<DateTime?>? scheduledForUtc,
    Value<DateTime?>? actualResponseUtc,
    Value<DateTime>? eventTimestampUtc,
    Value<bool>? isCorrected,
    Value<String?>? correctedFromStatus,
    Value<String?>? correctionReason,
    Value<String>? clientMutationId,
    Value<int>? rowid,
  }) {
    return DoseLogsCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      medicationId: medicationId ?? this.medicationId,
      scheduleId: scheduleId ?? this.scheduleId,
      reminderId: reminderId ?? this.reminderId,
      deviceId: deviceId ?? this.deviceId,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      scheduledForUtc: scheduledForUtc ?? this.scheduledForUtc,
      actualResponseUtc: actualResponseUtc ?? this.actualResponseUtc,
      eventTimestampUtc: eventTimestampUtc ?? this.eventTimestampUtc,
      isCorrected: isCorrected ?? this.isCorrected,
      correctedFromStatus: correctedFromStatus ?? this.correctedFromStatus,
      correctionReason: correctionReason ?? this.correctionReason,
      clientMutationId: clientMutationId ?? this.clientMutationId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (scheduleId.present) {
      map['schedule_id'] = Variable<String>(scheduleId.value);
    }
    if (reminderId.present) {
      map['reminder_id'] = Variable<String>(reminderId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (scheduledForUtc.present) {
      map['scheduled_for_utc'] = Variable<DateTime>(scheduledForUtc.value);
    }
    if (actualResponseUtc.present) {
      map['actual_response_utc'] = Variable<DateTime>(actualResponseUtc.value);
    }
    if (eventTimestampUtc.present) {
      map['event_timestamp_utc'] = Variable<DateTime>(eventTimestampUtc.value);
    }
    if (isCorrected.present) {
      map['is_corrected'] = Variable<bool>(isCorrected.value);
    }
    if (correctedFromStatus.present) {
      map['corrected_from_status'] = Variable<String>(
        correctedFromStatus.value,
      );
    }
    if (correctionReason.present) {
      map['correction_reason'] = Variable<String>(correctionReason.value);
    }
    if (clientMutationId.present) {
      map['client_mutation_id'] = Variable<String>(clientMutationId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DoseLogsCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('scheduleId: $scheduleId, ')
          ..write('reminderId: $reminderId, ')
          ..write('deviceId: $deviceId, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('scheduledForUtc: $scheduledForUtc, ')
          ..write('actualResponseUtc: $actualResponseUtc, ')
          ..write('eventTimestampUtc: $eventTimestampUtc, ')
          ..write('isCorrected: $isCorrected, ')
          ..write('correctedFromStatus: $correctedFromStatus, ')
          ..write('correctionReason: $correctionReason, ')
          ..write('clientMutationId: $clientMutationId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationInventoryTable extends MedicationInventory
    with TableInfo<$MedicationInventoryTable, MedicationInventoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationInventoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _initialQuantityMeta = const VerificationMeta(
    'initialQuantity',
  );
  @override
  late final GeneratedColumn<double> initialQuantity = GeneratedColumn<double>(
    'initial_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _currentQuantityMeta = const VerificationMeta(
    'currentQuantity',
  );
  @override
  late final GeneratedColumn<double> currentQuantity = GeneratedColumn<double>(
    'current_quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitsPerDoseMeta = const VerificationMeta(
    'unitsPerDose',
  );
  @override
  late final GeneratedColumn<double> unitsPerDose = GeneratedColumn<double>(
    'units_per_dose',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _lowStockThresholdMeta = const VerificationMeta(
    'lowStockThreshold',
  );
  @override
  late final GeneratedColumn<double> lowStockThreshold =
      GeneratedColumn<double>(
        'low_stock_threshold',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(5.0),
      );
  static const VerificationMeta _unitLabelMeta = const VerificationMeta(
    'unitLabel',
  );
  @override
  late final GeneratedColumn<String> unitLabel = GeneratedColumn<String>(
    'unit_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('units'),
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<DateTime> expiryDate = GeneratedColumn<DateTime>(
    'expiry_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pharmacyNotesMeta = const VerificationMeta(
    'pharmacyNotes',
  );
  @override
  late final GeneratedColumn<String> pharmacyNotes = GeneratedColumn<String>(
    'pharmacy_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastRefilledAtMeta = const VerificationMeta(
    'lastRefilledAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastRefilledAt =
      GeneratedColumn<DateTime>(
        'last_refilled_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    medicationId,
    initialQuantity,
    currentQuantity,
    unitsPerDose,
    lowStockThreshold,
    unitLabel,
    purchaseDate,
    expiryDate,
    pharmacyNotes,
    lastRefilledAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_inventory';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationInventoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('initial_quantity')) {
      context.handle(
        _initialQuantityMeta,
        initialQuantity.isAcceptableOrUnknown(
          data['initial_quantity']!,
          _initialQuantityMeta,
        ),
      );
    }
    if (data.containsKey('current_quantity')) {
      context.handle(
        _currentQuantityMeta,
        currentQuantity.isAcceptableOrUnknown(
          data['current_quantity']!,
          _currentQuantityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_currentQuantityMeta);
    }
    if (data.containsKey('units_per_dose')) {
      context.handle(
        _unitsPerDoseMeta,
        unitsPerDose.isAcceptableOrUnknown(
          data['units_per_dose']!,
          _unitsPerDoseMeta,
        ),
      );
    }
    if (data.containsKey('low_stock_threshold')) {
      context.handle(
        _lowStockThresholdMeta,
        lowStockThreshold.isAcceptableOrUnknown(
          data['low_stock_threshold']!,
          _lowStockThresholdMeta,
        ),
      );
    }
    if (data.containsKey('unit_label')) {
      context.handle(
        _unitLabelMeta,
        unitLabel.isAcceptableOrUnknown(data['unit_label']!, _unitLabelMeta),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    }
    if (data.containsKey('pharmacy_notes')) {
      context.handle(
        _pharmacyNotesMeta,
        pharmacyNotes.isAcceptableOrUnknown(
          data['pharmacy_notes']!,
          _pharmacyNotesMeta,
        ),
      );
    }
    if (data.containsKey('last_refilled_at')) {
      context.handle(
        _lastRefilledAtMeta,
        lastRefilledAt.isAcceptableOrUnknown(
          data['last_refilled_at']!,
          _lastRefilledAtMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationInventoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationInventoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      initialQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}initial_quantity'],
      )!,
      currentQuantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_quantity'],
      )!,
      unitsPerDose: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}units_per_dose'],
      )!,
      lowStockThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low_stock_threshold'],
      )!,
      unitLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit_label'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      ),
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}expiry_date'],
      ),
      pharmacyNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pharmacy_notes'],
      ),
      lastRefilledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_refilled_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MedicationInventoryTable createAlias(String alias) {
    return $MedicationInventoryTable(attachedDatabase, alias);
  }
}

class MedicationInventoryData extends DataClass
    implements Insertable<MedicationInventoryData> {
  final String id;
  final String uid;
  final String medicationId;
  final double initialQuantity;
  final double currentQuantity;
  final double unitsPerDose;
  final double lowStockThreshold;
  final String unitLabel;
  final DateTime? purchaseDate;
  final DateTime? expiryDate;
  final String? pharmacyNotes;
  final DateTime? lastRefilledAt;
  final DateTime updatedAt;
  const MedicationInventoryData({
    required this.id,
    required this.uid,
    required this.medicationId,
    required this.initialQuantity,
    required this.currentQuantity,
    required this.unitsPerDose,
    required this.lowStockThreshold,
    required this.unitLabel,
    this.purchaseDate,
    this.expiryDate,
    this.pharmacyNotes,
    this.lastRefilledAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['medication_id'] = Variable<String>(medicationId);
    map['initial_quantity'] = Variable<double>(initialQuantity);
    map['current_quantity'] = Variable<double>(currentQuantity);
    map['units_per_dose'] = Variable<double>(unitsPerDose);
    map['low_stock_threshold'] = Variable<double>(lowStockThreshold);
    map['unit_label'] = Variable<String>(unitLabel);
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate);
    }
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<DateTime>(expiryDate);
    }
    if (!nullToAbsent || pharmacyNotes != null) {
      map['pharmacy_notes'] = Variable<String>(pharmacyNotes);
    }
    if (!nullToAbsent || lastRefilledAt != null) {
      map['last_refilled_at'] = Variable<DateTime>(lastRefilledAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  MedicationInventoryCompanion toCompanion(bool nullToAbsent) {
    return MedicationInventoryCompanion(
      id: Value(id),
      uid: Value(uid),
      medicationId: Value(medicationId),
      initialQuantity: Value(initialQuantity),
      currentQuantity: Value(currentQuantity),
      unitsPerDose: Value(unitsPerDose),
      lowStockThreshold: Value(lowStockThreshold),
      unitLabel: Value(unitLabel),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      pharmacyNotes: pharmacyNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(pharmacyNotes),
      lastRefilledAt: lastRefilledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastRefilledAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MedicationInventoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationInventoryData(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      initialQuantity: serializer.fromJson<double>(json['initialQuantity']),
      currentQuantity: serializer.fromJson<double>(json['currentQuantity']),
      unitsPerDose: serializer.fromJson<double>(json['unitsPerDose']),
      lowStockThreshold: serializer.fromJson<double>(json['lowStockThreshold']),
      unitLabel: serializer.fromJson<String>(json['unitLabel']),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      expiryDate: serializer.fromJson<DateTime?>(json['expiryDate']),
      pharmacyNotes: serializer.fromJson<String?>(json['pharmacyNotes']),
      lastRefilledAt: serializer.fromJson<DateTime?>(json['lastRefilledAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'medicationId': serializer.toJson<String>(medicationId),
      'initialQuantity': serializer.toJson<double>(initialQuantity),
      'currentQuantity': serializer.toJson<double>(currentQuantity),
      'unitsPerDose': serializer.toJson<double>(unitsPerDose),
      'lowStockThreshold': serializer.toJson<double>(lowStockThreshold),
      'unitLabel': serializer.toJson<String>(unitLabel),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'expiryDate': serializer.toJson<DateTime?>(expiryDate),
      'pharmacyNotes': serializer.toJson<String?>(pharmacyNotes),
      'lastRefilledAt': serializer.toJson<DateTime?>(lastRefilledAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  MedicationInventoryData copyWith({
    String? id,
    String? uid,
    String? medicationId,
    double? initialQuantity,
    double? currentQuantity,
    double? unitsPerDose,
    double? lowStockThreshold,
    String? unitLabel,
    Value<DateTime?> purchaseDate = const Value.absent(),
    Value<DateTime?> expiryDate = const Value.absent(),
    Value<String?> pharmacyNotes = const Value.absent(),
    Value<DateTime?> lastRefilledAt = const Value.absent(),
    DateTime? updatedAt,
  }) => MedicationInventoryData(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    medicationId: medicationId ?? this.medicationId,
    initialQuantity: initialQuantity ?? this.initialQuantity,
    currentQuantity: currentQuantity ?? this.currentQuantity,
    unitsPerDose: unitsPerDose ?? this.unitsPerDose,
    lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
    unitLabel: unitLabel ?? this.unitLabel,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
    pharmacyNotes: pharmacyNotes.present
        ? pharmacyNotes.value
        : this.pharmacyNotes,
    lastRefilledAt: lastRefilledAt.present
        ? lastRefilledAt.value
        : this.lastRefilledAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MedicationInventoryData copyWithCompanion(MedicationInventoryCompanion data) {
    return MedicationInventoryData(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      initialQuantity: data.initialQuantity.present
          ? data.initialQuantity.value
          : this.initialQuantity,
      currentQuantity: data.currentQuantity.present
          ? data.currentQuantity.value
          : this.currentQuantity,
      unitsPerDose: data.unitsPerDose.present
          ? data.unitsPerDose.value
          : this.unitsPerDose,
      lowStockThreshold: data.lowStockThreshold.present
          ? data.lowStockThreshold.value
          : this.lowStockThreshold,
      unitLabel: data.unitLabel.present ? data.unitLabel.value : this.unitLabel,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      pharmacyNotes: data.pharmacyNotes.present
          ? data.pharmacyNotes.value
          : this.pharmacyNotes,
      lastRefilledAt: data.lastRefilledAt.present
          ? data.lastRefilledAt.value
          : this.lastRefilledAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationInventoryData(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('initialQuantity: $initialQuantity, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('unitsPerDose: $unitsPerDose, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('unitLabel: $unitLabel, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('pharmacyNotes: $pharmacyNotes, ')
          ..write('lastRefilledAt: $lastRefilledAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uid,
    medicationId,
    initialQuantity,
    currentQuantity,
    unitsPerDose,
    lowStockThreshold,
    unitLabel,
    purchaseDate,
    expiryDate,
    pharmacyNotes,
    lastRefilledAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationInventoryData &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.medicationId == this.medicationId &&
          other.initialQuantity == this.initialQuantity &&
          other.currentQuantity == this.currentQuantity &&
          other.unitsPerDose == this.unitsPerDose &&
          other.lowStockThreshold == this.lowStockThreshold &&
          other.unitLabel == this.unitLabel &&
          other.purchaseDate == this.purchaseDate &&
          other.expiryDate == this.expiryDate &&
          other.pharmacyNotes == this.pharmacyNotes &&
          other.lastRefilledAt == this.lastRefilledAt &&
          other.updatedAt == this.updatedAt);
}

class MedicationInventoryCompanion
    extends UpdateCompanion<MedicationInventoryData> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> medicationId;
  final Value<double> initialQuantity;
  final Value<double> currentQuantity;
  final Value<double> unitsPerDose;
  final Value<double> lowStockThreshold;
  final Value<String> unitLabel;
  final Value<DateTime?> purchaseDate;
  final Value<DateTime?> expiryDate;
  final Value<String?> pharmacyNotes;
  final Value<DateTime?> lastRefilledAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const MedicationInventoryCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.initialQuantity = const Value.absent(),
    this.currentQuantity = const Value.absent(),
    this.unitsPerDose = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.unitLabel = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.pharmacyNotes = const Value.absent(),
    this.lastRefilledAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationInventoryCompanion.insert({
    required String id,
    required String uid,
    required String medicationId,
    this.initialQuantity = const Value.absent(),
    required double currentQuantity,
    this.unitsPerDose = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.unitLabel = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.pharmacyNotes = const Value.absent(),
    this.lastRefilledAt = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       medicationId = Value(medicationId),
       currentQuantity = Value(currentQuantity),
       updatedAt = Value(updatedAt);
  static Insertable<MedicationInventoryData> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? medicationId,
    Expression<double>? initialQuantity,
    Expression<double>? currentQuantity,
    Expression<double>? unitsPerDose,
    Expression<double>? lowStockThreshold,
    Expression<String>? unitLabel,
    Expression<DateTime>? purchaseDate,
    Expression<DateTime>? expiryDate,
    Expression<String>? pharmacyNotes,
    Expression<DateTime>? lastRefilledAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (medicationId != null) 'medication_id': medicationId,
      if (initialQuantity != null) 'initial_quantity': initialQuantity,
      if (currentQuantity != null) 'current_quantity': currentQuantity,
      if (unitsPerDose != null) 'units_per_dose': unitsPerDose,
      if (lowStockThreshold != null) 'low_stock_threshold': lowStockThreshold,
      if (unitLabel != null) 'unit_label': unitLabel,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (pharmacyNotes != null) 'pharmacy_notes': pharmacyNotes,
      if (lastRefilledAt != null) 'last_refilled_at': lastRefilledAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationInventoryCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? medicationId,
    Value<double>? initialQuantity,
    Value<double>? currentQuantity,
    Value<double>? unitsPerDose,
    Value<double>? lowStockThreshold,
    Value<String>? unitLabel,
    Value<DateTime?>? purchaseDate,
    Value<DateTime?>? expiryDate,
    Value<String?>? pharmacyNotes,
    Value<DateTime?>? lastRefilledAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return MedicationInventoryCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      medicationId: medicationId ?? this.medicationId,
      initialQuantity: initialQuantity ?? this.initialQuantity,
      currentQuantity: currentQuantity ?? this.currentQuantity,
      unitsPerDose: unitsPerDose ?? this.unitsPerDose,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      unitLabel: unitLabel ?? this.unitLabel,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      expiryDate: expiryDate ?? this.expiryDate,
      pharmacyNotes: pharmacyNotes ?? this.pharmacyNotes,
      lastRefilledAt: lastRefilledAt ?? this.lastRefilledAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (initialQuantity.present) {
      map['initial_quantity'] = Variable<double>(initialQuantity.value);
    }
    if (currentQuantity.present) {
      map['current_quantity'] = Variable<double>(currentQuantity.value);
    }
    if (unitsPerDose.present) {
      map['units_per_dose'] = Variable<double>(unitsPerDose.value);
    }
    if (lowStockThreshold.present) {
      map['low_stock_threshold'] = Variable<double>(lowStockThreshold.value);
    }
    if (unitLabel.present) {
      map['unit_label'] = Variable<String>(unitLabel.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<DateTime>(expiryDate.value);
    }
    if (pharmacyNotes.present) {
      map['pharmacy_notes'] = Variable<String>(pharmacyNotes.value);
    }
    if (lastRefilledAt.present) {
      map['last_refilled_at'] = Variable<DateTime>(lastRefilledAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationInventoryCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('initialQuantity: $initialQuantity, ')
          ..write('currentQuantity: $currentQuantity, ')
          ..write('unitsPerDose: $unitsPerDose, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('unitLabel: $unitLabel, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('pharmacyNotes: $pharmacyNotes, ')
          ..write('lastRefilledAt: $lastRefilledAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RefillEventsTable extends RefillEvents
    with TableInfo<$RefillEventsTable, RefillEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RefillEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _medicationIdMeta = const VerificationMeta(
    'medicationId',
  );
  @override
  late final GeneratedColumn<String> medicationId = GeneratedColumn<String>(
    'medication_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityAddedMeta = const VerificationMeta(
    'quantityAdded',
  );
  @override
  late final GeneratedColumn<double> quantityAdded = GeneratedColumn<double>(
    'quantity_added',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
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
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    medicationId,
    quantityAdded,
    notes,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'refill_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<RefillEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('medication_id')) {
      context.handle(
        _medicationIdMeta,
        medicationId.isAcceptableOrUnknown(
          data['medication_id']!,
          _medicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_medicationIdMeta);
    }
    if (data.containsKey('quantity_added')) {
      context.handle(
        _quantityAddedMeta,
        quantityAdded.isAcceptableOrUnknown(
          data['quantity_added']!,
          _quantityAddedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_quantityAddedMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RefillEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RefillEvent(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      medicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication_id'],
      )!,
      quantityAdded: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity_added'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $RefillEventsTable createAlias(String alias) {
    return $RefillEventsTable(attachedDatabase, alias);
  }
}

class RefillEvent extends DataClass implements Insertable<RefillEvent> {
  final String id;
  final String uid;
  final String medicationId;
  final double quantityAdded;
  final String? notes;
  final DateTime createdAtUtc;
  const RefillEvent({
    required this.id,
    required this.uid,
    required this.medicationId,
    required this.quantityAdded,
    this.notes,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['medication_id'] = Variable<String>(medicationId);
    map['quantity_added'] = Variable<double>(quantityAdded);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  RefillEventsCompanion toCompanion(bool nullToAbsent) {
    return RefillEventsCompanion(
      id: Value(id),
      uid: Value(uid),
      medicationId: Value(medicationId),
      quantityAdded: Value(quantityAdded),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory RefillEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RefillEvent(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      medicationId: serializer.fromJson<String>(json['medicationId']),
      quantityAdded: serializer.fromJson<double>(json['quantityAdded']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'medicationId': serializer.toJson<String>(medicationId),
      'quantityAdded': serializer.toJson<double>(quantityAdded),
      'notes': serializer.toJson<String?>(notes),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  RefillEvent copyWith({
    String? id,
    String? uid,
    String? medicationId,
    double? quantityAdded,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAtUtc,
  }) => RefillEvent(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    medicationId: medicationId ?? this.medicationId,
    quantityAdded: quantityAdded ?? this.quantityAdded,
    notes: notes.present ? notes.value : this.notes,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  RefillEvent copyWithCompanion(RefillEventsCompanion data) {
    return RefillEvent(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      medicationId: data.medicationId.present
          ? data.medicationId.value
          : this.medicationId,
      quantityAdded: data.quantityAdded.present
          ? data.quantityAdded.value
          : this.quantityAdded,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RefillEvent(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('quantityAdded: $quantityAdded, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, uid, medicationId, quantityAdded, notes, createdAtUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RefillEvent &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.medicationId == this.medicationId &&
          other.quantityAdded == this.quantityAdded &&
          other.notes == this.notes &&
          other.createdAtUtc == this.createdAtUtc);
}

class RefillEventsCompanion extends UpdateCompanion<RefillEvent> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> medicationId;
  final Value<double> quantityAdded;
  final Value<String?> notes;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const RefillEventsCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.medicationId = const Value.absent(),
    this.quantityAdded = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RefillEventsCompanion.insert({
    required String id,
    required String uid,
    required String medicationId,
    required double quantityAdded,
    this.notes = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       medicationId = Value(medicationId),
       quantityAdded = Value(quantityAdded),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<RefillEvent> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? medicationId,
    Expression<double>? quantityAdded,
    Expression<String>? notes,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (medicationId != null) 'medication_id': medicationId,
      if (quantityAdded != null) 'quantity_added': quantityAdded,
      if (notes != null) 'notes': notes,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RefillEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? medicationId,
    Value<double>? quantityAdded,
    Value<String?>? notes,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return RefillEventsCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      medicationId: medicationId ?? this.medicationId,
      quantityAdded: quantityAdded ?? this.quantityAdded,
      notes: notes ?? this.notes,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (medicationId.present) {
      map['medication_id'] = Variable<String>(medicationId.value);
    }
    if (quantityAdded.present) {
      map['quantity_added'] = Variable<double>(quantityAdded.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RefillEventsCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('medicationId: $medicationId, ')
          ..write('quantityAdded: $quantityAdded, ')
          ..write('notes: $notes, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CaregiverAccessTable extends CaregiverAccess
    with TableInfo<$CaregiverAccessTable, CaregiverAccessData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CaregiverAccessTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caregiverEmailMeta = const VerificationMeta(
    'caregiverEmail',
  );
  @override
  late final GeneratedColumn<String> caregiverEmail = GeneratedColumn<String>(
    'caregiver_email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caregiverNameMeta = const VerificationMeta(
    'caregiverName',
  );
  @override
  late final GeneratedColumn<String> caregiverName = GeneratedColumn<String>(
    'caregiver_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _relationshipMeta = const VerificationMeta(
    'relationship',
  );
  @override
  late final GeneratedColumn<String> relationship = GeneratedColumn<String>(
    'relationship',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _caregiverUidMeta = const VerificationMeta(
    'caregiverUid',
  );
  @override
  late final GeneratedColumn<String> caregiverUid = GeneratedColumn<String>(
    'caregiver_uid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _permissionsJsonMeta = const VerificationMeta(
    'permissionsJson',
  );
  @override
  late final GeneratedColumn<String> permissionsJson = GeneratedColumn<String>(
    'permissions_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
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
  static const VerificationMeta _revokedAtMeta = const VerificationMeta(
    'revokedAt',
  );
  @override
  late final GeneratedColumn<DateTime> revokedAt = GeneratedColumn<DateTime>(
    'revoked_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    caregiverEmail,
    caregiverName,
    relationship,
    caregiverUid,
    status,
    permissionsJson,
    approvedAt,
    revokedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'caregiver_access';
  @override
  VerificationContext validateIntegrity(
    Insertable<CaregiverAccessData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('caregiver_email')) {
      context.handle(
        _caregiverEmailMeta,
        caregiverEmail.isAcceptableOrUnknown(
          data['caregiver_email']!,
          _caregiverEmailMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_caregiverEmailMeta);
    }
    if (data.containsKey('caregiver_name')) {
      context.handle(
        _caregiverNameMeta,
        caregiverName.isAcceptableOrUnknown(
          data['caregiver_name']!,
          _caregiverNameMeta,
        ),
      );
    }
    if (data.containsKey('relationship')) {
      context.handle(
        _relationshipMeta,
        relationship.isAcceptableOrUnknown(
          data['relationship']!,
          _relationshipMeta,
        ),
      );
    }
    if (data.containsKey('caregiver_uid')) {
      context.handle(
        _caregiverUidMeta,
        caregiverUid.isAcceptableOrUnknown(
          data['caregiver_uid']!,
          _caregiverUidMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('permissions_json')) {
      context.handle(
        _permissionsJsonMeta,
        permissionsJson.isAcceptableOrUnknown(
          data['permissions_json']!,
          _permissionsJsonMeta,
        ),
      );
    }
    if (data.containsKey('approved_at')) {
      context.handle(
        _approvedAtMeta,
        approvedAt.isAcceptableOrUnknown(data['approved_at']!, _approvedAtMeta),
      );
    }
    if (data.containsKey('revoked_at')) {
      context.handle(
        _revokedAtMeta,
        revokedAt.isAcceptableOrUnknown(data['revoked_at']!, _revokedAtMeta),
      );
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CaregiverAccessData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CaregiverAccessData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      caregiverEmail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caregiver_email'],
      )!,
      caregiverName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caregiver_name'],
      ),
      relationship: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relationship'],
      ),
      caregiverUid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caregiver_uid'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      permissionsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}permissions_json'],
      )!,
      approvedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}approved_at'],
      ),
      revokedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}revoked_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CaregiverAccessTable createAlias(String alias) {
    return $CaregiverAccessTable(attachedDatabase, alias);
  }
}

class CaregiverAccessData extends DataClass
    implements Insertable<CaregiverAccessData> {
  final String id;
  final String uid;
  final String caregiverEmail;
  final String? caregiverName;
  final String? relationship;
  final String? caregiverUid;
  final String status;
  final String permissionsJson;
  final DateTime? approvedAt;
  final DateTime? revokedAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CaregiverAccessData({
    required this.id,
    required this.uid,
    required this.caregiverEmail,
    this.caregiverName,
    this.relationship,
    this.caregiverUid,
    required this.status,
    required this.permissionsJson,
    this.approvedAt,
    this.revokedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['caregiver_email'] = Variable<String>(caregiverEmail);
    if (!nullToAbsent || caregiverName != null) {
      map['caregiver_name'] = Variable<String>(caregiverName);
    }
    if (!nullToAbsent || relationship != null) {
      map['relationship'] = Variable<String>(relationship);
    }
    if (!nullToAbsent || caregiverUid != null) {
      map['caregiver_uid'] = Variable<String>(caregiverUid);
    }
    map['status'] = Variable<String>(status);
    map['permissions_json'] = Variable<String>(permissionsJson);
    if (!nullToAbsent || approvedAt != null) {
      map['approved_at'] = Variable<DateTime>(approvedAt);
    }
    if (!nullToAbsent || revokedAt != null) {
      map['revoked_at'] = Variable<DateTime>(revokedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CaregiverAccessCompanion toCompanion(bool nullToAbsent) {
    return CaregiverAccessCompanion(
      id: Value(id),
      uid: Value(uid),
      caregiverEmail: Value(caregiverEmail),
      caregiverName: caregiverName == null && nullToAbsent
          ? const Value.absent()
          : Value(caregiverName),
      relationship: relationship == null && nullToAbsent
          ? const Value.absent()
          : Value(relationship),
      caregiverUid: caregiverUid == null && nullToAbsent
          ? const Value.absent()
          : Value(caregiverUid),
      status: Value(status),
      permissionsJson: Value(permissionsJson),
      approvedAt: approvedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(approvedAt),
      revokedAt: revokedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(revokedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CaregiverAccessData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CaregiverAccessData(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      caregiverEmail: serializer.fromJson<String>(json['caregiverEmail']),
      caregiverName: serializer.fromJson<String?>(json['caregiverName']),
      relationship: serializer.fromJson<String?>(json['relationship']),
      caregiverUid: serializer.fromJson<String?>(json['caregiverUid']),
      status: serializer.fromJson<String>(json['status']),
      permissionsJson: serializer.fromJson<String>(json['permissionsJson']),
      approvedAt: serializer.fromJson<DateTime?>(json['approvedAt']),
      revokedAt: serializer.fromJson<DateTime?>(json['revokedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'caregiverEmail': serializer.toJson<String>(caregiverEmail),
      'caregiverName': serializer.toJson<String?>(caregiverName),
      'relationship': serializer.toJson<String?>(relationship),
      'caregiverUid': serializer.toJson<String?>(caregiverUid),
      'status': serializer.toJson<String>(status),
      'permissionsJson': serializer.toJson<String>(permissionsJson),
      'approvedAt': serializer.toJson<DateTime?>(approvedAt),
      'revokedAt': serializer.toJson<DateTime?>(revokedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CaregiverAccessData copyWith({
    String? id,
    String? uid,
    String? caregiverEmail,
    Value<String?> caregiverName = const Value.absent(),
    Value<String?> relationship = const Value.absent(),
    Value<String?> caregiverUid = const Value.absent(),
    String? status,
    String? permissionsJson,
    Value<DateTime?> approvedAt = const Value.absent(),
    Value<DateTime?> revokedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => CaregiverAccessData(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    caregiverEmail: caregiverEmail ?? this.caregiverEmail,
    caregiverName: caregiverName.present
        ? caregiverName.value
        : this.caregiverName,
    relationship: relationship.present ? relationship.value : this.relationship,
    caregiverUid: caregiverUid.present ? caregiverUid.value : this.caregiverUid,
    status: status ?? this.status,
    permissionsJson: permissionsJson ?? this.permissionsJson,
    approvedAt: approvedAt.present ? approvedAt.value : this.approvedAt,
    revokedAt: revokedAt.present ? revokedAt.value : this.revokedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CaregiverAccessData copyWithCompanion(CaregiverAccessCompanion data) {
    return CaregiverAccessData(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      caregiverEmail: data.caregiverEmail.present
          ? data.caregiverEmail.value
          : this.caregiverEmail,
      caregiverName: data.caregiverName.present
          ? data.caregiverName.value
          : this.caregiverName,
      relationship: data.relationship.present
          ? data.relationship.value
          : this.relationship,
      caregiverUid: data.caregiverUid.present
          ? data.caregiverUid.value
          : this.caregiverUid,
      status: data.status.present ? data.status.value : this.status,
      permissionsJson: data.permissionsJson.present
          ? data.permissionsJson.value
          : this.permissionsJson,
      approvedAt: data.approvedAt.present
          ? data.approvedAt.value
          : this.approvedAt,
      revokedAt: data.revokedAt.present ? data.revokedAt.value : this.revokedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CaregiverAccessData(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('caregiverEmail: $caregiverEmail, ')
          ..write('caregiverName: $caregiverName, ')
          ..write('relationship: $relationship, ')
          ..write('caregiverUid: $caregiverUid, ')
          ..write('status: $status, ')
          ..write('permissionsJson: $permissionsJson, ')
          ..write('approvedAt: $approvedAt, ')
          ..write('revokedAt: $revokedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uid,
    caregiverEmail,
    caregiverName,
    relationship,
    caregiverUid,
    status,
    permissionsJson,
    approvedAt,
    revokedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CaregiverAccessData &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.caregiverEmail == this.caregiverEmail &&
          other.caregiverName == this.caregiverName &&
          other.relationship == this.relationship &&
          other.caregiverUid == this.caregiverUid &&
          other.status == this.status &&
          other.permissionsJson == this.permissionsJson &&
          other.approvedAt == this.approvedAt &&
          other.revokedAt == this.revokedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CaregiverAccessCompanion extends UpdateCompanion<CaregiverAccessData> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> caregiverEmail;
  final Value<String?> caregiverName;
  final Value<String?> relationship;
  final Value<String?> caregiverUid;
  final Value<String> status;
  final Value<String> permissionsJson;
  final Value<DateTime?> approvedAt;
  final Value<DateTime?> revokedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CaregiverAccessCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.caregiverEmail = const Value.absent(),
    this.caregiverName = const Value.absent(),
    this.relationship = const Value.absent(),
    this.caregiverUid = const Value.absent(),
    this.status = const Value.absent(),
    this.permissionsJson = const Value.absent(),
    this.approvedAt = const Value.absent(),
    this.revokedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CaregiverAccessCompanion.insert({
    required String id,
    required String uid,
    required String caregiverEmail,
    this.caregiverName = const Value.absent(),
    this.relationship = const Value.absent(),
    this.caregiverUid = const Value.absent(),
    this.status = const Value.absent(),
    this.permissionsJson = const Value.absent(),
    this.approvedAt = const Value.absent(),
    this.revokedAt = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       caregiverEmail = Value(caregiverEmail),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CaregiverAccessData> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? caregiverEmail,
    Expression<String>? caregiverName,
    Expression<String>? relationship,
    Expression<String>? caregiverUid,
    Expression<String>? status,
    Expression<String>? permissionsJson,
    Expression<DateTime>? approvedAt,
    Expression<DateTime>? revokedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (caregiverEmail != null) 'caregiver_email': caregiverEmail,
      if (caregiverName != null) 'caregiver_name': caregiverName,
      if (relationship != null) 'relationship': relationship,
      if (caregiverUid != null) 'caregiver_uid': caregiverUid,
      if (status != null) 'status': status,
      if (permissionsJson != null) 'permissions_json': permissionsJson,
      if (approvedAt != null) 'approved_at': approvedAt,
      if (revokedAt != null) 'revoked_at': revokedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CaregiverAccessCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? caregiverEmail,
    Value<String?>? caregiverName,
    Value<String?>? relationship,
    Value<String?>? caregiverUid,
    Value<String>? status,
    Value<String>? permissionsJson,
    Value<DateTime?>? approvedAt,
    Value<DateTime?>? revokedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CaregiverAccessCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      caregiverEmail: caregiverEmail ?? this.caregiverEmail,
      caregiverName: caregiverName ?? this.caregiverName,
      relationship: relationship ?? this.relationship,
      caregiverUid: caregiverUid ?? this.caregiverUid,
      status: status ?? this.status,
      permissionsJson: permissionsJson ?? this.permissionsJson,
      approvedAt: approvedAt ?? this.approvedAt,
      revokedAt: revokedAt ?? this.revokedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (caregiverEmail.present) {
      map['caregiver_email'] = Variable<String>(caregiverEmail.value);
    }
    if (caregiverName.present) {
      map['caregiver_name'] = Variable<String>(caregiverName.value);
    }
    if (relationship.present) {
      map['relationship'] = Variable<String>(relationship.value);
    }
    if (caregiverUid.present) {
      map['caregiver_uid'] = Variable<String>(caregiverUid.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (permissionsJson.present) {
      map['permissions_json'] = Variable<String>(permissionsJson.value);
    }
    if (approvedAt.present) {
      map['approved_at'] = Variable<DateTime>(approvedAt.value);
    }
    if (revokedAt.present) {
      map['revoked_at'] = Variable<DateTime>(revokedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CaregiverAccessCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('caregiverEmail: $caregiverEmail, ')
          ..write('caregiverName: $caregiverName, ')
          ..write('relationship: $relationship, ')
          ..write('caregiverUid: $caregiverUid, ')
          ..write('status: $status, ')
          ..write('permissionsJson: $permissionsJson, ')
          ..write('approvedAt: $approvedAt, ')
          ..write('revokedAt: $revokedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppNotificationsTable extends AppNotifications
    with TableInfo<$AppNotificationsTable, AppNotification> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppNotificationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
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
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relatedEntityIdMeta = const VerificationMeta(
    'relatedEntityId',
  );
  @override
  late final GeneratedColumn<String> relatedEntityId = GeneratedColumn<String>(
    'related_entity_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
    'is_read',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_read" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    category,
    title,
    body,
    relatedEntityId,
    isRead,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_notifications';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppNotification> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('related_entity_id')) {
      context.handle(
        _relatedEntityIdMeta,
        relatedEntityId.isAcceptableOrUnknown(
          data['related_entity_id']!,
          _relatedEntityIdMeta,
        ),
      );
    }
    if (data.containsKey('is_read')) {
      context.handle(
        _isReadMeta,
        isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppNotification map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppNotification(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      relatedEntityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_entity_id'],
      ),
      isRead: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_read'],
      )!,
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $AppNotificationsTable createAlias(String alias) {
    return $AppNotificationsTable(attachedDatabase, alias);
  }
}

class AppNotification extends DataClass implements Insertable<AppNotification> {
  final String id;
  final String uid;
  final String category;
  final String title;
  final String body;
  final String? relatedEntityId;
  final bool isRead;
  final DateTime createdAtUtc;
  const AppNotification({
    required this.id,
    required this.uid,
    required this.category,
    required this.title,
    required this.body,
    this.relatedEntityId,
    required this.isRead,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['category'] = Variable<String>(category);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    if (!nullToAbsent || relatedEntityId != null) {
      map['related_entity_id'] = Variable<String>(relatedEntityId);
    }
    map['is_read'] = Variable<bool>(isRead);
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  AppNotificationsCompanion toCompanion(bool nullToAbsent) {
    return AppNotificationsCompanion(
      id: Value(id),
      uid: Value(uid),
      category: Value(category),
      title: Value(title),
      body: Value(body),
      relatedEntityId: relatedEntityId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedEntityId),
      isRead: Value(isRead),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory AppNotification.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppNotification(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      category: serializer.fromJson<String>(json['category']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      relatedEntityId: serializer.fromJson<String?>(json['relatedEntityId']),
      isRead: serializer.fromJson<bool>(json['isRead']),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'category': serializer.toJson<String>(category),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'relatedEntityId': serializer.toJson<String?>(relatedEntityId),
      'isRead': serializer.toJson<bool>(isRead),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  AppNotification copyWith({
    String? id,
    String? uid,
    String? category,
    String? title,
    String? body,
    Value<String?> relatedEntityId = const Value.absent(),
    bool? isRead,
    DateTime? createdAtUtc,
  }) => AppNotification(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    category: category ?? this.category,
    title: title ?? this.title,
    body: body ?? this.body,
    relatedEntityId: relatedEntityId.present
        ? relatedEntityId.value
        : this.relatedEntityId,
    isRead: isRead ?? this.isRead,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  AppNotification copyWithCompanion(AppNotificationsCompanion data) {
    return AppNotification(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      category: data.category.present ? data.category.value : this.category,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      relatedEntityId: data.relatedEntityId.present
          ? data.relatedEntityId.value
          : this.relatedEntityId,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppNotification(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('category: $category, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('relatedEntityId: $relatedEntityId, ')
          ..write('isRead: $isRead, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uid,
    category,
    title,
    body,
    relatedEntityId,
    isRead,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppNotification &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.category == this.category &&
          other.title == this.title &&
          other.body == this.body &&
          other.relatedEntityId == this.relatedEntityId &&
          other.isRead == this.isRead &&
          other.createdAtUtc == this.createdAtUtc);
}

class AppNotificationsCompanion extends UpdateCompanion<AppNotification> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> category;
  final Value<String> title;
  final Value<String> body;
  final Value<String?> relatedEntityId;
  final Value<bool> isRead;
  final Value<DateTime> createdAtUtc;
  final Value<int> rowid;
  const AppNotificationsCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.category = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.relatedEntityId = const Value.absent(),
    this.isRead = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppNotificationsCompanion.insert({
    required String id,
    required String uid,
    required String category,
    required String title,
    required String body,
    this.relatedEntityId = const Value.absent(),
    this.isRead = const Value.absent(),
    required DateTime createdAtUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       category = Value(category),
       title = Value(title),
       body = Value(body),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<AppNotification> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? category,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? relatedEntityId,
    Expression<bool>? isRead,
    Expression<DateTime>? createdAtUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (category != null) 'category': category,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (relatedEntityId != null) 'related_entity_id': relatedEntityId,
      if (isRead != null) 'is_read': isRead,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppNotificationsCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? category,
    Value<String>? title,
    Value<String>? body,
    Value<String?>? relatedEntityId,
    Value<bool>? isRead,
    Value<DateTime>? createdAtUtc,
    Value<int>? rowid,
  }) {
    return AppNotificationsCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      category: category ?? this.category,
      title: title ?? this.title,
      body: body ?? this.body,
      relatedEntityId: relatedEntityId ?? this.relatedEntityId,
      isRead: isRead ?? this.isRead,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (relatedEntityId.present) {
      map['related_entity_id'] = Variable<String>(relatedEntityId.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppNotificationsCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('category: $category, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('relatedEntityId: $relatedEntityId, ')
          ..write('isRead: $isRead, ')
          ..write('createdAtUtc: $createdAtUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _idempotencyKeyMeta = const VerificationMeta(
    'idempotencyKey',
  );
  @override
  late final GeneratedColumn<String> idempotencyKey = GeneratedColumn<String>(
    'idempotency_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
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
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  @override
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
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
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  @override
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _clientUpdatedAtUtcMeta =
      const VerificationMeta('clientUpdatedAtUtc');
  @override
  late final GeneratedColumn<DateTime> clientUpdatedAtUtc =
      GeneratedColumn<DateTime>(
        'client_updated_at_utc',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _nextAttemptAtUtcMeta = const VerificationMeta(
    'nextAttemptAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAtUtc =
      GeneratedColumn<DateTime>(
        'next_attempt_at_utc',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtUtcMeta = const VerificationMeta(
    'createdAtUtc',
  );
  @override
  late final GeneratedColumn<DateTime> createdAtUtc = GeneratedColumn<DateTime>(
    'created_at_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    localSeq,
    idempotencyKey,
    uid,
    entityType,
    entityId,
    operation,
    payloadJson,
    status,
    retryCount,
    lastError,
    clientUpdatedAtUtc,
    nextAttemptAtUtc,
    createdAtUtc,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    }
    if (data.containsKey('idempotency_key')) {
      context.handle(
        _idempotencyKeyMeta,
        idempotencyKey.isAcceptableOrUnknown(
          data['idempotency_key']!,
          _idempotencyKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idempotencyKeyMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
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
    if (data.containsKey('operation')) {
      context.handle(
        _operationMeta,
        operation.isAcceptableOrUnknown(data['operation']!, _operationMeta),
      );
    } else if (isInserting) {
      context.missing(_operationMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('client_updated_at_utc')) {
      context.handle(
        _clientUpdatedAtUtcMeta,
        clientUpdatedAtUtc.isAcceptableOrUnknown(
          data['client_updated_at_utc']!,
          _clientUpdatedAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_clientUpdatedAtUtcMeta);
    }
    if (data.containsKey('next_attempt_at_utc')) {
      context.handle(
        _nextAttemptAtUtcMeta,
        nextAttemptAtUtc.isAcceptableOrUnknown(
          data['next_attempt_at_utc']!,
          _nextAttemptAtUtcMeta,
        ),
      );
    }
    if (data.containsKey('created_at_utc')) {
      context.handle(
        _createdAtUtcMeta,
        createdAtUtc.isAcceptableOrUnknown(
          data['created_at_utc']!,
          _createdAtUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_createdAtUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localSeq};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      )!,
      idempotencyKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}idempotency_key'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      operation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}operation'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      clientUpdatedAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}client_updated_at_utc'],
      )!,
      nextAttemptAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at_utc'],
      ),
      createdAtUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at_utc'],
      )!,
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final int localSeq;
  final String idempotencyKey;
  final String uid;
  final String entityType;
  final String entityId;
  final String operation;
  final String payloadJson;
  final String status;
  final int retryCount;
  final String? lastError;
  final DateTime clientUpdatedAtUtc;
  final DateTime? nextAttemptAtUtc;
  final DateTime createdAtUtc;
  const SyncQueueData({
    required this.localSeq,
    required this.idempotencyKey,
    required this.uid,
    required this.entityType,
    required this.entityId,
    required this.operation,
    required this.payloadJson,
    required this.status,
    required this.retryCount,
    this.lastError,
    required this.clientUpdatedAtUtc,
    this.nextAttemptAtUtc,
    required this.createdAtUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_seq'] = Variable<int>(localSeq);
    map['idempotency_key'] = Variable<String>(idempotencyKey);
    map['uid'] = Variable<String>(uid);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    map['payload_json'] = Variable<String>(payloadJson);
    map['status'] = Variable<String>(status);
    map['retry_count'] = Variable<int>(retryCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['client_updated_at_utc'] = Variable<DateTime>(clientUpdatedAtUtc);
    if (!nullToAbsent || nextAttemptAtUtc != null) {
      map['next_attempt_at_utc'] = Variable<DateTime>(nextAttemptAtUtc);
    }
    map['created_at_utc'] = Variable<DateTime>(createdAtUtc);
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      localSeq: Value(localSeq),
      idempotencyKey: Value(idempotencyKey),
      uid: Value(uid),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      payloadJson: Value(payloadJson),
      status: Value(status),
      retryCount: Value(retryCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      clientUpdatedAtUtc: Value(clientUpdatedAtUtc),
      nextAttemptAtUtc: nextAttemptAtUtc == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAtUtc),
      createdAtUtc: Value(createdAtUtc),
    );
  }

  factory SyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      localSeq: serializer.fromJson<int>(json['localSeq']),
      idempotencyKey: serializer.fromJson<String>(json['idempotencyKey']),
      uid: serializer.fromJson<String>(json['uid']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      operation: serializer.fromJson<String>(json['operation']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      status: serializer.fromJson<String>(json['status']),
      retryCount: serializer.fromJson<int>(json['retryCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      clientUpdatedAtUtc: serializer.fromJson<DateTime>(
        json['clientUpdatedAtUtc'],
      ),
      nextAttemptAtUtc: serializer.fromJson<DateTime?>(
        json['nextAttemptAtUtc'],
      ),
      createdAtUtc: serializer.fromJson<DateTime>(json['createdAtUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localSeq': serializer.toJson<int>(localSeq),
      'idempotencyKey': serializer.toJson<String>(idempotencyKey),
      'uid': serializer.toJson<String>(uid),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'status': serializer.toJson<String>(status),
      'retryCount': serializer.toJson<int>(retryCount),
      'lastError': serializer.toJson<String?>(lastError),
      'clientUpdatedAtUtc': serializer.toJson<DateTime>(clientUpdatedAtUtc),
      'nextAttemptAtUtc': serializer.toJson<DateTime?>(nextAttemptAtUtc),
      'createdAtUtc': serializer.toJson<DateTime>(createdAtUtc),
    };
  }

  SyncQueueData copyWith({
    int? localSeq,
    String? idempotencyKey,
    String? uid,
    String? entityType,
    String? entityId,
    String? operation,
    String? payloadJson,
    String? status,
    int? retryCount,
    Value<String?> lastError = const Value.absent(),
    DateTime? clientUpdatedAtUtc,
    Value<DateTime?> nextAttemptAtUtc = const Value.absent(),
    DateTime? createdAtUtc,
  }) => SyncQueueData(
    localSeq: localSeq ?? this.localSeq,
    idempotencyKey: idempotencyKey ?? this.idempotencyKey,
    uid: uid ?? this.uid,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    payloadJson: payloadJson ?? this.payloadJson,
    status: status ?? this.status,
    retryCount: retryCount ?? this.retryCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    clientUpdatedAtUtc: clientUpdatedAtUtc ?? this.clientUpdatedAtUtc,
    nextAttemptAtUtc: nextAttemptAtUtc.present
        ? nextAttemptAtUtc.value
        : this.nextAttemptAtUtc,
    createdAtUtc: createdAtUtc ?? this.createdAtUtc,
  );
  SyncQueueData copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueData(
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
      idempotencyKey: data.idempotencyKey.present
          ? data.idempotencyKey.value
          : this.idempotencyKey,
      uid: data.uid.present ? data.uid.value : this.uid,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      status: data.status.present ? data.status.value : this.status,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      clientUpdatedAtUtc: data.clientUpdatedAtUtc.present
          ? data.clientUpdatedAtUtc.value
          : this.clientUpdatedAtUtc,
      nextAttemptAtUtc: data.nextAttemptAtUtc.present
          ? data.nextAttemptAtUtc.value
          : this.nextAttemptAtUtc,
      createdAtUtc: data.createdAtUtc.present
          ? data.createdAtUtc.value
          : this.createdAtUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('localSeq: $localSeq, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('uid: $uid, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('clientUpdatedAtUtc: $clientUpdatedAtUtc, ')
          ..write('nextAttemptAtUtc: $nextAttemptAtUtc, ')
          ..write('createdAtUtc: $createdAtUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    localSeq,
    idempotencyKey,
    uid,
    entityType,
    entityId,
    operation,
    payloadJson,
    status,
    retryCount,
    lastError,
    clientUpdatedAtUtc,
    nextAttemptAtUtc,
    createdAtUtc,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.localSeq == this.localSeq &&
          other.idempotencyKey == this.idempotencyKey &&
          other.uid == this.uid &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.payloadJson == this.payloadJson &&
          other.status == this.status &&
          other.retryCount == this.retryCount &&
          other.lastError == this.lastError &&
          other.clientUpdatedAtUtc == this.clientUpdatedAtUtc &&
          other.nextAttemptAtUtc == this.nextAttemptAtUtc &&
          other.createdAtUtc == this.createdAtUtc);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<int> localSeq;
  final Value<String> idempotencyKey;
  final Value<String> uid;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<String> payloadJson;
  final Value<String> status;
  final Value<int> retryCount;
  final Value<String?> lastError;
  final Value<DateTime> clientUpdatedAtUtc;
  final Value<DateTime?> nextAttemptAtUtc;
  final Value<DateTime> createdAtUtc;
  const SyncQueueCompanion({
    this.localSeq = const Value.absent(),
    this.idempotencyKey = const Value.absent(),
    this.uid = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.clientUpdatedAtUtc = const Value.absent(),
    this.nextAttemptAtUtc = const Value.absent(),
    this.createdAtUtc = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.localSeq = const Value.absent(),
    required String idempotencyKey,
    required String uid,
    required String entityType,
    required String entityId,
    required String operation,
    required String payloadJson,
    this.status = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime clientUpdatedAtUtc,
    this.nextAttemptAtUtc = const Value.absent(),
    required DateTime createdAtUtc,
  }) : idempotencyKey = Value(idempotencyKey),
       uid = Value(uid),
       entityType = Value(entityType),
       entityId = Value(entityId),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       clientUpdatedAtUtc = Value(clientUpdatedAtUtc),
       createdAtUtc = Value(createdAtUtc);
  static Insertable<SyncQueueData> custom({
    Expression<int>? localSeq,
    Expression<String>? idempotencyKey,
    Expression<String>? uid,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<String>? payloadJson,
    Expression<String>? status,
    Expression<int>? retryCount,
    Expression<String>? lastError,
    Expression<DateTime>? clientUpdatedAtUtc,
    Expression<DateTime>? nextAttemptAtUtc,
    Expression<DateTime>? createdAtUtc,
  }) {
    return RawValuesInsertable({
      if (localSeq != null) 'local_seq': localSeq,
      if (idempotencyKey != null) 'idempotency_key': idempotencyKey,
      if (uid != null) 'uid': uid,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (status != null) 'status': status,
      if (retryCount != null) 'retry_count': retryCount,
      if (lastError != null) 'last_error': lastError,
      if (clientUpdatedAtUtc != null)
        'client_updated_at_utc': clientUpdatedAtUtc,
      if (nextAttemptAtUtc != null) 'next_attempt_at_utc': nextAttemptAtUtc,
      if (createdAtUtc != null) 'created_at_utc': createdAtUtc,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? localSeq,
    Value<String>? idempotencyKey,
    Value<String>? uid,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? operation,
    Value<String>? payloadJson,
    Value<String>? status,
    Value<int>? retryCount,
    Value<String?>? lastError,
    Value<DateTime>? clientUpdatedAtUtc,
    Value<DateTime?>? nextAttemptAtUtc,
    Value<DateTime>? createdAtUtc,
  }) {
    return SyncQueueCompanion(
      localSeq: localSeq ?? this.localSeq,
      idempotencyKey: idempotencyKey ?? this.idempotencyKey,
      uid: uid ?? this.uid,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      payloadJson: payloadJson ?? this.payloadJson,
      status: status ?? this.status,
      retryCount: retryCount ?? this.retryCount,
      lastError: lastError ?? this.lastError,
      clientUpdatedAtUtc: clientUpdatedAtUtc ?? this.clientUpdatedAtUtc,
      nextAttemptAtUtc: nextAttemptAtUtc ?? this.nextAttemptAtUtc,
      createdAtUtc: createdAtUtc ?? this.createdAtUtc,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (idempotencyKey.present) {
      map['idempotency_key'] = Variable<String>(idempotencyKey.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (operation.present) {
      map['operation'] = Variable<String>(operation.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (clientUpdatedAtUtc.present) {
      map['client_updated_at_utc'] = Variable<DateTime>(
        clientUpdatedAtUtc.value,
      );
    }
    if (nextAttemptAtUtc.present) {
      map['next_attempt_at_utc'] = Variable<DateTime>(nextAttemptAtUtc.value);
    }
    if (createdAtUtc.present) {
      map['created_at_utc'] = Variable<DateTime>(createdAtUtc.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('localSeq: $localSeq, ')
          ..write('idempotencyKey: $idempotencyKey, ')
          ..write('uid: $uid, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('status: $status, ')
          ..write('retryCount: $retryCount, ')
          ..write('lastError: $lastError, ')
          ..write('clientUpdatedAtUtc: $clientUpdatedAtUtc, ')
          ..write('nextAttemptAtUtc: $nextAttemptAtUtc, ')
          ..write('createdAtUtc: $createdAtUtc')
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
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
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
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timestampUtcMeta = const VerificationMeta(
    'timestampUtc',
  );
  @override
  late final GeneratedColumn<DateTime> timestampUtc = GeneratedColumn<DateTime>(
    'timestamp_utc',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uid,
    category,
    action,
    detail,
    timestampUtc,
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
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    } else if (isInserting) {
      context.missing(_uidMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    if (data.containsKey('timestamp_utc')) {
      context.handle(
        _timestampUtcMeta,
        timestampUtc.isAcceptableOrUnknown(
          data['timestamp_utc']!,
          _timestampUtcMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampUtcMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AuditLog map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLog(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      ),
      timestampUtc: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp_utc'],
      )!,
    );
  }

  @override
  $AuditLogsTable createAlias(String alias) {
    return $AuditLogsTable(attachedDatabase, alias);
  }
}

class AuditLog extends DataClass implements Insertable<AuditLog> {
  final String id;
  final String uid;
  final String category;
  final String action;
  final String? detail;
  final DateTime timestampUtc;
  const AuditLog({
    required this.id,
    required this.uid,
    required this.category,
    required this.action,
    this.detail,
    required this.timestampUtc,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['uid'] = Variable<String>(uid);
    map['category'] = Variable<String>(category);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    map['timestamp_utc'] = Variable<DateTime>(timestampUtc);
    return map;
  }

  AuditLogsCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsCompanion(
      id: Value(id),
      uid: Value(uid),
      category: Value(category),
      action: Value(action),
      detail: detail == null && nullToAbsent
          ? const Value.absent()
          : Value(detail),
      timestampUtc: Value(timestampUtc),
    );
  }

  factory AuditLog.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLog(
      id: serializer.fromJson<String>(json['id']),
      uid: serializer.fromJson<String>(json['uid']),
      category: serializer.fromJson<String>(json['category']),
      action: serializer.fromJson<String>(json['action']),
      detail: serializer.fromJson<String?>(json['detail']),
      timestampUtc: serializer.fromJson<DateTime>(json['timestampUtc']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'uid': serializer.toJson<String>(uid),
      'category': serializer.toJson<String>(category),
      'action': serializer.toJson<String>(action),
      'detail': serializer.toJson<String?>(detail),
      'timestampUtc': serializer.toJson<DateTime>(timestampUtc),
    };
  }

  AuditLog copyWith({
    String? id,
    String? uid,
    String? category,
    String? action,
    Value<String?> detail = const Value.absent(),
    DateTime? timestampUtc,
  }) => AuditLog(
    id: id ?? this.id,
    uid: uid ?? this.uid,
    category: category ?? this.category,
    action: action ?? this.action,
    detail: detail.present ? detail.value : this.detail,
    timestampUtc: timestampUtc ?? this.timestampUtc,
  );
  AuditLog copyWithCompanion(AuditLogsCompanion data) {
    return AuditLog(
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      category: data.category.present ? data.category.value : this.category,
      action: data.action.present ? data.action.value : this.action,
      detail: data.detail.present ? data.detail.value : this.detail,
      timestampUtc: data.timestampUtc.present
          ? data.timestampUtc.value
          : this.timestampUtc,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLog(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('category: $category, ')
          ..write('action: $action, ')
          ..write('detail: $detail, ')
          ..write('timestampUtc: $timestampUtc')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, uid, category, action, detail, timestampUtc);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLog &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.category == this.category &&
          other.action == this.action &&
          other.detail == this.detail &&
          other.timestampUtc == this.timestampUtc);
}

class AuditLogsCompanion extends UpdateCompanion<AuditLog> {
  final Value<String> id;
  final Value<String> uid;
  final Value<String> category;
  final Value<String> action;
  final Value<String?> detail;
  final Value<DateTime> timestampUtc;
  final Value<int> rowid;
  const AuditLogsCompanion({
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.category = const Value.absent(),
    this.action = const Value.absent(),
    this.detail = const Value.absent(),
    this.timestampUtc = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditLogsCompanion.insert({
    required String id,
    required String uid,
    required String category,
    required String action,
    this.detail = const Value.absent(),
    required DateTime timestampUtc,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       uid = Value(uid),
       category = Value(category),
       action = Value(action),
       timestampUtc = Value(timestampUtc);
  static Insertable<AuditLog> custom({
    Expression<String>? id,
    Expression<String>? uid,
    Expression<String>? category,
    Expression<String>? action,
    Expression<String>? detail,
    Expression<DateTime>? timestampUtc,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (category != null) 'category': category,
      if (action != null) 'action': action,
      if (detail != null) 'detail': detail,
      if (timestampUtc != null) 'timestamp_utc': timestampUtc,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditLogsCompanion copyWith({
    Value<String>? id,
    Value<String>? uid,
    Value<String>? category,
    Value<String>? action,
    Value<String?>? detail,
    Value<DateTime>? timestampUtc,
    Value<int>? rowid,
  }) {
    return AuditLogsCompanion(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      category: category ?? this.category,
      action: action ?? this.action,
      detail: detail ?? this.detail,
      timestampUtc: timestampUtc ?? this.timestampUtc,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (timestampUtc.present) {
      map['timestamp_utc'] = Variable<DateTime>(timestampUtc.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsCompanion(')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('category: $category, ')
          ..write('action: $action, ')
          ..write('detail: $detail, ')
          ..write('timestampUtc: $timestampUtc, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $UserSettingsTable userSettings = $UserSettingsTable(this);
  late final $HealthConditionsTable healthConditions = $HealthConditionsTable(
    this,
  );
  late final $AllergiesTable allergies = $AllergiesTable(this);
  late final $VitalRecordsTable vitalRecords = $VitalRecordsTable(this);
  late final $MedicationsTable medications = $MedicationsTable(this);
  late final $ReminderSchedulesTable reminderSchedules =
      $ReminderSchedulesTable(this);
  late final $VoiceRemindersTable voiceReminders = $VoiceRemindersTable(this);
  late final $ReminderAttemptsTable reminderAttempts = $ReminderAttemptsTable(
    this,
  );
  late final $DoseLogsTable doseLogs = $DoseLogsTable(this);
  late final $MedicationInventoryTable medicationInventory =
      $MedicationInventoryTable(this);
  late final $RefillEventsTable refillEvents = $RefillEventsTable(this);
  late final $CaregiverAccessTable caregiverAccess = $CaregiverAccessTable(
    this,
  );
  late final $AppNotificationsTable appNotifications = $AppNotificationsTable(
    this,
  );
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  late final $AuditLogsTable auditLogs = $AuditLogsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    userSettings,
    healthConditions,
    allergies,
    vitalRecords,
    medications,
    reminderSchedules,
    voiceReminders,
    reminderAttempts,
    doseLogs,
    medicationInventory,
    refillEvents,
    caregiverAccess,
    appNotifications,
    syncQueue,
    auditLogs,
  ];
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      required String uid,
      Value<String?> email,
      required String fullName,
      Value<String?> dateOfBirthIso,
      Value<String?> ageRange,
      Value<String?> photoUrl,
      Value<String> preferredLanguage,
      Value<String> timezone,
      Value<String?> emergencyContactName,
      Value<String?> emergencyContactPhone,
      Value<String?> healthcareProvider,
      Value<String?> pharmacyDetails,
      Value<bool> isLocalOfflineOnly,
      Value<bool> onboardingCompleted,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<String> uid,
      Value<String?> email,
      Value<String> fullName,
      Value<String?> dateOfBirthIso,
      Value<String?> ageRange,
      Value<String?> photoUrl,
      Value<String> preferredLanguage,
      Value<String> timezone,
      Value<String?> emergencyContactName,
      Value<String?> emergencyContactPhone,
      Value<String?> healthcareProvider,
      Value<String?> pharmacyDetails,
      Value<bool> isLocalOfflineOnly,
      Value<bool> onboardingCompleted,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateOfBirthIso => $composableBuilder(
    column: $table.dateOfBirthIso,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ageRange => $composableBuilder(
    column: $table.ageRange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredLanguage => $composableBuilder(
    column: $table.preferredLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get healthcareProvider => $composableBuilder(
    column: $table.healthcareProvider,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pharmacyDetails => $composableBuilder(
    column: $table.pharmacyDetails,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLocalOfflineOnly => $composableBuilder(
    column: $table.isLocalOfflineOnly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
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
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateOfBirthIso => $composableBuilder(
    column: $table.dateOfBirthIso,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ageRange => $composableBuilder(
    column: $table.ageRange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredLanguage => $composableBuilder(
    column: $table.preferredLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get healthcareProvider => $composableBuilder(
    column: $table.healthcareProvider,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pharmacyDetails => $composableBuilder(
    column: $table.pharmacyDetails,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLocalOfflineOnly => $composableBuilder(
    column: $table.isLocalOfflineOnly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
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
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get dateOfBirthIso => $composableBuilder(
    column: $table.dateOfBirthIso,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ageRange =>
      $composableBuilder(column: $table.ageRange, builder: (column) => column);

  GeneratedColumn<String> get photoUrl =>
      $composableBuilder(column: $table.photoUrl, builder: (column) => column);

  GeneratedColumn<String> get preferredLanguage => $composableBuilder(
    column: $table.preferredLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<String> get emergencyContactName => $composableBuilder(
    column: $table.emergencyContactName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get emergencyContactPhone => $composableBuilder(
    column: $table.emergencyContactPhone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get healthcareProvider => $composableBuilder(
    column: $table.healthcareProvider,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pharmacyDetails => $composableBuilder(
    column: $table.pharmacyDetails,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLocalOfflineOnly => $composableBuilder(
    column: $table.isLocalOfflineOnly,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfile,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfile,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
          ),
          UserProfile,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uid = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String?> dateOfBirthIso = const Value.absent(),
                Value<String?> ageRange = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<String> preferredLanguage = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String?> emergencyContactName = const Value.absent(),
                Value<String?> emergencyContactPhone = const Value.absent(),
                Value<String?> healthcareProvider = const Value.absent(),
                Value<String?> pharmacyDetails = const Value.absent(),
                Value<bool> isLocalOfflineOnly = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion(
                uid: uid,
                email: email,
                fullName: fullName,
                dateOfBirthIso: dateOfBirthIso,
                ageRange: ageRange,
                photoUrl: photoUrl,
                preferredLanguage: preferredLanguage,
                timezone: timezone,
                emergencyContactName: emergencyContactName,
                emergencyContactPhone: emergencyContactPhone,
                healthcareProvider: healthcareProvider,
                pharmacyDetails: pharmacyDetails,
                isLocalOfflineOnly: isLocalOfflineOnly,
                onboardingCompleted: onboardingCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uid,
                Value<String?> email = const Value.absent(),
                required String fullName,
                Value<String?> dateOfBirthIso = const Value.absent(),
                Value<String?> ageRange = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<String> preferredLanguage = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String?> emergencyContactName = const Value.absent(),
                Value<String?> emergencyContactPhone = const Value.absent(),
                Value<String?> healthcareProvider = const Value.absent(),
                Value<String?> pharmacyDetails = const Value.absent(),
                Value<bool> isLocalOfflineOnly = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                uid: uid,
                email: email,
                fullName: fullName,
                dateOfBirthIso: dateOfBirthIso,
                ageRange: ageRange,
                photoUrl: photoUrl,
                preferredLanguage: preferredLanguage,
                timezone: timezone,
                emergencyContactName: emergencyContactName,
                emergencyContactPhone: emergencyContactPhone,
                healthcareProvider: healthcareProvider,
                pharmacyDetails: pharmacyDetails,
                isLocalOfflineOnly: isLocalOfflineOnly,
                onboardingCompleted: onboardingCompleted,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfile>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTable,
                    UserProfile
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfile,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfile,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfile>,
      ),
      UserProfile,
      PrefetchHooks Function()
    >;
typedef $$UserSettingsTableCreateCompanionBuilder =
    UserSettingsCompanion Function({
      required String uid,
      Value<String> themeMode,
      Value<double> textScaleFactor,
      Value<bool> highContrast,
      Value<bool> reducedMotion,
      Value<String> preferredReminderSound,
      Value<String> voicePreference,
      Value<double> speakingSpeed,
      Value<double> voiceVolume,
      Value<bool> voiceCallEnabled,
      Value<bool> privacyMode,
      Value<bool> vibrationEnabled,
      Value<String?> quietHoursStart,
      Value<String?> quietHoursEnd,
      Value<bool> retryNotificationEnabled,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$UserSettingsTableUpdateCompanionBuilder =
    UserSettingsCompanion Function({
      Value<String> uid,
      Value<String> themeMode,
      Value<double> textScaleFactor,
      Value<bool> highContrast,
      Value<bool> reducedMotion,
      Value<String> preferredReminderSound,
      Value<String> voicePreference,
      Value<double> speakingSpeed,
      Value<double> voiceVolume,
      Value<bool> voiceCallEnabled,
      Value<bool> privacyMode,
      Value<bool> vibrationEnabled,
      Value<String?> quietHoursStart,
      Value<String?> quietHoursEnd,
      Value<bool> retryNotificationEnabled,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$UserSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get textScaleFactor => $composableBuilder(
    column: $table.textScaleFactor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get highContrast => $composableBuilder(
    column: $table.highContrast,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get preferredReminderSound => $composableBuilder(
    column: $table.preferredReminderSound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voicePreference => $composableBuilder(
    column: $table.voicePreference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speakingSpeed => $composableBuilder(
    column: $table.speakingSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get voiceVolume => $composableBuilder(
    column: $table.voiceVolume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get voiceCallEnabled => $composableBuilder(
    column: $table.voiceCallEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get privacyMode => $composableBuilder(
    column: $table.privacyMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get vibrationEnabled => $composableBuilder(
    column: $table.vibrationEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quietHoursStart => $composableBuilder(
    column: $table.quietHoursStart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quietHoursEnd => $composableBuilder(
    column: $table.quietHoursEnd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retryNotificationEnabled => $composableBuilder(
    column: $table.retryNotificationEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get textScaleFactor => $composableBuilder(
    column: $table.textScaleFactor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get highContrast => $composableBuilder(
    column: $table.highContrast,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get preferredReminderSound => $composableBuilder(
    column: $table.preferredReminderSound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voicePreference => $composableBuilder(
    column: $table.voicePreference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speakingSpeed => $composableBuilder(
    column: $table.speakingSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get voiceVolume => $composableBuilder(
    column: $table.voiceVolume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get voiceCallEnabled => $composableBuilder(
    column: $table.voiceCallEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get privacyMode => $composableBuilder(
    column: $table.privacyMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get vibrationEnabled => $composableBuilder(
    column: $table.vibrationEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quietHoursStart => $composableBuilder(
    column: $table.quietHoursStart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quietHoursEnd => $composableBuilder(
    column: $table.quietHoursEnd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retryNotificationEnabled => $composableBuilder(
    column: $table.retryNotificationEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserSettingsTable> {
  $$UserSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<double> get textScaleFactor => $composableBuilder(
    column: $table.textScaleFactor,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get highContrast => $composableBuilder(
    column: $table.highContrast,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get reducedMotion => $composableBuilder(
    column: $table.reducedMotion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get preferredReminderSound => $composableBuilder(
    column: $table.preferredReminderSound,
    builder: (column) => column,
  );

  GeneratedColumn<String> get voicePreference => $composableBuilder(
    column: $table.voicePreference,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speakingSpeed => $composableBuilder(
    column: $table.speakingSpeed,
    builder: (column) => column,
  );

  GeneratedColumn<double> get voiceVolume => $composableBuilder(
    column: $table.voiceVolume,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get voiceCallEnabled => $composableBuilder(
    column: $table.voiceCallEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get privacyMode => $composableBuilder(
    column: $table.privacyMode,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get vibrationEnabled => $composableBuilder(
    column: $table.vibrationEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quietHoursStart => $composableBuilder(
    column: $table.quietHoursStart,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quietHoursEnd => $composableBuilder(
    column: $table.quietHoursEnd,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get retryNotificationEnabled => $composableBuilder(
    column: $table.retryNotificationEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserSettingsTable,
          UserSetting,
          $$UserSettingsTableFilterComposer,
          $$UserSettingsTableOrderingComposer,
          $$UserSettingsTableAnnotationComposer,
          $$UserSettingsTableCreateCompanionBuilder,
          $$UserSettingsTableUpdateCompanionBuilder,
          (
            UserSetting,
            BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>,
          ),
          UserSetting,
          PrefetchHooks Function()
        > {
  $$UserSettingsTableTableManager(_$AppDatabase db, $UserSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uid = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<double> textScaleFactor = const Value.absent(),
                Value<bool> highContrast = const Value.absent(),
                Value<bool> reducedMotion = const Value.absent(),
                Value<String> preferredReminderSound = const Value.absent(),
                Value<String> voicePreference = const Value.absent(),
                Value<double> speakingSpeed = const Value.absent(),
                Value<double> voiceVolume = const Value.absent(),
                Value<bool> voiceCallEnabled = const Value.absent(),
                Value<bool> privacyMode = const Value.absent(),
                Value<bool> vibrationEnabled = const Value.absent(),
                Value<String?> quietHoursStart = const Value.absent(),
                Value<String?> quietHoursEnd = const Value.absent(),
                Value<bool> retryNotificationEnabled = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsCompanion(
                uid: uid,
                themeMode: themeMode,
                textScaleFactor: textScaleFactor,
                highContrast: highContrast,
                reducedMotion: reducedMotion,
                preferredReminderSound: preferredReminderSound,
                voicePreference: voicePreference,
                speakingSpeed: speakingSpeed,
                voiceVolume: voiceVolume,
                voiceCallEnabled: voiceCallEnabled,
                privacyMode: privacyMode,
                vibrationEnabled: vibrationEnabled,
                quietHoursStart: quietHoursStart,
                quietHoursEnd: quietHoursEnd,
                retryNotificationEnabled: retryNotificationEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uid,
                Value<String> themeMode = const Value.absent(),
                Value<double> textScaleFactor = const Value.absent(),
                Value<bool> highContrast = const Value.absent(),
                Value<bool> reducedMotion = const Value.absent(),
                Value<String> preferredReminderSound = const Value.absent(),
                Value<String> voicePreference = const Value.absent(),
                Value<double> speakingSpeed = const Value.absent(),
                Value<double> voiceVolume = const Value.absent(),
                Value<bool> voiceCallEnabled = const Value.absent(),
                Value<bool> privacyMode = const Value.absent(),
                Value<bool> vibrationEnabled = const Value.absent(),
                Value<String?> quietHoursStart = const Value.absent(),
                Value<String?> quietHoursEnd = const Value.absent(),
                Value<bool> retryNotificationEnabled = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => UserSettingsCompanion.insert(
                uid: uid,
                themeMode: themeMode,
                textScaleFactor: textScaleFactor,
                highContrast: highContrast,
                reducedMotion: reducedMotion,
                preferredReminderSound: preferredReminderSound,
                voicePreference: voicePreference,
                speakingSpeed: speakingSpeed,
                voiceVolume: voiceVolume,
                voiceCallEnabled: voiceCallEnabled,
                privacyMode: privacyMode,
                vibrationEnabled: vibrationEnabled,
                quietHoursStart: quietHoursStart,
                quietHoursEnd: quietHoursEnd,
                retryNotificationEnabled: retryNotificationEnabled,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserSettingsTable, UserSetting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserSettingsTable,
                    UserSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserSettingsTable,
      UserSetting,
      $$UserSettingsTableFilterComposer,
      $$UserSettingsTableOrderingComposer,
      $$UserSettingsTableAnnotationComposer,
      $$UserSettingsTableCreateCompanionBuilder,
      $$UserSettingsTableUpdateCompanionBuilder,
      (
        UserSetting,
        BaseReferences<_$AppDatabase, $UserSettingsTable, UserSetting>,
      ),
      UserSetting,
      PrefetchHooks Function()
    >;
typedef $$HealthConditionsTableCreateCompanionBuilder =
    HealthConditionsCompanion Function({
      required String id,
      required String uid,
      required String name,
      Value<String?> notes,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$HealthConditionsTableUpdateCompanionBuilder =
    HealthConditionsCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> name,
      Value<String?> notes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$HealthConditionsTableFilterComposer
    extends Composer<_$AppDatabase, $HealthConditionsTable> {
  $$HealthConditionsTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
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
}

class $$HealthConditionsTableOrderingComposer
    extends Composer<_$AppDatabase, $HealthConditionsTable> {
  $$HealthConditionsTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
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
}

class $$HealthConditionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HealthConditionsTable> {
  $$HealthConditionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$HealthConditionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HealthConditionsTable,
          HealthCondition,
          $$HealthConditionsTableFilterComposer,
          $$HealthConditionsTableOrderingComposer,
          $$HealthConditionsTableAnnotationComposer,
          $$HealthConditionsTableCreateCompanionBuilder,
          $$HealthConditionsTableUpdateCompanionBuilder,
          (
            HealthCondition,
            BaseReferences<
              _$AppDatabase,
              $HealthConditionsTable,
              HealthCondition
            >,
          ),
          HealthCondition,
          PrefetchHooks Function()
        > {
  $$HealthConditionsTableTableManager(
    _$AppDatabase db,
    $HealthConditionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HealthConditionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HealthConditionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HealthConditionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HealthConditionsCompanion(
                id: id,
                uid: uid,
                name: name,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String name,
                Value<String?> notes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => HealthConditionsCompanion.insert(
                id: id,
                uid: uid,
                name: name,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HealthConditionsTable, HealthCondition>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $HealthConditionsTable,
                    HealthCondition
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HealthConditionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HealthConditionsTable,
      HealthCondition,
      $$HealthConditionsTableFilterComposer,
      $$HealthConditionsTableOrderingComposer,
      $$HealthConditionsTableAnnotationComposer,
      $$HealthConditionsTableCreateCompanionBuilder,
      $$HealthConditionsTableUpdateCompanionBuilder,
      (
        HealthCondition,
        BaseReferences<_$AppDatabase, $HealthConditionsTable, HealthCondition>,
      ),
      HealthCondition,
      PrefetchHooks Function()
    >;
typedef $$AllergiesTableCreateCompanionBuilder =
    AllergiesCompanion Function({
      required String id,
      required String uid,
      required String substance,
      Value<String?> reactionNotes,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AllergiesTableUpdateCompanionBuilder =
    AllergiesCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> substance,
      Value<String?> reactionNotes,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AllergiesTableFilterComposer
    extends Composer<_$AppDatabase, $AllergiesTable> {
  $$AllergiesTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get substance => $composableBuilder(
    column: $table.substance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reactionNotes => $composableBuilder(
    column: $table.reactionNotes,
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
}

class $$AllergiesTableOrderingComposer
    extends Composer<_$AppDatabase, $AllergiesTable> {
  $$AllergiesTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get substance => $composableBuilder(
    column: $table.substance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reactionNotes => $composableBuilder(
    column: $table.reactionNotes,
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
}

class $$AllergiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AllergiesTable> {
  $$AllergiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get substance =>
      $composableBuilder(column: $table.substance, builder: (column) => column);

  GeneratedColumn<String> get reactionNotes => $composableBuilder(
    column: $table.reactionNotes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AllergiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AllergiesTable,
          Allergy,
          $$AllergiesTableFilterComposer,
          $$AllergiesTableOrderingComposer,
          $$AllergiesTableAnnotationComposer,
          $$AllergiesTableCreateCompanionBuilder,
          $$AllergiesTableUpdateCompanionBuilder,
          (Allergy, BaseReferences<_$AppDatabase, $AllergiesTable, Allergy>),
          Allergy,
          PrefetchHooks Function()
        > {
  $$AllergiesTableTableManager(_$AppDatabase db, $AllergiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AllergiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AllergiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AllergiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> substance = const Value.absent(),
                Value<String?> reactionNotes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AllergiesCompanion(
                id: id,
                uid: uid,
                substance: substance,
                reactionNotes: reactionNotes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String substance,
                Value<String?> reactionNotes = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AllergiesCompanion.insert(
                id: id,
                uid: uid,
                substance: substance,
                reactionNotes: reactionNotes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AllergiesTable, Allergy>(table),
                  BaseReferences<_$AppDatabase, $AllergiesTable, Allergy>(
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

typedef $$AllergiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AllergiesTable,
      Allergy,
      $$AllergiesTableFilterComposer,
      $$AllergiesTableOrderingComposer,
      $$AllergiesTableAnnotationComposer,
      $$AllergiesTableCreateCompanionBuilder,
      $$AllergiesTableUpdateCompanionBuilder,
      (Allergy, BaseReferences<_$AppDatabase, $AllergiesTable, Allergy>),
      Allergy,
      PrefetchHooks Function()
    >;
typedef $$VitalRecordsTableCreateCompanionBuilder =
    VitalRecordsCompanion Function({
      required String id,
      required String uid,
      required String type,
      required double primaryValue,
      Value<double?> secondaryValue,
      required String unit,
      Value<String?> notes,
      required DateTime recordedAtUtc,
      Value<int> rowid,
    });
typedef $$VitalRecordsTableUpdateCompanionBuilder =
    VitalRecordsCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> type,
      Value<double> primaryValue,
      Value<double?> secondaryValue,
      Value<String> unit,
      Value<String?> notes,
      Value<DateTime> recordedAtUtc,
      Value<int> rowid,
    });

class $$VitalRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $VitalRecordsTable> {
  $$VitalRecordsTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get primaryValue => $composableBuilder(
    column: $table.primaryValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get secondaryValue => $composableBuilder(
    column: $table.secondaryValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAtUtc => $composableBuilder(
    column: $table.recordedAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VitalRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $VitalRecordsTable> {
  $$VitalRecordsTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get primaryValue => $composableBuilder(
    column: $table.primaryValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get secondaryValue => $composableBuilder(
    column: $table.secondaryValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAtUtc => $composableBuilder(
    column: $table.recordedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VitalRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VitalRecordsTable> {
  $$VitalRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get primaryValue => $composableBuilder(
    column: $table.primaryValue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get secondaryValue => $composableBuilder(
    column: $table.secondaryValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAtUtc => $composableBuilder(
    column: $table.recordedAtUtc,
    builder: (column) => column,
  );
}

class $$VitalRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VitalRecordsTable,
          VitalRecord,
          $$VitalRecordsTableFilterComposer,
          $$VitalRecordsTableOrderingComposer,
          $$VitalRecordsTableAnnotationComposer,
          $$VitalRecordsTableCreateCompanionBuilder,
          $$VitalRecordsTableUpdateCompanionBuilder,
          (
            VitalRecord,
            BaseReferences<_$AppDatabase, $VitalRecordsTable, VitalRecord>,
          ),
          VitalRecord,
          PrefetchHooks Function()
        > {
  $$VitalRecordsTableTableManager(_$AppDatabase db, $VitalRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VitalRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VitalRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VitalRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<double> primaryValue = const Value.absent(),
                Value<double?> secondaryValue = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> recordedAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VitalRecordsCompanion(
                id: id,
                uid: uid,
                type: type,
                primaryValue: primaryValue,
                secondaryValue: secondaryValue,
                unit: unit,
                notes: notes,
                recordedAtUtc: recordedAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String type,
                required double primaryValue,
                Value<double?> secondaryValue = const Value.absent(),
                required String unit,
                Value<String?> notes = const Value.absent(),
                required DateTime recordedAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => VitalRecordsCompanion.insert(
                id: id,
                uid: uid,
                type: type,
                primaryValue: primaryValue,
                secondaryValue: secondaryValue,
                unit: unit,
                notes: notes,
                recordedAtUtc: recordedAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VitalRecordsTable, VitalRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VitalRecordsTable,
                    VitalRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VitalRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VitalRecordsTable,
      VitalRecord,
      $$VitalRecordsTableFilterComposer,
      $$VitalRecordsTableOrderingComposer,
      $$VitalRecordsTableAnnotationComposer,
      $$VitalRecordsTableCreateCompanionBuilder,
      $$VitalRecordsTableUpdateCompanionBuilder,
      (
        VitalRecord,
        BaseReferences<_$AppDatabase, $VitalRecordsTable, VitalRecord>,
      ),
      VitalRecord,
      PrefetchHooks Function()
    >;
typedef $$MedicationsTableCreateCompanionBuilder =
    MedicationsCompanion Function({
      required String id,
      required String uid,
      required String name,
      Value<String?> brandName,
      Value<String?> genericName,
      Value<String?> category,
      required String dosage,
      required String dosageUnit,
      required String form,
      Value<String?> route,
      required String instructions,
      Value<String?> voiceScript,
      Value<String?> audioContentHash,
      required DateTime startDate,
      Value<DateTime?> endDate,
      Value<bool> isOngoing,
      Value<String> status,
      Value<bool> isFavourite,
      Value<bool> voiceCallEnabled,
      Value<String?> audioStoragePath,
      Value<String?> localAudioCachePath,
      Value<int> audioVersion,
      Value<String?> clinician,
      Value<String?> pharmacy,
      Value<String?> imageStoragePath,
      Value<String?> notes,
      Value<DateTime?> lastViewedAt,
      Value<DateTime?> archivedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$MedicationsTableUpdateCompanionBuilder =
    MedicationsCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> name,
      Value<String?> brandName,
      Value<String?> genericName,
      Value<String?> category,
      Value<String> dosage,
      Value<String> dosageUnit,
      Value<String> form,
      Value<String?> route,
      Value<String> instructions,
      Value<String?> voiceScript,
      Value<String?> audioContentHash,
      Value<DateTime> startDate,
      Value<DateTime?> endDate,
      Value<bool> isOngoing,
      Value<String> status,
      Value<bool> isFavourite,
      Value<bool> voiceCallEnabled,
      Value<String?> audioStoragePath,
      Value<String?> localAudioCachePath,
      Value<int> audioVersion,
      Value<String?> clinician,
      Value<String?> pharmacy,
      Value<String?> imageStoragePath,
      Value<String?> notes,
      Value<DateTime?> lastViewedAt,
      Value<DateTime?> archivedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$MedicationsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosageUnit => $composableBuilder(
    column: $table.dosageUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get voiceScript => $composableBuilder(
    column: $table.voiceScript,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioContentHash => $composableBuilder(
    column: $table.audioContentHash,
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

  ColumnFilters<bool> get isOngoing => $composableBuilder(
    column: $table.isOngoing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFavourite => $composableBuilder(
    column: $table.isFavourite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get voiceCallEnabled => $composableBuilder(
    column: $table.voiceCallEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get audioStoragePath => $composableBuilder(
    column: $table.audioStoragePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localAudioCachePath => $composableBuilder(
    column: $table.localAudioCachePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get audioVersion => $composableBuilder(
    column: $table.audioVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clinician => $composableBuilder(
    column: $table.clinician,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pharmacy => $composableBuilder(
    column: $table.pharmacy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageStoragePath => $composableBuilder(
    column: $table.imageStoragePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastViewedAt => $composableBuilder(
    column: $table.lastViewedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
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
}

class $$MedicationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandName => $composableBuilder(
    column: $table.brandName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosageUnit => $composableBuilder(
    column: $table.dosageUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get form => $composableBuilder(
    column: $table.form,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voiceScript => $composableBuilder(
    column: $table.voiceScript,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioContentHash => $composableBuilder(
    column: $table.audioContentHash,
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

  ColumnOrderings<bool> get isOngoing => $composableBuilder(
    column: $table.isOngoing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFavourite => $composableBuilder(
    column: $table.isFavourite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get voiceCallEnabled => $composableBuilder(
    column: $table.voiceCallEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get audioStoragePath => $composableBuilder(
    column: $table.audioStoragePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localAudioCachePath => $composableBuilder(
    column: $table.localAudioCachePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get audioVersion => $composableBuilder(
    column: $table.audioVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinician => $composableBuilder(
    column: $table.clinician,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pharmacy => $composableBuilder(
    column: $table.pharmacy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageStoragePath => $composableBuilder(
    column: $table.imageStoragePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastViewedAt => $composableBuilder(
    column: $table.lastViewedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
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
}

class $$MedicationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationsTable> {
  $$MedicationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get brandName =>
      $composableBuilder(column: $table.brandName, builder: (column) => column);

  GeneratedColumn<String> get genericName => $composableBuilder(
    column: $table.genericName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get dosage =>
      $composableBuilder(column: $table.dosage, builder: (column) => column);

  GeneratedColumn<String> get dosageUnit => $composableBuilder(
    column: $table.dosageUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get form =>
      $composableBuilder(column: $table.form, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get instructions => $composableBuilder(
    column: $table.instructions,
    builder: (column) => column,
  );

  GeneratedColumn<String> get voiceScript => $composableBuilder(
    column: $table.voiceScript,
    builder: (column) => column,
  );

  GeneratedColumn<String> get audioContentHash => $composableBuilder(
    column: $table.audioContentHash,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<bool> get isOngoing =>
      $composableBuilder(column: $table.isOngoing, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get isFavourite => $composableBuilder(
    column: $table.isFavourite,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get voiceCallEnabled => $composableBuilder(
    column: $table.voiceCallEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get audioStoragePath => $composableBuilder(
    column: $table.audioStoragePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localAudioCachePath => $composableBuilder(
    column: $table.localAudioCachePath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get audioVersion => $composableBuilder(
    column: $table.audioVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clinician =>
      $composableBuilder(column: $table.clinician, builder: (column) => column);

  GeneratedColumn<String> get pharmacy =>
      $composableBuilder(column: $table.pharmacy, builder: (column) => column);

  GeneratedColumn<String> get imageStoragePath => $composableBuilder(
    column: $table.imageStoragePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get lastViewedAt => $composableBuilder(
    column: $table.lastViewedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MedicationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationsTable,
          Medication,
          $$MedicationsTableFilterComposer,
          $$MedicationsTableOrderingComposer,
          $$MedicationsTableAnnotationComposer,
          $$MedicationsTableCreateCompanionBuilder,
          $$MedicationsTableUpdateCompanionBuilder,
          (
            Medication,
            BaseReferences<_$AppDatabase, $MedicationsTable, Medication>,
          ),
          Medication,
          PrefetchHooks Function()
        > {
  $$MedicationsTableTableManager(_$AppDatabase db, $MedicationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> brandName = const Value.absent(),
                Value<String?> genericName = const Value.absent(),
                Value<String?> category = const Value.absent(),
                Value<String> dosage = const Value.absent(),
                Value<String> dosageUnit = const Value.absent(),
                Value<String> form = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<String> instructions = const Value.absent(),
                Value<String?> voiceScript = const Value.absent(),
                Value<String?> audioContentHash = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isOngoing = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isFavourite = const Value.absent(),
                Value<bool> voiceCallEnabled = const Value.absent(),
                Value<String?> audioStoragePath = const Value.absent(),
                Value<String?> localAudioCachePath = const Value.absent(),
                Value<int> audioVersion = const Value.absent(),
                Value<String?> clinician = const Value.absent(),
                Value<String?> pharmacy = const Value.absent(),
                Value<String?> imageStoragePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> lastViewedAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationsCompanion(
                id: id,
                uid: uid,
                name: name,
                brandName: brandName,
                genericName: genericName,
                category: category,
                dosage: dosage,
                dosageUnit: dosageUnit,
                form: form,
                route: route,
                instructions: instructions,
                voiceScript: voiceScript,
                audioContentHash: audioContentHash,
                startDate: startDate,
                endDate: endDate,
                isOngoing: isOngoing,
                status: status,
                isFavourite: isFavourite,
                voiceCallEnabled: voiceCallEnabled,
                audioStoragePath: audioStoragePath,
                localAudioCachePath: localAudioCachePath,
                audioVersion: audioVersion,
                clinician: clinician,
                pharmacy: pharmacy,
                imageStoragePath: imageStoragePath,
                notes: notes,
                lastViewedAt: lastViewedAt,
                archivedAt: archivedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String name,
                Value<String?> brandName = const Value.absent(),
                Value<String?> genericName = const Value.absent(),
                Value<String?> category = const Value.absent(),
                required String dosage,
                required String dosageUnit,
                required String form,
                Value<String?> route = const Value.absent(),
                required String instructions,
                Value<String?> voiceScript = const Value.absent(),
                Value<String?> audioContentHash = const Value.absent(),
                required DateTime startDate,
                Value<DateTime?> endDate = const Value.absent(),
                Value<bool> isOngoing = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> isFavourite = const Value.absent(),
                Value<bool> voiceCallEnabled = const Value.absent(),
                Value<String?> audioStoragePath = const Value.absent(),
                Value<String?> localAudioCachePath = const Value.absent(),
                Value<int> audioVersion = const Value.absent(),
                Value<String?> clinician = const Value.absent(),
                Value<String?> pharmacy = const Value.absent(),
                Value<String?> imageStoragePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> lastViewedAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MedicationsCompanion.insert(
                id: id,
                uid: uid,
                name: name,
                brandName: brandName,
                genericName: genericName,
                category: category,
                dosage: dosage,
                dosageUnit: dosageUnit,
                form: form,
                route: route,
                instructions: instructions,
                voiceScript: voiceScript,
                audioContentHash: audioContentHash,
                startDate: startDate,
                endDate: endDate,
                isOngoing: isOngoing,
                status: status,
                isFavourite: isFavourite,
                voiceCallEnabled: voiceCallEnabled,
                audioStoragePath: audioStoragePath,
                localAudioCachePath: localAudioCachePath,
                audioVersion: audioVersion,
                clinician: clinician,
                pharmacy: pharmacy,
                imageStoragePath: imageStoragePath,
                notes: notes,
                lastViewedAt: lastViewedAt,
                archivedAt: archivedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicationsTable, Medication>(table),
                  BaseReferences<_$AppDatabase, $MedicationsTable, Medication>(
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

typedef $$MedicationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationsTable,
      Medication,
      $$MedicationsTableFilterComposer,
      $$MedicationsTableOrderingComposer,
      $$MedicationsTableAnnotationComposer,
      $$MedicationsTableCreateCompanionBuilder,
      $$MedicationsTableUpdateCompanionBuilder,
      (
        Medication,
        BaseReferences<_$AppDatabase, $MedicationsTable, Medication>,
      ),
      Medication,
      PrefetchHooks Function()
    >;
typedef $$ReminderSchedulesTableCreateCompanionBuilder =
    ReminderSchedulesCompanion Function({
      required String id,
      required String uid,
      required String medicationId,
      required String scheduleType,
      required String scheduledTimesJson,
      Value<String?> weekdaysJson,
      Value<int?> intervalHours,
      Value<int?> dayOfMonth,
      Value<DateTime?> oneTimeDateUtc,
      required String timezoneId,
      Value<bool> isPaused,
      Value<DateTime?> nextOccurrenceUtc,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$ReminderSchedulesTableUpdateCompanionBuilder =
    ReminderSchedulesCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> medicationId,
      Value<String> scheduleType,
      Value<String> scheduledTimesJson,
      Value<String?> weekdaysJson,
      Value<int?> intervalHours,
      Value<int?> dayOfMonth,
      Value<DateTime?> oneTimeDateUtc,
      Value<String> timezoneId,
      Value<bool> isPaused,
      Value<DateTime?> nextOccurrenceUtc,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ReminderSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderSchedulesTable> {
  $$ReminderSchedulesTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduledTimesJson => $composableBuilder(
    column: $table.scheduledTimesJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weekdaysJson => $composableBuilder(
    column: $table.weekdaysJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get intervalHours => $composableBuilder(
    column: $table.intervalHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get oneTimeDateUtc => $composableBuilder(
    column: $table.oneTimeDateUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPaused => $composableBuilder(
    column: $table.isPaused,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextOccurrenceUtc => $composableBuilder(
    column: $table.nextOccurrenceUtc,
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
}

class $$ReminderSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderSchedulesTable> {
  $$ReminderSchedulesTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduledTimesJson => $composableBuilder(
    column: $table.scheduledTimesJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weekdaysJson => $composableBuilder(
    column: $table.weekdaysJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get intervalHours => $composableBuilder(
    column: $table.intervalHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get oneTimeDateUtc => $composableBuilder(
    column: $table.oneTimeDateUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPaused => $composableBuilder(
    column: $table.isPaused,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextOccurrenceUtc => $composableBuilder(
    column: $table.nextOccurrenceUtc,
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
}

class $$ReminderSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderSchedulesTable> {
  $$ReminderSchedulesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleType => $composableBuilder(
    column: $table.scheduleType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduledTimesJson => $composableBuilder(
    column: $table.scheduledTimesJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get weekdaysJson => $composableBuilder(
    column: $table.weekdaysJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get intervalHours => $composableBuilder(
    column: $table.intervalHours,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dayOfMonth => $composableBuilder(
    column: $table.dayOfMonth,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get oneTimeDateUtc => $composableBuilder(
    column: $table.oneTimeDateUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPaused =>
      $composableBuilder(column: $table.isPaused, builder: (column) => column);

  GeneratedColumn<DateTime> get nextOccurrenceUtc => $composableBuilder(
    column: $table.nextOccurrenceUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ReminderSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderSchedulesTable,
          ReminderSchedule,
          $$ReminderSchedulesTableFilterComposer,
          $$ReminderSchedulesTableOrderingComposer,
          $$ReminderSchedulesTableAnnotationComposer,
          $$ReminderSchedulesTableCreateCompanionBuilder,
          $$ReminderSchedulesTableUpdateCompanionBuilder,
          (
            ReminderSchedule,
            BaseReferences<
              _$AppDatabase,
              $ReminderSchedulesTable,
              ReminderSchedule
            >,
          ),
          ReminderSchedule,
          PrefetchHooks Function()
        > {
  $$ReminderSchedulesTableTableManager(
    _$AppDatabase db,
    $ReminderSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderSchedulesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderSchedulesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderSchedulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String> scheduleType = const Value.absent(),
                Value<String> scheduledTimesJson = const Value.absent(),
                Value<String?> weekdaysJson = const Value.absent(),
                Value<int?> intervalHours = const Value.absent(),
                Value<int?> dayOfMonth = const Value.absent(),
                Value<DateTime?> oneTimeDateUtc = const Value.absent(),
                Value<String> timezoneId = const Value.absent(),
                Value<bool> isPaused = const Value.absent(),
                Value<DateTime?> nextOccurrenceUtc = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderSchedulesCompanion(
                id: id,
                uid: uid,
                medicationId: medicationId,
                scheduleType: scheduleType,
                scheduledTimesJson: scheduledTimesJson,
                weekdaysJson: weekdaysJson,
                intervalHours: intervalHours,
                dayOfMonth: dayOfMonth,
                oneTimeDateUtc: oneTimeDateUtc,
                timezoneId: timezoneId,
                isPaused: isPaused,
                nextOccurrenceUtc: nextOccurrenceUtc,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String medicationId,
                required String scheduleType,
                required String scheduledTimesJson,
                Value<String?> weekdaysJson = const Value.absent(),
                Value<int?> intervalHours = const Value.absent(),
                Value<int?> dayOfMonth = const Value.absent(),
                Value<DateTime?> oneTimeDateUtc = const Value.absent(),
                required String timezoneId,
                Value<bool> isPaused = const Value.absent(),
                Value<DateTime?> nextOccurrenceUtc = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReminderSchedulesCompanion.insert(
                id: id,
                uid: uid,
                medicationId: medicationId,
                scheduleType: scheduleType,
                scheduledTimesJson: scheduledTimesJson,
                weekdaysJson: weekdaysJson,
                intervalHours: intervalHours,
                dayOfMonth: dayOfMonth,
                oneTimeDateUtc: oneTimeDateUtc,
                timezoneId: timezoneId,
                isPaused: isPaused,
                nextOccurrenceUtc: nextOccurrenceUtc,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderSchedulesTable, ReminderSchedule>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderSchedulesTable,
                    ReminderSchedule
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderSchedulesTable,
      ReminderSchedule,
      $$ReminderSchedulesTableFilterComposer,
      $$ReminderSchedulesTableOrderingComposer,
      $$ReminderSchedulesTableAnnotationComposer,
      $$ReminderSchedulesTableCreateCompanionBuilder,
      $$ReminderSchedulesTableUpdateCompanionBuilder,
      (
        ReminderSchedule,
        BaseReferences<
          _$AppDatabase,
          $ReminderSchedulesTable,
          ReminderSchedule
        >,
      ),
      ReminderSchedule,
      PrefetchHooks Function()
    >;
typedef $$VoiceRemindersTableCreateCompanionBuilder =
    VoiceRemindersCompanion Function({
      required String id,
      required String uid,
      required String medicationId,
      required String scheduleId,
      required DateTime scheduledUtc,
      Value<String> timezoneId,
      required String state,
      Value<int> attemptNumber,
      Value<bool> retryAllowed,
      Value<bool> retryUsed,
      Value<DateTime?> retryScheduledUtc,
      Value<DateTime?> answeredAtUtc,
      Value<DateTime?> declinedAtUtc,
      Value<DateTime?> closedAtUtc,
      Value<String?> finalOutcome,
      Value<String?> ownerDeviceId,
      Value<String> processedEventIdsJson,
      Value<String?> medicationNameSnapshot,
      Value<String?> dosageSummarySnapshot,
      Value<String?> instructionsSnapshot,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$VoiceRemindersTableUpdateCompanionBuilder =
    VoiceRemindersCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> medicationId,
      Value<String> scheduleId,
      Value<DateTime> scheduledUtc,
      Value<String> timezoneId,
      Value<String> state,
      Value<int> attemptNumber,
      Value<bool> retryAllowed,
      Value<bool> retryUsed,
      Value<DateTime?> retryScheduledUtc,
      Value<DateTime?> answeredAtUtc,
      Value<DateTime?> declinedAtUtc,
      Value<DateTime?> closedAtUtc,
      Value<String?> finalOutcome,
      Value<String?> ownerDeviceId,
      Value<String> processedEventIdsJson,
      Value<String?> medicationNameSnapshot,
      Value<String?> dosageSummarySnapshot,
      Value<String?> instructionsSnapshot,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$VoiceRemindersTableFilterComposer
    extends Composer<_$AppDatabase, $VoiceRemindersTable> {
  $$VoiceRemindersTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledUtc => $composableBuilder(
    column: $table.scheduledUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attemptNumber => $composableBuilder(
    column: $table.attemptNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retryAllowed => $composableBuilder(
    column: $table.retryAllowed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get retryUsed => $composableBuilder(
    column: $table.retryUsed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get retryScheduledUtc => $composableBuilder(
    column: $table.retryScheduledUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get answeredAtUtc => $composableBuilder(
    column: $table.answeredAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get declinedAtUtc => $composableBuilder(
    column: $table.declinedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get finalOutcome => $composableBuilder(
    column: $table.finalOutcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ownerDeviceId => $composableBuilder(
    column: $table.ownerDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get processedEventIdsJson => $composableBuilder(
    column: $table.processedEventIdsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationNameSnapshot => $composableBuilder(
    column: $table.medicationNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosageSummarySnapshot => $composableBuilder(
    column: $table.dosageSummarySnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get instructionsSnapshot => $composableBuilder(
    column: $table.instructionsSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VoiceRemindersTableOrderingComposer
    extends Composer<_$AppDatabase, $VoiceRemindersTable> {
  $$VoiceRemindersTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledUtc => $composableBuilder(
    column: $table.scheduledUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attemptNumber => $composableBuilder(
    column: $table.attemptNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retryAllowed => $composableBuilder(
    column: $table.retryAllowed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get retryUsed => $composableBuilder(
    column: $table.retryUsed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get retryScheduledUtc => $composableBuilder(
    column: $table.retryScheduledUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get answeredAtUtc => $composableBuilder(
    column: $table.answeredAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get declinedAtUtc => $composableBuilder(
    column: $table.declinedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get finalOutcome => $composableBuilder(
    column: $table.finalOutcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownerDeviceId => $composableBuilder(
    column: $table.ownerDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get processedEventIdsJson => $composableBuilder(
    column: $table.processedEventIdsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationNameSnapshot => $composableBuilder(
    column: $table.medicationNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosageSummarySnapshot => $composableBuilder(
    column: $table.dosageSummarySnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get instructionsSnapshot => $composableBuilder(
    column: $table.instructionsSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VoiceRemindersTableAnnotationComposer
    extends Composer<_$AppDatabase, $VoiceRemindersTable> {
  $$VoiceRemindersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get scheduledUtc => $composableBuilder(
    column: $table.scheduledUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get timezoneId => $composableBuilder(
    column: $table.timezoneId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<int> get attemptNumber => $composableBuilder(
    column: $table.attemptNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get retryAllowed => $composableBuilder(
    column: $table.retryAllowed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get retryUsed =>
      $composableBuilder(column: $table.retryUsed, builder: (column) => column);

  GeneratedColumn<DateTime> get retryScheduledUtc => $composableBuilder(
    column: $table.retryScheduledUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get answeredAtUtc => $composableBuilder(
    column: $table.answeredAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get declinedAtUtc => $composableBuilder(
    column: $table.declinedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get closedAtUtc => $composableBuilder(
    column: $table.closedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<String> get finalOutcome => $composableBuilder(
    column: $table.finalOutcome,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ownerDeviceId => $composableBuilder(
    column: $table.ownerDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get processedEventIdsJson => $composableBuilder(
    column: $table.processedEventIdsJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get medicationNameSnapshot => $composableBuilder(
    column: $table.medicationNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dosageSummarySnapshot => $composableBuilder(
    column: $table.dosageSummarySnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get instructionsSnapshot => $composableBuilder(
    column: $table.instructionsSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$VoiceRemindersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VoiceRemindersTable,
          VoiceReminder,
          $$VoiceRemindersTableFilterComposer,
          $$VoiceRemindersTableOrderingComposer,
          $$VoiceRemindersTableAnnotationComposer,
          $$VoiceRemindersTableCreateCompanionBuilder,
          $$VoiceRemindersTableUpdateCompanionBuilder,
          (
            VoiceReminder,
            BaseReferences<_$AppDatabase, $VoiceRemindersTable, VoiceReminder>,
          ),
          VoiceReminder,
          PrefetchHooks Function()
        > {
  $$VoiceRemindersTableTableManager(
    _$AppDatabase db,
    $VoiceRemindersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VoiceRemindersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VoiceRemindersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VoiceRemindersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String> scheduleId = const Value.absent(),
                Value<DateTime> scheduledUtc = const Value.absent(),
                Value<String> timezoneId = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<int> attemptNumber = const Value.absent(),
                Value<bool> retryAllowed = const Value.absent(),
                Value<bool> retryUsed = const Value.absent(),
                Value<DateTime?> retryScheduledUtc = const Value.absent(),
                Value<DateTime?> answeredAtUtc = const Value.absent(),
                Value<DateTime?> declinedAtUtc = const Value.absent(),
                Value<DateTime?> closedAtUtc = const Value.absent(),
                Value<String?> finalOutcome = const Value.absent(),
                Value<String?> ownerDeviceId = const Value.absent(),
                Value<String> processedEventIdsJson = const Value.absent(),
                Value<String?> medicationNameSnapshot = const Value.absent(),
                Value<String?> dosageSummarySnapshot = const Value.absent(),
                Value<String?> instructionsSnapshot = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VoiceRemindersCompanion(
                id: id,
                uid: uid,
                medicationId: medicationId,
                scheduleId: scheduleId,
                scheduledUtc: scheduledUtc,
                timezoneId: timezoneId,
                state: state,
                attemptNumber: attemptNumber,
                retryAllowed: retryAllowed,
                retryUsed: retryUsed,
                retryScheduledUtc: retryScheduledUtc,
                answeredAtUtc: answeredAtUtc,
                declinedAtUtc: declinedAtUtc,
                closedAtUtc: closedAtUtc,
                finalOutcome: finalOutcome,
                ownerDeviceId: ownerDeviceId,
                processedEventIdsJson: processedEventIdsJson,
                medicationNameSnapshot: medicationNameSnapshot,
                dosageSummarySnapshot: dosageSummarySnapshot,
                instructionsSnapshot: instructionsSnapshot,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String medicationId,
                required String scheduleId,
                required DateTime scheduledUtc,
                Value<String> timezoneId = const Value.absent(),
                required String state,
                Value<int> attemptNumber = const Value.absent(),
                Value<bool> retryAllowed = const Value.absent(),
                Value<bool> retryUsed = const Value.absent(),
                Value<DateTime?> retryScheduledUtc = const Value.absent(),
                Value<DateTime?> answeredAtUtc = const Value.absent(),
                Value<DateTime?> declinedAtUtc = const Value.absent(),
                Value<DateTime?> closedAtUtc = const Value.absent(),
                Value<String?> finalOutcome = const Value.absent(),
                Value<String?> ownerDeviceId = const Value.absent(),
                Value<String> processedEventIdsJson = const Value.absent(),
                Value<String?> medicationNameSnapshot = const Value.absent(),
                Value<String?> dosageSummarySnapshot = const Value.absent(),
                Value<String?> instructionsSnapshot = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => VoiceRemindersCompanion.insert(
                id: id,
                uid: uid,
                medicationId: medicationId,
                scheduleId: scheduleId,
                scheduledUtc: scheduledUtc,
                timezoneId: timezoneId,
                state: state,
                attemptNumber: attemptNumber,
                retryAllowed: retryAllowed,
                retryUsed: retryUsed,
                retryScheduledUtc: retryScheduledUtc,
                answeredAtUtc: answeredAtUtc,
                declinedAtUtc: declinedAtUtc,
                closedAtUtc: closedAtUtc,
                finalOutcome: finalOutcome,
                ownerDeviceId: ownerDeviceId,
                processedEventIdsJson: processedEventIdsJson,
                medicationNameSnapshot: medicationNameSnapshot,
                dosageSummarySnapshot: dosageSummarySnapshot,
                instructionsSnapshot: instructionsSnapshot,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$VoiceRemindersTable, VoiceReminder>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $VoiceRemindersTable,
                    VoiceReminder
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VoiceRemindersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VoiceRemindersTable,
      VoiceReminder,
      $$VoiceRemindersTableFilterComposer,
      $$VoiceRemindersTableOrderingComposer,
      $$VoiceRemindersTableAnnotationComposer,
      $$VoiceRemindersTableCreateCompanionBuilder,
      $$VoiceRemindersTableUpdateCompanionBuilder,
      (
        VoiceReminder,
        BaseReferences<_$AppDatabase, $VoiceRemindersTable, VoiceReminder>,
      ),
      VoiceReminder,
      PrefetchHooks Function()
    >;
typedef $$ReminderAttemptsTableCreateCompanionBuilder =
    ReminderAttemptsCompanion Function({
      required String attemptId,
      required String reminderId,
      required String uid,
      required int attemptNumber,
      required String channel,
      required String outcome,
      required DateTime eventTimestampUtc,
      Value<int> rowid,
    });
typedef $$ReminderAttemptsTableUpdateCompanionBuilder =
    ReminderAttemptsCompanion Function({
      Value<String> attemptId,
      Value<String> reminderId,
      Value<String> uid,
      Value<int> attemptNumber,
      Value<String> channel,
      Value<String> outcome,
      Value<DateTime> eventTimestampUtc,
      Value<int> rowid,
    });

class $$ReminderAttemptsTableFilterComposer
    extends Composer<_$AppDatabase, $ReminderAttemptsTable> {
  $$ReminderAttemptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get attemptId => $composableBuilder(
    column: $table.attemptId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attemptNumber => $composableBuilder(
    column: $table.attemptNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReminderAttemptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReminderAttemptsTable> {
  $$ReminderAttemptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get attemptId => $composableBuilder(
    column: $table.attemptId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attemptNumber => $composableBuilder(
    column: $table.attemptNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReminderAttemptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReminderAttemptsTable> {
  $$ReminderAttemptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get attemptId =>
      $composableBuilder(column: $table.attemptId, builder: (column) => column);

  GeneratedColumn<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<int> get attemptNumber => $composableBuilder(
    column: $table.attemptNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get channel =>
      $composableBuilder(column: $table.channel, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<DateTime> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => column,
  );
}

class $$ReminderAttemptsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReminderAttemptsTable,
          ReminderAttempt,
          $$ReminderAttemptsTableFilterComposer,
          $$ReminderAttemptsTableOrderingComposer,
          $$ReminderAttemptsTableAnnotationComposer,
          $$ReminderAttemptsTableCreateCompanionBuilder,
          $$ReminderAttemptsTableUpdateCompanionBuilder,
          (
            ReminderAttempt,
            BaseReferences<
              _$AppDatabase,
              $ReminderAttemptsTable,
              ReminderAttempt
            >,
          ),
          ReminderAttempt,
          PrefetchHooks Function()
        > {
  $$ReminderAttemptsTableTableManager(
    _$AppDatabase db,
    $ReminderAttemptsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReminderAttemptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReminderAttemptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReminderAttemptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> attemptId = const Value.absent(),
                Value<String> reminderId = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<int> attemptNumber = const Value.absent(),
                Value<String> channel = const Value.absent(),
                Value<String> outcome = const Value.absent(),
                Value<DateTime> eventTimestampUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReminderAttemptsCompanion(
                attemptId: attemptId,
                reminderId: reminderId,
                uid: uid,
                attemptNumber: attemptNumber,
                channel: channel,
                outcome: outcome,
                eventTimestampUtc: eventTimestampUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String attemptId,
                required String reminderId,
                required String uid,
                required int attemptNumber,
                required String channel,
                required String outcome,
                required DateTime eventTimestampUtc,
                Value<int> rowid = const Value.absent(),
              }) => ReminderAttemptsCompanion.insert(
                attemptId: attemptId,
                reminderId: reminderId,
                uid: uid,
                attemptNumber: attemptNumber,
                channel: channel,
                outcome: outcome,
                eventTimestampUtc: eventTimestampUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReminderAttemptsTable, ReminderAttempt>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ReminderAttemptsTable,
                    ReminderAttempt
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReminderAttemptsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReminderAttemptsTable,
      ReminderAttempt,
      $$ReminderAttemptsTableFilterComposer,
      $$ReminderAttemptsTableOrderingComposer,
      $$ReminderAttemptsTableAnnotationComposer,
      $$ReminderAttemptsTableCreateCompanionBuilder,
      $$ReminderAttemptsTableUpdateCompanionBuilder,
      (
        ReminderAttempt,
        BaseReferences<_$AppDatabase, $ReminderAttemptsTable, ReminderAttempt>,
      ),
      ReminderAttempt,
      PrefetchHooks Function()
    >;
typedef $$DoseLogsTableCreateCompanionBuilder =
    DoseLogsCompanion Function({
      required String id,
      required String uid,
      required String medicationId,
      Value<String?> scheduleId,
      Value<String?> reminderId,
      Value<String?> deviceId,
      required String status,
      Value<String?> notes,
      Value<DateTime?> scheduledForUtc,
      Value<DateTime?> actualResponseUtc,
      required DateTime eventTimestampUtc,
      Value<bool> isCorrected,
      Value<String?> correctedFromStatus,
      Value<String?> correctionReason,
      required String clientMutationId,
      Value<int> rowid,
    });
typedef $$DoseLogsTableUpdateCompanionBuilder =
    DoseLogsCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> medicationId,
      Value<String?> scheduleId,
      Value<String?> reminderId,
      Value<String?> deviceId,
      Value<String> status,
      Value<String?> notes,
      Value<DateTime?> scheduledForUtc,
      Value<DateTime?> actualResponseUtc,
      Value<DateTime> eventTimestampUtc,
      Value<bool> isCorrected,
      Value<String?> correctedFromStatus,
      Value<String?> correctionReason,
      Value<String> clientMutationId,
      Value<int> rowid,
    });

class $$DoseLogsTableFilterComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get scheduledForUtc => $composableBuilder(
    column: $table.scheduledForUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get actualResponseUtc => $composableBuilder(
    column: $table.actualResponseUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCorrected => $composableBuilder(
    column: $table.isCorrected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correctedFromStatus => $composableBuilder(
    column: $table.correctedFromStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get correctionReason => $composableBuilder(
    column: $table.correctionReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientMutationId => $composableBuilder(
    column: $table.clientMutationId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DoseLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get scheduledForUtc => $composableBuilder(
    column: $table.scheduledForUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get actualResponseUtc => $composableBuilder(
    column: $table.actualResponseUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCorrected => $composableBuilder(
    column: $table.isCorrected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correctedFromStatus => $composableBuilder(
    column: $table.correctedFromStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get correctionReason => $composableBuilder(
    column: $table.correctionReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientMutationId => $composableBuilder(
    column: $table.clientMutationId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DoseLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DoseLogsTable> {
  $$DoseLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scheduleId => $composableBuilder(
    column: $table.scheduleId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderId => $composableBuilder(
    column: $table.reminderId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get scheduledForUtc => $composableBuilder(
    column: $table.scheduledForUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get actualResponseUtc => $composableBuilder(
    column: $table.actualResponseUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get eventTimestampUtc => $composableBuilder(
    column: $table.eventTimestampUtc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCorrected => $composableBuilder(
    column: $table.isCorrected,
    builder: (column) => column,
  );

  GeneratedColumn<String> get correctedFromStatus => $composableBuilder(
    column: $table.correctedFromStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get correctionReason => $composableBuilder(
    column: $table.correctionReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientMutationId => $composableBuilder(
    column: $table.clientMutationId,
    builder: (column) => column,
  );
}

class $$DoseLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DoseLogsTable,
          DoseLog,
          $$DoseLogsTableFilterComposer,
          $$DoseLogsTableOrderingComposer,
          $$DoseLogsTableAnnotationComposer,
          $$DoseLogsTableCreateCompanionBuilder,
          $$DoseLogsTableUpdateCompanionBuilder,
          (DoseLog, BaseReferences<_$AppDatabase, $DoseLogsTable, DoseLog>),
          DoseLog,
          PrefetchHooks Function()
        > {
  $$DoseLogsTableTableManager(_$AppDatabase db, $DoseLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DoseLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DoseLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DoseLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<String?> scheduleId = const Value.absent(),
                Value<String?> reminderId = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> scheduledForUtc = const Value.absent(),
                Value<DateTime?> actualResponseUtc = const Value.absent(),
                Value<DateTime> eventTimestampUtc = const Value.absent(),
                Value<bool> isCorrected = const Value.absent(),
                Value<String?> correctedFromStatus = const Value.absent(),
                Value<String?> correctionReason = const Value.absent(),
                Value<String> clientMutationId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DoseLogsCompanion(
                id: id,
                uid: uid,
                medicationId: medicationId,
                scheduleId: scheduleId,
                reminderId: reminderId,
                deviceId: deviceId,
                status: status,
                notes: notes,
                scheduledForUtc: scheduledForUtc,
                actualResponseUtc: actualResponseUtc,
                eventTimestampUtc: eventTimestampUtc,
                isCorrected: isCorrected,
                correctedFromStatus: correctedFromStatus,
                correctionReason: correctionReason,
                clientMutationId: clientMutationId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String medicationId,
                Value<String?> scheduleId = const Value.absent(),
                Value<String?> reminderId = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                required String status,
                Value<String?> notes = const Value.absent(),
                Value<DateTime?> scheduledForUtc = const Value.absent(),
                Value<DateTime?> actualResponseUtc = const Value.absent(),
                required DateTime eventTimestampUtc,
                Value<bool> isCorrected = const Value.absent(),
                Value<String?> correctedFromStatus = const Value.absent(),
                Value<String?> correctionReason = const Value.absent(),
                required String clientMutationId,
                Value<int> rowid = const Value.absent(),
              }) => DoseLogsCompanion.insert(
                id: id,
                uid: uid,
                medicationId: medicationId,
                scheduleId: scheduleId,
                reminderId: reminderId,
                deviceId: deviceId,
                status: status,
                notes: notes,
                scheduledForUtc: scheduledForUtc,
                actualResponseUtc: actualResponseUtc,
                eventTimestampUtc: eventTimestampUtc,
                isCorrected: isCorrected,
                correctedFromStatus: correctedFromStatus,
                correctionReason: correctionReason,
                clientMutationId: clientMutationId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DoseLogsTable, DoseLog>(table),
                  BaseReferences<_$AppDatabase, $DoseLogsTable, DoseLog>(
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

typedef $$DoseLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DoseLogsTable,
      DoseLog,
      $$DoseLogsTableFilterComposer,
      $$DoseLogsTableOrderingComposer,
      $$DoseLogsTableAnnotationComposer,
      $$DoseLogsTableCreateCompanionBuilder,
      $$DoseLogsTableUpdateCompanionBuilder,
      (DoseLog, BaseReferences<_$AppDatabase, $DoseLogsTable, DoseLog>),
      DoseLog,
      PrefetchHooks Function()
    >;
typedef $$MedicationInventoryTableCreateCompanionBuilder =
    MedicationInventoryCompanion Function({
      required String id,
      required String uid,
      required String medicationId,
      Value<double> initialQuantity,
      required double currentQuantity,
      Value<double> unitsPerDose,
      Value<double> lowStockThreshold,
      Value<String> unitLabel,
      Value<DateTime?> purchaseDate,
      Value<DateTime?> expiryDate,
      Value<String?> pharmacyNotes,
      Value<DateTime?> lastRefilledAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$MedicationInventoryTableUpdateCompanionBuilder =
    MedicationInventoryCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> medicationId,
      Value<double> initialQuantity,
      Value<double> currentQuantity,
      Value<double> unitsPerDose,
      Value<double> lowStockThreshold,
      Value<String> unitLabel,
      Value<DateTime?> purchaseDate,
      Value<DateTime?> expiryDate,
      Value<String?> pharmacyNotes,
      Value<DateTime?> lastRefilledAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$MedicationInventoryTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationInventoryTable> {
  $$MedicationInventoryTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get initialQuantity => $composableBuilder(
    column: $table.initialQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitsPerDose => $composableBuilder(
    column: $table.unitsPerDose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lowStockThreshold => $composableBuilder(
    column: $table.lowStockThreshold,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unitLabel => $composableBuilder(
    column: $table.unitLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pharmacyNotes => $composableBuilder(
    column: $table.pharmacyNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastRefilledAt => $composableBuilder(
    column: $table.lastRefilledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicationInventoryTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationInventoryTable> {
  $$MedicationInventoryTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get initialQuantity => $composableBuilder(
    column: $table.initialQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitsPerDose => $composableBuilder(
    column: $table.unitsPerDose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lowStockThreshold => $composableBuilder(
    column: $table.lowStockThreshold,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitLabel => $composableBuilder(
    column: $table.unitLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pharmacyNotes => $composableBuilder(
    column: $table.pharmacyNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastRefilledAt => $composableBuilder(
    column: $table.lastRefilledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicationInventoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationInventoryTable> {
  $$MedicationInventoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get initialQuantity => $composableBuilder(
    column: $table.initialQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get currentQuantity => $composableBuilder(
    column: $table.currentQuantity,
    builder: (column) => column,
  );

  GeneratedColumn<double> get unitsPerDose => $composableBuilder(
    column: $table.unitsPerDose,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lowStockThreshold => $composableBuilder(
    column: $table.lowStockThreshold,
    builder: (column) => column,
  );

  GeneratedColumn<String> get unitLabel =>
      $composableBuilder(column: $table.unitLabel, builder: (column) => column);

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pharmacyNotes => $composableBuilder(
    column: $table.pharmacyNotes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastRefilledAt => $composableBuilder(
    column: $table.lastRefilledAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MedicationInventoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationInventoryTable,
          MedicationInventoryData,
          $$MedicationInventoryTableFilterComposer,
          $$MedicationInventoryTableOrderingComposer,
          $$MedicationInventoryTableAnnotationComposer,
          $$MedicationInventoryTableCreateCompanionBuilder,
          $$MedicationInventoryTableUpdateCompanionBuilder,
          (
            MedicationInventoryData,
            BaseReferences<
              _$AppDatabase,
              $MedicationInventoryTable,
              MedicationInventoryData
            >,
          ),
          MedicationInventoryData,
          PrefetchHooks Function()
        > {
  $$MedicationInventoryTableTableManager(
    _$AppDatabase db,
    $MedicationInventoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationInventoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationInventoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MedicationInventoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<double> initialQuantity = const Value.absent(),
                Value<double> currentQuantity = const Value.absent(),
                Value<double> unitsPerDose = const Value.absent(),
                Value<double> lowStockThreshold = const Value.absent(),
                Value<String> unitLabel = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<String?> pharmacyNotes = const Value.absent(),
                Value<DateTime?> lastRefilledAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationInventoryCompanion(
                id: id,
                uid: uid,
                medicationId: medicationId,
                initialQuantity: initialQuantity,
                currentQuantity: currentQuantity,
                unitsPerDose: unitsPerDose,
                lowStockThreshold: lowStockThreshold,
                unitLabel: unitLabel,
                purchaseDate: purchaseDate,
                expiryDate: expiryDate,
                pharmacyNotes: pharmacyNotes,
                lastRefilledAt: lastRefilledAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String medicationId,
                Value<double> initialQuantity = const Value.absent(),
                required double currentQuantity,
                Value<double> unitsPerDose = const Value.absent(),
                Value<double> lowStockThreshold = const Value.absent(),
                Value<String> unitLabel = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<DateTime?> expiryDate = const Value.absent(),
                Value<String?> pharmacyNotes = const Value.absent(),
                Value<DateTime?> lastRefilledAt = const Value.absent(),
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MedicationInventoryCompanion.insert(
                id: id,
                uid: uid,
                medicationId: medicationId,
                initialQuantity: initialQuantity,
                currentQuantity: currentQuantity,
                unitsPerDose: unitsPerDose,
                lowStockThreshold: lowStockThreshold,
                unitLabel: unitLabel,
                purchaseDate: purchaseDate,
                expiryDate: expiryDate,
                pharmacyNotes: pharmacyNotes,
                lastRefilledAt: lastRefilledAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MedicationInventoryTable,
                    MedicationInventoryData
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MedicationInventoryTable,
                    MedicationInventoryData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicationInventoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationInventoryTable,
      MedicationInventoryData,
      $$MedicationInventoryTableFilterComposer,
      $$MedicationInventoryTableOrderingComposer,
      $$MedicationInventoryTableAnnotationComposer,
      $$MedicationInventoryTableCreateCompanionBuilder,
      $$MedicationInventoryTableUpdateCompanionBuilder,
      (
        MedicationInventoryData,
        BaseReferences<
          _$AppDatabase,
          $MedicationInventoryTable,
          MedicationInventoryData
        >,
      ),
      MedicationInventoryData,
      PrefetchHooks Function()
    >;
typedef $$RefillEventsTableCreateCompanionBuilder =
    RefillEventsCompanion Function({
      required String id,
      required String uid,
      required String medicationId,
      required double quantityAdded,
      Value<String?> notes,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$RefillEventsTableUpdateCompanionBuilder =
    RefillEventsCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> medicationId,
      Value<double> quantityAdded,
      Value<String?> notes,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

class $$RefillEventsTableFilterComposer
    extends Composer<_$AppDatabase, $RefillEventsTable> {
  $$RefillEventsTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantityAdded => $composableBuilder(
    column: $table.quantityAdded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RefillEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $RefillEventsTable> {
  $$RefillEventsTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantityAdded => $composableBuilder(
    column: $table.quantityAdded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RefillEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RefillEventsTable> {
  $$RefillEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get medicationId => $composableBuilder(
    column: $table.medicationId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantityAdded => $composableBuilder(
    column: $table.quantityAdded,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );
}

class $$RefillEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RefillEventsTable,
          RefillEvent,
          $$RefillEventsTableFilterComposer,
          $$RefillEventsTableOrderingComposer,
          $$RefillEventsTableAnnotationComposer,
          $$RefillEventsTableCreateCompanionBuilder,
          $$RefillEventsTableUpdateCompanionBuilder,
          (
            RefillEvent,
            BaseReferences<_$AppDatabase, $RefillEventsTable, RefillEvent>,
          ),
          RefillEvent,
          PrefetchHooks Function()
        > {
  $$RefillEventsTableTableManager(_$AppDatabase db, $RefillEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RefillEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RefillEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RefillEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> medicationId = const Value.absent(),
                Value<double> quantityAdded = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RefillEventsCompanion(
                id: id,
                uid: uid,
                medicationId: medicationId,
                quantityAdded: quantityAdded,
                notes: notes,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String medicationId,
                required double quantityAdded,
                Value<String?> notes = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => RefillEventsCompanion.insert(
                id: id,
                uid: uid,
                medicationId: medicationId,
                quantityAdded: quantityAdded,
                notes: notes,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RefillEventsTable, RefillEvent>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RefillEventsTable,
                    RefillEvent
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RefillEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RefillEventsTable,
      RefillEvent,
      $$RefillEventsTableFilterComposer,
      $$RefillEventsTableOrderingComposer,
      $$RefillEventsTableAnnotationComposer,
      $$RefillEventsTableCreateCompanionBuilder,
      $$RefillEventsTableUpdateCompanionBuilder,
      (
        RefillEvent,
        BaseReferences<_$AppDatabase, $RefillEventsTable, RefillEvent>,
      ),
      RefillEvent,
      PrefetchHooks Function()
    >;
typedef $$CaregiverAccessTableCreateCompanionBuilder =
    CaregiverAccessCompanion Function({
      required String id,
      required String uid,
      required String caregiverEmail,
      Value<String?> caregiverName,
      Value<String?> relationship,
      Value<String?> caregiverUid,
      Value<String> status,
      Value<String> permissionsJson,
      Value<DateTime?> approvedAt,
      Value<DateTime?> revokedAt,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$CaregiverAccessTableUpdateCompanionBuilder =
    CaregiverAccessCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> caregiverEmail,
      Value<String?> caregiverName,
      Value<String?> relationship,
      Value<String?> caregiverUid,
      Value<String> status,
      Value<String> permissionsJson,
      Value<DateTime?> approvedAt,
      Value<DateTime?> revokedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CaregiverAccessTableFilterComposer
    extends Composer<_$AppDatabase, $CaregiverAccessTable> {
  $$CaregiverAccessTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caregiverEmail => $composableBuilder(
    column: $table.caregiverEmail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caregiverName => $composableBuilder(
    column: $table.caregiverName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caregiverUid => $composableBuilder(
    column: $table.caregiverUid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get revokedAt => $composableBuilder(
    column: $table.revokedAt,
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
}

class $$CaregiverAccessTableOrderingComposer
    extends Composer<_$AppDatabase, $CaregiverAccessTable> {
  $$CaregiverAccessTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caregiverEmail => $composableBuilder(
    column: $table.caregiverEmail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caregiverName => $composableBuilder(
    column: $table.caregiverName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caregiverUid => $composableBuilder(
    column: $table.caregiverUid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get revokedAt => $composableBuilder(
    column: $table.revokedAt,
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
}

class $$CaregiverAccessTableAnnotationComposer
    extends Composer<_$AppDatabase, $CaregiverAccessTable> {
  $$CaregiverAccessTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get caregiverEmail => $composableBuilder(
    column: $table.caregiverEmail,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caregiverName => $composableBuilder(
    column: $table.caregiverName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get relationship => $composableBuilder(
    column: $table.relationship,
    builder: (column) => column,
  );

  GeneratedColumn<String> get caregiverUid => $composableBuilder(
    column: $table.caregiverUid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get permissionsJson => $composableBuilder(
    column: $table.permissionsJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get approvedAt => $composableBuilder(
    column: $table.approvedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get revokedAt =>
      $composableBuilder(column: $table.revokedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CaregiverAccessTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CaregiverAccessTable,
          CaregiverAccessData,
          $$CaregiverAccessTableFilterComposer,
          $$CaregiverAccessTableOrderingComposer,
          $$CaregiverAccessTableAnnotationComposer,
          $$CaregiverAccessTableCreateCompanionBuilder,
          $$CaregiverAccessTableUpdateCompanionBuilder,
          (
            CaregiverAccessData,
            BaseReferences<
              _$AppDatabase,
              $CaregiverAccessTable,
              CaregiverAccessData
            >,
          ),
          CaregiverAccessData,
          PrefetchHooks Function()
        > {
  $$CaregiverAccessTableTableManager(
    _$AppDatabase db,
    $CaregiverAccessTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CaregiverAccessTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CaregiverAccessTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CaregiverAccessTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> caregiverEmail = const Value.absent(),
                Value<String?> caregiverName = const Value.absent(),
                Value<String?> relationship = const Value.absent(),
                Value<String?> caregiverUid = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> permissionsJson = const Value.absent(),
                Value<DateTime?> approvedAt = const Value.absent(),
                Value<DateTime?> revokedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CaregiverAccessCompanion(
                id: id,
                uid: uid,
                caregiverEmail: caregiverEmail,
                caregiverName: caregiverName,
                relationship: relationship,
                caregiverUid: caregiverUid,
                status: status,
                permissionsJson: permissionsJson,
                approvedAt: approvedAt,
                revokedAt: revokedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String caregiverEmail,
                Value<String?> caregiverName = const Value.absent(),
                Value<String?> relationship = const Value.absent(),
                Value<String?> caregiverUid = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> permissionsJson = const Value.absent(),
                Value<DateTime?> approvedAt = const Value.absent(),
                Value<DateTime?> revokedAt = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => CaregiverAccessCompanion.insert(
                id: id,
                uid: uid,
                caregiverEmail: caregiverEmail,
                caregiverName: caregiverName,
                relationship: relationship,
                caregiverUid: caregiverUid,
                status: status,
                permissionsJson: permissionsJson,
                approvedAt: approvedAt,
                revokedAt: revokedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CaregiverAccessTable, CaregiverAccessData>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $CaregiverAccessTable,
                    CaregiverAccessData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CaregiverAccessTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CaregiverAccessTable,
      CaregiverAccessData,
      $$CaregiverAccessTableFilterComposer,
      $$CaregiverAccessTableOrderingComposer,
      $$CaregiverAccessTableAnnotationComposer,
      $$CaregiverAccessTableCreateCompanionBuilder,
      $$CaregiverAccessTableUpdateCompanionBuilder,
      (
        CaregiverAccessData,
        BaseReferences<
          _$AppDatabase,
          $CaregiverAccessTable,
          CaregiverAccessData
        >,
      ),
      CaregiverAccessData,
      PrefetchHooks Function()
    >;
typedef $$AppNotificationsTableCreateCompanionBuilder =
    AppNotificationsCompanion Function({
      required String id,
      required String uid,
      required String category,
      required String title,
      required String body,
      Value<String?> relatedEntityId,
      Value<bool> isRead,
      required DateTime createdAtUtc,
      Value<int> rowid,
    });
typedef $$AppNotificationsTableUpdateCompanionBuilder =
    AppNotificationsCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> category,
      Value<String> title,
      Value<String> body,
      Value<String?> relatedEntityId,
      Value<bool> isRead,
      Value<DateTime> createdAtUtc,
      Value<int> rowid,
    });

class $$AppNotificationsTableFilterComposer
    extends Composer<_$AppDatabase, $AppNotificationsTable> {
  $$AppNotificationsTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppNotificationsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppNotificationsTable> {
  $$AppNotificationsTableOrderingComposer({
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

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRead => $composableBuilder(
    column: $table.isRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppNotificationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppNotificationsTable> {
  $$AppNotificationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get relatedEntityId => $composableBuilder(
    column: $table.relatedEntityId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );
}

class $$AppNotificationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppNotificationsTable,
          AppNotification,
          $$AppNotificationsTableFilterComposer,
          $$AppNotificationsTableOrderingComposer,
          $$AppNotificationsTableAnnotationComposer,
          $$AppNotificationsTableCreateCompanionBuilder,
          $$AppNotificationsTableUpdateCompanionBuilder,
          (
            AppNotification,
            BaseReferences<
              _$AppDatabase,
              $AppNotificationsTable,
              AppNotification
            >,
          ),
          AppNotification,
          PrefetchHooks Function()
        > {
  $$AppNotificationsTableTableManager(
    _$AppDatabase db,
    $AppNotificationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppNotificationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppNotificationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppNotificationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String?> relatedEntityId = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppNotificationsCompanion(
                id: id,
                uid: uid,
                category: category,
                title: title,
                body: body,
                relatedEntityId: relatedEntityId,
                isRead: isRead,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String category,
                required String title,
                required String body,
                Value<String?> relatedEntityId = const Value.absent(),
                Value<bool> isRead = const Value.absent(),
                required DateTime createdAtUtc,
                Value<int> rowid = const Value.absent(),
              }) => AppNotificationsCompanion.insert(
                id: id,
                uid: uid,
                category: category,
                title: title,
                body: body,
                relatedEntityId: relatedEntityId,
                isRead: isRead,
                createdAtUtc: createdAtUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppNotificationsTable, AppNotification>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $AppNotificationsTable,
                    AppNotification
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppNotificationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppNotificationsTable,
      AppNotification,
      $$AppNotificationsTableFilterComposer,
      $$AppNotificationsTableOrderingComposer,
      $$AppNotificationsTableAnnotationComposer,
      $$AppNotificationsTableCreateCompanionBuilder,
      $$AppNotificationsTableUpdateCompanionBuilder,
      (
        AppNotification,
        BaseReferences<_$AppDatabase, $AppNotificationsTable, AppNotification>,
      ),
      AppNotification,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueTableCreateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> localSeq,
      required String idempotencyKey,
      required String uid,
      required String entityType,
      required String entityId,
      required String operation,
      required String payloadJson,
      Value<String> status,
      Value<int> retryCount,
      Value<String?> lastError,
      required DateTime clientUpdatedAtUtc,
      Value<DateTime?> nextAttemptAtUtc,
      required DateTime createdAtUtc,
    });
typedef $$SyncQueueTableUpdateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> localSeq,
      Value<String> idempotencyKey,
      Value<String> uid,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> operation,
      Value<String> payloadJson,
      Value<String> status,
      Value<int> retryCount,
      Value<String?> lastError,
      Value<DateTime> clientUpdatedAtUtc,
      Value<DateTime?> nextAttemptAtUtc,
      Value<DateTime> createdAtUtc,
    });

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get clientUpdatedAtUtc => $composableBuilder(
    column: $table.clientUpdatedAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAtUtc => $composableBuilder(
    column: $table.nextAttemptAtUtc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get operation => $composableBuilder(
    column: $table.operation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get clientUpdatedAtUtc => $composableBuilder(
    column: $table.clientUpdatedAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAtUtc => $composableBuilder(
    column: $table.nextAttemptAtUtc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);

  GeneratedColumn<String> get idempotencyKey => $composableBuilder(
    column: $table.idempotencyKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get operation =>
      $composableBuilder(column: $table.operation, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get retryCount => $composableBuilder(
    column: $table.retryCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get clientUpdatedAtUtc => $composableBuilder(
    column: $table.clientUpdatedAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextAttemptAtUtc => $composableBuilder(
    column: $table.nextAttemptAtUtc,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAtUtc => $composableBuilder(
    column: $table.createdAtUtc,
    builder: (column) => column,
  );
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueData,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueData,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
          ),
          SyncQueueData,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> localSeq = const Value.absent(),
                Value<String> idempotencyKey = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> operation = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> clientUpdatedAtUtc = const Value.absent(),
                Value<DateTime?> nextAttemptAtUtc = const Value.absent(),
                Value<DateTime> createdAtUtc = const Value.absent(),
              }) => SyncQueueCompanion(
                localSeq: localSeq,
                idempotencyKey: idempotencyKey,
                uid: uid,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                status: status,
                retryCount: retryCount,
                lastError: lastError,
                clientUpdatedAtUtc: clientUpdatedAtUtc,
                nextAttemptAtUtc: nextAttemptAtUtc,
                createdAtUtc: createdAtUtc,
              ),
          createCompanionCallback:
              ({
                Value<int> localSeq = const Value.absent(),
                required String idempotencyKey,
                required String uid,
                required String entityType,
                required String entityId,
                required String operation,
                required String payloadJson,
                Value<String> status = const Value.absent(),
                Value<int> retryCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime clientUpdatedAtUtc,
                Value<DateTime?> nextAttemptAtUtc = const Value.absent(),
                required DateTime createdAtUtc,
              }) => SyncQueueCompanion.insert(
                localSeq: localSeq,
                idempotencyKey: idempotencyKey,
                uid: uid,
                entityType: entityType,
                entityId: entityId,
                operation: operation,
                payloadJson: payloadJson,
                status: status,
                retryCount: retryCount,
                lastError: lastError,
                clientUpdatedAtUtc: clientUpdatedAtUtc,
                nextAttemptAtUtc: nextAttemptAtUtc,
                createdAtUtc: createdAtUtc,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncQueueTable, SyncQueueData>(table),
                  BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>(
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

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueData,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueData,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
      ),
      SyncQueueData,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableCreateCompanionBuilder =
    AuditLogsCompanion Function({
      required String id,
      required String uid,
      required String category,
      required String action,
      Value<String?> detail,
      required DateTime timestampUtc,
      Value<int> rowid,
    });
typedef $$AuditLogsTableUpdateCompanionBuilder =
    AuditLogsCompanion Function({
      Value<String> id,
      Value<String> uid,
      Value<String> category,
      Value<String> action,
      Value<String?> detail,
      Value<DateTime> timestampUtc,
      Value<int> rowid,
    });

class $$AuditLogsTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTable> {
  $$AuditLogsTableFilterComposer({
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

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => ColumnFilters(column),
  );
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
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => ColumnOrderings(column),
  );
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
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<DateTime> get timestampUtc => $composableBuilder(
    column: $table.timestampUtc,
    builder: (column) => column,
  );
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
          (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
          AuditLog,
          PrefetchHooks Function()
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
                Value<String> id = const Value.absent(),
                Value<String> uid = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<DateTime> timestampUtc = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion(
                id: id,
                uid: uid,
                category: category,
                action: action,
                detail: detail,
                timestampUtc: timestampUtc,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String uid,
                required String category,
                required String action,
                Value<String?> detail = const Value.absent(),
                required DateTime timestampUtc,
                Value<int> rowid = const Value.absent(),
              }) => AuditLogsCompanion.insert(
                id: id,
                uid: uid,
                category: category,
                action: action,
                detail: detail,
                timestampUtc: timestampUtc,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditLogsTable, AuditLog>(table),
                  BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>(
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
      (AuditLog, BaseReferences<_$AppDatabase, $AuditLogsTable, AuditLog>),
      AuditLog,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$UserSettingsTableTableManager get userSettings =>
      $$UserSettingsTableTableManager(_db, _db.userSettings);
  $$HealthConditionsTableTableManager get healthConditions =>
      $$HealthConditionsTableTableManager(_db, _db.healthConditions);
  $$AllergiesTableTableManager get allergies =>
      $$AllergiesTableTableManager(_db, _db.allergies);
  $$VitalRecordsTableTableManager get vitalRecords =>
      $$VitalRecordsTableTableManager(_db, _db.vitalRecords);
  $$MedicationsTableTableManager get medications =>
      $$MedicationsTableTableManager(_db, _db.medications);
  $$ReminderSchedulesTableTableManager get reminderSchedules =>
      $$ReminderSchedulesTableTableManager(_db, _db.reminderSchedules);
  $$VoiceRemindersTableTableManager get voiceReminders =>
      $$VoiceRemindersTableTableManager(_db, _db.voiceReminders);
  $$ReminderAttemptsTableTableManager get reminderAttempts =>
      $$ReminderAttemptsTableTableManager(_db, _db.reminderAttempts);
  $$DoseLogsTableTableManager get doseLogs =>
      $$DoseLogsTableTableManager(_db, _db.doseLogs);
  $$MedicationInventoryTableTableManager get medicationInventory =>
      $$MedicationInventoryTableTableManager(_db, _db.medicationInventory);
  $$RefillEventsTableTableManager get refillEvents =>
      $$RefillEventsTableTableManager(_db, _db.refillEvents);
  $$CaregiverAccessTableTableManager get caregiverAccess =>
      $$CaregiverAccessTableTableManager(_db, _db.caregiverAccess);
  $$AppNotificationsTableTableManager get appNotifications =>
      $$AppNotificationsTableTableManager(_db, _db.appNotifications);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
  $$AuditLogsTableTableManager get auditLogs =>
      $$AuditLogsTableTableManager(_db, _db.auditLogs);
}
