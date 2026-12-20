// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RegionsTable extends Regions with TableInfo<$RegionsTable, RegionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Province, String> province =
      GeneratedColumn<String>(
        'province',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Province>($RegionsTable.$converterprovince);
  static const VerificationMeta _urduNameMeta = const VerificationMeta(
    'urduName',
  );
  @override
  late final GeneratedColumn<String> urduName = GeneratedColumn<String>(
    'urdu_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _englishNameMeta = const VerificationMeta(
    'englishName',
  );
  @override
  late final GeneratedColumn<String> englishName = GeneratedColumn<String>(
    'english_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    province,
    urduName,
    englishName,
    lat,
    lng,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'regions';
  @override
  VerificationContext validateIntegrity(
    Insertable<RegionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('urdu_name')) {
      context.handle(
        _urduNameMeta,
        urduName.isAcceptableOrUnknown(data['urdu_name']!, _urduNameMeta),
      );
    } else if (isInserting) {
      context.missing(_urduNameMeta);
    }
    if (data.containsKey('english_name')) {
      context.handle(
        _englishNameMeta,
        englishName.isAcceptableOrUnknown(
          data['english_name']!,
          _englishNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_englishNameMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    } else if (isInserting) {
      context.missing(_lngMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RegionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RegionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      province: $RegionsTable.$converterprovince.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}province'],
        )!,
      ),
      urduName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}urdu_name'],
      )!,
      englishName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}english_name'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
    );
  }

  @override
  $RegionsTable createAlias(String alias) {
    return $RegionsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Province, String, String> $converterprovince =
      const EnumNameConverter<Province>(Province.values);
}

class RegionRow extends DataClass implements Insertable<RegionRow> {
  final String id;
  final Province province;
  final String urduName;
  final String englishName;
  final double lat;
  final double lng;
  const RegionRow({
    required this.id,
    required this.province,
    required this.urduName,
    required this.englishName,
    required this.lat,
    required this.lng,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['province'] = Variable<String>(
        $RegionsTable.$converterprovince.toSql(province),
      );
    }
    map['urdu_name'] = Variable<String>(urduName);
    map['english_name'] = Variable<String>(englishName);
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    return map;
  }

  RegionsCompanion toCompanion(bool nullToAbsent) {
    return RegionsCompanion(
      id: Value(id),
      province: Value(province),
      urduName: Value(urduName),
      englishName: Value(englishName),
      lat: Value(lat),
      lng: Value(lng),
    );
  }

  factory RegionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RegionRow(
      id: serializer.fromJson<String>(json['id']),
      province: $RegionsTable.$converterprovince.fromJson(
        serializer.fromJson<String>(json['province']),
      ),
      urduName: serializer.fromJson<String>(json['urduName']),
      englishName: serializer.fromJson<String>(json['englishName']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'province': serializer.toJson<String>(
        $RegionsTable.$converterprovince.toJson(province),
      ),
      'urduName': serializer.toJson<String>(urduName),
      'englishName': serializer.toJson<String>(englishName),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
    };
  }

  RegionRow copyWith({
    String? id,
    Province? province,
    String? urduName,
    String? englishName,
    double? lat,
    double? lng,
  }) => RegionRow(
    id: id ?? this.id,
    province: province ?? this.province,
    urduName: urduName ?? this.urduName,
    englishName: englishName ?? this.englishName,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
  );
  RegionRow copyWithCompanion(RegionsCompanion data) {
    return RegionRow(
      id: data.id.present ? data.id.value : this.id,
      province: data.province.present ? data.province.value : this.province,
      urduName: data.urduName.present ? data.urduName.value : this.urduName,
      englishName: data.englishName.present
          ? data.englishName.value
          : this.englishName,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RegionRow(')
          ..write('id: $id, ')
          ..write('province: $province, ')
          ..write('urduName: $urduName, ')
          ..write('englishName: $englishName, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, province, urduName, englishName, lat, lng);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RegionRow &&
          other.id == this.id &&
          other.province == this.province &&
          other.urduName == this.urduName &&
          other.englishName == this.englishName &&
          other.lat == this.lat &&
          other.lng == this.lng);
}

class RegionsCompanion extends UpdateCompanion<RegionRow> {
  final Value<String> id;
  final Value<Province> province;
  final Value<String> urduName;
  final Value<String> englishName;
  final Value<double> lat;
  final Value<double> lng;
  final Value<int> rowid;
  const RegionsCompanion({
    this.id = const Value.absent(),
    this.province = const Value.absent(),
    this.urduName = const Value.absent(),
    this.englishName = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RegionsCompanion.insert({
    required String id,
    required Province province,
    required String urduName,
    required String englishName,
    required double lat,
    required double lng,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       province = Value(province),
       urduName = Value(urduName),
       englishName = Value(englishName),
       lat = Value(lat),
       lng = Value(lng);
  static Insertable<RegionRow> custom({
    Expression<String>? id,
    Expression<String>? province,
    Expression<String>? urduName,
    Expression<String>? englishName,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (province != null) 'province': province,
      if (urduName != null) 'urdu_name': urduName,
      if (englishName != null) 'english_name': englishName,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RegionsCompanion copyWith({
    Value<String>? id,
    Value<Province>? province,
    Value<String>? urduName,
    Value<String>? englishName,
    Value<double>? lat,
    Value<double>? lng,
    Value<int>? rowid,
  }) {
    return RegionsCompanion(
      id: id ?? this.id,
      province: province ?? this.province,
      urduName: urduName ?? this.urduName,
      englishName: englishName ?? this.englishName,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (province.present) {
      map['province'] = Variable<String>(
        $RegionsTable.$converterprovince.toSql(province.value),
      );
    }
    if (urduName.present) {
      map['urdu_name'] = Variable<String>(urduName.value);
    }
    if (englishName.present) {
      map['english_name'] = Variable<String>(englishName.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegionsCompanion(')
          ..write('id: $id, ')
          ..write('province: $province, ')
          ..write('urduName: $urduName, ')
          ..write('englishName: $englishName, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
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
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pending.name),
      ).withConverter<SyncStatus>($UserProfilesTable.$convertersyncStatus);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _uidMeta = const VerificationMeta('uid');
  @override
  late final GeneratedColumn<String> uid = GeneratedColumn<String>(
    'uid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _regionIdMeta = const VerificationMeta(
    'regionId',
  );
  @override
  late final GeneratedColumn<String> regionId = GeneratedColumn<String>(
    'region_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES regions (id)',
    ),
  );
  static const VerificationMeta _isAnonymousMeta = const VerificationMeta(
    'isAnonymous',
  );
  @override
  late final GeneratedColumn<bool> isAnonymous = GeneratedColumn<bool>(
    'is_anonymous',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_anonymous" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _darkModeEnabledMeta = const VerificationMeta(
    'darkModeEnabled',
  );
  @override
  late final GeneratedColumn<bool> darkModeEnabled = GeneratedColumn<bool>(
    'dark_mode_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("dark_mode_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    syncStatus,
    id,
    uid,
    lat,
    lng,
    regionId,
    isAnonymous,
    notificationsEnabled,
    darkModeEnabled,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uid')) {
      context.handle(
        _uidMeta,
        uid.isAcceptableOrUnknown(data['uid']!, _uidMeta),
      );
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    }
    if (data.containsKey('region_id')) {
      context.handle(
        _regionIdMeta,
        regionId.isAcceptableOrUnknown(data['region_id']!, _regionIdMeta),
      );
    }
    if (data.containsKey('is_anonymous')) {
      context.handle(
        _isAnonymousMeta,
        isAnonymous.isAcceptableOrUnknown(
          data['is_anonymous']!,
          _isAnonymousMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('dark_mode_enabled')) {
      context.handle(
        _darkModeEnabledMeta,
        darkModeEnabled.isAcceptableOrUnknown(
          data['dark_mode_enabled']!,
          _darkModeEnabledMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: $UserProfilesTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uid'],
      ),
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      ),
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      ),
      regionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}region_id'],
      ),
      isAnonymous: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_anonymous'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      darkModeEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}dark_mode_enabled'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class UserProfileRow extends DataClass implements Insertable<UserProfileRow> {
  final DateTime updatedAt;
  final SyncStatus syncStatus;
  final int id;
  final String? uid;
  final double? lat;
  final double? lng;

  /// The picked place, or the one nearest to the GPS position.
  final String? regionId;
  final bool isAnonymous;
  final bool notificationsEnabled;
  final bool darkModeEnabled;
  const UserProfileRow({
    required this.updatedAt,
    required this.syncStatus,
    required this.id,
    this.uid,
    this.lat,
    this.lng,
    this.regionId,
    required this.isAnonymous,
    required this.notificationsEnabled,
    required this.darkModeEnabled,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<DateTime>(updatedAt);
    {
      map['sync_status'] = Variable<String>(
        $UserProfilesTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || uid != null) {
      map['uid'] = Variable<String>(uid);
    }
    if (!nullToAbsent || lat != null) {
      map['lat'] = Variable<double>(lat);
    }
    if (!nullToAbsent || lng != null) {
      map['lng'] = Variable<double>(lng);
    }
    if (!nullToAbsent || regionId != null) {
      map['region_id'] = Variable<String>(regionId);
    }
    map['is_anonymous'] = Variable<bool>(isAnonymous);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['dark_mode_enabled'] = Variable<bool>(darkModeEnabled);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      id: Value(id),
      uid: uid == null && nullToAbsent ? const Value.absent() : Value(uid),
      lat: lat == null && nullToAbsent ? const Value.absent() : Value(lat),
      lng: lng == null && nullToAbsent ? const Value.absent() : Value(lng),
      regionId: regionId == null && nullToAbsent
          ? const Value.absent()
          : Value(regionId),
      isAnonymous: Value(isAnonymous),
      notificationsEnabled: Value(notificationsEnabled),
      darkModeEnabled: Value(darkModeEnabled),
    );
  }

  factory UserProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileRow(
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: $UserProfilesTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      id: serializer.fromJson<int>(json['id']),
      uid: serializer.fromJson<String?>(json['uid']),
      lat: serializer.fromJson<double?>(json['lat']),
      lng: serializer.fromJson<double?>(json['lng']),
      regionId: serializer.fromJson<String?>(json['regionId']),
      isAnonymous: serializer.fromJson<bool>(json['isAnonymous']),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      darkModeEnabled: serializer.fromJson<bool>(json['darkModeEnabled']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(
        $UserProfilesTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'id': serializer.toJson<int>(id),
      'uid': serializer.toJson<String?>(uid),
      'lat': serializer.toJson<double?>(lat),
      'lng': serializer.toJson<double?>(lng),
      'regionId': serializer.toJson<String?>(regionId),
      'isAnonymous': serializer.toJson<bool>(isAnonymous),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'darkModeEnabled': serializer.toJson<bool>(darkModeEnabled),
    };
  }

  UserProfileRow copyWith({
    DateTime? updatedAt,
    SyncStatus? syncStatus,
    int? id,
    Value<String?> uid = const Value.absent(),
    Value<double?> lat = const Value.absent(),
    Value<double?> lng = const Value.absent(),
    Value<String?> regionId = const Value.absent(),
    bool? isAnonymous,
    bool? notificationsEnabled,
    bool? darkModeEnabled,
  }) => UserProfileRow(
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    id: id ?? this.id,
    uid: uid.present ? uid.value : this.uid,
    lat: lat.present ? lat.value : this.lat,
    lng: lng.present ? lng.value : this.lng,
    regionId: regionId.present ? regionId.value : this.regionId,
    isAnonymous: isAnonymous ?? this.isAnonymous,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
  );
  UserProfileRow copyWithCompanion(UserProfilesCompanion data) {
    return UserProfileRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      id: data.id.present ? data.id.value : this.id,
      uid: data.uid.present ? data.uid.value : this.uid,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      regionId: data.regionId.present ? data.regionId.value : this.regionId,
      isAnonymous: data.isAnonymous.present
          ? data.isAnonymous.value
          : this.isAnonymous,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      darkModeEnabled: data.darkModeEnabled.present
          ? data.darkModeEnabled.value
          : this.darkModeEnabled,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('regionId: $regionId, ')
          ..write('isAnonymous: $isAnonymous, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('darkModeEnabled: $darkModeEnabled')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    syncStatus,
    id,
    uid,
    lat,
    lng,
    regionId,
    isAnonymous,
    notificationsEnabled,
    darkModeEnabled,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileRow &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.id == this.id &&
          other.uid == this.uid &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.regionId == this.regionId &&
          other.isAnonymous == this.isAnonymous &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.darkModeEnabled == this.darkModeEnabled);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfileRow> {
  final Value<DateTime> updatedAt;
  final Value<SyncStatus> syncStatus;
  final Value<int> id;
  final Value<String?> uid;
  final Value<double?> lat;
  final Value<double?> lng;
  final Value<String?> regionId;
  final Value<bool> isAnonymous;
  final Value<bool> notificationsEnabled;
  final Value<bool> darkModeEnabled;
  const UserProfilesCompanion({
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.regionId = const Value.absent(),
    this.isAnonymous = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.darkModeEnabled = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    this.id = const Value.absent(),
    this.uid = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.regionId = const Value.absent(),
    this.isAnonymous = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.darkModeEnabled = const Value.absent(),
  }) : updatedAt = Value(updatedAt);
  static Insertable<UserProfileRow> custom({
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<int>? id,
    Expression<String>? uid,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<String>? regionId,
    Expression<bool>? isAnonymous,
    Expression<bool>? notificationsEnabled,
    Expression<bool>? darkModeEnabled,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (id != null) 'id': id,
      if (uid != null) 'uid': uid,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (regionId != null) 'region_id': regionId,
      if (isAnonymous != null) 'is_anonymous': isAnonymous,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (darkModeEnabled != null) 'dark_mode_enabled': darkModeEnabled,
    });
  }

  UserProfilesCompanion copyWith({
    Value<DateTime>? updatedAt,
    Value<SyncStatus>? syncStatus,
    Value<int>? id,
    Value<String?>? uid,
    Value<double?>? lat,
    Value<double?>? lng,
    Value<String?>? regionId,
    Value<bool>? isAnonymous,
    Value<bool>? notificationsEnabled,
    Value<bool>? darkModeEnabled,
  }) {
    return UserProfilesCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      id: id ?? this.id,
      uid: uid ?? this.uid,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      regionId: regionId ?? this.regionId,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $UserProfilesTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uid.present) {
      map['uid'] = Variable<String>(uid.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (regionId.present) {
      map['region_id'] = Variable<String>(regionId.value);
    }
    if (isAnonymous.present) {
      map['is_anonymous'] = Variable<bool>(isAnonymous.value);
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (darkModeEnabled.present) {
      map['dark_mode_enabled'] = Variable<bool>(darkModeEnabled.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('id: $id, ')
          ..write('uid: $uid, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('regionId: $regionId, ')
          ..write('isAnonymous: $isAnonymous, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('darkModeEnabled: $darkModeEnabled')
          ..write(')'))
        .toString();
  }
}

class $CropsTable extends Crops with TableInfo<$CropsTable, CropRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropsTable(this.attachedDatabase, [this._alias]);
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
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pending.name),
      ).withConverter<SyncStatus>($CropsTable.$convertersyncStatus);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cropTypeMeta = const VerificationMeta(
    'cropType',
  );
  @override
  late final GeneratedColumn<String> cropType = GeneratedColumn<String>(
    'crop_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cropNameMeta = const VerificationMeta(
    'cropName',
  );
  @override
  late final GeneratedColumn<String> cropName = GeneratedColumn<String>(
    'crop_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sowingDateMeta = const VerificationMeta(
    'sowingDate',
  );
  @override
  late final GeneratedColumn<DateTime> sowingDate = GeneratedColumn<DateTime>(
    'sowing_date',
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
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    syncStatus,
    id,
    cropType,
    cropName,
    sowingDate,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crops';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('crop_type')) {
      context.handle(
        _cropTypeMeta,
        cropType.isAcceptableOrUnknown(data['crop_type']!, _cropTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cropTypeMeta);
    }
    if (data.containsKey('crop_name')) {
      context.handle(
        _cropNameMeta,
        cropName.isAcceptableOrUnknown(data['crop_name']!, _cropNameMeta),
      );
    }
    if (data.containsKey('sowing_date')) {
      context.handle(
        _sowingDateMeta,
        sowingDate.isAcceptableOrUnknown(data['sowing_date']!, _sowingDateMeta),
      );
    } else if (isInserting) {
      context.missing(_sowingDateMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CropRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: $CropsTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cropType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_type'],
      )!,
      cropName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_name'],
      ),
      sowingDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sowing_date'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $CropsTable createAlias(String alias) {
    return $CropsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class CropRow extends DataClass implements Insertable<CropRow> {
  final DateTime updatedAt;
  final SyncStatus syncStatus;
  final String id;
  final String cropType;
  final String? cropName;
  final DateTime sowingDate;

  /// Set instead of deleting the row, so the delete can be synced later.
  final DateTime? deletedAt;
  const CropRow({
    required this.updatedAt,
    required this.syncStatus,
    required this.id,
    required this.cropType,
    this.cropName,
    required this.sowingDate,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<DateTime>(updatedAt);
    {
      map['sync_status'] = Variable<String>(
        $CropsTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['id'] = Variable<String>(id);
    map['crop_type'] = Variable<String>(cropType);
    if (!nullToAbsent || cropName != null) {
      map['crop_name'] = Variable<String>(cropName);
    }
    map['sowing_date'] = Variable<DateTime>(sowingDate);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  CropsCompanion toCompanion(bool nullToAbsent) {
    return CropsCompanion(
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      id: Value(id),
      cropType: Value(cropType),
      cropName: cropName == null && nullToAbsent
          ? const Value.absent()
          : Value(cropName),
      sowingDate: Value(sowingDate),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory CropRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropRow(
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: $CropsTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      id: serializer.fromJson<String>(json['id']),
      cropType: serializer.fromJson<String>(json['cropType']),
      cropName: serializer.fromJson<String?>(json['cropName']),
      sowingDate: serializer.fromJson<DateTime>(json['sowingDate']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(
        $CropsTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'id': serializer.toJson<String>(id),
      'cropType': serializer.toJson<String>(cropType),
      'cropName': serializer.toJson<String?>(cropName),
      'sowingDate': serializer.toJson<DateTime>(sowingDate),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  CropRow copyWith({
    DateTime? updatedAt,
    SyncStatus? syncStatus,
    String? id,
    String? cropType,
    Value<String?> cropName = const Value.absent(),
    DateTime? sowingDate,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => CropRow(
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    id: id ?? this.id,
    cropType: cropType ?? this.cropType,
    cropName: cropName.present ? cropName.value : this.cropName,
    sowingDate: sowingDate ?? this.sowingDate,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  CropRow copyWithCompanion(CropsCompanion data) {
    return CropRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      id: data.id.present ? data.id.value : this.id,
      cropType: data.cropType.present ? data.cropType.value : this.cropType,
      cropName: data.cropName.present ? data.cropName.value : this.cropName,
      sowingDate: data.sowingDate.present
          ? data.sowingDate.value
          : this.sowingDate,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('id: $id, ')
          ..write('cropType: $cropType, ')
          ..write('cropName: $cropName, ')
          ..write('sowingDate: $sowingDate, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    syncStatus,
    id,
    cropType,
    cropName,
    sowingDate,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropRow &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.id == this.id &&
          other.cropType == this.cropType &&
          other.cropName == this.cropName &&
          other.sowingDate == this.sowingDate &&
          other.deletedAt == this.deletedAt);
}

class CropsCompanion extends UpdateCompanion<CropRow> {
  final Value<DateTime> updatedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> id;
  final Value<String> cropType;
  final Value<String?> cropName;
  final Value<DateTime> sowingDate;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const CropsCompanion({
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.id = const Value.absent(),
    this.cropType = const Value.absent(),
    this.cropName = const Value.absent(),
    this.sowingDate = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropsCompanion.insert({
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    required String id,
    required String cropType,
    this.cropName = const Value.absent(),
    required DateTime sowingDate,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : updatedAt = Value(updatedAt),
       id = Value(id),
       cropType = Value(cropType),
       sowingDate = Value(sowingDate);
  static Insertable<CropRow> custom({
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<String>? id,
    Expression<String>? cropType,
    Expression<String>? cropName,
    Expression<DateTime>? sowingDate,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (id != null) 'id': id,
      if (cropType != null) 'crop_type': cropType,
      if (cropName != null) 'crop_name': cropName,
      if (sowingDate != null) 'sowing_date': sowingDate,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropsCompanion copyWith({
    Value<DateTime>? updatedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? id,
    Value<String>? cropType,
    Value<String?>? cropName,
    Value<DateTime>? sowingDate,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return CropsCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      id: id ?? this.id,
      cropType: cropType ?? this.cropType,
      cropName: cropName ?? this.cropName,
      sowingDate: sowingDate ?? this.sowingDate,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $CropsTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cropType.present) {
      map['crop_type'] = Variable<String>(cropType.value);
    }
    if (cropName.present) {
      map['crop_name'] = Variable<String>(cropName.value);
    }
    if (sowingDate.present) {
      map['sowing_date'] = Variable<DateTime>(sowingDate.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropsCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('id: $id, ')
          ..write('cropType: $cropType, ')
          ..write('cropName: $cropName, ')
          ..write('sowingDate: $sowingDate, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CropLifecyclesTable extends CropLifecycles
    with TableInfo<$CropLifecyclesTable, CropLifecycleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropLifecyclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cropTypeMeta = const VerificationMeta(
    'cropType',
  );
  @override
  late final GeneratedColumn<String> cropType = GeneratedColumn<String>(
    'crop_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<GrowthStage, String> stage =
      GeneratedColumn<String>(
        'stage',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<GrowthStage>($CropLifecyclesTable.$converterstage);
  static const VerificationMeta _startDayMeta = const VerificationMeta(
    'startDay',
  );
  @override
  late final GeneratedColumn<int> startDay = GeneratedColumn<int>(
    'start_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDayMeta = const VerificationMeta('endDay');
  @override
  late final GeneratedColumn<int> endDay = GeneratedColumn<int>(
    'end_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [cropType, stage, startDay, endDay];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_lifecycle';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropLifecycleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('crop_type')) {
      context.handle(
        _cropTypeMeta,
        cropType.isAcceptableOrUnknown(data['crop_type']!, _cropTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cropTypeMeta);
    }
    if (data.containsKey('start_day')) {
      context.handle(
        _startDayMeta,
        startDay.isAcceptableOrUnknown(data['start_day']!, _startDayMeta),
      );
    } else if (isInserting) {
      context.missing(_startDayMeta);
    }
    if (data.containsKey('end_day')) {
      context.handle(
        _endDayMeta,
        endDay.isAcceptableOrUnknown(data['end_day']!, _endDayMeta),
      );
    } else if (isInserting) {
      context.missing(_endDayMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cropType, stage};
  @override
  CropLifecycleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropLifecycleRow(
      cropType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_type'],
      )!,
      stage: $CropLifecyclesTable.$converterstage.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}stage'],
        )!,
      ),
      startDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_day'],
      )!,
      endDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_day'],
      )!,
    );
  }

  @override
  $CropLifecyclesTable createAlias(String alias) {
    return $CropLifecyclesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<GrowthStage, String, String> $converterstage =
      const EnumNameConverter<GrowthStage>(GrowthStage.values);
}

class CropLifecycleRow extends DataClass
    implements Insertable<CropLifecycleRow> {
  final String cropType;
  final GrowthStage stage;
  final int startDay;
  final int endDay;
  const CropLifecycleRow({
    required this.cropType,
    required this.stage,
    required this.startDay,
    required this.endDay,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['crop_type'] = Variable<String>(cropType);
    {
      map['stage'] = Variable<String>(
        $CropLifecyclesTable.$converterstage.toSql(stage),
      );
    }
    map['start_day'] = Variable<int>(startDay);
    map['end_day'] = Variable<int>(endDay);
    return map;
  }

  CropLifecyclesCompanion toCompanion(bool nullToAbsent) {
    return CropLifecyclesCompanion(
      cropType: Value(cropType),
      stage: Value(stage),
      startDay: Value(startDay),
      endDay: Value(endDay),
    );
  }

  factory CropLifecycleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropLifecycleRow(
      cropType: serializer.fromJson<String>(json['cropType']),
      stage: $CropLifecyclesTable.$converterstage.fromJson(
        serializer.fromJson<String>(json['stage']),
      ),
      startDay: serializer.fromJson<int>(json['startDay']),
      endDay: serializer.fromJson<int>(json['endDay']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cropType': serializer.toJson<String>(cropType),
      'stage': serializer.toJson<String>(
        $CropLifecyclesTable.$converterstage.toJson(stage),
      ),
      'startDay': serializer.toJson<int>(startDay),
      'endDay': serializer.toJson<int>(endDay),
    };
  }

  CropLifecycleRow copyWith({
    String? cropType,
    GrowthStage? stage,
    int? startDay,
    int? endDay,
  }) => CropLifecycleRow(
    cropType: cropType ?? this.cropType,
    stage: stage ?? this.stage,
    startDay: startDay ?? this.startDay,
    endDay: endDay ?? this.endDay,
  );
  CropLifecycleRow copyWithCompanion(CropLifecyclesCompanion data) {
    return CropLifecycleRow(
      cropType: data.cropType.present ? data.cropType.value : this.cropType,
      stage: data.stage.present ? data.stage.value : this.stage,
      startDay: data.startDay.present ? data.startDay.value : this.startDay,
      endDay: data.endDay.present ? data.endDay.value : this.endDay,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropLifecycleRow(')
          ..write('cropType: $cropType, ')
          ..write('stage: $stage, ')
          ..write('startDay: $startDay, ')
          ..write('endDay: $endDay')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cropType, stage, startDay, endDay);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropLifecycleRow &&
          other.cropType == this.cropType &&
          other.stage == this.stage &&
          other.startDay == this.startDay &&
          other.endDay == this.endDay);
}

class CropLifecyclesCompanion extends UpdateCompanion<CropLifecycleRow> {
  final Value<String> cropType;
  final Value<GrowthStage> stage;
  final Value<int> startDay;
  final Value<int> endDay;
  final Value<int> rowid;
  const CropLifecyclesCompanion({
    this.cropType = const Value.absent(),
    this.stage = const Value.absent(),
    this.startDay = const Value.absent(),
    this.endDay = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropLifecyclesCompanion.insert({
    required String cropType,
    required GrowthStage stage,
    required int startDay,
    required int endDay,
    this.rowid = const Value.absent(),
  }) : cropType = Value(cropType),
       stage = Value(stage),
       startDay = Value(startDay),
       endDay = Value(endDay);
  static Insertable<CropLifecycleRow> custom({
    Expression<String>? cropType,
    Expression<String>? stage,
    Expression<int>? startDay,
    Expression<int>? endDay,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cropType != null) 'crop_type': cropType,
      if (stage != null) 'stage': stage,
      if (startDay != null) 'start_day': startDay,
      if (endDay != null) 'end_day': endDay,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropLifecyclesCompanion copyWith({
    Value<String>? cropType,
    Value<GrowthStage>? stage,
    Value<int>? startDay,
    Value<int>? endDay,
    Value<int>? rowid,
  }) {
    return CropLifecyclesCompanion(
      cropType: cropType ?? this.cropType,
      stage: stage ?? this.stage,
      startDay: startDay ?? this.startDay,
      endDay: endDay ?? this.endDay,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cropType.present) {
      map['crop_type'] = Variable<String>(cropType.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(
        $CropLifecyclesTable.$converterstage.toSql(stage.value),
      );
    }
    if (startDay.present) {
      map['start_day'] = Variable<int>(startDay.value);
    }
    if (endDay.present) {
      map['end_day'] = Variable<int>(endDay.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropLifecyclesCompanion(')
          ..write('cropType: $cropType, ')
          ..write('stage: $stage, ')
          ..write('startDay: $startDay, ')
          ..write('endDay: $endDay, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CropMilestonesTable extends CropMilestones
    with TableInfo<$CropMilestonesTable, CropMilestoneRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CropMilestonesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cropTypeMeta = const VerificationMeta(
    'cropType',
  );
  @override
  late final GeneratedColumn<String> cropType = GeneratedColumn<String>(
    'crop_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MilestoneKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MilestoneKind>($CropMilestonesTable.$converterkind);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<int> day = GeneratedColumn<int>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repeatEveryDaysMeta = const VerificationMeta(
    'repeatEveryDays',
  );
  @override
  late final GeneratedColumn<int> repeatEveryDays = GeneratedColumn<int>(
    'repeat_every_days',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [cropType, kind, day, repeatEveryDays];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'crop_milestones';
  @override
  VerificationContext validateIntegrity(
    Insertable<CropMilestoneRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('crop_type')) {
      context.handle(
        _cropTypeMeta,
        cropType.isAcceptableOrUnknown(data['crop_type']!, _cropTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_cropTypeMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('repeat_every_days')) {
      context.handle(
        _repeatEveryDaysMeta,
        repeatEveryDays.isAcceptableOrUnknown(
          data['repeat_every_days']!,
          _repeatEveryDaysMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cropType, kind};
  @override
  CropMilestoneRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CropMilestoneRow(
      cropType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_type'],
      )!,
      kind: $CropMilestonesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day'],
      )!,
      repeatEveryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_every_days'],
      ),
    );
  }

  @override
  $CropMilestonesTable createAlias(String alias) {
    return $CropMilestonesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MilestoneKind, String, String> $converterkind =
      const EnumNameConverter<MilestoneKind>(MilestoneKind.values);
}

class CropMilestoneRow extends DataClass
    implements Insertable<CropMilestoneRow> {
  final String cropType;
  final MilestoneKind kind;
  final int day;
  final int? repeatEveryDays;
  const CropMilestoneRow({
    required this.cropType,
    required this.kind,
    required this.day,
    this.repeatEveryDays,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['crop_type'] = Variable<String>(cropType);
    {
      map['kind'] = Variable<String>(
        $CropMilestonesTable.$converterkind.toSql(kind),
      );
    }
    map['day'] = Variable<int>(day);
    if (!nullToAbsent || repeatEveryDays != null) {
      map['repeat_every_days'] = Variable<int>(repeatEveryDays);
    }
    return map;
  }

  CropMilestonesCompanion toCompanion(bool nullToAbsent) {
    return CropMilestonesCompanion(
      cropType: Value(cropType),
      kind: Value(kind),
      day: Value(day),
      repeatEveryDays: repeatEveryDays == null && nullToAbsent
          ? const Value.absent()
          : Value(repeatEveryDays),
    );
  }

  factory CropMilestoneRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CropMilestoneRow(
      cropType: serializer.fromJson<String>(json['cropType']),
      kind: $CropMilestonesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      day: serializer.fromJson<int>(json['day']),
      repeatEveryDays: serializer.fromJson<int?>(json['repeatEveryDays']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'cropType': serializer.toJson<String>(cropType),
      'kind': serializer.toJson<String>(
        $CropMilestonesTable.$converterkind.toJson(kind),
      ),
      'day': serializer.toJson<int>(day),
      'repeatEveryDays': serializer.toJson<int?>(repeatEveryDays),
    };
  }

  CropMilestoneRow copyWith({
    String? cropType,
    MilestoneKind? kind,
    int? day,
    Value<int?> repeatEveryDays = const Value.absent(),
  }) => CropMilestoneRow(
    cropType: cropType ?? this.cropType,
    kind: kind ?? this.kind,
    day: day ?? this.day,
    repeatEveryDays: repeatEveryDays.present
        ? repeatEveryDays.value
        : this.repeatEveryDays,
  );
  CropMilestoneRow copyWithCompanion(CropMilestonesCompanion data) {
    return CropMilestoneRow(
      cropType: data.cropType.present ? data.cropType.value : this.cropType,
      kind: data.kind.present ? data.kind.value : this.kind,
      day: data.day.present ? data.day.value : this.day,
      repeatEveryDays: data.repeatEveryDays.present
          ? data.repeatEveryDays.value
          : this.repeatEveryDays,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CropMilestoneRow(')
          ..write('cropType: $cropType, ')
          ..write('kind: $kind, ')
          ..write('day: $day, ')
          ..write('repeatEveryDays: $repeatEveryDays')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(cropType, kind, day, repeatEveryDays);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CropMilestoneRow &&
          other.cropType == this.cropType &&
          other.kind == this.kind &&
          other.day == this.day &&
          other.repeatEveryDays == this.repeatEveryDays);
}

class CropMilestonesCompanion extends UpdateCompanion<CropMilestoneRow> {
  final Value<String> cropType;
  final Value<MilestoneKind> kind;
  final Value<int> day;
  final Value<int?> repeatEveryDays;
  final Value<int> rowid;
  const CropMilestonesCompanion({
    this.cropType = const Value.absent(),
    this.kind = const Value.absent(),
    this.day = const Value.absent(),
    this.repeatEveryDays = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CropMilestonesCompanion.insert({
    required String cropType,
    required MilestoneKind kind,
    required int day,
    this.repeatEveryDays = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : cropType = Value(cropType),
       kind = Value(kind),
       day = Value(day);
  static Insertable<CropMilestoneRow> custom({
    Expression<String>? cropType,
    Expression<String>? kind,
    Expression<int>? day,
    Expression<int>? repeatEveryDays,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cropType != null) 'crop_type': cropType,
      if (kind != null) 'kind': kind,
      if (day != null) 'day': day,
      if (repeatEveryDays != null) 'repeat_every_days': repeatEveryDays,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CropMilestonesCompanion copyWith({
    Value<String>? cropType,
    Value<MilestoneKind>? kind,
    Value<int>? day,
    Value<int?>? repeatEveryDays,
    Value<int>? rowid,
  }) {
    return CropMilestonesCompanion(
      cropType: cropType ?? this.cropType,
      kind: kind ?? this.kind,
      day: day ?? this.day,
      repeatEveryDays: repeatEveryDays ?? this.repeatEveryDays,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cropType.present) {
      map['crop_type'] = Variable<String>(cropType.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $CropMilestonesTable.$converterkind.toSql(kind.value),
      );
    }
    if (day.present) {
      map['day'] = Variable<int>(day.value);
    }
    if (repeatEveryDays.present) {
      map['repeat_every_days'] = Variable<int>(repeatEveryDays.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CropMilestonesCompanion(')
          ..write('cropType: $cropType, ')
          ..write('kind: $kind, ')
          ..write('day: $day, ')
          ..write('repeatEveryDays: $repeatEveryDays, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProblemLogsTable extends ProblemLogs
    with TableInfo<$ProblemLogsTable, ProblemLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProblemLogsTable(this.attachedDatabase, [this._alias]);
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
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pending.name),
      ).withConverter<SyncStatus>($ProblemLogsTable.$convertersyncStatus);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _cropIdMeta = const VerificationMeta('cropId');
  @override
  late final GeneratedColumn<String> cropId = GeneratedColumn<String>(
    'crop_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropTypeMeta = const VerificationMeta(
    'cropType',
  );
  @override
  late final GeneratedColumn<String> cropType = GeneratedColumn<String>(
    'crop_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cropNameMeta = const VerificationMeta(
    'cropName',
  );
  @override
  late final GeneratedColumn<String> cropName = GeneratedColumn<String>(
    'crop_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteUrlMeta = const VerificationMeta(
    'remoteUrl',
  );
  @override
  late final GeneratedColumn<String> remoteUrl = GeneratedColumn<String>(
    'remote_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weatherSnapshotMeta = const VerificationMeta(
    'weatherSnapshot',
  );
  @override
  late final GeneratedColumn<String> weatherSnapshot = GeneratedColumn<String>(
    'weather_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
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
  @override
  List<GeneratedColumn> get $columns => [
    updatedAt,
    syncStatus,
    id,
    category,
    cropId,
    cropType,
    cropName,
    note,
    photoPath,
    remoteUrl,
    weatherSnapshot,
    loggedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'problem_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProblemLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('crop_id')) {
      context.handle(
        _cropIdMeta,
        cropId.isAcceptableOrUnknown(data['crop_id']!, _cropIdMeta),
      );
    }
    if (data.containsKey('crop_type')) {
      context.handle(
        _cropTypeMeta,
        cropType.isAcceptableOrUnknown(data['crop_type']!, _cropTypeMeta),
      );
    }
    if (data.containsKey('crop_name')) {
      context.handle(
        _cropNameMeta,
        cropName.isAcceptableOrUnknown(data['crop_name']!, _cropNameMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('remote_url')) {
      context.handle(
        _remoteUrlMeta,
        remoteUrl.isAcceptableOrUnknown(data['remote_url']!, _remoteUrlMeta),
      );
    }
    if (data.containsKey('weather_snapshot')) {
      context.handle(
        _weatherSnapshotMeta,
        weatherSnapshot.isAcceptableOrUnknown(
          data['weather_snapshot']!,
          _weatherSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProblemLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProblemLogRow(
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      syncStatus: $ProblemLogsTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      cropId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_id'],
      ),
      cropType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_type'],
      ),
      cropName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}crop_name'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      remoteUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_url'],
      ),
      weatherSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weather_snapshot'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ProblemLogsTable createAlias(String alias) {
    return $ProblemLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class ProblemLogRow extends DataClass implements Insertable<ProblemLogRow> {
  final DateTime updatedAt;
  final SyncStatus syncStatus;
  final String id;
  final String category;
  final String? cropId;
  final String? cropType;
  final String? cropName;
  final String? note;
  final String? photoPath;
  final String? remoteUrl;

  /// JSON copy of the weather on the day of logging.
  final String? weatherSnapshot;
  final DateTime loggedAt;
  final DateTime? deletedAt;
  const ProblemLogRow({
    required this.updatedAt,
    required this.syncStatus,
    required this.id,
    required this.category,
    this.cropId,
    this.cropType,
    this.cropName,
    this.note,
    this.photoPath,
    this.remoteUrl,
    this.weatherSnapshot,
    required this.loggedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['updated_at'] = Variable<DateTime>(updatedAt);
    {
      map['sync_status'] = Variable<String>(
        $ProblemLogsTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    map['id'] = Variable<String>(id);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || cropId != null) {
      map['crop_id'] = Variable<String>(cropId);
    }
    if (!nullToAbsent || cropType != null) {
      map['crop_type'] = Variable<String>(cropType);
    }
    if (!nullToAbsent || cropName != null) {
      map['crop_name'] = Variable<String>(cropName);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    if (!nullToAbsent || remoteUrl != null) {
      map['remote_url'] = Variable<String>(remoteUrl);
    }
    if (!nullToAbsent || weatherSnapshot != null) {
      map['weather_snapshot'] = Variable<String>(weatherSnapshot);
    }
    map['logged_at'] = Variable<DateTime>(loggedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ProblemLogsCompanion toCompanion(bool nullToAbsent) {
    return ProblemLogsCompanion(
      updatedAt: Value(updatedAt),
      syncStatus: Value(syncStatus),
      id: Value(id),
      category: Value(category),
      cropId: cropId == null && nullToAbsent
          ? const Value.absent()
          : Value(cropId),
      cropType: cropType == null && nullToAbsent
          ? const Value.absent()
          : Value(cropType),
      cropName: cropName == null && nullToAbsent
          ? const Value.absent()
          : Value(cropName),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      remoteUrl: remoteUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteUrl),
      weatherSnapshot: weatherSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(weatherSnapshot),
      loggedAt: Value(loggedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ProblemLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProblemLogRow(
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      syncStatus: $ProblemLogsTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      id: serializer.fromJson<String>(json['id']),
      category: serializer.fromJson<String>(json['category']),
      cropId: serializer.fromJson<String?>(json['cropId']),
      cropType: serializer.fromJson<String?>(json['cropType']),
      cropName: serializer.fromJson<String?>(json['cropName']),
      note: serializer.fromJson<String?>(json['note']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      remoteUrl: serializer.fromJson<String?>(json['remoteUrl']),
      weatherSnapshot: serializer.fromJson<String?>(json['weatherSnapshot']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'syncStatus': serializer.toJson<String>(
        $ProblemLogsTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'id': serializer.toJson<String>(id),
      'category': serializer.toJson<String>(category),
      'cropId': serializer.toJson<String?>(cropId),
      'cropType': serializer.toJson<String?>(cropType),
      'cropName': serializer.toJson<String?>(cropName),
      'note': serializer.toJson<String?>(note),
      'photoPath': serializer.toJson<String?>(photoPath),
      'remoteUrl': serializer.toJson<String?>(remoteUrl),
      'weatherSnapshot': serializer.toJson<String?>(weatherSnapshot),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ProblemLogRow copyWith({
    DateTime? updatedAt,
    SyncStatus? syncStatus,
    String? id,
    String? category,
    Value<String?> cropId = const Value.absent(),
    Value<String?> cropType = const Value.absent(),
    Value<String?> cropName = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
    Value<String?> remoteUrl = const Value.absent(),
    Value<String?> weatherSnapshot = const Value.absent(),
    DateTime? loggedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ProblemLogRow(
    updatedAt: updatedAt ?? this.updatedAt,
    syncStatus: syncStatus ?? this.syncStatus,
    id: id ?? this.id,
    category: category ?? this.category,
    cropId: cropId.present ? cropId.value : this.cropId,
    cropType: cropType.present ? cropType.value : this.cropType,
    cropName: cropName.present ? cropName.value : this.cropName,
    note: note.present ? note.value : this.note,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    remoteUrl: remoteUrl.present ? remoteUrl.value : this.remoteUrl,
    weatherSnapshot: weatherSnapshot.present
        ? weatherSnapshot.value
        : this.weatherSnapshot,
    loggedAt: loggedAt ?? this.loggedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ProblemLogRow copyWithCompanion(ProblemLogsCompanion data) {
    return ProblemLogRow(
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      id: data.id.present ? data.id.value : this.id,
      category: data.category.present ? data.category.value : this.category,
      cropId: data.cropId.present ? data.cropId.value : this.cropId,
      cropType: data.cropType.present ? data.cropType.value : this.cropType,
      cropName: data.cropName.present ? data.cropName.value : this.cropName,
      note: data.note.present ? data.note.value : this.note,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      remoteUrl: data.remoteUrl.present ? data.remoteUrl.value : this.remoteUrl,
      weatherSnapshot: data.weatherSnapshot.present
          ? data.weatherSnapshot.value
          : this.weatherSnapshot,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProblemLogRow(')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('cropId: $cropId, ')
          ..write('cropType: $cropType, ')
          ..write('cropName: $cropName, ')
          ..write('note: $note, ')
          ..write('photoPath: $photoPath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('weatherSnapshot: $weatherSnapshot, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    updatedAt,
    syncStatus,
    id,
    category,
    cropId,
    cropType,
    cropName,
    note,
    photoPath,
    remoteUrl,
    weatherSnapshot,
    loggedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProblemLogRow &&
          other.updatedAt == this.updatedAt &&
          other.syncStatus == this.syncStatus &&
          other.id == this.id &&
          other.category == this.category &&
          other.cropId == this.cropId &&
          other.cropType == this.cropType &&
          other.cropName == this.cropName &&
          other.note == this.note &&
          other.photoPath == this.photoPath &&
          other.remoteUrl == this.remoteUrl &&
          other.weatherSnapshot == this.weatherSnapshot &&
          other.loggedAt == this.loggedAt &&
          other.deletedAt == this.deletedAt);
}

class ProblemLogsCompanion extends UpdateCompanion<ProblemLogRow> {
  final Value<DateTime> updatedAt;
  final Value<SyncStatus> syncStatus;
  final Value<String> id;
  final Value<String> category;
  final Value<String?> cropId;
  final Value<String?> cropType;
  final Value<String?> cropName;
  final Value<String?> note;
  final Value<String?> photoPath;
  final Value<String?> remoteUrl;
  final Value<String?> weatherSnapshot;
  final Value<DateTime> loggedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ProblemLogsCompanion({
    this.updatedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.id = const Value.absent(),
    this.category = const Value.absent(),
    this.cropId = const Value.absent(),
    this.cropType = const Value.absent(),
    this.cropName = const Value.absent(),
    this.note = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.remoteUrl = const Value.absent(),
    this.weatherSnapshot = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProblemLogsCompanion.insert({
    required DateTime updatedAt,
    this.syncStatus = const Value.absent(),
    required String id,
    required String category,
    this.cropId = const Value.absent(),
    this.cropType = const Value.absent(),
    this.cropName = const Value.absent(),
    this.note = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.remoteUrl = const Value.absent(),
    this.weatherSnapshot = const Value.absent(),
    required DateTime loggedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : updatedAt = Value(updatedAt),
       id = Value(id),
       category = Value(category),
       loggedAt = Value(loggedAt);
  static Insertable<ProblemLogRow> custom({
    Expression<DateTime>? updatedAt,
    Expression<String>? syncStatus,
    Expression<String>? id,
    Expression<String>? category,
    Expression<String>? cropId,
    Expression<String>? cropType,
    Expression<String>? cropName,
    Expression<String>? note,
    Expression<String>? photoPath,
    Expression<String>? remoteUrl,
    Expression<String>? weatherSnapshot,
    Expression<DateTime>? loggedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (updatedAt != null) 'updated_at': updatedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (id != null) 'id': id,
      if (category != null) 'category': category,
      if (cropId != null) 'crop_id': cropId,
      if (cropType != null) 'crop_type': cropType,
      if (cropName != null) 'crop_name': cropName,
      if (note != null) 'note': note,
      if (photoPath != null) 'photo_path': photoPath,
      if (remoteUrl != null) 'remote_url': remoteUrl,
      if (weatherSnapshot != null) 'weather_snapshot': weatherSnapshot,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProblemLogsCompanion copyWith({
    Value<DateTime>? updatedAt,
    Value<SyncStatus>? syncStatus,
    Value<String>? id,
    Value<String>? category,
    Value<String?>? cropId,
    Value<String?>? cropType,
    Value<String?>? cropName,
    Value<String?>? note,
    Value<String?>? photoPath,
    Value<String?>? remoteUrl,
    Value<String?>? weatherSnapshot,
    Value<DateTime>? loggedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ProblemLogsCompanion(
      updatedAt: updatedAt ?? this.updatedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      id: id ?? this.id,
      category: category ?? this.category,
      cropId: cropId ?? this.cropId,
      cropType: cropType ?? this.cropType,
      cropName: cropName ?? this.cropName,
      note: note ?? this.note,
      photoPath: photoPath ?? this.photoPath,
      remoteUrl: remoteUrl ?? this.remoteUrl,
      weatherSnapshot: weatherSnapshot ?? this.weatherSnapshot,
      loggedAt: loggedAt ?? this.loggedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $ProblemLogsTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (cropId.present) {
      map['crop_id'] = Variable<String>(cropId.value);
    }
    if (cropType.present) {
      map['crop_type'] = Variable<String>(cropType.value);
    }
    if (cropName.present) {
      map['crop_name'] = Variable<String>(cropName.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (remoteUrl.present) {
      map['remote_url'] = Variable<String>(remoteUrl.value);
    }
    if (weatherSnapshot.present) {
      map['weather_snapshot'] = Variable<String>(weatherSnapshot.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProblemLogsCompanion(')
          ..write('updatedAt: $updatedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('id: $id, ')
          ..write('category: $category, ')
          ..write('cropId: $cropId, ')
          ..write('cropType: $cropType, ')
          ..write('cropName: $cropName, ')
          ..write('note: $note, ')
          ..write('photoPath: $photoPath, ')
          ..write('remoteUrl: $remoteUrl, ')
          ..write('weatherSnapshot: $weatherSnapshot, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeatherCacheTable extends WeatherCache
    with TableInfo<$WeatherCacheTable, WeatherCacheRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeatherCacheTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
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
  static const VerificationMeta _lastUpdatedMeta = const VerificationMeta(
    'lastUpdated',
  );
  @override
  late final GeneratedColumn<DateTime> lastUpdated = GeneratedColumn<DateTime>(
    'last_updated',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [lat, lng, payloadJson, lastUpdated];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weather_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeatherCacheRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    } else if (isInserting) {
      context.missing(_lngMeta);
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
    if (data.containsKey('last_updated')) {
      context.handle(
        _lastUpdatedMeta,
        lastUpdated.isAcceptableOrUnknown(
          data['last_updated']!,
          _lastUpdatedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastUpdatedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lat, lng};
  @override
  WeatherCacheRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeatherCacheRow(
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      lastUpdated: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_updated'],
      )!,
    );
  }

  @override
  $WeatherCacheTable createAlias(String alias) {
    return $WeatherCacheTable(attachedDatabase, alias);
  }
}

class WeatherCacheRow extends DataClass implements Insertable<WeatherCacheRow> {
  final double lat;
  final double lng;
  final String payloadJson;
  final DateTime lastUpdated;
  const WeatherCacheRow({
    required this.lat,
    required this.lng,
    required this.payloadJson,
    required this.lastUpdated,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    map['payload_json'] = Variable<String>(payloadJson);
    map['last_updated'] = Variable<DateTime>(lastUpdated);
    return map;
  }

  WeatherCacheCompanion toCompanion(bool nullToAbsent) {
    return WeatherCacheCompanion(
      lat: Value(lat),
      lng: Value(lng),
      payloadJson: Value(payloadJson),
      lastUpdated: Value(lastUpdated),
    );
  }

  factory WeatherCacheRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeatherCacheRow(
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      lastUpdated: serializer.fromJson<DateTime>(json['lastUpdated']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'lastUpdated': serializer.toJson<DateTime>(lastUpdated),
    };
  }

  WeatherCacheRow copyWith({
    double? lat,
    double? lng,
    String? payloadJson,
    DateTime? lastUpdated,
  }) => WeatherCacheRow(
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    payloadJson: payloadJson ?? this.payloadJson,
    lastUpdated: lastUpdated ?? this.lastUpdated,
  );
  WeatherCacheRow copyWithCompanion(WeatherCacheCompanion data) {
    return WeatherCacheRow(
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      lastUpdated: data.lastUpdated.present
          ? data.lastUpdated.value
          : this.lastUpdated,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeatherCacheRow(')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('lastUpdated: $lastUpdated')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lat, lng, payloadJson, lastUpdated);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeatherCacheRow &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.payloadJson == this.payloadJson &&
          other.lastUpdated == this.lastUpdated);
}

class WeatherCacheCompanion extends UpdateCompanion<WeatherCacheRow> {
  final Value<double> lat;
  final Value<double> lng;
  final Value<String> payloadJson;
  final Value<DateTime> lastUpdated;
  final Value<int> rowid;
  const WeatherCacheCompanion({
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.lastUpdated = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeatherCacheCompanion.insert({
    required double lat,
    required double lng,
    required String payloadJson,
    required DateTime lastUpdated,
    this.rowid = const Value.absent(),
  }) : lat = Value(lat),
       lng = Value(lng),
       payloadJson = Value(payloadJson),
       lastUpdated = Value(lastUpdated);
  static Insertable<WeatherCacheRow> custom({
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<String>? payloadJson,
    Expression<DateTime>? lastUpdated,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (lastUpdated != null) 'last_updated': lastUpdated,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeatherCacheCompanion copyWith({
    Value<double>? lat,
    Value<double>? lng,
    Value<String>? payloadJson,
    Value<DateTime>? lastUpdated,
    Value<int>? rowid,
  }) {
    return WeatherCacheCompanion(
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      payloadJson: payloadJson ?? this.payloadJson,
      lastUpdated: lastUpdated ?? this.lastUpdated,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (lastUpdated.present) {
      map['last_updated'] = Variable<DateTime>(lastUpdated.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeatherCacheCompanion(')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('lastUpdated: $lastUpdated, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RegionsTable regions = $RegionsTable(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $CropsTable crops = $CropsTable(this);
  late final $CropLifecyclesTable cropLifecycles = $CropLifecyclesTable(this);
  late final $CropMilestonesTable cropMilestones = $CropMilestonesTable(this);
  late final $ProblemLogsTable problemLogs = $ProblemLogsTable(this);
  late final $WeatherCacheTable weatherCache = $WeatherCacheTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    regions,
    userProfiles,
    crops,
    cropLifecycles,
    cropMilestones,
    problemLogs,
    weatherCache,
  ];
}

typedef $$RegionsTableCreateCompanionBuilder = RegionsCompanion Function({
  required String id,
  required Province province,
  required String urduName,
  required String englishName,
  required double lat,
  required double lng,
  Value<int> rowid,
});
typedef $$RegionsTableUpdateCompanionBuilder = RegionsCompanion Function({
  Value<String> id,
  Value<Province> province,
  Value<String> urduName,
  Value<String> englishName,
  Value<double> lat,
  Value<double> lng,
  Value<int> rowid,
});

final class $$RegionsTableReferences
    extends BaseReferences<_$AppDatabase, $RegionsTable, RegionRow> {
  $$RegionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$UserProfilesTable, List<UserProfileRow>>
  _userProfilesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.userProfiles,
    aliasName: 'regions__id__user_profile__region_id',
  );

  $$UserProfilesTableProcessedTableManager get userProfilesRefs {
    final manager = $$UserProfilesTableTableManager(
      $_db,
      $_db.userProfiles,
    ).filter((f) => f.regionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_userProfilesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RegionsTableFilterComposer
    extends Composer<_$AppDatabase, $RegionsTable> {
  $$RegionsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<Province, Province, String> get province =>
      $composableBuilder(
        column: $table.province,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get urduName => $composableBuilder(
    column: $table.urduName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get englishName => $composableBuilder(
    column: $table.englishName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> userProfilesRefs(
    Expression<bool> Function($$UserProfilesTableFilterComposer f) f,
  ) {
    final $$UserProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userProfiles,
      getReferencedColumn: (t) => t.regionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserProfilesTableFilterComposer(
            $db: $db,
            $table: $db.userProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RegionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RegionsTable> {
  $$RegionsTableOrderingComposer({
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

  ColumnOrderings<String> get province => $composableBuilder(
    column: $table.province,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get urduName => $composableBuilder(
    column: $table.urduName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get englishName => $composableBuilder(
    column: $table.englishName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RegionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RegionsTable> {
  $$RegionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Province, String> get province =>
      $composableBuilder(column: $table.province, builder: (column) => column);

  GeneratedColumn<String> get urduName =>
      $composableBuilder(column: $table.urduName, builder: (column) => column);

  GeneratedColumn<String> get englishName => $composableBuilder(
    column: $table.englishName,
    builder: (column) => column,
  );

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  Expression<T> userProfilesRefs<T extends Object>(
    Expression<T> Function($$UserProfilesTableAnnotationComposer a) f,
  ) {
    final $$UserProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.userProfiles,
      getReferencedColumn: (t) => t.regionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UserProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.userProfiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RegionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RegionsTable,
          RegionRow,
          $$RegionsTableFilterComposer,
          $$RegionsTableOrderingComposer,
          $$RegionsTableAnnotationComposer,
          $$RegionsTableCreateCompanionBuilder,
          $$RegionsTableUpdateCompanionBuilder,
          (RegionRow, $$RegionsTableReferences),
          RegionRow,
          PrefetchHooks Function({bool userProfilesRefs})
        > {
  $$RegionsTableTableManager(_$AppDatabase db, $RegionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<Province> province = const Value.absent(),
                Value<String> urduName = const Value.absent(),
                Value<String> englishName = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RegionsCompanion(
                id: id,
                province: province,
                urduName: urduName,
                englishName: englishName,
                lat: lat,
                lng: lng,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required Province province,
                required String urduName,
                required String englishName,
                required double lat,
                required double lng,
                Value<int> rowid = const Value.absent(),
              }) => RegionsCompanion.insert(
                id: id,
                province: province,
                urduName: urduName,
                englishName: englishName,
                lat: lat,
                lng: lng,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RegionsTable, RegionRow>(table),
                  $$RegionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({userProfilesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (userProfilesRefs) db.userProfiles],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (userProfilesRefs)
                    await $_getPrefetchedDataByColumns<
                      RegionRow,
                      $RegionsTable,
                      UserProfileRow,
                      $UserProfilesTable
                    >(
                      currentTable: table,
                      referencedTable: $$RegionsTableReferences
                          ._userProfilesRefsTable(db),
                      managerFromTypedResult: (p0) => $$RegionsTableReferences(
                        db,
                        table,
                        p0,
                      ).userProfilesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'region_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RegionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RegionsTable,
      RegionRow,
      $$RegionsTableFilterComposer,
      $$RegionsTableOrderingComposer,
      $$RegionsTableAnnotationComposer,
      $$RegionsTableCreateCompanionBuilder,
      $$RegionsTableUpdateCompanionBuilder,
      (RegionRow, $$RegionsTableReferences),
      RegionRow,
      PrefetchHooks Function({bool userProfilesRefs})
    >;
typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      required DateTime updatedAt,
      Value<SyncStatus> syncStatus,
      Value<int> id,
      Value<String?> uid,
      Value<double?> lat,
      Value<double?> lng,
      Value<String?> regionId,
      Value<bool> isAnonymous,
      Value<bool> notificationsEnabled,
      Value<bool> darkModeEnabled,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<DateTime> updatedAt,
      Value<SyncStatus> syncStatus,
      Value<int> id,
      Value<String?> uid,
      Value<double?> lat,
      Value<double?> lng,
      Value<String?> regionId,
      Value<bool> isAnonymous,
      Value<bool> notificationsEnabled,
      Value<bool> darkModeEnabled,
    });

final class $$UserProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfileRow> {
  $$UserProfilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RegionsTable _regionIdTable(_$AppDatabase db) =>
      db.regions.createAlias('user_profile__region_id__regions__id');

  $$RegionsTableProcessedTableManager? get regionId {
    final $_column = $_itemColumn<String>('region_id');
    if ($_column == null) return null;
    final manager = $$RegionsTableTableManager(
      $_db,
      $_db.regions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_regionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAnonymous => $composableBuilder(
    column: $table.isAnonymous,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get darkModeEnabled => $composableBuilder(
    column: $table.darkModeEnabled,
    builder: (column) => ColumnFilters(column),
  );

  $$RegionsTableFilterComposer get regionId {
    final $$RegionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.regionId,
      referencedTable: $db.regions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegionsTableFilterComposer(
            $db: $db,
            $table: $db.regions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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
  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uid => $composableBuilder(
    column: $table.uid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAnonymous => $composableBuilder(
    column: $table.isAnonymous,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get darkModeEnabled => $composableBuilder(
    column: $table.darkModeEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  $$RegionsTableOrderingComposer get regionId {
    final $$RegionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.regionId,
      referencedTable: $db.regions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegionsTableOrderingComposer(
            $db: $db,
            $table: $db.regions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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
  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uid =>
      $composableBuilder(column: $table.uid, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<bool> get isAnonymous => $composableBuilder(
    column: $table.isAnonymous,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get darkModeEnabled => $composableBuilder(
    column: $table.darkModeEnabled,
    builder: (column) => column,
  );

  $$RegionsTableAnnotationComposer get regionId {
    final $$RegionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.regionId,
      referencedTable: $db.regions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RegionsTableAnnotationComposer(
            $db: $db,
            $table: $db.regions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfileRow,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (UserProfileRow, $$UserProfilesTableReferences),
          UserProfileRow,
          PrefetchHooks Function({bool regionId})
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
                Value<DateTime> updatedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String?> uid = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lng = const Value.absent(),
                Value<String?> regionId = const Value.absent(),
                Value<bool> isAnonymous = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> darkModeEnabled = const Value.absent(),
              }) => UserProfilesCompanion(
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                id: id,
                uid: uid,
                lat: lat,
                lng: lng,
                regionId: regionId,
                isAnonymous: isAnonymous,
                notificationsEnabled: notificationsEnabled,
                darkModeEnabled: darkModeEnabled,
              ),
          createCompanionCallback:
              ({
                required DateTime updatedAt,
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<String?> uid = const Value.absent(),
                Value<double?> lat = const Value.absent(),
                Value<double?> lng = const Value.absent(),
                Value<String?> regionId = const Value.absent(),
                Value<bool> isAnonymous = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<bool> darkModeEnabled = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                id: id,
                uid: uid,
                lat: lat,
                lng: lng,
                regionId: regionId,
                isAnonymous: isAnonymous,
                notificationsEnabled: notificationsEnabled,
                darkModeEnabled: darkModeEnabled,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfileRow>(table),
                  $$UserProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({regionId = false}) {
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
                    if (regionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.regionId,
                        referencedTable: $$UserProfilesTableReferences
                            ._regionIdTable(db),
                        referencedColumn: $$UserProfilesTableReferences
                            ._regionIdTable(db)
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

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfileRow,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (UserProfileRow, $$UserProfilesTableReferences),
      UserProfileRow,
      PrefetchHooks Function({bool regionId})
    >;
typedef $$CropsTableCreateCompanionBuilder = CropsCompanion Function({
  required DateTime updatedAt,
  Value<SyncStatus> syncStatus,
  required String id,
  required String cropType,
  Value<String?> cropName,
  required DateTime sowingDate,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});
typedef $$CropsTableUpdateCompanionBuilder = CropsCompanion Function({
  Value<DateTime> updatedAt,
  Value<SyncStatus> syncStatus,
  Value<String> id,
  Value<String> cropType,
  Value<String?> cropName,
  Value<DateTime> sowingDate,
  Value<DateTime?> deletedAt,
  Value<int> rowid,
});

class $$CropsTableFilterComposer extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sowingDate => $composableBuilder(
    column: $table.sowingDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropsTableOrderingComposer
    extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sowingDate => $composableBuilder(
    column: $table.sowingDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CropsTable> {
  $$CropsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cropType =>
      $composableBuilder(column: $table.cropType, builder: (column) => column);

  GeneratedColumn<String> get cropName =>
      $composableBuilder(column: $table.cropName, builder: (column) => column);

  GeneratedColumn<DateTime> get sowingDate => $composableBuilder(
    column: $table.sowingDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$CropsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CropsTable,
          CropRow,
          $$CropsTableFilterComposer,
          $$CropsTableOrderingComposer,
          $$CropsTableAnnotationComposer,
          $$CropsTableCreateCompanionBuilder,
          $$CropsTableUpdateCompanionBuilder,
          (CropRow, BaseReferences<_$AppDatabase, $CropsTable, CropRow>),
          CropRow,
          PrefetchHooks Function()
        > {
  $$CropsTableTableManager(_$AppDatabase db, $CropsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> updatedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> cropType = const Value.absent(),
                Value<String?> cropName = const Value.absent(),
                Value<DateTime> sowingDate = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropsCompanion(
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                id: id,
                cropType: cropType,
                cropName: cropName,
                sowingDate: sowingDate,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime updatedAt,
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String id,
                required String cropType,
                Value<String?> cropName = const Value.absent(),
                required DateTime sowingDate,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropsCompanion.insert(
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                id: id,
                cropType: cropType,
                cropName: cropName,
                sowingDate: sowingDate,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CropsTable, CropRow>(table),
                  BaseReferences<_$AppDatabase, $CropsTable, CropRow>(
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

typedef $$CropsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CropsTable,
      CropRow,
      $$CropsTableFilterComposer,
      $$CropsTableOrderingComposer,
      $$CropsTableAnnotationComposer,
      $$CropsTableCreateCompanionBuilder,
      $$CropsTableUpdateCompanionBuilder,
      (CropRow, BaseReferences<_$AppDatabase, $CropsTable, CropRow>),
      CropRow,
      PrefetchHooks Function()
    >;
typedef $$CropLifecyclesTableCreateCompanionBuilder =
    CropLifecyclesCompanion Function({
      required String cropType,
      required GrowthStage stage,
      required int startDay,
      required int endDay,
      Value<int> rowid,
    });
typedef $$CropLifecyclesTableUpdateCompanionBuilder =
    CropLifecyclesCompanion Function({
      Value<String> cropType,
      Value<GrowthStage> stage,
      Value<int> startDay,
      Value<int> endDay,
      Value<int> rowid,
    });

class $$CropLifecyclesTableFilterComposer
    extends Composer<_$AppDatabase, $CropLifecyclesTable> {
  $$CropLifecyclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<GrowthStage, GrowthStage, String> get stage =>
      $composableBuilder(
        column: $table.stage,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get startDay => $composableBuilder(
    column: $table.startDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endDay => $composableBuilder(
    column: $table.endDay,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropLifecyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $CropLifecyclesTable> {
  $$CropLifecyclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startDay => $composableBuilder(
    column: $table.startDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endDay => $composableBuilder(
    column: $table.endDay,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropLifecyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CropLifecyclesTable> {
  $$CropLifecyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cropType =>
      $composableBuilder(column: $table.cropType, builder: (column) => column);

  GeneratedColumnWithTypeConverter<GrowthStage, String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<int> get startDay =>
      $composableBuilder(column: $table.startDay, builder: (column) => column);

  GeneratedColumn<int> get endDay =>
      $composableBuilder(column: $table.endDay, builder: (column) => column);
}

class $$CropLifecyclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CropLifecyclesTable,
          CropLifecycleRow,
          $$CropLifecyclesTableFilterComposer,
          $$CropLifecyclesTableOrderingComposer,
          $$CropLifecyclesTableAnnotationComposer,
          $$CropLifecyclesTableCreateCompanionBuilder,
          $$CropLifecyclesTableUpdateCompanionBuilder,
          (
            CropLifecycleRow,
            BaseReferences<
              _$AppDatabase,
              $CropLifecyclesTable,
              CropLifecycleRow
            >,
          ),
          CropLifecycleRow,
          PrefetchHooks Function()
        > {
  $$CropLifecyclesTableTableManager(
    _$AppDatabase db,
    $CropLifecyclesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropLifecyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropLifecyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropLifecyclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cropType = const Value.absent(),
                Value<GrowthStage> stage = const Value.absent(),
                Value<int> startDay = const Value.absent(),
                Value<int> endDay = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropLifecyclesCompanion(
                cropType: cropType,
                stage: stage,
                startDay: startDay,
                endDay: endDay,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cropType,
                required GrowthStage stage,
                required int startDay,
                required int endDay,
                Value<int> rowid = const Value.absent(),
              }) => CropLifecyclesCompanion.insert(
                cropType: cropType,
                stage: stage,
                startDay: startDay,
                endDay: endDay,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CropLifecyclesTable, CropLifecycleRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CropLifecyclesTable,
                    CropLifecycleRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropLifecyclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CropLifecyclesTable,
      CropLifecycleRow,
      $$CropLifecyclesTableFilterComposer,
      $$CropLifecyclesTableOrderingComposer,
      $$CropLifecyclesTableAnnotationComposer,
      $$CropLifecyclesTableCreateCompanionBuilder,
      $$CropLifecyclesTableUpdateCompanionBuilder,
      (
        CropLifecycleRow,
        BaseReferences<_$AppDatabase, $CropLifecyclesTable, CropLifecycleRow>,
      ),
      CropLifecycleRow,
      PrefetchHooks Function()
    >;
typedef $$CropMilestonesTableCreateCompanionBuilder =
    CropMilestonesCompanion Function({
      required String cropType,
      required MilestoneKind kind,
      required int day,
      Value<int?> repeatEveryDays,
      Value<int> rowid,
    });
typedef $$CropMilestonesTableUpdateCompanionBuilder =
    CropMilestonesCompanion Function({
      Value<String> cropType,
      Value<MilestoneKind> kind,
      Value<int> day,
      Value<int?> repeatEveryDays,
      Value<int> rowid,
    });

class $$CropMilestonesTableFilterComposer
    extends Composer<_$AppDatabase, $CropMilestonesTable> {
  $$CropMilestonesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MilestoneKind, MilestoneKind, String>
  get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatEveryDays => $composableBuilder(
    column: $table.repeatEveryDays,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CropMilestonesTableOrderingComposer
    extends Composer<_$AppDatabase, $CropMilestonesTable> {
  $$CropMilestonesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatEveryDays => $composableBuilder(
    column: $table.repeatEveryDays,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CropMilestonesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CropMilestonesTable> {
  $$CropMilestonesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get cropType =>
      $composableBuilder(column: $table.cropType, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MilestoneKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get repeatEveryDays => $composableBuilder(
    column: $table.repeatEveryDays,
    builder: (column) => column,
  );
}

class $$CropMilestonesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CropMilestonesTable,
          CropMilestoneRow,
          $$CropMilestonesTableFilterComposer,
          $$CropMilestonesTableOrderingComposer,
          $$CropMilestonesTableAnnotationComposer,
          $$CropMilestonesTableCreateCompanionBuilder,
          $$CropMilestonesTableUpdateCompanionBuilder,
          (
            CropMilestoneRow,
            BaseReferences<
              _$AppDatabase,
              $CropMilestonesTable,
              CropMilestoneRow
            >,
          ),
          CropMilestoneRow,
          PrefetchHooks Function()
        > {
  $$CropMilestonesTableTableManager(
    _$AppDatabase db,
    $CropMilestonesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CropMilestonesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CropMilestonesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CropMilestonesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> cropType = const Value.absent(),
                Value<MilestoneKind> kind = const Value.absent(),
                Value<int> day = const Value.absent(),
                Value<int?> repeatEveryDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropMilestonesCompanion(
                cropType: cropType,
                kind: kind,
                day: day,
                repeatEveryDays: repeatEveryDays,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String cropType,
                required MilestoneKind kind,
                required int day,
                Value<int?> repeatEveryDays = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CropMilestonesCompanion.insert(
                cropType: cropType,
                kind: kind,
                day: day,
                repeatEveryDays: repeatEveryDays,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CropMilestonesTable, CropMilestoneRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CropMilestonesTable,
                    CropMilestoneRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CropMilestonesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CropMilestonesTable,
      CropMilestoneRow,
      $$CropMilestonesTableFilterComposer,
      $$CropMilestonesTableOrderingComposer,
      $$CropMilestonesTableAnnotationComposer,
      $$CropMilestonesTableCreateCompanionBuilder,
      $$CropMilestonesTableUpdateCompanionBuilder,
      (
        CropMilestoneRow,
        BaseReferences<_$AppDatabase, $CropMilestonesTable, CropMilestoneRow>,
      ),
      CropMilestoneRow,
      PrefetchHooks Function()
    >;
typedef $$ProblemLogsTableCreateCompanionBuilder =
    ProblemLogsCompanion Function({
      required DateTime updatedAt,
      Value<SyncStatus> syncStatus,
      required String id,
      required String category,
      Value<String?> cropId,
      Value<String?> cropType,
      Value<String?> cropName,
      Value<String?> note,
      Value<String?> photoPath,
      Value<String?> remoteUrl,
      Value<String?> weatherSnapshot,
      required DateTime loggedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ProblemLogsTableUpdateCompanionBuilder =
    ProblemLogsCompanion Function({
      Value<DateTime> updatedAt,
      Value<SyncStatus> syncStatus,
      Value<String> id,
      Value<String> category,
      Value<String?> cropId,
      Value<String?> cropType,
      Value<String?> cropName,
      Value<String?> note,
      Value<String?> photoPath,
      Value<String?> remoteUrl,
      Value<String?> weatherSnapshot,
      Value<DateTime> loggedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$ProblemLogsTableFilterComposer
    extends Composer<_$AppDatabase, $ProblemLogsTable> {
  $$ProblemLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get remoteUrl => $composableBuilder(
    column: $table.remoteUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weatherSnapshot => $composableBuilder(
    column: $table.weatherSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProblemLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProblemLogsTable> {
  $$ProblemLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropId => $composableBuilder(
    column: $table.cropId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropType => $composableBuilder(
    column: $table.cropType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cropName => $composableBuilder(
    column: $table.cropName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get remoteUrl => $composableBuilder(
    column: $table.remoteUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weatherSnapshot => $composableBuilder(
    column: $table.weatherSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProblemLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProblemLogsTable> {
  $$ProblemLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get cropId =>
      $composableBuilder(column: $table.cropId, builder: (column) => column);

  GeneratedColumn<String> get cropType =>
      $composableBuilder(column: $table.cropType, builder: (column) => column);

  GeneratedColumn<String> get cropName =>
      $composableBuilder(column: $table.cropName, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get remoteUrl =>
      $composableBuilder(column: $table.remoteUrl, builder: (column) => column);

  GeneratedColumn<String> get weatherSnapshot => $composableBuilder(
    column: $table.weatherSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$ProblemLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProblemLogsTable,
          ProblemLogRow,
          $$ProblemLogsTableFilterComposer,
          $$ProblemLogsTableOrderingComposer,
          $$ProblemLogsTableAnnotationComposer,
          $$ProblemLogsTableCreateCompanionBuilder,
          $$ProblemLogsTableUpdateCompanionBuilder,
          (
            ProblemLogRow,
            BaseReferences<_$AppDatabase, $ProblemLogsTable, ProblemLogRow>,
          ),
          ProblemLogRow,
          PrefetchHooks Function()
        > {
  $$ProblemLogsTableTableManager(_$AppDatabase db, $ProblemLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProblemLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProblemLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProblemLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> updatedAt = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> cropId = const Value.absent(),
                Value<String?> cropType = const Value.absent(),
                Value<String?> cropName = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> remoteUrl = const Value.absent(),
                Value<String?> weatherSnapshot = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProblemLogsCompanion(
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                id: id,
                category: category,
                cropId: cropId,
                cropType: cropType,
                cropName: cropName,
                note: note,
                photoPath: photoPath,
                remoteUrl: remoteUrl,
                weatherSnapshot: weatherSnapshot,
                loggedAt: loggedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime updatedAt,
                Value<SyncStatus> syncStatus = const Value.absent(),
                required String id,
                required String category,
                Value<String?> cropId = const Value.absent(),
                Value<String?> cropType = const Value.absent(),
                Value<String?> cropName = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String?> remoteUrl = const Value.absent(),
                Value<String?> weatherSnapshot = const Value.absent(),
                required DateTime loggedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProblemLogsCompanion.insert(
                updatedAt: updatedAt,
                syncStatus: syncStatus,
                id: id,
                category: category,
                cropId: cropId,
                cropType: cropType,
                cropName: cropName,
                note: note,
                photoPath: photoPath,
                remoteUrl: remoteUrl,
                weatherSnapshot: weatherSnapshot,
                loggedAt: loggedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProblemLogsTable, ProblemLogRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProblemLogsTable,
                    ProblemLogRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProblemLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProblemLogsTable,
      ProblemLogRow,
      $$ProblemLogsTableFilterComposer,
      $$ProblemLogsTableOrderingComposer,
      $$ProblemLogsTableAnnotationComposer,
      $$ProblemLogsTableCreateCompanionBuilder,
      $$ProblemLogsTableUpdateCompanionBuilder,
      (
        ProblemLogRow,
        BaseReferences<_$AppDatabase, $ProblemLogsTable, ProblemLogRow>,
      ),
      ProblemLogRow,
      PrefetchHooks Function()
    >;
typedef $$WeatherCacheTableCreateCompanionBuilder =
    WeatherCacheCompanion Function({
      required double lat,
      required double lng,
      required String payloadJson,
      required DateTime lastUpdated,
      Value<int> rowid,
    });
typedef $$WeatherCacheTableUpdateCompanionBuilder =
    WeatherCacheCompanion Function({
      Value<double> lat,
      Value<double> lng,
      Value<String> payloadJson,
      Value<DateTime> lastUpdated,
      Value<int> rowid,
    });

class $$WeatherCacheTableFilterComposer
    extends Composer<_$AppDatabase, $WeatherCacheTable> {
  $$WeatherCacheTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeatherCacheTableOrderingComposer
    extends Composer<_$AppDatabase, $WeatherCacheTable> {
  $$WeatherCacheTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeatherCacheTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeatherCacheTable> {
  $$WeatherCacheTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastUpdated => $composableBuilder(
    column: $table.lastUpdated,
    builder: (column) => column,
  );
}

class $$WeatherCacheTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeatherCacheTable,
          WeatherCacheRow,
          $$WeatherCacheTableFilterComposer,
          $$WeatherCacheTableOrderingComposer,
          $$WeatherCacheTableAnnotationComposer,
          $$WeatherCacheTableCreateCompanionBuilder,
          $$WeatherCacheTableUpdateCompanionBuilder,
          (
            WeatherCacheRow,
            BaseReferences<_$AppDatabase, $WeatherCacheTable, WeatherCacheRow>,
          ),
          WeatherCacheRow,
          PrefetchHooks Function()
        > {
  $$WeatherCacheTableTableManager(_$AppDatabase db, $WeatherCacheTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeatherCacheTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeatherCacheTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeatherCacheTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<DateTime> lastUpdated = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeatherCacheCompanion(
                lat: lat,
                lng: lng,
                payloadJson: payloadJson,
                lastUpdated: lastUpdated,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required double lat,
                required double lng,
                required String payloadJson,
                required DateTime lastUpdated,
                Value<int> rowid = const Value.absent(),
              }) => WeatherCacheCompanion.insert(
                lat: lat,
                lng: lng,
                payloadJson: payloadJson,
                lastUpdated: lastUpdated,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeatherCacheTable, WeatherCacheRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WeatherCacheTable,
                    WeatherCacheRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeatherCacheTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeatherCacheTable,
      WeatherCacheRow,
      $$WeatherCacheTableFilterComposer,
      $$WeatherCacheTableOrderingComposer,
      $$WeatherCacheTableAnnotationComposer,
      $$WeatherCacheTableCreateCompanionBuilder,
      $$WeatherCacheTableUpdateCompanionBuilder,
      (
        WeatherCacheRow,
        BaseReferences<_$AppDatabase, $WeatherCacheTable, WeatherCacheRow>,
      ),
      WeatherCacheRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RegionsTableTableManager get regions =>
      $$RegionsTableTableManager(_db, _db.regions);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$CropsTableTableManager get crops =>
      $$CropsTableTableManager(_db, _db.crops);
  $$CropLifecyclesTableTableManager get cropLifecycles =>
      $$CropLifecyclesTableTableManager(_db, _db.cropLifecycles);
  $$CropMilestonesTableTableManager get cropMilestones =>
      $$CropMilestonesTableTableManager(_db, _db.cropMilestones);
  $$ProblemLogsTableTableManager get problemLogs =>
      $$ProblemLogsTableTableManager(_db, _db.problemLogs);
  $$WeatherCacheTableTableManager get weatherCache =>
      $$WeatherCacheTableTableManager(_db, _db.weatherCache);
}
