// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class Profiles extends Table with TableInfo<Profiles, ProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Profiles(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sourceLanguageMeta = const VerificationMeta(
    'sourceLanguage',
  );
  late final GeneratedColumn<String> sourceLanguage = GeneratedColumn<String>(
    'source_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _targetLanguageMeta = const VerificationMeta(
    'targetLanguage',
  );
  late final GeneratedColumn<String> targetLanguage = GeneratedColumn<String>(
    'target_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _dailyGoalMeta = const VerificationMeta(
    'dailyGoal',
  );
  late final GeneratedColumn<int> dailyGoal = GeneratedColumn<int>(
    'daily_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 10 CHECK (daily_goal > 0)',
    defaultValue: const CustomExpression('10'),
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    locale,
    sourceLanguage,
    targetLanguage,
    dailyGoal,
    timezone,
    createdAt,
    updatedAt,
    revision,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    } else if (isInserting) {
      context.missing(_localeMeta);
    }
    if (data.containsKey('source_language')) {
      context.handle(
        _sourceLanguageMeta,
        sourceLanguage.isAcceptableOrUnknown(
          data['source_language']!,
          _sourceLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sourceLanguageMeta);
    }
    if (data.containsKey('target_language')) {
      context.handle(
        _targetLanguageMeta,
        targetLanguage.isAcceptableOrUnknown(
          data['target_language']!,
          _targetLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetLanguageMeta);
    }
    if (data.containsKey('daily_goal')) {
      context.handle(
        _dailyGoalMeta,
        dailyGoal.isAcceptableOrUnknown(data['daily_goal']!, _dailyGoalMeta),
      );
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneMeta);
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      )!,
      sourceLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_language'],
      )!,
      targetLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_language'],
      )!,
      dailyGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_goal'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
    );
  }

  @override
  Profiles createAlias(String alias) {
    return Profiles(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class ProfileRow extends DataClass implements Insertable<ProfileRow> {
  final String id;
  final String locale;
  final String sourceLanguage;
  final String targetLanguage;
  final int dailyGoal;
  final String timezone;
  final int createdAt;
  final int updatedAt;
  final int revision;
  const ProfileRow({
    required this.id,
    required this.locale,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.dailyGoal,
    required this.timezone,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['locale'] = Variable<String>(locale);
    map['source_language'] = Variable<String>(sourceLanguage);
    map['target_language'] = Variable<String>(targetLanguage);
    map['daily_goal'] = Variable<int>(dailyGoal);
    map['timezone'] = Variable<String>(timezone);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      locale: Value(locale),
      sourceLanguage: Value(sourceLanguage),
      targetLanguage: Value(targetLanguage),
      dailyGoal: Value(dailyGoal),
      timezone: Value(timezone),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
    );
  }

  factory ProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileRow(
      id: serializer.fromJson<String>(json['id']),
      locale: serializer.fromJson<String>(json['locale']),
      sourceLanguage: serializer.fromJson<String>(json['source_language']),
      targetLanguage: serializer.fromJson<String>(json['target_language']),
      dailyGoal: serializer.fromJson<int>(json['daily_goal']),
      timezone: serializer.fromJson<String>(json['timezone']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'locale': serializer.toJson<String>(locale),
      'source_language': serializer.toJson<String>(sourceLanguage),
      'target_language': serializer.toJson<String>(targetLanguage),
      'daily_goal': serializer.toJson<int>(dailyGoal),
      'timezone': serializer.toJson<String>(timezone),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
    };
  }

  ProfileRow copyWith({
    String? id,
    String? locale,
    String? sourceLanguage,
    String? targetLanguage,
    int? dailyGoal,
    String? timezone,
    int? createdAt,
    int? updatedAt,
    int? revision,
  }) => ProfileRow(
    id: id ?? this.id,
    locale: locale ?? this.locale,
    sourceLanguage: sourceLanguage ?? this.sourceLanguage,
    targetLanguage: targetLanguage ?? this.targetLanguage,
    dailyGoal: dailyGoal ?? this.dailyGoal,
    timezone: timezone ?? this.timezone,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
  );
  ProfileRow copyWithCompanion(ProfilesCompanion data) {
    return ProfileRow(
      id: data.id.present ? data.id.value : this.id,
      locale: data.locale.present ? data.locale.value : this.locale,
      sourceLanguage: data.sourceLanguage.present
          ? data.sourceLanguage.value
          : this.sourceLanguage,
      targetLanguage: data.targetLanguage.present
          ? data.targetLanguage.value
          : this.targetLanguage,
      dailyGoal: data.dailyGoal.present ? data.dailyGoal.value : this.dailyGoal,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileRow(')
          ..write('id: $id, ')
          ..write('locale: $locale, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('dailyGoal: $dailyGoal, ')
          ..write('timezone: $timezone, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    locale,
    sourceLanguage,
    targetLanguage,
    dailyGoal,
    timezone,
    createdAt,
    updatedAt,
    revision,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileRow &&
          other.id == this.id &&
          other.locale == this.locale &&
          other.sourceLanguage == this.sourceLanguage &&
          other.targetLanguage == this.targetLanguage &&
          other.dailyGoal == this.dailyGoal &&
          other.timezone == this.timezone &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision);
}

class ProfilesCompanion extends UpdateCompanion<ProfileRow> {
  final Value<String> id;
  final Value<String> locale;
  final Value<String> sourceLanguage;
  final Value<String> targetLanguage;
  final Value<int> dailyGoal;
  final Value<String> timezone;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.locale = const Value.absent(),
    this.sourceLanguage = const Value.absent(),
    this.targetLanguage = const Value.absent(),
    this.dailyGoal = const Value.absent(),
    this.timezone = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required String locale,
    required String sourceLanguage,
    required String targetLanguage,
    this.dailyGoal = const Value.absent(),
    required String timezone,
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       locale = Value(locale),
       sourceLanguage = Value(sourceLanguage),
       targetLanguage = Value(targetLanguage),
       timezone = Value(timezone),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProfileRow> custom({
    Expression<String>? id,
    Expression<String>? locale,
    Expression<String>? sourceLanguage,
    Expression<String>? targetLanguage,
    Expression<int>? dailyGoal,
    Expression<String>? timezone,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (locale != null) 'locale': locale,
      if (sourceLanguage != null) 'source_language': sourceLanguage,
      if (targetLanguage != null) 'target_language': targetLanguage,
      if (dailyGoal != null) 'daily_goal': dailyGoal,
      if (timezone != null) 'timezone': timezone,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? locale,
    Value<String>? sourceLanguage,
    Value<String>? targetLanguage,
    Value<int>? dailyGoal,
    Value<String>? timezone,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      locale: locale ?? this.locale,
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      timezone: timezone ?? this.timezone,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (sourceLanguage.present) {
      map['source_language'] = Variable<String>(sourceLanguage.value);
    }
    if (targetLanguage.present) {
      map['target_language'] = Variable<String>(targetLanguage.value);
    }
    if (dailyGoal.present) {
      map['daily_goal'] = Variable<int>(dailyGoal.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('locale: $locale, ')
          ..write('sourceLanguage: $sourceLanguage, ')
          ..write('targetLanguage: $targetLanguage, ')
          ..write('dailyGoal: $dailyGoal, ')
          ..write('timezone: $timezone, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class SyncOutbox extends Table with TableInfo<SyncOutbox, SyncOutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  SyncOutbox(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _queuePositionMeta = const VerificationMeta(
    'queuePosition',
  );
  late final GeneratedColumn<int> queuePosition = GeneratedColumn<int>(
    'queue_position',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL UNIQUE',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _operationMeta = const VerificationMeta(
    'operation',
  );
  late final GeneratedColumn<String> operation = GeneratedColumn<String>(
    'operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (operation IN (\'upsert\', \'delete\', \'append\'))',
  );
  static const VerificationMeta _baseRevisionMeta = const VerificationMeta(
    'baseRevision',
  );
  late final GeneratedColumn<int> baseRevision = GeneratedColumn<int>(
    'base_revision',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (base_revision >= 1)',
  );
  static const VerificationMeta _payloadVersionMeta = const VerificationMeta(
    'payloadVersion',
  );
  late final GeneratedColumn<int> payloadVersion = GeneratedColumn<int>(
    'payload_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (payload_version >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(payload_json) AND json_type(payload_json) = \'object\')',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _retryCountMeta = const VerificationMeta(
    'retryCount',
  );
  late final GeneratedColumn<int> retryCount = GeneratedColumn<int>(
    'retry_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (retry_count >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _nextRetryAtMeta = const VerificationMeta(
    'nextRetryAt',
  );
  late final GeneratedColumn<int> nextRetryAt = GeneratedColumn<int>(
    'next_retry_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    queuePosition,
    id,
    profileId,
    entityType,
    entityId,
    operation,
    baseRevision,
    payloadVersion,
    payloadJson,
    createdAt,
    retryCount,
    nextRetryAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncOutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('queue_position')) {
      context.handle(
        _queuePositionMeta,
        queuePosition.isAcceptableOrUnknown(
          data['queue_position']!,
          _queuePositionMeta,
        ),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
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
    if (data.containsKey('base_revision')) {
      context.handle(
        _baseRevisionMeta,
        baseRevision.isAcceptableOrUnknown(
          data['base_revision']!,
          _baseRevisionMeta,
        ),
      );
    }
    if (data.containsKey('payload_version')) {
      context.handle(
        _payloadVersionMeta,
        payloadVersion.isAcceptableOrUnknown(
          data['payload_version']!,
          _payloadVersionMeta,
        ),
      );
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
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('retry_count')) {
      context.handle(
        _retryCountMeta,
        retryCount.isAcceptableOrUnknown(data['retry_count']!, _retryCountMeta),
      );
    }
    if (data.containsKey('next_retry_at')) {
      context.handle(
        _nextRetryAtMeta,
        nextRetryAt.isAcceptableOrUnknown(
          data['next_retry_at']!,
          _nextRetryAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nextRetryAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {queuePosition};
  @override
  SyncOutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncOutboxRow(
      queuePosition: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}queue_position'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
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
      baseRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_revision'],
      ),
      payloadVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payload_version'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      retryCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retry_count'],
      )!,
      nextRetryAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}next_retry_at'],
      )!,
    );
  }

  @override
  SyncOutbox createAlias(String alias) {
    return SyncOutbox(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SyncOutboxRow extends DataClass implements Insertable<SyncOutboxRow> {
  final int queuePosition;
  final String id;
  final String profileId;
  final String entityType;
  final String entityId;
  final String operation;
  final int? baseRevision;
  final int payloadVersion;
  final String payloadJson;
  final int createdAt;
  final int retryCount;
  final int nextRetryAt;
  const SyncOutboxRow({
    required this.queuePosition,
    required this.id,
    required this.profileId,
    required this.entityType,
    required this.entityId,
    required this.operation,
    this.baseRevision,
    required this.payloadVersion,
    required this.payloadJson,
    required this.createdAt,
    required this.retryCount,
    required this.nextRetryAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['queue_position'] = Variable<int>(queuePosition);
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['operation'] = Variable<String>(operation);
    if (!nullToAbsent || baseRevision != null) {
      map['base_revision'] = Variable<int>(baseRevision);
    }
    map['payload_version'] = Variable<int>(payloadVersion);
    map['payload_json'] = Variable<String>(payloadJson);
    map['created_at'] = Variable<int>(createdAt);
    map['retry_count'] = Variable<int>(retryCount);
    map['next_retry_at'] = Variable<int>(nextRetryAt);
    return map;
  }

  SyncOutboxCompanion toCompanion(bool nullToAbsent) {
    return SyncOutboxCompanion(
      queuePosition: Value(queuePosition),
      id: Value(id),
      profileId: Value(profileId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      operation: Value(operation),
      baseRevision: baseRevision == null && nullToAbsent
          ? const Value.absent()
          : Value(baseRevision),
      payloadVersion: Value(payloadVersion),
      payloadJson: Value(payloadJson),
      createdAt: Value(createdAt),
      retryCount: Value(retryCount),
      nextRetryAt: Value(nextRetryAt),
    );
  }

  factory SyncOutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncOutboxRow(
      queuePosition: serializer.fromJson<int>(json['queue_position']),
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      entityType: serializer.fromJson<String>(json['entity_type']),
      entityId: serializer.fromJson<String>(json['entity_id']),
      operation: serializer.fromJson<String>(json['operation']),
      baseRevision: serializer.fromJson<int?>(json['base_revision']),
      payloadVersion: serializer.fromJson<int>(json['payload_version']),
      payloadJson: serializer.fromJson<String>(json['payload_json']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      retryCount: serializer.fromJson<int>(json['retry_count']),
      nextRetryAt: serializer.fromJson<int>(json['next_retry_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'queue_position': serializer.toJson<int>(queuePosition),
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'entity_type': serializer.toJson<String>(entityType),
      'entity_id': serializer.toJson<String>(entityId),
      'operation': serializer.toJson<String>(operation),
      'base_revision': serializer.toJson<int?>(baseRevision),
      'payload_version': serializer.toJson<int>(payloadVersion),
      'payload_json': serializer.toJson<String>(payloadJson),
      'created_at': serializer.toJson<int>(createdAt),
      'retry_count': serializer.toJson<int>(retryCount),
      'next_retry_at': serializer.toJson<int>(nextRetryAt),
    };
  }

  SyncOutboxRow copyWith({
    int? queuePosition,
    String? id,
    String? profileId,
    String? entityType,
    String? entityId,
    String? operation,
    Value<int?> baseRevision = const Value.absent(),
    int? payloadVersion,
    String? payloadJson,
    int? createdAt,
    int? retryCount,
    int? nextRetryAt,
  }) => SyncOutboxRow(
    queuePosition: queuePosition ?? this.queuePosition,
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    operation: operation ?? this.operation,
    baseRevision: baseRevision.present ? baseRevision.value : this.baseRevision,
    payloadVersion: payloadVersion ?? this.payloadVersion,
    payloadJson: payloadJson ?? this.payloadJson,
    createdAt: createdAt ?? this.createdAt,
    retryCount: retryCount ?? this.retryCount,
    nextRetryAt: nextRetryAt ?? this.nextRetryAt,
  );
  SyncOutboxRow copyWithCompanion(SyncOutboxCompanion data) {
    return SyncOutboxRow(
      queuePosition: data.queuePosition.present
          ? data.queuePosition.value
          : this.queuePosition,
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      operation: data.operation.present ? data.operation.value : this.operation,
      baseRevision: data.baseRevision.present
          ? data.baseRevision.value
          : this.baseRevision,
      payloadVersion: data.payloadVersion.present
          ? data.payloadVersion.value
          : this.payloadVersion,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      retryCount: data.retryCount.present
          ? data.retryCount.value
          : this.retryCount,
      nextRetryAt: data.nextRetryAt.present
          ? data.nextRetryAt.value
          : this.nextRetryAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxRow(')
          ..write('queuePosition: $queuePosition, ')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('baseRevision: $baseRevision, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    queuePosition,
    id,
    profileId,
    entityType,
    entityId,
    operation,
    baseRevision,
    payloadVersion,
    payloadJson,
    createdAt,
    retryCount,
    nextRetryAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncOutboxRow &&
          other.queuePosition == this.queuePosition &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.operation == this.operation &&
          other.baseRevision == this.baseRevision &&
          other.payloadVersion == this.payloadVersion &&
          other.payloadJson == this.payloadJson &&
          other.createdAt == this.createdAt &&
          other.retryCount == this.retryCount &&
          other.nextRetryAt == this.nextRetryAt);
}

class SyncOutboxCompanion extends UpdateCompanion<SyncOutboxRow> {
  final Value<int> queuePosition;
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> operation;
  final Value<int?> baseRevision;
  final Value<int> payloadVersion;
  final Value<String> payloadJson;
  final Value<int> createdAt;
  final Value<int> retryCount;
  final Value<int> nextRetryAt;
  const SyncOutboxCompanion({
    this.queuePosition = const Value.absent(),
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.operation = const Value.absent(),
    this.baseRevision = const Value.absent(),
    this.payloadVersion = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.retryCount = const Value.absent(),
    this.nextRetryAt = const Value.absent(),
  });
  SyncOutboxCompanion.insert({
    this.queuePosition = const Value.absent(),
    required String id,
    required String profileId,
    required String entityType,
    required String entityId,
    required String operation,
    this.baseRevision = const Value.absent(),
    this.payloadVersion = const Value.absent(),
    required String payloadJson,
    required int createdAt,
    this.retryCount = const Value.absent(),
    required int nextRetryAt,
  }) : id = Value(id),
       profileId = Value(profileId),
       entityType = Value(entityType),
       entityId = Value(entityId),
       operation = Value(operation),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt),
       nextRetryAt = Value(nextRetryAt);
  static Insertable<SyncOutboxRow> custom({
    Expression<int>? queuePosition,
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? operation,
    Expression<int>? baseRevision,
    Expression<int>? payloadVersion,
    Expression<String>? payloadJson,
    Expression<int>? createdAt,
    Expression<int>? retryCount,
    Expression<int>? nextRetryAt,
  }) {
    return RawValuesInsertable({
      if (queuePosition != null) 'queue_position': queuePosition,
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (operation != null) 'operation': operation,
      if (baseRevision != null) 'base_revision': baseRevision,
      if (payloadVersion != null) 'payload_version': payloadVersion,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (createdAt != null) 'created_at': createdAt,
      if (retryCount != null) 'retry_count': retryCount,
      if (nextRetryAt != null) 'next_retry_at': nextRetryAt,
    });
  }

  SyncOutboxCompanion copyWith({
    Value<int>? queuePosition,
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? operation,
    Value<int?>? baseRevision,
    Value<int>? payloadVersion,
    Value<String>? payloadJson,
    Value<int>? createdAt,
    Value<int>? retryCount,
    Value<int>? nextRetryAt,
  }) {
    return SyncOutboxCompanion(
      queuePosition: queuePosition ?? this.queuePosition,
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      operation: operation ?? this.operation,
      baseRevision: baseRevision ?? this.baseRevision,
      payloadVersion: payloadVersion ?? this.payloadVersion,
      payloadJson: payloadJson ?? this.payloadJson,
      createdAt: createdAt ?? this.createdAt,
      retryCount: retryCount ?? this.retryCount,
      nextRetryAt: nextRetryAt ?? this.nextRetryAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (queuePosition.present) {
      map['queue_position'] = Variable<int>(queuePosition.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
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
    if (baseRevision.present) {
      map['base_revision'] = Variable<int>(baseRevision.value);
    }
    if (payloadVersion.present) {
      map['payload_version'] = Variable<int>(payloadVersion.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (retryCount.present) {
      map['retry_count'] = Variable<int>(retryCount.value);
    }
    if (nextRetryAt.present) {
      map['next_retry_at'] = Variable<int>(nextRetryAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncOutboxCompanion(')
          ..write('queuePosition: $queuePosition, ')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('operation: $operation, ')
          ..write('baseRevision: $baseRevision, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('retryCount: $retryCount, ')
          ..write('nextRetryAt: $nextRetryAt')
          ..write(')'))
        .toString();
  }
}

class SyncCursor extends Table with TableInfo<SyncCursor, SyncCursorRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  SyncCursor(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _serverCursorMeta = const VerificationMeta(
    'serverCursor',
  );
  late final GeneratedColumn<String> serverCursor = GeneratedColumn<String>(
    'server_cursor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _lastSuccessAtMeta = const VerificationMeta(
    'lastSuccessAt',
  );
  late final GeneratedColumn<int> lastSuccessAt = GeneratedColumn<int>(
    'last_success_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    serverCursor,
    lastSuccessAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_cursor';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncCursorRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('server_cursor')) {
      context.handle(
        _serverCursorMeta,
        serverCursor.isAcceptableOrUnknown(
          data['server_cursor']!,
          _serverCursorMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_serverCursorMeta);
    }
    if (data.containsKey('last_success_at')) {
      context.handle(
        _lastSuccessAtMeta,
        lastSuccessAt.isAcceptableOrUnknown(
          data['last_success_at']!,
          _lastSuccessAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastSuccessAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId};
  @override
  SyncCursorRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncCursorRow(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      serverCursor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_cursor'],
      )!,
      lastSuccessAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_success_at'],
      )!,
    );
  }

  @override
  SyncCursor createAlias(String alias) {
    return SyncCursor(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class SyncCursorRow extends DataClass implements Insertable<SyncCursorRow> {
  final String profileId;
  final String serverCursor;
  final int lastSuccessAt;
  const SyncCursorRow({
    required this.profileId,
    required this.serverCursor,
    required this.lastSuccessAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['server_cursor'] = Variable<String>(serverCursor);
    map['last_success_at'] = Variable<int>(lastSuccessAt);
    return map;
  }

  SyncCursorCompanion toCompanion(bool nullToAbsent) {
    return SyncCursorCompanion(
      profileId: Value(profileId),
      serverCursor: Value(serverCursor),
      lastSuccessAt: Value(lastSuccessAt),
    );
  }

  factory SyncCursorRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncCursorRow(
      profileId: serializer.fromJson<String>(json['profile_id']),
      serverCursor: serializer.fromJson<String>(json['server_cursor']),
      lastSuccessAt: serializer.fromJson<int>(json['last_success_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profile_id': serializer.toJson<String>(profileId),
      'server_cursor': serializer.toJson<String>(serverCursor),
      'last_success_at': serializer.toJson<int>(lastSuccessAt),
    };
  }

  SyncCursorRow copyWith({
    String? profileId,
    String? serverCursor,
    int? lastSuccessAt,
  }) => SyncCursorRow(
    profileId: profileId ?? this.profileId,
    serverCursor: serverCursor ?? this.serverCursor,
    lastSuccessAt: lastSuccessAt ?? this.lastSuccessAt,
  );
  SyncCursorRow copyWithCompanion(SyncCursorCompanion data) {
    return SyncCursorRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      serverCursor: data.serverCursor.present
          ? data.serverCursor.value
          : this.serverCursor,
      lastSuccessAt: data.lastSuccessAt.present
          ? data.lastSuccessAt.value
          : this.lastSuccessAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorRow(')
          ..write('profileId: $profileId, ')
          ..write('serverCursor: $serverCursor, ')
          ..write('lastSuccessAt: $lastSuccessAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(profileId, serverCursor, lastSuccessAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncCursorRow &&
          other.profileId == this.profileId &&
          other.serverCursor == this.serverCursor &&
          other.lastSuccessAt == this.lastSuccessAt);
}

class SyncCursorCompanion extends UpdateCompanion<SyncCursorRow> {
  final Value<String> profileId;
  final Value<String> serverCursor;
  final Value<int> lastSuccessAt;
  final Value<int> rowid;
  const SyncCursorCompanion({
    this.profileId = const Value.absent(),
    this.serverCursor = const Value.absent(),
    this.lastSuccessAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncCursorCompanion.insert({
    required String profileId,
    required String serverCursor,
    required int lastSuccessAt,
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       serverCursor = Value(serverCursor),
       lastSuccessAt = Value(lastSuccessAt);
  static Insertable<SyncCursorRow> custom({
    Expression<String>? profileId,
    Expression<String>? serverCursor,
    Expression<int>? lastSuccessAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (serverCursor != null) 'server_cursor': serverCursor,
      if (lastSuccessAt != null) 'last_success_at': lastSuccessAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncCursorCompanion copyWith({
    Value<String>? profileId,
    Value<String>? serverCursor,
    Value<int>? lastSuccessAt,
    Value<int>? rowid,
  }) {
    return SyncCursorCompanion(
      profileId: profileId ?? this.profileId,
      serverCursor: serverCursor ?? this.serverCursor,
      lastSuccessAt: lastSuccessAt ?? this.lastSuccessAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (serverCursor.present) {
      map['server_cursor'] = Variable<String>(serverCursor.value);
    }
    if (lastSuccessAt.present) {
      map['last_success_at'] = Variable<int>(lastSuccessAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncCursorCompanion(')
          ..write('profileId: $profileId, ')
          ..write('serverCursor: $serverCursor, ')
          ..write('lastSuccessAt: $lastSuccessAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ReadingDocuments extends Table
    with TableInfo<ReadingDocuments, ReadingDocumentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ReadingDocuments(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(title) > 0)',
  );
  static const VerificationMeta _privateContentKeyMeta = const VerificationMeta(
    'privateContentKey',
  );
  late final GeneratedColumn<String> privateContentKey =
      GeneratedColumn<String>(
        'private_content_key',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: 'CHECK (private_content_key NOT GLOB \'*[^a-zA-Z0-9._-]*\' AND private_content_key NOT IN (\'\', \'.\', \'..\'))',
      );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    title,
    privateContentKey,
    sourceType,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reading_documents';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadingDocumentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('private_content_key')) {
      context.handle(
        _privateContentKeyMeta,
        privateContentKey.isAcceptableOrUnknown(
          data['private_content_key']!,
          _privateContentKeyMeta,
        ),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, id},
    {privateContentKey},
  ];
  @override
  ReadingDocumentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadingDocumentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      privateContentKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}private_content_key'],
      ),
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  ReadingDocuments createAlias(String alias) {
    return ReadingDocuments(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE (profile_id, id)',
    'UNIQUE (private_content_key)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ReadingDocumentRow extends DataClass
    implements Insertable<ReadingDocumentRow> {
  final String id;
  final String profileId;
  final String title;
  final String? privateContentKey;
  final String sourceType;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const ReadingDocumentRow({
    required this.id,
    required this.profileId,
    required this.title,
    this.privateContentKey,
    required this.sourceType,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || privateContentKey != null) {
      map['private_content_key'] = Variable<String>(privateContentKey);
    }
    map['source_type'] = Variable<String>(sourceType);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  ReadingDocumentsCompanion toCompanion(bool nullToAbsent) {
    return ReadingDocumentsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      title: Value(title),
      privateContentKey: privateContentKey == null && nullToAbsent
          ? const Value.absent()
          : Value(privateContentKey),
      sourceType: Value(sourceType),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ReadingDocumentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadingDocumentRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      title: serializer.fromJson<String>(json['title']),
      privateContentKey: serializer.fromJson<String?>(
        json['private_content_key'],
      ),
      sourceType: serializer.fromJson<String>(json['source_type']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'title': serializer.toJson<String>(title),
      'private_content_key': serializer.toJson<String?>(privateContentKey),
      'source_type': serializer.toJson<String>(sourceType),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  ReadingDocumentRow copyWith({
    String? id,
    String? profileId,
    String? title,
    Value<String?> privateContentKey = const Value.absent(),
    String? sourceType,
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => ReadingDocumentRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    title: title ?? this.title,
    privateContentKey: privateContentKey.present
        ? privateContentKey.value
        : this.privateContentKey,
    sourceType: sourceType ?? this.sourceType,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ReadingDocumentRow copyWithCompanion(ReadingDocumentsCompanion data) {
    return ReadingDocumentRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      title: data.title.present ? data.title.value : this.title,
      privateContentKey: data.privateContentKey.present
          ? data.privateContentKey.value
          : this.privateContentKey,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadingDocumentRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('title: $title, ')
          ..write('privateContentKey: $privateContentKey, ')
          ..write('sourceType: $sourceType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    title,
    privateContentKey,
    sourceType,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadingDocumentRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.title == this.title &&
          other.privateContentKey == this.privateContentKey &&
          other.sourceType == this.sourceType &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class ReadingDocumentsCompanion extends UpdateCompanion<ReadingDocumentRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> title;
  final Value<String?> privateContentKey;
  final Value<String> sourceType;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const ReadingDocumentsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.title = const Value.absent(),
    this.privateContentKey = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadingDocumentsCompanion.insert({
    required String id,
    required String profileId,
    required String title,
    this.privateContentKey = const Value.absent(),
    required String sourceType,
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       title = Value(title),
       sourceType = Value(sourceType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ReadingDocumentRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? title,
    Expression<String>? privateContentKey,
    Expression<String>? sourceType,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (title != null) 'title': title,
      if (privateContentKey != null) 'private_content_key': privateContentKey,
      if (sourceType != null) 'source_type': sourceType,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadingDocumentsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? title,
    Value<String?>? privateContentKey,
    Value<String>? sourceType,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ReadingDocumentsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      title: title ?? this.title,
      privateContentKey: privateContentKey ?? this.privateContentKey,
      sourceType: sourceType ?? this.sourceType,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (privateContentKey.present) {
      map['private_content_key'] = Variable<String>(privateContentKey.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadingDocumentsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('title: $title, ')
          ..write('privateContentKey: $privateContentKey, ')
          ..write('sourceType: $sourceType, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ScanSessions extends Table with TableInfo<ScanSessions, ScanSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ScanSessions(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _documentIdMeta = const VerificationMeta(
    'documentId',
  );
  late final GeneratedColumn<String> documentId = GeneratedColumn<String>(
    'document_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    sourceType,
    documentId,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'scan_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScanSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceTypeMeta);
    }
    if (data.containsKey('document_id')) {
      context.handle(
        _documentIdMeta,
        documentId.isAcceptableOrUnknown(data['document_id']!, _documentIdMeta),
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  ScanSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScanSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      )!,
      documentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  ScanSessions createAlias(String alias) {
    return ScanSessions(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY (profile_id, document_id) REFERENCES reading_documents(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ScanSessionRow extends DataClass implements Insertable<ScanSessionRow> {
  final String id;
  final String profileId;
  final String sourceType;
  final String? documentId;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const ScanSessionRow({
    required this.id,
    required this.profileId,
    required this.sourceType,
    this.documentId,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['source_type'] = Variable<String>(sourceType);
    if (!nullToAbsent || documentId != null) {
      map['document_id'] = Variable<String>(documentId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  ScanSessionsCompanion toCompanion(bool nullToAbsent) {
    return ScanSessionsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      sourceType: Value(sourceType),
      documentId: documentId == null && nullToAbsent
          ? const Value.absent()
          : Value(documentId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ScanSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScanSessionRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      sourceType: serializer.fromJson<String>(json['source_type']),
      documentId: serializer.fromJson<String?>(json['document_id']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'source_type': serializer.toJson<String>(sourceType),
      'document_id': serializer.toJson<String?>(documentId),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  ScanSessionRow copyWith({
    String? id,
    String? profileId,
    String? sourceType,
    Value<String?> documentId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => ScanSessionRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    sourceType: sourceType ?? this.sourceType,
    documentId: documentId.present ? documentId.value : this.documentId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ScanSessionRow copyWithCompanion(ScanSessionsCompanion data) {
    return ScanSessionRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      documentId: data.documentId.present
          ? data.documentId.value
          : this.documentId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScanSessionRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('sourceType: $sourceType, ')
          ..write('documentId: $documentId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    sourceType,
    documentId,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScanSessionRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.sourceType == this.sourceType &&
          other.documentId == this.documentId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class ScanSessionsCompanion extends UpdateCompanion<ScanSessionRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> sourceType;
  final Value<String?> documentId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const ScanSessionsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.documentId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScanSessionsCompanion.insert({
    required String id,
    required String profileId,
    required String sourceType,
    this.documentId = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       sourceType = Value(sourceType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ScanSessionRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? sourceType,
    Expression<String>? documentId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (sourceType != null) 'source_type': sourceType,
      if (documentId != null) 'document_id': documentId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScanSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? sourceType,
    Value<String?>? documentId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ScanSessionsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      sourceType: sourceType ?? this.sourceType,
      documentId: documentId ?? this.documentId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (documentId.present) {
      map['document_id'] = Variable<String>(documentId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScanSessionsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('sourceType: $sourceType, ')
          ..write('documentId: $documentId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Words extends Table with TableInfo<Words, WordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Words(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(language) > 0)',
  );
  static const VerificationMeta _headwordMeta = const VerificationMeta(
    'headword',
  );
  late final GeneratedColumn<String> headword = GeneratedColumn<String>(
    'headword',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(headword) > 0)',
  );
  static const VerificationMeta _normalizedHeadwordMeta =
      const VerificationMeta('normalizedHeadword');
  late final GeneratedColumn<String> normalizedHeadword =
      GeneratedColumn<String>(
        'normalized_headword',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(normalized_headword) > 0)',
      );
  static const VerificationMeta _partOfSpeechMeta = const VerificationMeta(
    'partOfSpeech',
  );
  late final GeneratedColumn<String> partOfSpeech = GeneratedColumn<String>(
    'part_of_speech',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(part_of_speech) > 0)',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT \'new\' CHECK (status IN (\'new\', \'learning\', \'known\'))',
    defaultValue: const CustomExpression('\'new\''),
  );
  static const VerificationMeta _favoriteMeta = const VerificationMeta(
    'favorite',
  );
  late final GeneratedColumn<bool> favorite = GeneratedColumn<bool>(
    'favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT FALSE CHECK (favorite IN (0, 1))',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _personalNoteMeta = const VerificationMeta(
    'personalNote',
  );
  late final GeneratedColumn<String> personalNote = GeneratedColumn<String>(
    'personal_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    language,
    headword,
    normalizedHeadword,
    partOfSpeech,
    status,
    favorite,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
    personalNote,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'words';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('headword')) {
      context.handle(
        _headwordMeta,
        headword.isAcceptableOrUnknown(data['headword']!, _headwordMeta),
      );
    } else if (isInserting) {
      context.missing(_headwordMeta);
    }
    if (data.containsKey('normalized_headword')) {
      context.handle(
        _normalizedHeadwordMeta,
        normalizedHeadword.isAcceptableOrUnknown(
          data['normalized_headword']!,
          _normalizedHeadwordMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedHeadwordMeta);
    }
    if (data.containsKey('part_of_speech')) {
      context.handle(
        _partOfSpeechMeta,
        partOfSpeech.isAcceptableOrUnknown(
          data['part_of_speech']!,
          _partOfSpeechMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_partOfSpeechMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('favorite')) {
      context.handle(
        _favoriteMeta,
        favorite.isAcceptableOrUnknown(data['favorite']!, _favoriteMeta),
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('personal_note')) {
      context.handle(
        _personalNoteMeta,
        personalNote.isAcceptableOrUnknown(
          data['personal_note']!,
          _personalNoteMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, id},
  ];
  @override
  WordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      headword: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}headword'],
      )!,
      normalizedHeadword: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_headword'],
      )!,
      partOfSpeech: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}part_of_speech'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      favorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favorite'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
      personalNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}personal_note'],
      ),
    );
  }

  @override
  Words createAlias(String alias) {
    return Words(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE (profile_id, id)'];
  @override
  bool get dontWriteConstraints => true;
}

class WordRow extends DataClass implements Insertable<WordRow> {
  final String id;
  final String profileId;
  final String language;
  final String headword;
  final String normalizedHeadword;
  final String partOfSpeech;
  final String status;
  final bool favorite;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  final String? personalNote;
  const WordRow({
    required this.id,
    required this.profileId,
    required this.language,
    required this.headword,
    required this.normalizedHeadword,
    required this.partOfSpeech,
    required this.status,
    required this.favorite,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
    this.personalNote,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['language'] = Variable<String>(language);
    map['headword'] = Variable<String>(headword);
    map['normalized_headword'] = Variable<String>(normalizedHeadword);
    map['part_of_speech'] = Variable<String>(partOfSpeech);
    map['status'] = Variable<String>(status);
    map['favorite'] = Variable<bool>(favorite);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    if (!nullToAbsent || personalNote != null) {
      map['personal_note'] = Variable<String>(personalNote);
    }
    return map;
  }

  WordsCompanion toCompanion(bool nullToAbsent) {
    return WordsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      language: Value(language),
      headword: Value(headword),
      normalizedHeadword: Value(normalizedHeadword),
      partOfSpeech: Value(partOfSpeech),
      status: Value(status),
      favorite: Value(favorite),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      personalNote: personalNote == null && nullToAbsent
          ? const Value.absent()
          : Value(personalNote),
    );
  }

  factory WordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      language: serializer.fromJson<String>(json['language']),
      headword: serializer.fromJson<String>(json['headword']),
      normalizedHeadword: serializer.fromJson<String>(
        json['normalized_headword'],
      ),
      partOfSpeech: serializer.fromJson<String>(json['part_of_speech']),
      status: serializer.fromJson<String>(json['status']),
      favorite: serializer.fromJson<bool>(json['favorite']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
      personalNote: serializer.fromJson<String?>(json['personal_note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'language': serializer.toJson<String>(language),
      'headword': serializer.toJson<String>(headword),
      'normalized_headword': serializer.toJson<String>(normalizedHeadword),
      'part_of_speech': serializer.toJson<String>(partOfSpeech),
      'status': serializer.toJson<String>(status),
      'favorite': serializer.toJson<bool>(favorite),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
      'personal_note': serializer.toJson<String?>(personalNote),
    };
  }

  WordRow copyWith({
    String? id,
    String? profileId,
    String? language,
    String? headword,
    String? normalizedHeadword,
    String? partOfSpeech,
    String? status,
    bool? favorite,
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
    Value<String?> personalNote = const Value.absent(),
  }) => WordRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    language: language ?? this.language,
    headword: headword ?? this.headword,
    normalizedHeadword: normalizedHeadword ?? this.normalizedHeadword,
    partOfSpeech: partOfSpeech ?? this.partOfSpeech,
    status: status ?? this.status,
    favorite: favorite ?? this.favorite,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    personalNote: personalNote.present ? personalNote.value : this.personalNote,
  );
  WordRow copyWithCompanion(WordsCompanion data) {
    return WordRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      language: data.language.present ? data.language.value : this.language,
      headword: data.headword.present ? data.headword.value : this.headword,
      normalizedHeadword: data.normalizedHeadword.present
          ? data.normalizedHeadword.value
          : this.normalizedHeadword,
      partOfSpeech: data.partOfSpeech.present
          ? data.partOfSpeech.value
          : this.partOfSpeech,
      status: data.status.present ? data.status.value : this.status,
      favorite: data.favorite.present ? data.favorite.value : this.favorite,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      personalNote: data.personalNote.present
          ? data.personalNote.value
          : this.personalNote,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('language: $language, ')
          ..write('headword: $headword, ')
          ..write('normalizedHeadword: $normalizedHeadword, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('status: $status, ')
          ..write('favorite: $favorite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('personalNote: $personalNote')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    language,
    headword,
    normalizedHeadword,
    partOfSpeech,
    status,
    favorite,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
    personalNote,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.language == this.language &&
          other.headword == this.headword &&
          other.normalizedHeadword == this.normalizedHeadword &&
          other.partOfSpeech == this.partOfSpeech &&
          other.status == this.status &&
          other.favorite == this.favorite &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt &&
          other.personalNote == this.personalNote);
}

class WordsCompanion extends UpdateCompanion<WordRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> language;
  final Value<String> headword;
  final Value<String> normalizedHeadword;
  final Value<String> partOfSpeech;
  final Value<String> status;
  final Value<bool> favorite;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<String?> personalNote;
  final Value<int> rowid;
  const WordsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.language = const Value.absent(),
    this.headword = const Value.absent(),
    this.normalizedHeadword = const Value.absent(),
    this.partOfSpeech = const Value.absent(),
    this.status = const Value.absent(),
    this.favorite = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.personalNote = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordsCompanion.insert({
    required String id,
    required String profileId,
    required String language,
    required String headword,
    required String normalizedHeadword,
    required String partOfSpeech,
    this.status = const Value.absent(),
    this.favorite = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.personalNote = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       language = Value(language),
       headword = Value(headword),
       normalizedHeadword = Value(normalizedHeadword),
       partOfSpeech = Value(partOfSpeech),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WordRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? language,
    Expression<String>? headword,
    Expression<String>? normalizedHeadword,
    Expression<String>? partOfSpeech,
    Expression<String>? status,
    Expression<bool>? favorite,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<String>? personalNote,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (language != null) 'language': language,
      if (headword != null) 'headword': headword,
      if (normalizedHeadword != null) 'normalized_headword': normalizedHeadword,
      if (partOfSpeech != null) 'part_of_speech': partOfSpeech,
      if (status != null) 'status': status,
      if (favorite != null) 'favorite': favorite,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (personalNote != null) 'personal_note': personalNote,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? language,
    Value<String>? headword,
    Value<String>? normalizedHeadword,
    Value<String>? partOfSpeech,
    Value<String>? status,
    Value<bool>? favorite,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<String?>? personalNote,
    Value<int>? rowid,
  }) {
    return WordsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      language: language ?? this.language,
      headword: headword ?? this.headword,
      normalizedHeadword: normalizedHeadword ?? this.normalizedHeadword,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      status: status ?? this.status,
      favorite: favorite ?? this.favorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      personalNote: personalNote ?? this.personalNote,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (headword.present) {
      map['headword'] = Variable<String>(headword.value);
    }
    if (normalizedHeadword.present) {
      map['normalized_headword'] = Variable<String>(normalizedHeadword.value);
    }
    if (partOfSpeech.present) {
      map['part_of_speech'] = Variable<String>(partOfSpeech.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (favorite.present) {
      map['favorite'] = Variable<bool>(favorite.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (personalNote.present) {
      map['personal_note'] = Variable<String>(personalNote.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('language: $language, ')
          ..write('headword: $headword, ')
          ..write('normalizedHeadword: $normalizedHeadword, ')
          ..write('partOfSpeech: $partOfSpeech, ')
          ..write('status: $status, ')
          ..write('favorite: $favorite, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('personalNote: $personalNote, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class LearningEvents extends Table
    with TableInfo<LearningEvents, LearningEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LearningEvents(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (type IN (\'answer\', \'study\', \'mastery\'))',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _skillCodeMeta = const VerificationMeta(
    'skillCode',
  );
  late final GeneratedColumn<String> skillCode = GeneratedColumn<String>(
    'skill_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (length(skill_code) BETWEEN 1 AND 64)',
  );
  static const VerificationMeta _eventAtMeta = const VerificationMeta(
    'eventAt',
  );
  late final GeneratedColumn<int> eventAt = GeneratedColumn<int>(
    'event_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _correctMeta = const VerificationMeta(
    'correct',
  );
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (correct IN (0, 1))',
  );
  static const VerificationMeta _responseMsMeta = const VerificationMeta(
    'responseMs',
  );
  late final GeneratedColumn<int> responseMs = GeneratedColumn<int>(
    'response_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (response_ms >= 0)',
  );
  static const VerificationMeta _activeSecondsMeta = const VerificationMeta(
    'activeSeconds',
  );
  late final GeneratedColumn<int> activeSeconds = GeneratedColumn<int>(
    'active_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (active_seconds >= 0)',
  );
  static const VerificationMeta _masteryMeta = const VerificationMeta(
    'mastery',
  );
  late final GeneratedColumn<double> mastery = GeneratedColumn<double>(
    'mastery',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (mastery BETWEEN 0 AND 1)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    type,
    wordId,
    skillCode,
    eventAt,
    correct,
    responseMs,
    activeSeconds,
    mastery,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learning_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearningEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    }
    if (data.containsKey('skill_code')) {
      context.handle(
        _skillCodeMeta,
        skillCode.isAcceptableOrUnknown(data['skill_code']!, _skillCodeMeta),
      );
    }
    if (data.containsKey('event_at')) {
      context.handle(
        _eventAtMeta,
        eventAt.isAcceptableOrUnknown(data['event_at']!, _eventAtMeta),
      );
    } else if (isInserting) {
      context.missing(_eventAtMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(
        _correctMeta,
        correct.isAcceptableOrUnknown(data['correct']!, _correctMeta),
      );
    }
    if (data.containsKey('response_ms')) {
      context.handle(
        _responseMsMeta,
        responseMs.isAcceptableOrUnknown(data['response_ms']!, _responseMsMeta),
      );
    }
    if (data.containsKey('active_seconds')) {
      context.handle(
        _activeSecondsMeta,
        activeSeconds.isAcceptableOrUnknown(
          data['active_seconds']!,
          _activeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('mastery')) {
      context.handle(
        _masteryMeta,
        mastery.isAcceptableOrUnknown(data['mastery']!, _masteryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LearningEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearningEventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      ),
      skillCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}skill_code'],
      ),
      eventAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_at'],
      )!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      ),
      responseMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}response_ms'],
      ),
      activeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_seconds'],
      ),
      mastery: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}mastery'],
      ),
    );
  }

  @override
  LearningEvents createAlias(String alias) {
    return LearningEvents(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK ((type = \'answer\' AND correct IS NOT NULL AND response_ms IS NOT NULL) OR (type = \'study\' AND active_seconds IS NOT NULL) OR (type = \'mastery\' AND word_id IS NOT NULL AND mastery IS NOT NULL))',
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class LearningEventRow extends DataClass
    implements Insertable<LearningEventRow> {
  final String id;
  final String profileId;
  final String type;
  final String? wordId;
  final String? skillCode;
  final int eventAt;
  final bool? correct;
  final int? responseMs;
  final int? activeSeconds;
  final double? mastery;
  const LearningEventRow({
    required this.id,
    required this.profileId,
    required this.type,
    this.wordId,
    this.skillCode,
    required this.eventAt,
    this.correct,
    this.responseMs,
    this.activeSeconds,
    this.mastery,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || wordId != null) {
      map['word_id'] = Variable<String>(wordId);
    }
    if (!nullToAbsent || skillCode != null) {
      map['skill_code'] = Variable<String>(skillCode);
    }
    map['event_at'] = Variable<int>(eventAt);
    if (!nullToAbsent || correct != null) {
      map['correct'] = Variable<bool>(correct);
    }
    if (!nullToAbsent || responseMs != null) {
      map['response_ms'] = Variable<int>(responseMs);
    }
    if (!nullToAbsent || activeSeconds != null) {
      map['active_seconds'] = Variable<int>(activeSeconds);
    }
    if (!nullToAbsent || mastery != null) {
      map['mastery'] = Variable<double>(mastery);
    }
    return map;
  }

  LearningEventsCompanion toCompanion(bool nullToAbsent) {
    return LearningEventsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      type: Value(type),
      wordId: wordId == null && nullToAbsent
          ? const Value.absent()
          : Value(wordId),
      skillCode: skillCode == null && nullToAbsent
          ? const Value.absent()
          : Value(skillCode),
      eventAt: Value(eventAt),
      correct: correct == null && nullToAbsent
          ? const Value.absent()
          : Value(correct),
      responseMs: responseMs == null && nullToAbsent
          ? const Value.absent()
          : Value(responseMs),
      activeSeconds: activeSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(activeSeconds),
      mastery: mastery == null && nullToAbsent
          ? const Value.absent()
          : Value(mastery),
    );
  }

  factory LearningEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearningEventRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      type: serializer.fromJson<String>(json['type']),
      wordId: serializer.fromJson<String?>(json['word_id']),
      skillCode: serializer.fromJson<String?>(json['skill_code']),
      eventAt: serializer.fromJson<int>(json['event_at']),
      correct: serializer.fromJson<bool?>(json['correct']),
      responseMs: serializer.fromJson<int?>(json['response_ms']),
      activeSeconds: serializer.fromJson<int?>(json['active_seconds']),
      mastery: serializer.fromJson<double?>(json['mastery']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'type': serializer.toJson<String>(type),
      'word_id': serializer.toJson<String?>(wordId),
      'skill_code': serializer.toJson<String?>(skillCode),
      'event_at': serializer.toJson<int>(eventAt),
      'correct': serializer.toJson<bool?>(correct),
      'response_ms': serializer.toJson<int?>(responseMs),
      'active_seconds': serializer.toJson<int?>(activeSeconds),
      'mastery': serializer.toJson<double?>(mastery),
    };
  }

  LearningEventRow copyWith({
    String? id,
    String? profileId,
    String? type,
    Value<String?> wordId = const Value.absent(),
    Value<String?> skillCode = const Value.absent(),
    int? eventAt,
    Value<bool?> correct = const Value.absent(),
    Value<int?> responseMs = const Value.absent(),
    Value<int?> activeSeconds = const Value.absent(),
    Value<double?> mastery = const Value.absent(),
  }) => LearningEventRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    type: type ?? this.type,
    wordId: wordId.present ? wordId.value : this.wordId,
    skillCode: skillCode.present ? skillCode.value : this.skillCode,
    eventAt: eventAt ?? this.eventAt,
    correct: correct.present ? correct.value : this.correct,
    responseMs: responseMs.present ? responseMs.value : this.responseMs,
    activeSeconds: activeSeconds.present
        ? activeSeconds.value
        : this.activeSeconds,
    mastery: mastery.present ? mastery.value : this.mastery,
  );
  LearningEventRow copyWithCompanion(LearningEventsCompanion data) {
    return LearningEventRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      type: data.type.present ? data.type.value : this.type,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      skillCode: data.skillCode.present ? data.skillCode.value : this.skillCode,
      eventAt: data.eventAt.present ? data.eventAt.value : this.eventAt,
      correct: data.correct.present ? data.correct.value : this.correct,
      responseMs: data.responseMs.present
          ? data.responseMs.value
          : this.responseMs,
      activeSeconds: data.activeSeconds.present
          ? data.activeSeconds.value
          : this.activeSeconds,
      mastery: data.mastery.present ? data.mastery.value : this.mastery,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearningEventRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('type: $type, ')
          ..write('wordId: $wordId, ')
          ..write('skillCode: $skillCode, ')
          ..write('eventAt: $eventAt, ')
          ..write('correct: $correct, ')
          ..write('responseMs: $responseMs, ')
          ..write('activeSeconds: $activeSeconds, ')
          ..write('mastery: $mastery')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    type,
    wordId,
    skillCode,
    eventAt,
    correct,
    responseMs,
    activeSeconds,
    mastery,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearningEventRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.type == this.type &&
          other.wordId == this.wordId &&
          other.skillCode == this.skillCode &&
          other.eventAt == this.eventAt &&
          other.correct == this.correct &&
          other.responseMs == this.responseMs &&
          other.activeSeconds == this.activeSeconds &&
          other.mastery == this.mastery);
}

class LearningEventsCompanion extends UpdateCompanion<LearningEventRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> type;
  final Value<String?> wordId;
  final Value<String?> skillCode;
  final Value<int> eventAt;
  final Value<bool?> correct;
  final Value<int?> responseMs;
  final Value<int?> activeSeconds;
  final Value<double?> mastery;
  final Value<int> rowid;
  const LearningEventsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.type = const Value.absent(),
    this.wordId = const Value.absent(),
    this.skillCode = const Value.absent(),
    this.eventAt = const Value.absent(),
    this.correct = const Value.absent(),
    this.responseMs = const Value.absent(),
    this.activeSeconds = const Value.absent(),
    this.mastery = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearningEventsCompanion.insert({
    required String id,
    required String profileId,
    required String type,
    this.wordId = const Value.absent(),
    this.skillCode = const Value.absent(),
    required int eventAt,
    this.correct = const Value.absent(),
    this.responseMs = const Value.absent(),
    this.activeSeconds = const Value.absent(),
    this.mastery = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       type = Value(type),
       eventAt = Value(eventAt);
  static Insertable<LearningEventRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? type,
    Expression<String>? wordId,
    Expression<String>? skillCode,
    Expression<int>? eventAt,
    Expression<bool>? correct,
    Expression<int>? responseMs,
    Expression<int>? activeSeconds,
    Expression<double>? mastery,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (type != null) 'type': type,
      if (wordId != null) 'word_id': wordId,
      if (skillCode != null) 'skill_code': skillCode,
      if (eventAt != null) 'event_at': eventAt,
      if (correct != null) 'correct': correct,
      if (responseMs != null) 'response_ms': responseMs,
      if (activeSeconds != null) 'active_seconds': activeSeconds,
      if (mastery != null) 'mastery': mastery,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearningEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? type,
    Value<String?>? wordId,
    Value<String?>? skillCode,
    Value<int>? eventAt,
    Value<bool?>? correct,
    Value<int?>? responseMs,
    Value<int?>? activeSeconds,
    Value<double?>? mastery,
    Value<int>? rowid,
  }) {
    return LearningEventsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      type: type ?? this.type,
      wordId: wordId ?? this.wordId,
      skillCode: skillCode ?? this.skillCode,
      eventAt: eventAt ?? this.eventAt,
      correct: correct ?? this.correct,
      responseMs: responseMs ?? this.responseMs,
      activeSeconds: activeSeconds ?? this.activeSeconds,
      mastery: mastery ?? this.mastery,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (skillCode.present) {
      map['skill_code'] = Variable<String>(skillCode.value);
    }
    if (eventAt.present) {
      map['event_at'] = Variable<int>(eventAt.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (responseMs.present) {
      map['response_ms'] = Variable<int>(responseMs.value);
    }
    if (activeSeconds.present) {
      map['active_seconds'] = Variable<int>(activeSeconds.value);
    }
    if (mastery.present) {
      map['mastery'] = Variable<double>(mastery.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearningEventsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('type: $type, ')
          ..write('wordId: $wordId, ')
          ..write('skillCode: $skillCode, ')
          ..write('eventAt: $eventAt, ')
          ..write('correct: $correct, ')
          ..write('responseMs: $responseMs, ')
          ..write('activeSeconds: $activeSeconds, ')
          ..write('mastery: $mastery, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class LearnerFeatures extends Table
    with TableInfo<LearnerFeatures, LearnerFeatureRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LearnerFeatures(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _featureKeyMeta = const VerificationMeta(
    'featureKey',
  );
  late final GeneratedColumn<String> featureKey = GeneratedColumn<String>(
    'feature_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(feature_key) BETWEEN 1 AND 64)',
  );
  static const VerificationMeta _aggregateMeta = const VerificationMeta(
    'aggregate',
  );
  late final GeneratedColumn<double> aggregate = GeneratedColumn<double>(
    'aggregate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sampleCountMeta = const VerificationMeta(
    'sampleCount',
  );
  late final GeneratedColumn<int> sampleCount = GeneratedColumn<int>(
    'sample_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (sample_count >= 0)',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _featureVersionMeta = const VerificationMeta(
    'featureVersion',
  );
  late final GeneratedColumn<int> featureVersion = GeneratedColumn<int>(
    'feature_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (feature_version > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    wordId,
    featureKey,
    aggregate,
    sampleCount,
    updatedAt,
    featureVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learner_features';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearnerFeatureRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    }
    if (data.containsKey('feature_key')) {
      context.handle(
        _featureKeyMeta,
        featureKey.isAcceptableOrUnknown(data['feature_key']!, _featureKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_featureKeyMeta);
    }
    if (data.containsKey('aggregate')) {
      context.handle(
        _aggregateMeta,
        aggregate.isAcceptableOrUnknown(data['aggregate']!, _aggregateMeta),
      );
    } else if (isInserting) {
      context.missing(_aggregateMeta);
    }
    if (data.containsKey('sample_count')) {
      context.handle(
        _sampleCountMeta,
        sampleCount.isAcceptableOrUnknown(
          data['sample_count']!,
          _sampleCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sampleCountMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('feature_version')) {
      context.handle(
        _featureVersionMeta,
        featureVersion.isAcceptableOrUnknown(
          data['feature_version']!,
          _featureVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_featureVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LearnerFeatureRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearnerFeatureRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      ),
      featureKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}feature_key'],
      )!,
      aggregate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}aggregate'],
      )!,
      sampleCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sample_count'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      featureVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}feature_version'],
      )!,
    );
  }

  @override
  LearnerFeatures createAlias(String alias) {
    return LearnerFeatures(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class LearnerFeatureRow extends DataClass
    implements Insertable<LearnerFeatureRow> {
  final String id;
  final String profileId;
  final String? wordId;
  final String featureKey;
  final double aggregate;
  final int sampleCount;
  final int updatedAt;
  final int featureVersion;
  const LearnerFeatureRow({
    required this.id,
    required this.profileId,
    this.wordId,
    required this.featureKey,
    required this.aggregate,
    required this.sampleCount,
    required this.updatedAt,
    required this.featureVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    if (!nullToAbsent || wordId != null) {
      map['word_id'] = Variable<String>(wordId);
    }
    map['feature_key'] = Variable<String>(featureKey);
    map['aggregate'] = Variable<double>(aggregate);
    map['sample_count'] = Variable<int>(sampleCount);
    map['updated_at'] = Variable<int>(updatedAt);
    map['feature_version'] = Variable<int>(featureVersion);
    return map;
  }

  LearnerFeaturesCompanion toCompanion(bool nullToAbsent) {
    return LearnerFeaturesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      wordId: wordId == null && nullToAbsent
          ? const Value.absent()
          : Value(wordId),
      featureKey: Value(featureKey),
      aggregate: Value(aggregate),
      sampleCount: Value(sampleCount),
      updatedAt: Value(updatedAt),
      featureVersion: Value(featureVersion),
    );
  }

  factory LearnerFeatureRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearnerFeatureRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      wordId: serializer.fromJson<String?>(json['word_id']),
      featureKey: serializer.fromJson<String>(json['feature_key']),
      aggregate: serializer.fromJson<double>(json['aggregate']),
      sampleCount: serializer.fromJson<int>(json['sample_count']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      featureVersion: serializer.fromJson<int>(json['feature_version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'word_id': serializer.toJson<String?>(wordId),
      'feature_key': serializer.toJson<String>(featureKey),
      'aggregate': serializer.toJson<double>(aggregate),
      'sample_count': serializer.toJson<int>(sampleCount),
      'updated_at': serializer.toJson<int>(updatedAt),
      'feature_version': serializer.toJson<int>(featureVersion),
    };
  }

  LearnerFeatureRow copyWith({
    String? id,
    String? profileId,
    Value<String?> wordId = const Value.absent(),
    String? featureKey,
    double? aggregate,
    int? sampleCount,
    int? updatedAt,
    int? featureVersion,
  }) => LearnerFeatureRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    wordId: wordId.present ? wordId.value : this.wordId,
    featureKey: featureKey ?? this.featureKey,
    aggregate: aggregate ?? this.aggregate,
    sampleCount: sampleCount ?? this.sampleCount,
    updatedAt: updatedAt ?? this.updatedAt,
    featureVersion: featureVersion ?? this.featureVersion,
  );
  LearnerFeatureRow copyWithCompanion(LearnerFeaturesCompanion data) {
    return LearnerFeatureRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      featureKey: data.featureKey.present
          ? data.featureKey.value
          : this.featureKey,
      aggregate: data.aggregate.present ? data.aggregate.value : this.aggregate,
      sampleCount: data.sampleCount.present
          ? data.sampleCount.value
          : this.sampleCount,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      featureVersion: data.featureVersion.present
          ? data.featureVersion.value
          : this.featureVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearnerFeatureRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('featureKey: $featureKey, ')
          ..write('aggregate: $aggregate, ')
          ..write('sampleCount: $sampleCount, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('featureVersion: $featureVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    wordId,
    featureKey,
    aggregate,
    sampleCount,
    updatedAt,
    featureVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearnerFeatureRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.wordId == this.wordId &&
          other.featureKey == this.featureKey &&
          other.aggregate == this.aggregate &&
          other.sampleCount == this.sampleCount &&
          other.updatedAt == this.updatedAt &&
          other.featureVersion == this.featureVersion);
}

class LearnerFeaturesCompanion extends UpdateCompanion<LearnerFeatureRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String?> wordId;
  final Value<String> featureKey;
  final Value<double> aggregate;
  final Value<int> sampleCount;
  final Value<int> updatedAt;
  final Value<int> featureVersion;
  final Value<int> rowid;
  const LearnerFeaturesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.featureKey = const Value.absent(),
    this.aggregate = const Value.absent(),
    this.sampleCount = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.featureVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearnerFeaturesCompanion.insert({
    required String id,
    required String profileId,
    this.wordId = const Value.absent(),
    required String featureKey,
    required double aggregate,
    required int sampleCount,
    required int updatedAt,
    required int featureVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       featureKey = Value(featureKey),
       aggregate = Value(aggregate),
       sampleCount = Value(sampleCount),
       updatedAt = Value(updatedAt),
       featureVersion = Value(featureVersion);
  static Insertable<LearnerFeatureRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? wordId,
    Expression<String>? featureKey,
    Expression<double>? aggregate,
    Expression<int>? sampleCount,
    Expression<int>? updatedAt,
    Expression<int>? featureVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (wordId != null) 'word_id': wordId,
      if (featureKey != null) 'feature_key': featureKey,
      if (aggregate != null) 'aggregate': aggregate,
      if (sampleCount != null) 'sample_count': sampleCount,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (featureVersion != null) 'feature_version': featureVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearnerFeaturesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String?>? wordId,
    Value<String>? featureKey,
    Value<double>? aggregate,
    Value<int>? sampleCount,
    Value<int>? updatedAt,
    Value<int>? featureVersion,
    Value<int>? rowid,
  }) {
    return LearnerFeaturesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      wordId: wordId ?? this.wordId,
      featureKey: featureKey ?? this.featureKey,
      aggregate: aggregate ?? this.aggregate,
      sampleCount: sampleCount ?? this.sampleCount,
      updatedAt: updatedAt ?? this.updatedAt,
      featureVersion: featureVersion ?? this.featureVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (featureKey.present) {
      map['feature_key'] = Variable<String>(featureKey.value);
    }
    if (aggregate.present) {
      map['aggregate'] = Variable<double>(aggregate.value);
    }
    if (sampleCount.present) {
      map['sample_count'] = Variable<int>(sampleCount.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (featureVersion.present) {
      map['feature_version'] = Variable<int>(featureVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearnerFeaturesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('featureKey: $featureKey, ')
          ..write('aggregate: $aggregate, ')
          ..write('sampleCount: $sampleCount, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('featureVersion: $featureVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class LexiconEntries extends Table
    with TableInfo<LexiconEntries, LexiconEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LexiconEntries(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _normalizedWordMeta = const VerificationMeta(
    'normalizedWord',
  );
  late final GeneratedColumn<String> normalizedWord = GeneratedColumn<String>(
    'normalized_word',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _entryKeyMeta = const VerificationMeta(
    'entryKey',
  );
  late final GeneratedColumn<String> entryKey = GeneratedColumn<String>(
    'entry_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _glossMeta = const VerificationMeta('gloss');
  late final GeneratedColumn<String> gloss = GeneratedColumn<String>(
    'gloss',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  late final GeneratedColumn<double> frequency = GeneratedColumn<double>(
    'frequency',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (frequency >= 0)',
  );
  static const VerificationMeta _levelCodeMeta = const VerificationMeta(
    'levelCode',
  );
  late final GeneratedColumn<String> levelCode = GeneratedColumn<String>(
    'level_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _topicCodeMeta = const VerificationMeta(
    'topicCode',
  );
  late final GeneratedColumn<String> topicCode = GeneratedColumn<String>(
    'topic_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  late final GeneratedColumn<String> sourceId = GeneratedColumn<String>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    language,
    normalizedWord,
    entryKey,
    gloss,
    frequency,
    levelCode,
    topicCode,
    sourceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lexicon_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<LexiconEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    } else if (isInserting) {
      context.missing(_languageMeta);
    }
    if (data.containsKey('normalized_word')) {
      context.handle(
        _normalizedWordMeta,
        normalizedWord.isAcceptableOrUnknown(
          data['normalized_word']!,
          _normalizedWordMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_normalizedWordMeta);
    }
    if (data.containsKey('entry_key')) {
      context.handle(
        _entryKeyMeta,
        entryKey.isAcceptableOrUnknown(data['entry_key']!, _entryKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_entryKeyMeta);
    }
    if (data.containsKey('gloss')) {
      context.handle(
        _glossMeta,
        gloss.isAcceptableOrUnknown(data['gloss']!, _glossMeta),
      );
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    }
    if (data.containsKey('level_code')) {
      context.handle(
        _levelCodeMeta,
        levelCode.isAcceptableOrUnknown(data['level_code']!, _levelCodeMeta),
      );
    }
    if (data.containsKey('topic_code')) {
      context.handle(
        _topicCodeMeta,
        topicCode.isAcceptableOrUnknown(data['topic_code']!, _topicCodeMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {sourceId, language, normalizedWord, entryKey},
  ];
  @override
  LexiconEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LexiconEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      )!,
      normalizedWord: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_word'],
      )!,
      entryKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entry_key'],
      )!,
      gloss: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gloss'],
      ),
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}frequency'],
      ),
      levelCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level_code'],
      ),
      topicCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}topic_code'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_id'],
      )!,
    );
  }

  @override
  LexiconEntries createAlias(String alias) {
    return LexiconEntries(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE (source_id, language, normalized_word, entry_key)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class LexiconEntryRow extends DataClass implements Insertable<LexiconEntryRow> {
  final String id;
  final String language;
  final String normalizedWord;
  final String entryKey;
  final String? gloss;
  final double? frequency;
  final String? levelCode;
  final String? topicCode;
  final String sourceId;
  const LexiconEntryRow({
    required this.id,
    required this.language,
    required this.normalizedWord,
    required this.entryKey,
    this.gloss,
    this.frequency,
    this.levelCode,
    this.topicCode,
    required this.sourceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['language'] = Variable<String>(language);
    map['normalized_word'] = Variable<String>(normalizedWord);
    map['entry_key'] = Variable<String>(entryKey);
    if (!nullToAbsent || gloss != null) {
      map['gloss'] = Variable<String>(gloss);
    }
    if (!nullToAbsent || frequency != null) {
      map['frequency'] = Variable<double>(frequency);
    }
    if (!nullToAbsent || levelCode != null) {
      map['level_code'] = Variable<String>(levelCode);
    }
    if (!nullToAbsent || topicCode != null) {
      map['topic_code'] = Variable<String>(topicCode);
    }
    map['source_id'] = Variable<String>(sourceId);
    return map;
  }

  LexiconEntriesCompanion toCompanion(bool nullToAbsent) {
    return LexiconEntriesCompanion(
      id: Value(id),
      language: Value(language),
      normalizedWord: Value(normalizedWord),
      entryKey: Value(entryKey),
      gloss: gloss == null && nullToAbsent
          ? const Value.absent()
          : Value(gloss),
      frequency: frequency == null && nullToAbsent
          ? const Value.absent()
          : Value(frequency),
      levelCode: levelCode == null && nullToAbsent
          ? const Value.absent()
          : Value(levelCode),
      topicCode: topicCode == null && nullToAbsent
          ? const Value.absent()
          : Value(topicCode),
      sourceId: Value(sourceId),
    );
  }

  factory LexiconEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LexiconEntryRow(
      id: serializer.fromJson<String>(json['id']),
      language: serializer.fromJson<String>(json['language']),
      normalizedWord: serializer.fromJson<String>(json['normalized_word']),
      entryKey: serializer.fromJson<String>(json['entry_key']),
      gloss: serializer.fromJson<String?>(json['gloss']),
      frequency: serializer.fromJson<double?>(json['frequency']),
      levelCode: serializer.fromJson<String?>(json['level_code']),
      topicCode: serializer.fromJson<String?>(json['topic_code']),
      sourceId: serializer.fromJson<String>(json['source_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'language': serializer.toJson<String>(language),
      'normalized_word': serializer.toJson<String>(normalizedWord),
      'entry_key': serializer.toJson<String>(entryKey),
      'gloss': serializer.toJson<String?>(gloss),
      'frequency': serializer.toJson<double?>(frequency),
      'level_code': serializer.toJson<String?>(levelCode),
      'topic_code': serializer.toJson<String?>(topicCode),
      'source_id': serializer.toJson<String>(sourceId),
    };
  }

  LexiconEntryRow copyWith({
    String? id,
    String? language,
    String? normalizedWord,
    String? entryKey,
    Value<String?> gloss = const Value.absent(),
    Value<double?> frequency = const Value.absent(),
    Value<String?> levelCode = const Value.absent(),
    Value<String?> topicCode = const Value.absent(),
    String? sourceId,
  }) => LexiconEntryRow(
    id: id ?? this.id,
    language: language ?? this.language,
    normalizedWord: normalizedWord ?? this.normalizedWord,
    entryKey: entryKey ?? this.entryKey,
    gloss: gloss.present ? gloss.value : this.gloss,
    frequency: frequency.present ? frequency.value : this.frequency,
    levelCode: levelCode.present ? levelCode.value : this.levelCode,
    topicCode: topicCode.present ? topicCode.value : this.topicCode,
    sourceId: sourceId ?? this.sourceId,
  );
  LexiconEntryRow copyWithCompanion(LexiconEntriesCompanion data) {
    return LexiconEntryRow(
      id: data.id.present ? data.id.value : this.id,
      language: data.language.present ? data.language.value : this.language,
      normalizedWord: data.normalizedWord.present
          ? data.normalizedWord.value
          : this.normalizedWord,
      entryKey: data.entryKey.present ? data.entryKey.value : this.entryKey,
      gloss: data.gloss.present ? data.gloss.value : this.gloss,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      levelCode: data.levelCode.present ? data.levelCode.value : this.levelCode,
      topicCode: data.topicCode.present ? data.topicCode.value : this.topicCode,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LexiconEntryRow(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('normalizedWord: $normalizedWord, ')
          ..write('entryKey: $entryKey, ')
          ..write('gloss: $gloss, ')
          ..write('frequency: $frequency, ')
          ..write('levelCode: $levelCode, ')
          ..write('topicCode: $topicCode, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    language,
    normalizedWord,
    entryKey,
    gloss,
    frequency,
    levelCode,
    topicCode,
    sourceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LexiconEntryRow &&
          other.id == this.id &&
          other.language == this.language &&
          other.normalizedWord == this.normalizedWord &&
          other.entryKey == this.entryKey &&
          other.gloss == this.gloss &&
          other.frequency == this.frequency &&
          other.levelCode == this.levelCode &&
          other.topicCode == this.topicCode &&
          other.sourceId == this.sourceId);
}

class LexiconEntriesCompanion extends UpdateCompanion<LexiconEntryRow> {
  final Value<String> id;
  final Value<String> language;
  final Value<String> normalizedWord;
  final Value<String> entryKey;
  final Value<String?> gloss;
  final Value<double?> frequency;
  final Value<String?> levelCode;
  final Value<String?> topicCode;
  final Value<String> sourceId;
  final Value<int> rowid;
  const LexiconEntriesCompanion({
    this.id = const Value.absent(),
    this.language = const Value.absent(),
    this.normalizedWord = const Value.absent(),
    this.entryKey = const Value.absent(),
    this.gloss = const Value.absent(),
    this.frequency = const Value.absent(),
    this.levelCode = const Value.absent(),
    this.topicCode = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LexiconEntriesCompanion.insert({
    required String id,
    required String language,
    required String normalizedWord,
    required String entryKey,
    this.gloss = const Value.absent(),
    this.frequency = const Value.absent(),
    this.levelCode = const Value.absent(),
    this.topicCode = const Value.absent(),
    required String sourceId,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       language = Value(language),
       normalizedWord = Value(normalizedWord),
       entryKey = Value(entryKey),
       sourceId = Value(sourceId);
  static Insertable<LexiconEntryRow> custom({
    Expression<String>? id,
    Expression<String>? language,
    Expression<String>? normalizedWord,
    Expression<String>? entryKey,
    Expression<String>? gloss,
    Expression<double>? frequency,
    Expression<String>? levelCode,
    Expression<String>? topicCode,
    Expression<String>? sourceId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (language != null) 'language': language,
      if (normalizedWord != null) 'normalized_word': normalizedWord,
      if (entryKey != null) 'entry_key': entryKey,
      if (gloss != null) 'gloss': gloss,
      if (frequency != null) 'frequency': frequency,
      if (levelCode != null) 'level_code': levelCode,
      if (topicCode != null) 'topic_code': topicCode,
      if (sourceId != null) 'source_id': sourceId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LexiconEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? language,
    Value<String>? normalizedWord,
    Value<String>? entryKey,
    Value<String?>? gloss,
    Value<double?>? frequency,
    Value<String?>? levelCode,
    Value<String?>? topicCode,
    Value<String>? sourceId,
    Value<int>? rowid,
  }) {
    return LexiconEntriesCompanion(
      id: id ?? this.id,
      language: language ?? this.language,
      normalizedWord: normalizedWord ?? this.normalizedWord,
      entryKey: entryKey ?? this.entryKey,
      gloss: gloss ?? this.gloss,
      frequency: frequency ?? this.frequency,
      levelCode: levelCode ?? this.levelCode,
      topicCode: topicCode ?? this.topicCode,
      sourceId: sourceId ?? this.sourceId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (normalizedWord.present) {
      map['normalized_word'] = Variable<String>(normalizedWord.value);
    }
    if (entryKey.present) {
      map['entry_key'] = Variable<String>(entryKey.value);
    }
    if (gloss.present) {
      map['gloss'] = Variable<String>(gloss.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<double>(frequency.value);
    }
    if (levelCode.present) {
      map['level_code'] = Variable<String>(levelCode.value);
    }
    if (topicCode.present) {
      map['topic_code'] = Variable<String>(topicCode.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<String>(sourceId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LexiconEntriesCompanion(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('normalizedWord: $normalizedWord, ')
          ..write('entryKey: $entryKey, ')
          ..write('gloss: $gloss, ')
          ..write('frequency: $frequency, ')
          ..write('levelCode: $levelCode, ')
          ..write('topicCode: $topicCode, ')
          ..write('sourceId: $sourceId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class RecommendationEvents extends Table
    with TableInfo<RecommendationEvents, RecommendationEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  RecommendationEvents(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _candidateIdMeta = const VerificationMeta(
    'candidateId',
  );
  late final GeneratedColumn<String> candidateId = GeneratedColumn<String>(
    'candidate_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _lexiconEntryIdMeta = const VerificationMeta(
    'lexiconEntryId',
  );
  late final GeneratedColumn<String> lexiconEntryId = GeneratedColumn<String>(
    'lexicon_entry_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'REFERENCES lexicon_entries(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _impressionIdMeta = const VerificationMeta(
    'impressionId',
  );
  late final GeneratedColumn<String> impressionId = GeneratedColumn<String>(
    'impression_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _impressionKindMeta = const VerificationMeta(
    'impressionKind',
  );
  late final GeneratedColumn<String> impressionKind = GeneratedColumn<String>(
    'impression_kind',
    aliasedName,
    true,
    generatedAs: GeneratedAs(const CustomExpression('\'shown\''), true),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'GENERATED ALWAYS AS (\'shown\') STORED',
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (kind IN (\'shown\', \'accepted\', \'rejected\', \'ignored\', \'already_known\', \'feedback\'))',
  );
  static const VerificationMeta _eventAtMeta = const VerificationMeta(
    'eventAt',
  );
  late final GeneratedColumn<int> eventAt = GeneratedColumn<int>(
    'event_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _engineVersionMeta = const VerificationMeta(
    'engineVersion',
  );
  late final GeneratedColumn<String> engineVersion = GeneratedColumn<String>(
    'engine_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _reasonCodeMeta = const VerificationMeta(
    'reasonCode',
  );
  late final GeneratedColumn<String> reasonCode = GeneratedColumn<String>(
    'reason_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (length(reason_code) BETWEEN 1 AND 64)',
  );
  static const VerificationMeta _feedbackScoreMeta = const VerificationMeta(
    'feedbackScore',
  );
  late final GeneratedColumn<int> feedbackScore = GeneratedColumn<int>(
    'feedback_score',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (feedback_score BETWEEN 1 AND 5)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    candidateId,
    lexiconEntryId,
    impressionId,
    impressionKind,
    kind,
    eventAt,
    engineVersion,
    reasonCode,
    feedbackScore,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recommendation_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecommendationEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('candidate_id')) {
      context.handle(
        _candidateIdMeta,
        candidateId.isAcceptableOrUnknown(
          data['candidate_id']!,
          _candidateIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_candidateIdMeta);
    }
    if (data.containsKey('lexicon_entry_id')) {
      context.handle(
        _lexiconEntryIdMeta,
        lexiconEntryId.isAcceptableOrUnknown(
          data['lexicon_entry_id']!,
          _lexiconEntryIdMeta,
        ),
      );
    }
    if (data.containsKey('impression_id')) {
      context.handle(
        _impressionIdMeta,
        impressionId.isAcceptableOrUnknown(
          data['impression_id']!,
          _impressionIdMeta,
        ),
      );
    }
    if (data.containsKey('impression_kind')) {
      context.handle(
        _impressionKindMeta,
        impressionKind.isAcceptableOrUnknown(
          data['impression_kind']!,
          _impressionKindMeta,
        ),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('event_at')) {
      context.handle(
        _eventAtMeta,
        eventAt.isAcceptableOrUnknown(data['event_at']!, _eventAtMeta),
      );
    } else if (isInserting) {
      context.missing(_eventAtMeta);
    }
    if (data.containsKey('engine_version')) {
      context.handle(
        _engineVersionMeta,
        engineVersion.isAcceptableOrUnknown(
          data['engine_version']!,
          _engineVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_engineVersionMeta);
    }
    if (data.containsKey('reason_code')) {
      context.handle(
        _reasonCodeMeta,
        reasonCode.isAcceptableOrUnknown(data['reason_code']!, _reasonCodeMeta),
      );
    }
    if (data.containsKey('feedback_score')) {
      context.handle(
        _feedbackScoreMeta,
        feedbackScore.isAcceptableOrUnknown(
          data['feedback_score']!,
          _feedbackScoreMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, id, candidateId, kind},
  ];
  @override
  RecommendationEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecommendationEventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      candidateId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}candidate_id'],
      )!,
      lexiconEntryId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lexicon_entry_id'],
      ),
      impressionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}impression_id'],
      ),
      impressionKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}impression_kind'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      eventAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_at'],
      )!,
      engineVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine_version'],
      )!,
      reasonCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason_code'],
      ),
      feedbackScore: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}feedback_score'],
      ),
    );
  }

  @override
  RecommendationEvents createAlias(String alias) {
    return RecommendationEvents(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK ((kind = \'shown\' AND impression_id IS NULL) OR (kind <> \'shown\' AND impression_id IS NOT NULL))',
    'CHECK (kind <> \'feedback\' OR feedback_score IS NOT NULL OR reason_code IS NOT NULL)',
    'UNIQUE (profile_id, id, candidate_id, kind)',
    'FOREIGN KEY (profile_id, impression_id, candidate_id, impression_kind) REFERENCES recommendation_events(profile_id, id, candidate_id, kind) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class RecommendationEventRow extends DataClass
    implements Insertable<RecommendationEventRow> {
  final String id;
  final String profileId;
  final String candidateId;
  final String? lexiconEntryId;
  final String? impressionId;
  final String? impressionKind;
  final String kind;
  final int eventAt;
  final String engineVersion;
  final String? reasonCode;
  final int? feedbackScore;
  const RecommendationEventRow({
    required this.id,
    required this.profileId,
    required this.candidateId,
    this.lexiconEntryId,
    this.impressionId,
    this.impressionKind,
    required this.kind,
    required this.eventAt,
    required this.engineVersion,
    this.reasonCode,
    this.feedbackScore,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['candidate_id'] = Variable<String>(candidateId);
    if (!nullToAbsent || lexiconEntryId != null) {
      map['lexicon_entry_id'] = Variable<String>(lexiconEntryId);
    }
    if (!nullToAbsent || impressionId != null) {
      map['impression_id'] = Variable<String>(impressionId);
    }
    map['kind'] = Variable<String>(kind);
    map['event_at'] = Variable<int>(eventAt);
    map['engine_version'] = Variable<String>(engineVersion);
    if (!nullToAbsent || reasonCode != null) {
      map['reason_code'] = Variable<String>(reasonCode);
    }
    if (!nullToAbsent || feedbackScore != null) {
      map['feedback_score'] = Variable<int>(feedbackScore);
    }
    return map;
  }

  RecommendationEventsCompanion toCompanion(bool nullToAbsent) {
    return RecommendationEventsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      candidateId: Value(candidateId),
      lexiconEntryId: lexiconEntryId == null && nullToAbsent
          ? const Value.absent()
          : Value(lexiconEntryId),
      impressionId: impressionId == null && nullToAbsent
          ? const Value.absent()
          : Value(impressionId),
      kind: Value(kind),
      eventAt: Value(eventAt),
      engineVersion: Value(engineVersion),
      reasonCode: reasonCode == null && nullToAbsent
          ? const Value.absent()
          : Value(reasonCode),
      feedbackScore: feedbackScore == null && nullToAbsent
          ? const Value.absent()
          : Value(feedbackScore),
    );
  }

  factory RecommendationEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecommendationEventRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      candidateId: serializer.fromJson<String>(json['candidate_id']),
      lexiconEntryId: serializer.fromJson<String?>(json['lexicon_entry_id']),
      impressionId: serializer.fromJson<String?>(json['impression_id']),
      impressionKind: serializer.fromJson<String?>(json['impression_kind']),
      kind: serializer.fromJson<String>(json['kind']),
      eventAt: serializer.fromJson<int>(json['event_at']),
      engineVersion: serializer.fromJson<String>(json['engine_version']),
      reasonCode: serializer.fromJson<String?>(json['reason_code']),
      feedbackScore: serializer.fromJson<int?>(json['feedback_score']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'candidate_id': serializer.toJson<String>(candidateId),
      'lexicon_entry_id': serializer.toJson<String?>(lexiconEntryId),
      'impression_id': serializer.toJson<String?>(impressionId),
      'impression_kind': serializer.toJson<String?>(impressionKind),
      'kind': serializer.toJson<String>(kind),
      'event_at': serializer.toJson<int>(eventAt),
      'engine_version': serializer.toJson<String>(engineVersion),
      'reason_code': serializer.toJson<String?>(reasonCode),
      'feedback_score': serializer.toJson<int?>(feedbackScore),
    };
  }

  RecommendationEventRow copyWith({
    String? id,
    String? profileId,
    String? candidateId,
    Value<String?> lexiconEntryId = const Value.absent(),
    Value<String?> impressionId = const Value.absent(),
    Value<String?> impressionKind = const Value.absent(),
    String? kind,
    int? eventAt,
    String? engineVersion,
    Value<String?> reasonCode = const Value.absent(),
    Value<int?> feedbackScore = const Value.absent(),
  }) => RecommendationEventRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    candidateId: candidateId ?? this.candidateId,
    lexiconEntryId: lexiconEntryId.present
        ? lexiconEntryId.value
        : this.lexiconEntryId,
    impressionId: impressionId.present ? impressionId.value : this.impressionId,
    impressionKind: impressionKind.present
        ? impressionKind.value
        : this.impressionKind,
    kind: kind ?? this.kind,
    eventAt: eventAt ?? this.eventAt,
    engineVersion: engineVersion ?? this.engineVersion,
    reasonCode: reasonCode.present ? reasonCode.value : this.reasonCode,
    feedbackScore: feedbackScore.present
        ? feedbackScore.value
        : this.feedbackScore,
  );
  @override
  String toString() {
    return (StringBuffer('RecommendationEventRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('candidateId: $candidateId, ')
          ..write('lexiconEntryId: $lexiconEntryId, ')
          ..write('impressionId: $impressionId, ')
          ..write('impressionKind: $impressionKind, ')
          ..write('kind: $kind, ')
          ..write('eventAt: $eventAt, ')
          ..write('engineVersion: $engineVersion, ')
          ..write('reasonCode: $reasonCode, ')
          ..write('feedbackScore: $feedbackScore')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    candidateId,
    lexiconEntryId,
    impressionId,
    impressionKind,
    kind,
    eventAt,
    engineVersion,
    reasonCode,
    feedbackScore,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecommendationEventRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.candidateId == this.candidateId &&
          other.lexiconEntryId == this.lexiconEntryId &&
          other.impressionId == this.impressionId &&
          other.impressionKind == this.impressionKind &&
          other.kind == this.kind &&
          other.eventAt == this.eventAt &&
          other.engineVersion == this.engineVersion &&
          other.reasonCode == this.reasonCode &&
          other.feedbackScore == this.feedbackScore);
}

class RecommendationEventsCompanion
    extends UpdateCompanion<RecommendationEventRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> candidateId;
  final Value<String?> lexiconEntryId;
  final Value<String?> impressionId;
  final Value<String> kind;
  final Value<int> eventAt;
  final Value<String> engineVersion;
  final Value<String?> reasonCode;
  final Value<int?> feedbackScore;
  final Value<int> rowid;
  const RecommendationEventsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.candidateId = const Value.absent(),
    this.lexiconEntryId = const Value.absent(),
    this.impressionId = const Value.absent(),
    this.kind = const Value.absent(),
    this.eventAt = const Value.absent(),
    this.engineVersion = const Value.absent(),
    this.reasonCode = const Value.absent(),
    this.feedbackScore = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecommendationEventsCompanion.insert({
    required String id,
    required String profileId,
    required String candidateId,
    this.lexiconEntryId = const Value.absent(),
    this.impressionId = const Value.absent(),
    required String kind,
    required int eventAt,
    required String engineVersion,
    this.reasonCode = const Value.absent(),
    this.feedbackScore = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       candidateId = Value(candidateId),
       kind = Value(kind),
       eventAt = Value(eventAt),
       engineVersion = Value(engineVersion);
  static Insertable<RecommendationEventRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? candidateId,
    Expression<String>? lexiconEntryId,
    Expression<String>? impressionId,
    Expression<String>? kind,
    Expression<int>? eventAt,
    Expression<String>? engineVersion,
    Expression<String>? reasonCode,
    Expression<int>? feedbackScore,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (candidateId != null) 'candidate_id': candidateId,
      if (lexiconEntryId != null) 'lexicon_entry_id': lexiconEntryId,
      if (impressionId != null) 'impression_id': impressionId,
      if (kind != null) 'kind': kind,
      if (eventAt != null) 'event_at': eventAt,
      if (engineVersion != null) 'engine_version': engineVersion,
      if (reasonCode != null) 'reason_code': reasonCode,
      if (feedbackScore != null) 'feedback_score': feedbackScore,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecommendationEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? candidateId,
    Value<String?>? lexiconEntryId,
    Value<String?>? impressionId,
    Value<String>? kind,
    Value<int>? eventAt,
    Value<String>? engineVersion,
    Value<String?>? reasonCode,
    Value<int?>? feedbackScore,
    Value<int>? rowid,
  }) {
    return RecommendationEventsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      candidateId: candidateId ?? this.candidateId,
      lexiconEntryId: lexiconEntryId ?? this.lexiconEntryId,
      impressionId: impressionId ?? this.impressionId,
      kind: kind ?? this.kind,
      eventAt: eventAt ?? this.eventAt,
      engineVersion: engineVersion ?? this.engineVersion,
      reasonCode: reasonCode ?? this.reasonCode,
      feedbackScore: feedbackScore ?? this.feedbackScore,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (candidateId.present) {
      map['candidate_id'] = Variable<String>(candidateId.value);
    }
    if (lexiconEntryId.present) {
      map['lexicon_entry_id'] = Variable<String>(lexiconEntryId.value);
    }
    if (impressionId.present) {
      map['impression_id'] = Variable<String>(impressionId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (eventAt.present) {
      map['event_at'] = Variable<int>(eventAt.value);
    }
    if (engineVersion.present) {
      map['engine_version'] = Variable<String>(engineVersion.value);
    }
    if (reasonCode.present) {
      map['reason_code'] = Variable<String>(reasonCode.value);
    }
    if (feedbackScore.present) {
      map['feedback_score'] = Variable<int>(feedbackScore.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecommendationEventsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('candidateId: $candidateId, ')
          ..write('lexiconEntryId: $lexiconEntryId, ')
          ..write('impressionId: $impressionId, ')
          ..write('kind: $kind, ')
          ..write('eventAt: $eventAt, ')
          ..write('engineVersion: $engineVersion, ')
          ..write('reasonCode: $reasonCode, ')
          ..write('feedbackScore: $feedbackScore, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WordSenses extends Table with TableInfo<WordSenses, WordSenseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WordSenses(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _senseKeyMeta = const VerificationMeta(
    'senseKey',
  );
  late final GeneratedColumn<String> senseKey = GeneratedColumn<String>(
    'sense_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(sense_key) > 0)',
  );
  static const VerificationMeta _meaningFaMeta = const VerificationMeta(
    'meaningFa',
  );
  late final GeneratedColumn<String> meaningFa = GeneratedColumn<String>(
    'meaning_fa',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _meaningEnMeta = const VerificationMeta(
    'meaningEn',
  );
  late final GeneratedColumn<String> meaningEn = GeneratedColumn<String>(
    'meaning_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _contextLabelMeta = const VerificationMeta(
    'contextLabel',
  );
  late final GeneratedColumn<String> contextLabel = GeneratedColumn<String>(
    'context_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    wordId,
    senseKey,
    meaningFa,
    meaningEn,
    contextLabel,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_senses';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordSenseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('sense_key')) {
      context.handle(
        _senseKeyMeta,
        senseKey.isAcceptableOrUnknown(data['sense_key']!, _senseKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_senseKeyMeta);
    }
    if (data.containsKey('meaning_fa')) {
      context.handle(
        _meaningFaMeta,
        meaningFa.isAcceptableOrUnknown(data['meaning_fa']!, _meaningFaMeta),
      );
    }
    if (data.containsKey('meaning_en')) {
      context.handle(
        _meaningEnMeta,
        meaningEn.isAcceptableOrUnknown(data['meaning_en']!, _meaningEnMeta),
      );
    }
    if (data.containsKey('context_label')) {
      context.handle(
        _contextLabelMeta,
        contextLabel.isAcceptableOrUnknown(
          data['context_label']!,
          _contextLabelMeta,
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, wordId, id},
    {profileId, id},
  ];
  @override
  WordSenseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordSenseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      senseKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sense_key'],
      )!,
      meaningFa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning_fa'],
      ),
      meaningEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meaning_en'],
      ),
      contextLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}context_label'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  WordSenses createAlias(String alias) {
    return WordSenses(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK (length(coalesce(meaning_fa, \'\')) > 0 OR length(coalesce(meaning_en, \'\')) > 0)',
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
    'UNIQUE (profile_id, word_id, id)',
    'UNIQUE (profile_id, id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WordSenseRow extends DataClass implements Insertable<WordSenseRow> {
  final String id;
  final String profileId;
  final String wordId;
  final String senseKey;
  final String? meaningFa;
  final String? meaningEn;
  final String? contextLabel;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const WordSenseRow({
    required this.id,
    required this.profileId,
    required this.wordId,
    required this.senseKey,
    this.meaningFa,
    this.meaningEn,
    this.contextLabel,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['word_id'] = Variable<String>(wordId);
    map['sense_key'] = Variable<String>(senseKey);
    if (!nullToAbsent || meaningFa != null) {
      map['meaning_fa'] = Variable<String>(meaningFa);
    }
    if (!nullToAbsent || meaningEn != null) {
      map['meaning_en'] = Variable<String>(meaningEn);
    }
    if (!nullToAbsent || contextLabel != null) {
      map['context_label'] = Variable<String>(contextLabel);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  WordSensesCompanion toCompanion(bool nullToAbsent) {
    return WordSensesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      wordId: Value(wordId),
      senseKey: Value(senseKey),
      meaningFa: meaningFa == null && nullToAbsent
          ? const Value.absent()
          : Value(meaningFa),
      meaningEn: meaningEn == null && nullToAbsent
          ? const Value.absent()
          : Value(meaningEn),
      contextLabel: contextLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(contextLabel),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory WordSenseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordSenseRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      wordId: serializer.fromJson<String>(json['word_id']),
      senseKey: serializer.fromJson<String>(json['sense_key']),
      meaningFa: serializer.fromJson<String?>(json['meaning_fa']),
      meaningEn: serializer.fromJson<String?>(json['meaning_en']),
      contextLabel: serializer.fromJson<String?>(json['context_label']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'word_id': serializer.toJson<String>(wordId),
      'sense_key': serializer.toJson<String>(senseKey),
      'meaning_fa': serializer.toJson<String?>(meaningFa),
      'meaning_en': serializer.toJson<String?>(meaningEn),
      'context_label': serializer.toJson<String?>(contextLabel),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  WordSenseRow copyWith({
    String? id,
    String? profileId,
    String? wordId,
    String? senseKey,
    Value<String?> meaningFa = const Value.absent(),
    Value<String?> meaningEn = const Value.absent(),
    Value<String?> contextLabel = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => WordSenseRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    wordId: wordId ?? this.wordId,
    senseKey: senseKey ?? this.senseKey,
    meaningFa: meaningFa.present ? meaningFa.value : this.meaningFa,
    meaningEn: meaningEn.present ? meaningEn.value : this.meaningEn,
    contextLabel: contextLabel.present ? contextLabel.value : this.contextLabel,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  WordSenseRow copyWithCompanion(WordSensesCompanion data) {
    return WordSenseRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      senseKey: data.senseKey.present ? data.senseKey.value : this.senseKey,
      meaningFa: data.meaningFa.present ? data.meaningFa.value : this.meaningFa,
      meaningEn: data.meaningEn.present ? data.meaningEn.value : this.meaningEn,
      contextLabel: data.contextLabel.present
          ? data.contextLabel.value
          : this.contextLabel,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordSenseRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('senseKey: $senseKey, ')
          ..write('meaningFa: $meaningFa, ')
          ..write('meaningEn: $meaningEn, ')
          ..write('contextLabel: $contextLabel, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    wordId,
    senseKey,
    meaningFa,
    meaningEn,
    contextLabel,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordSenseRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.wordId == this.wordId &&
          other.senseKey == this.senseKey &&
          other.meaningFa == this.meaningFa &&
          other.meaningEn == this.meaningEn &&
          other.contextLabel == this.contextLabel &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class WordSensesCompanion extends UpdateCompanion<WordSenseRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> wordId;
  final Value<String> senseKey;
  final Value<String?> meaningFa;
  final Value<String?> meaningEn;
  final Value<String?> contextLabel;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const WordSensesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.senseKey = const Value.absent(),
    this.meaningFa = const Value.absent(),
    this.meaningEn = const Value.absent(),
    this.contextLabel = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordSensesCompanion.insert({
    required String id,
    required String profileId,
    required String wordId,
    required String senseKey,
    this.meaningFa = const Value.absent(),
    this.meaningEn = const Value.absent(),
    this.contextLabel = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       wordId = Value(wordId),
       senseKey = Value(senseKey),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WordSenseRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? wordId,
    Expression<String>? senseKey,
    Expression<String>? meaningFa,
    Expression<String>? meaningEn,
    Expression<String>? contextLabel,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (wordId != null) 'word_id': wordId,
      if (senseKey != null) 'sense_key': senseKey,
      if (meaningFa != null) 'meaning_fa': meaningFa,
      if (meaningEn != null) 'meaning_en': meaningEn,
      if (contextLabel != null) 'context_label': contextLabel,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordSensesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? wordId,
    Value<String>? senseKey,
    Value<String?>? meaningFa,
    Value<String?>? meaningEn,
    Value<String?>? contextLabel,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WordSensesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      wordId: wordId ?? this.wordId,
      senseKey: senseKey ?? this.senseKey,
      meaningFa: meaningFa ?? this.meaningFa,
      meaningEn: meaningEn ?? this.meaningEn,
      contextLabel: contextLabel ?? this.contextLabel,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (senseKey.present) {
      map['sense_key'] = Variable<String>(senseKey.value);
    }
    if (meaningFa.present) {
      map['meaning_fa'] = Variable<String>(meaningFa.value);
    }
    if (meaningEn.present) {
      map['meaning_en'] = Variable<String>(meaningEn.value);
    }
    if (contextLabel.present) {
      map['context_label'] = Variable<String>(contextLabel.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordSensesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('senseKey: $senseKey, ')
          ..write('meaningFa: $meaningFa, ')
          ..write('meaningEn: $meaningEn, ')
          ..write('contextLabel: $contextLabel, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Cards extends Table with TableInfo<Cards, CardRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Cards(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _senseIdMeta = const VerificationMeta(
    'senseId',
  );
  late final GeneratedColumn<String> senseId = GeneratedColumn<String>(
    'sense_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _promptTypeMeta = const VerificationMeta(
    'promptType',
  );
  late final GeneratedColumn<String> promptType = GeneratedColumn<String>(
    'prompt_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _directionMeta = const VerificationMeta(
    'direction',
  );
  late final GeneratedColumn<String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _customFrontMeta = const VerificationMeta(
    'customFront',
  );
  late final GeneratedColumn<String> customFront = GeneratedColumn<String>(
    'custom_front',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _customBackMeta = const VerificationMeta(
    'customBack',
  );
  late final GeneratedColumn<String> customBack = GeneratedColumn<String>(
    'custom_back',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _suspendedMeta = const VerificationMeta(
    'suspended',
  );
  late final GeneratedColumn<bool> suspended = GeneratedColumn<bool>(
    'suspended',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT FALSE CHECK (suspended IN (0, 1))',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    wordId,
    senseId,
    promptType,
    direction,
    customFront,
    customBack,
    suspended,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(
    Insertable<CardRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('sense_id')) {
      context.handle(
        _senseIdMeta,
        senseId.isAcceptableOrUnknown(data['sense_id']!, _senseIdMeta),
      );
    }
    if (data.containsKey('prompt_type')) {
      context.handle(
        _promptTypeMeta,
        promptType.isAcceptableOrUnknown(data['prompt_type']!, _promptTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_promptTypeMeta);
    }
    if (data.containsKey('direction')) {
      context.handle(
        _directionMeta,
        direction.isAcceptableOrUnknown(data['direction']!, _directionMeta),
      );
    } else if (isInserting) {
      context.missing(_directionMeta);
    }
    if (data.containsKey('custom_front')) {
      context.handle(
        _customFrontMeta,
        customFront.isAcceptableOrUnknown(
          data['custom_front']!,
          _customFrontMeta,
        ),
      );
    }
    if (data.containsKey('custom_back')) {
      context.handle(
        _customBackMeta,
        customBack.isAcceptableOrUnknown(data['custom_back']!, _customBackMeta),
      );
    }
    if (data.containsKey('suspended')) {
      context.handle(
        _suspendedMeta,
        suspended.isAcceptableOrUnknown(data['suspended']!, _suspendedMeta),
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, id},
    {profileId, wordId, id},
  ];
  @override
  CardRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      senseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sense_id'],
      ),
      promptType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_type'],
      )!,
      direction: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}direction'],
      )!,
      customFront: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_front'],
      ),
      customBack: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}custom_back'],
      ),
      suspended: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}suspended'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  Cards createAlias(String alias) {
    return Cards(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
    'FOREIGN KEY (profile_id, word_id, sense_id) REFERENCES word_senses(profile_id, word_id, id) ON DELETE CASCADE',
    'UNIQUE (profile_id, id)',
    'UNIQUE (profile_id, word_id, id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class CardRow extends DataClass implements Insertable<CardRow> {
  final String id;
  final String profileId;
  final String wordId;
  final String? senseId;
  final String promptType;
  final String direction;
  final String? customFront;
  final String? customBack;
  final bool suspended;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const CardRow({
    required this.id,
    required this.profileId,
    required this.wordId,
    this.senseId,
    required this.promptType,
    required this.direction,
    this.customFront,
    this.customBack,
    required this.suspended,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['word_id'] = Variable<String>(wordId);
    if (!nullToAbsent || senseId != null) {
      map['sense_id'] = Variable<String>(senseId);
    }
    map['prompt_type'] = Variable<String>(promptType);
    map['direction'] = Variable<String>(direction);
    if (!nullToAbsent || customFront != null) {
      map['custom_front'] = Variable<String>(customFront);
    }
    if (!nullToAbsent || customBack != null) {
      map['custom_back'] = Variable<String>(customBack);
    }
    map['suspended'] = Variable<bool>(suspended);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  CardsCompanion toCompanion(bool nullToAbsent) {
    return CardsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      wordId: Value(wordId),
      senseId: senseId == null && nullToAbsent
          ? const Value.absent()
          : Value(senseId),
      promptType: Value(promptType),
      direction: Value(direction),
      customFront: customFront == null && nullToAbsent
          ? const Value.absent()
          : Value(customFront),
      customBack: customBack == null && nullToAbsent
          ? const Value.absent()
          : Value(customBack),
      suspended: Value(suspended),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory CardRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      wordId: serializer.fromJson<String>(json['word_id']),
      senseId: serializer.fromJson<String?>(json['sense_id']),
      promptType: serializer.fromJson<String>(json['prompt_type']),
      direction: serializer.fromJson<String>(json['direction']),
      customFront: serializer.fromJson<String?>(json['custom_front']),
      customBack: serializer.fromJson<String?>(json['custom_back']),
      suspended: serializer.fromJson<bool>(json['suspended']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'word_id': serializer.toJson<String>(wordId),
      'sense_id': serializer.toJson<String?>(senseId),
      'prompt_type': serializer.toJson<String>(promptType),
      'direction': serializer.toJson<String>(direction),
      'custom_front': serializer.toJson<String?>(customFront),
      'custom_back': serializer.toJson<String?>(customBack),
      'suspended': serializer.toJson<bool>(suspended),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  CardRow copyWith({
    String? id,
    String? profileId,
    String? wordId,
    Value<String?> senseId = const Value.absent(),
    String? promptType,
    String? direction,
    Value<String?> customFront = const Value.absent(),
    Value<String?> customBack = const Value.absent(),
    bool? suspended,
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => CardRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    wordId: wordId ?? this.wordId,
    senseId: senseId.present ? senseId.value : this.senseId,
    promptType: promptType ?? this.promptType,
    direction: direction ?? this.direction,
    customFront: customFront.present ? customFront.value : this.customFront,
    customBack: customBack.present ? customBack.value : this.customBack,
    suspended: suspended ?? this.suspended,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  CardRow copyWithCompanion(CardsCompanion data) {
    return CardRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      senseId: data.senseId.present ? data.senseId.value : this.senseId,
      promptType: data.promptType.present
          ? data.promptType.value
          : this.promptType,
      direction: data.direction.present ? data.direction.value : this.direction,
      customFront: data.customFront.present
          ? data.customFront.value
          : this.customFront,
      customBack: data.customBack.present
          ? data.customBack.value
          : this.customBack,
      suspended: data.suspended.present ? data.suspended.value : this.suspended,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('senseId: $senseId, ')
          ..write('promptType: $promptType, ')
          ..write('direction: $direction, ')
          ..write('customFront: $customFront, ')
          ..write('customBack: $customBack, ')
          ..write('suspended: $suspended, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    wordId,
    senseId,
    promptType,
    direction,
    customFront,
    customBack,
    suspended,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.wordId == this.wordId &&
          other.senseId == this.senseId &&
          other.promptType == this.promptType &&
          other.direction == this.direction &&
          other.customFront == this.customFront &&
          other.customBack == this.customBack &&
          other.suspended == this.suspended &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class CardsCompanion extends UpdateCompanion<CardRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> wordId;
  final Value<String?> senseId;
  final Value<String> promptType;
  final Value<String> direction;
  final Value<String?> customFront;
  final Value<String?> customBack;
  final Value<bool> suspended;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const CardsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.senseId = const Value.absent(),
    this.promptType = const Value.absent(),
    this.direction = const Value.absent(),
    this.customFront = const Value.absent(),
    this.customBack = const Value.absent(),
    this.suspended = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardsCompanion.insert({
    required String id,
    required String profileId,
    required String wordId,
    this.senseId = const Value.absent(),
    required String promptType,
    required String direction,
    this.customFront = const Value.absent(),
    this.customBack = const Value.absent(),
    this.suspended = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       wordId = Value(wordId),
       promptType = Value(promptType),
       direction = Value(direction),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CardRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? wordId,
    Expression<String>? senseId,
    Expression<String>? promptType,
    Expression<String>? direction,
    Expression<String>? customFront,
    Expression<String>? customBack,
    Expression<bool>? suspended,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (wordId != null) 'word_id': wordId,
      if (senseId != null) 'sense_id': senseId,
      if (promptType != null) 'prompt_type': promptType,
      if (direction != null) 'direction': direction,
      if (customFront != null) 'custom_front': customFront,
      if (customBack != null) 'custom_back': customBack,
      if (suspended != null) 'suspended': suspended,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? wordId,
    Value<String?>? senseId,
    Value<String>? promptType,
    Value<String>? direction,
    Value<String?>? customFront,
    Value<String?>? customBack,
    Value<bool>? suspended,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return CardsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      wordId: wordId ?? this.wordId,
      senseId: senseId ?? this.senseId,
      promptType: promptType ?? this.promptType,
      direction: direction ?? this.direction,
      customFront: customFront ?? this.customFront,
      customBack: customBack ?? this.customBack,
      suspended: suspended ?? this.suspended,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (senseId.present) {
      map['sense_id'] = Variable<String>(senseId.value);
    }
    if (promptType.present) {
      map['prompt_type'] = Variable<String>(promptType.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>(direction.value);
    }
    if (customFront.present) {
      map['custom_front'] = Variable<String>(customFront.value);
    }
    if (customBack.present) {
      map['custom_back'] = Variable<String>(customBack.value);
    }
    if (suspended.present) {
      map['suspended'] = Variable<bool>(suspended.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CardsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('senseId: $senseId, ')
          ..write('promptType: $promptType, ')
          ..write('direction: $direction, ')
          ..write('customFront: $customFront, ')
          ..write('customBack: $customBack, ')
          ..write('suspended: $suspended, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ReviewState extends Table with TableInfo<ReviewState, ReviewStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ReviewState(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  late final GeneratedColumn<int> dueAt = GeneratedColumn<int>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _stabilityMeta = const VerificationMeta(
    'stability',
  );
  late final GeneratedColumn<double> stability = GeneratedColumn<double>(
    'stability',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (stability >= 0)',
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  late final GeneratedColumn<double> difficulty = GeneratedColumn<double>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (difficulty BETWEEN 0 AND 10)',
  );
  static const VerificationMeta _lastReviewAtMeta = const VerificationMeta(
    'lastReviewAt',
  );
  late final GeneratedColumn<int> lastReviewAt = GeneratedColumn<int>(
    'last_review_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (repetitions >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _lapsesMeta = const VerificationMeta('lapses');
  late final GeneratedColumn<int> lapses = GeneratedColumn<int>(
    'lapses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints:
        'NOT NULL DEFAULT 0 CHECK (lapses BETWEEN 0 AND repetitions)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _phaseMeta = const VerificationMeta('phase');
  late final GeneratedColumn<String> phase = GeneratedColumn<String>(
    'phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (phase IN (\'new\', \'learning\', \'review\', \'relearning\'))',
  );
  static const VerificationMeta _learningStepMeta = const VerificationMeta(
    'learningStep',
  );
  late final GeneratedColumn<int> learningStep = GeneratedColumn<int>(
    'learning_step',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (learning_step >= 0)',
  );
  static const VerificationMeta _algorithmVersionMeta = const VerificationMeta(
    'algorithmVersion',
  );
  late final GeneratedColumn<String> algorithmVersion = GeneratedColumn<String>(
    'algorithm_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _parametersVersionMeta = const VerificationMeta(
    'parametersVersion',
  );
  late final GeneratedColumn<String> parametersVersion =
      GeneratedColumn<String>(
        'parameters_version',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const VerificationMeta _stateVersionMeta = const VerificationMeta(
    'stateVersion',
  );
  late final GeneratedColumn<int> stateVersion = GeneratedColumn<int>(
    'state_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (state_version >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    cardId,
    profileId,
    dueAt,
    stability,
    difficulty,
    lastReviewAt,
    repetitions,
    lapses,
    phase,
    learningStep,
    algorithmVersion,
    parametersVersion,
    stateVersion,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_state';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('stability')) {
      context.handle(
        _stabilityMeta,
        stability.isAcceptableOrUnknown(data['stability']!, _stabilityMeta),
      );
    } else if (isInserting) {
      context.missing(_stabilityMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('last_review_at')) {
      context.handle(
        _lastReviewAtMeta,
        lastReviewAt.isAcceptableOrUnknown(
          data['last_review_at']!,
          _lastReviewAtMeta,
        ),
      );
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    }
    if (data.containsKey('lapses')) {
      context.handle(
        _lapsesMeta,
        lapses.isAcceptableOrUnknown(data['lapses']!, _lapsesMeta),
      );
    }
    if (data.containsKey('phase')) {
      context.handle(
        _phaseMeta,
        phase.isAcceptableOrUnknown(data['phase']!, _phaseMeta),
      );
    } else if (isInserting) {
      context.missing(_phaseMeta);
    }
    if (data.containsKey('learning_step')) {
      context.handle(
        _learningStepMeta,
        learningStep.isAcceptableOrUnknown(
          data['learning_step']!,
          _learningStepMeta,
        ),
      );
    }
    if (data.containsKey('algorithm_version')) {
      context.handle(
        _algorithmVersionMeta,
        algorithmVersion.isAcceptableOrUnknown(
          data['algorithm_version']!,
          _algorithmVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_algorithmVersionMeta);
    }
    if (data.containsKey('parameters_version')) {
      context.handle(
        _parametersVersionMeta,
        parametersVersion.isAcceptableOrUnknown(
          data['parameters_version']!,
          _parametersVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parametersVersionMeta);
    }
    if (data.containsKey('state_version')) {
      context.handle(
        _stateVersionMeta,
        stateVersion.isAcceptableOrUnknown(
          data['state_version']!,
          _stateVersionMeta,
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
  Set<GeneratedColumn> get $primaryKey => {cardId};
  @override
  ReviewStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewStateRow(
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_at'],
      )!,
      stability: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stability'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}difficulty'],
      )!,
      lastReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_review_at'],
      ),
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
      lapses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lapses'],
      )!,
      phase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phase'],
      )!,
      learningStep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}learning_step'],
      ),
      algorithmVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}algorithm_version'],
      )!,
      parametersVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parameters_version'],
      )!,
      stateVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}state_version'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  ReviewState createAlias(String alias) {
    return ReviewState(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY (profile_id, card_id) REFERENCES cards(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ReviewStateRow extends DataClass implements Insertable<ReviewStateRow> {
  final String cardId;
  final String profileId;
  final int dueAt;
  final double stability;
  final double difficulty;
  final int? lastReviewAt;
  final int repetitions;
  final int lapses;
  final String phase;
  final int? learningStep;
  final String algorithmVersion;
  final String parametersVersion;
  final int stateVersion;
  final int updatedAt;
  const ReviewStateRow({
    required this.cardId,
    required this.profileId,
    required this.dueAt,
    required this.stability,
    required this.difficulty,
    this.lastReviewAt,
    required this.repetitions,
    required this.lapses,
    required this.phase,
    this.learningStep,
    required this.algorithmVersion,
    required this.parametersVersion,
    required this.stateVersion,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['card_id'] = Variable<String>(cardId);
    map['profile_id'] = Variable<String>(profileId);
    map['due_at'] = Variable<int>(dueAt);
    map['stability'] = Variable<double>(stability);
    map['difficulty'] = Variable<double>(difficulty);
    if (!nullToAbsent || lastReviewAt != null) {
      map['last_review_at'] = Variable<int>(lastReviewAt);
    }
    map['repetitions'] = Variable<int>(repetitions);
    map['lapses'] = Variable<int>(lapses);
    map['phase'] = Variable<String>(phase);
    if (!nullToAbsent || learningStep != null) {
      map['learning_step'] = Variable<int>(learningStep);
    }
    map['algorithm_version'] = Variable<String>(algorithmVersion);
    map['parameters_version'] = Variable<String>(parametersVersion);
    map['state_version'] = Variable<int>(stateVersion);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ReviewStateCompanion toCompanion(bool nullToAbsent) {
    return ReviewStateCompanion(
      cardId: Value(cardId),
      profileId: Value(profileId),
      dueAt: Value(dueAt),
      stability: Value(stability),
      difficulty: Value(difficulty),
      lastReviewAt: lastReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewAt),
      repetitions: Value(repetitions),
      lapses: Value(lapses),
      phase: Value(phase),
      learningStep: learningStep == null && nullToAbsent
          ? const Value.absent()
          : Value(learningStep),
      algorithmVersion: Value(algorithmVersion),
      parametersVersion: Value(parametersVersion),
      stateVersion: Value(stateVersion),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReviewStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewStateRow(
      cardId: serializer.fromJson<String>(json['card_id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      dueAt: serializer.fromJson<int>(json['due_at']),
      stability: serializer.fromJson<double>(json['stability']),
      difficulty: serializer.fromJson<double>(json['difficulty']),
      lastReviewAt: serializer.fromJson<int?>(json['last_review_at']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
      lapses: serializer.fromJson<int>(json['lapses']),
      phase: serializer.fromJson<String>(json['phase']),
      learningStep: serializer.fromJson<int?>(json['learning_step']),
      algorithmVersion: serializer.fromJson<String>(json['algorithm_version']),
      parametersVersion: serializer.fromJson<String>(
        json['parameters_version'],
      ),
      stateVersion: serializer.fromJson<int>(json['state_version']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'card_id': serializer.toJson<String>(cardId),
      'profile_id': serializer.toJson<String>(profileId),
      'due_at': serializer.toJson<int>(dueAt),
      'stability': serializer.toJson<double>(stability),
      'difficulty': serializer.toJson<double>(difficulty),
      'last_review_at': serializer.toJson<int?>(lastReviewAt),
      'repetitions': serializer.toJson<int>(repetitions),
      'lapses': serializer.toJson<int>(lapses),
      'phase': serializer.toJson<String>(phase),
      'learning_step': serializer.toJson<int?>(learningStep),
      'algorithm_version': serializer.toJson<String>(algorithmVersion),
      'parameters_version': serializer.toJson<String>(parametersVersion),
      'state_version': serializer.toJson<int>(stateVersion),
      'updated_at': serializer.toJson<int>(updatedAt),
    };
  }

  ReviewStateRow copyWith({
    String? cardId,
    String? profileId,
    int? dueAt,
    double? stability,
    double? difficulty,
    Value<int?> lastReviewAt = const Value.absent(),
    int? repetitions,
    int? lapses,
    String? phase,
    Value<int?> learningStep = const Value.absent(),
    String? algorithmVersion,
    String? parametersVersion,
    int? stateVersion,
    int? updatedAt,
  }) => ReviewStateRow(
    cardId: cardId ?? this.cardId,
    profileId: profileId ?? this.profileId,
    dueAt: dueAt ?? this.dueAt,
    stability: stability ?? this.stability,
    difficulty: difficulty ?? this.difficulty,
    lastReviewAt: lastReviewAt.present ? lastReviewAt.value : this.lastReviewAt,
    repetitions: repetitions ?? this.repetitions,
    lapses: lapses ?? this.lapses,
    phase: phase ?? this.phase,
    learningStep: learningStep.present ? learningStep.value : this.learningStep,
    algorithmVersion: algorithmVersion ?? this.algorithmVersion,
    parametersVersion: parametersVersion ?? this.parametersVersion,
    stateVersion: stateVersion ?? this.stateVersion,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReviewStateRow copyWithCompanion(ReviewStateCompanion data) {
    return ReviewStateRow(
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      stability: data.stability.present ? data.stability.value : this.stability,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      lastReviewAt: data.lastReviewAt.present
          ? data.lastReviewAt.value
          : this.lastReviewAt,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
      lapses: data.lapses.present ? data.lapses.value : this.lapses,
      phase: data.phase.present ? data.phase.value : this.phase,
      learningStep: data.learningStep.present
          ? data.learningStep.value
          : this.learningStep,
      algorithmVersion: data.algorithmVersion.present
          ? data.algorithmVersion.value
          : this.algorithmVersion,
      parametersVersion: data.parametersVersion.present
          ? data.parametersVersion.value
          : this.parametersVersion,
      stateVersion: data.stateVersion.present
          ? data.stateVersion.value
          : this.stateVersion,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewStateRow(')
          ..write('cardId: $cardId, ')
          ..write('profileId: $profileId, ')
          ..write('dueAt: $dueAt, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('lastReviewAt: $lastReviewAt, ')
          ..write('repetitions: $repetitions, ')
          ..write('lapses: $lapses, ')
          ..write('phase: $phase, ')
          ..write('learningStep: $learningStep, ')
          ..write('algorithmVersion: $algorithmVersion, ')
          ..write('parametersVersion: $parametersVersion, ')
          ..write('stateVersion: $stateVersion, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    cardId,
    profileId,
    dueAt,
    stability,
    difficulty,
    lastReviewAt,
    repetitions,
    lapses,
    phase,
    learningStep,
    algorithmVersion,
    parametersVersion,
    stateVersion,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewStateRow &&
          other.cardId == this.cardId &&
          other.profileId == this.profileId &&
          other.dueAt == this.dueAt &&
          other.stability == this.stability &&
          other.difficulty == this.difficulty &&
          other.lastReviewAt == this.lastReviewAt &&
          other.repetitions == this.repetitions &&
          other.lapses == this.lapses &&
          other.phase == this.phase &&
          other.learningStep == this.learningStep &&
          other.algorithmVersion == this.algorithmVersion &&
          other.parametersVersion == this.parametersVersion &&
          other.stateVersion == this.stateVersion &&
          other.updatedAt == this.updatedAt);
}

class ReviewStateCompanion extends UpdateCompanion<ReviewStateRow> {
  final Value<String> cardId;
  final Value<String> profileId;
  final Value<int> dueAt;
  final Value<double> stability;
  final Value<double> difficulty;
  final Value<int?> lastReviewAt;
  final Value<int> repetitions;
  final Value<int> lapses;
  final Value<String> phase;
  final Value<int?> learningStep;
  final Value<String> algorithmVersion;
  final Value<String> parametersVersion;
  final Value<int> stateVersion;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ReviewStateCompanion({
    this.cardId = const Value.absent(),
    this.profileId = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.stability = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.lastReviewAt = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.lapses = const Value.absent(),
    this.phase = const Value.absent(),
    this.learningStep = const Value.absent(),
    this.algorithmVersion = const Value.absent(),
    this.parametersVersion = const Value.absent(),
    this.stateVersion = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewStateCompanion.insert({
    required String cardId,
    required String profileId,
    required int dueAt,
    required double stability,
    required double difficulty,
    this.lastReviewAt = const Value.absent(),
    this.repetitions = const Value.absent(),
    this.lapses = const Value.absent(),
    required String phase,
    this.learningStep = const Value.absent(),
    required String algorithmVersion,
    required String parametersVersion,
    this.stateVersion = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : cardId = Value(cardId),
       profileId = Value(profileId),
       dueAt = Value(dueAt),
       stability = Value(stability),
       difficulty = Value(difficulty),
       phase = Value(phase),
       algorithmVersion = Value(algorithmVersion),
       parametersVersion = Value(parametersVersion),
       updatedAt = Value(updatedAt);
  static Insertable<ReviewStateRow> custom({
    Expression<String>? cardId,
    Expression<String>? profileId,
    Expression<int>? dueAt,
    Expression<double>? stability,
    Expression<double>? difficulty,
    Expression<int>? lastReviewAt,
    Expression<int>? repetitions,
    Expression<int>? lapses,
    Expression<String>? phase,
    Expression<int>? learningStep,
    Expression<String>? algorithmVersion,
    Expression<String>? parametersVersion,
    Expression<int>? stateVersion,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (cardId != null) 'card_id': cardId,
      if (profileId != null) 'profile_id': profileId,
      if (dueAt != null) 'due_at': dueAt,
      if (stability != null) 'stability': stability,
      if (difficulty != null) 'difficulty': difficulty,
      if (lastReviewAt != null) 'last_review_at': lastReviewAt,
      if (repetitions != null) 'repetitions': repetitions,
      if (lapses != null) 'lapses': lapses,
      if (phase != null) 'phase': phase,
      if (learningStep != null) 'learning_step': learningStep,
      if (algorithmVersion != null) 'algorithm_version': algorithmVersion,
      if (parametersVersion != null) 'parameters_version': parametersVersion,
      if (stateVersion != null) 'state_version': stateVersion,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewStateCompanion copyWith({
    Value<String>? cardId,
    Value<String>? profileId,
    Value<int>? dueAt,
    Value<double>? stability,
    Value<double>? difficulty,
    Value<int?>? lastReviewAt,
    Value<int>? repetitions,
    Value<int>? lapses,
    Value<String>? phase,
    Value<int?>? learningStep,
    Value<String>? algorithmVersion,
    Value<String>? parametersVersion,
    Value<int>? stateVersion,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReviewStateCompanion(
      cardId: cardId ?? this.cardId,
      profileId: profileId ?? this.profileId,
      dueAt: dueAt ?? this.dueAt,
      stability: stability ?? this.stability,
      difficulty: difficulty ?? this.difficulty,
      lastReviewAt: lastReviewAt ?? this.lastReviewAt,
      repetitions: repetitions ?? this.repetitions,
      lapses: lapses ?? this.lapses,
      phase: phase ?? this.phase,
      learningStep: learningStep ?? this.learningStep,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      parametersVersion: parametersVersion ?? this.parametersVersion,
      stateVersion: stateVersion ?? this.stateVersion,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<int>(dueAt.value);
    }
    if (stability.present) {
      map['stability'] = Variable<double>(stability.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<double>(difficulty.value);
    }
    if (lastReviewAt.present) {
      map['last_review_at'] = Variable<int>(lastReviewAt.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    if (lapses.present) {
      map['lapses'] = Variable<int>(lapses.value);
    }
    if (phase.present) {
      map['phase'] = Variable<String>(phase.value);
    }
    if (learningStep.present) {
      map['learning_step'] = Variable<int>(learningStep.value);
    }
    if (algorithmVersion.present) {
      map['algorithm_version'] = Variable<String>(algorithmVersion.value);
    }
    if (parametersVersion.present) {
      map['parameters_version'] = Variable<String>(parametersVersion.value);
    }
    if (stateVersion.present) {
      map['state_version'] = Variable<int>(stateVersion.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewStateCompanion(')
          ..write('cardId: $cardId, ')
          ..write('profileId: $profileId, ')
          ..write('dueAt: $dueAt, ')
          ..write('stability: $stability, ')
          ..write('difficulty: $difficulty, ')
          ..write('lastReviewAt: $lastReviewAt, ')
          ..write('repetitions: $repetitions, ')
          ..write('lapses: $lapses, ')
          ..write('phase: $phase, ')
          ..write('learningStep: $learningStep, ')
          ..write('algorithmVersion: $algorithmVersion, ')
          ..write('parametersVersion: $parametersVersion, ')
          ..write('stateVersion: $stateVersion, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ReviewEvents extends Table with TableInfo<ReviewEvents, ReviewEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ReviewEvents(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  late final GeneratedColumn<int> rating = GeneratedColumn<int>(
    'rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (rating BETWEEN 1 AND 4)',
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  late final GeneratedColumn<int> reviewedAt = GeneratedColumn<int>(
    'reviewed_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _studyDayMeta = const VerificationMeta(
    'studyDay',
  );
  late final GeneratedColumn<String> studyDay = GeneratedColumn<String>(
    'study_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(study_day) = 10)',
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (duration_ms >= 0)',
  );
  static const VerificationMeta _priorStateVersionMeta = const VerificationMeta(
    'priorStateVersion',
  );
  late final GeneratedColumn<int> priorStateVersion = GeneratedColumn<int>(
    'prior_state_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (prior_state_version >= 0)',
  );
  static const VerificationMeta _resultingDueAtMeta = const VerificationMeta(
    'resultingDueAt',
  );
  late final GeneratedColumn<int> resultingDueAt = GeneratedColumn<int>(
    'resulting_due_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (resulting_due_at >= reviewed_at)',
  );
  static const VerificationMeta _resultingStabilityMeta =
      const VerificationMeta('resultingStability');
  late final GeneratedColumn<double> resultingStability =
      GeneratedColumn<double>(
        'resulting_stability',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (resulting_stability >= 0)',
      );
  static const VerificationMeta _resultingDifficultyMeta =
      const VerificationMeta('resultingDifficulty');
  late final GeneratedColumn<double> resultingDifficulty =
      GeneratedColumn<double>(
        'resulting_difficulty',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
        $customConstraints:
            'NOT NULL CHECK (resulting_difficulty BETWEEN 0 AND 10)',
      );
  static const VerificationMeta _resultingRepetitionsMeta =
      const VerificationMeta('resultingRepetitions');
  late final GeneratedColumn<int> resultingRepetitions = GeneratedColumn<int>(
    'resulting_repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (resulting_repetitions >= 1)',
  );
  static const VerificationMeta _resultingLapsesMeta = const VerificationMeta(
    'resultingLapses',
  );
  late final GeneratedColumn<int> resultingLapses = GeneratedColumn<int>(
    'resulting_lapses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (resulting_lapses BETWEEN 0 AND resulting_repetitions)',
  );
  static const VerificationMeta _resultingPhaseMeta = const VerificationMeta(
    'resultingPhase',
  );
  late final GeneratedColumn<String> resultingPhase = GeneratedColumn<String>(
    'resulting_phase',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (resulting_phase IN (\'learning\', \'review\', \'relearning\'))',
  );
  static const VerificationMeta _resultingLearningStepMeta =
      const VerificationMeta('resultingLearningStep');
  late final GeneratedColumn<int> resultingLearningStep = GeneratedColumn<int>(
    'resulting_learning_step',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (resulting_learning_step >= 0)',
  );
  static const VerificationMeta _algorithmVersionMeta = const VerificationMeta(
    'algorithmVersion',
  );
  late final GeneratedColumn<String> algorithmVersion = GeneratedColumn<String>(
    'algorithm_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _parametersVersionMeta = const VerificationMeta(
    'parametersVersion',
  );
  late final GeneratedColumn<String> parametersVersion =
      GeneratedColumn<String>(
        'parameters_version',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    cardId,
    rating,
    reviewedAt,
    studyDay,
    timezone,
    durationMs,
    priorStateVersion,
    resultingDueAt,
    resultingStability,
    resultingDifficulty,
    resultingRepetitions,
    resultingLapses,
    resultingPhase,
    resultingLearningStep,
    algorithmVersion,
    parametersVersion,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewEventRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    } else if (isInserting) {
      context.missing(_ratingMeta);
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_reviewedAtMeta);
    }
    if (data.containsKey('study_day')) {
      context.handle(
        _studyDayMeta,
        studyDay.isAcceptableOrUnknown(data['study_day']!, _studyDayMeta),
      );
    } else if (isInserting) {
      context.missing(_studyDayMeta);
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    }
    if (data.containsKey('prior_state_version')) {
      context.handle(
        _priorStateVersionMeta,
        priorStateVersion.isAcceptableOrUnknown(
          data['prior_state_version']!,
          _priorStateVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_priorStateVersionMeta);
    }
    if (data.containsKey('resulting_due_at')) {
      context.handle(
        _resultingDueAtMeta,
        resultingDueAt.isAcceptableOrUnknown(
          data['resulting_due_at']!,
          _resultingDueAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultingDueAtMeta);
    }
    if (data.containsKey('resulting_stability')) {
      context.handle(
        _resultingStabilityMeta,
        resultingStability.isAcceptableOrUnknown(
          data['resulting_stability']!,
          _resultingStabilityMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultingStabilityMeta);
    }
    if (data.containsKey('resulting_difficulty')) {
      context.handle(
        _resultingDifficultyMeta,
        resultingDifficulty.isAcceptableOrUnknown(
          data['resulting_difficulty']!,
          _resultingDifficultyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultingDifficultyMeta);
    }
    if (data.containsKey('resulting_repetitions')) {
      context.handle(
        _resultingRepetitionsMeta,
        resultingRepetitions.isAcceptableOrUnknown(
          data['resulting_repetitions']!,
          _resultingRepetitionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultingRepetitionsMeta);
    }
    if (data.containsKey('resulting_lapses')) {
      context.handle(
        _resultingLapsesMeta,
        resultingLapses.isAcceptableOrUnknown(
          data['resulting_lapses']!,
          _resultingLapsesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultingLapsesMeta);
    }
    if (data.containsKey('resulting_phase')) {
      context.handle(
        _resultingPhaseMeta,
        resultingPhase.isAcceptableOrUnknown(
          data['resulting_phase']!,
          _resultingPhaseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_resultingPhaseMeta);
    }
    if (data.containsKey('resulting_learning_step')) {
      context.handle(
        _resultingLearningStepMeta,
        resultingLearningStep.isAcceptableOrUnknown(
          data['resulting_learning_step']!,
          _resultingLearningStepMeta,
        ),
      );
    }
    if (data.containsKey('algorithm_version')) {
      context.handle(
        _algorithmVersionMeta,
        algorithmVersion.isAcceptableOrUnknown(
          data['algorithm_version']!,
          _algorithmVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_algorithmVersionMeta);
    }
    if (data.containsKey('parameters_version')) {
      context.handle(
        _parametersVersionMeta,
        parametersVersion.isAcceptableOrUnknown(
          data['parameters_version']!,
          _parametersVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_parametersVersionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReviewEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewEventRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating'],
      )!,
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reviewed_at'],
      )!,
      studyDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}study_day'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      ),
      priorStateVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prior_state_version'],
      )!,
      resultingDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resulting_due_at'],
      )!,
      resultingStability: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}resulting_stability'],
      )!,
      resultingDifficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}resulting_difficulty'],
      )!,
      resultingRepetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resulting_repetitions'],
      )!,
      resultingLapses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resulting_lapses'],
      )!,
      resultingPhase: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}resulting_phase'],
      )!,
      resultingLearningStep: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}resulting_learning_step'],
      ),
      algorithmVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}algorithm_version'],
      )!,
      parametersVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parameters_version'],
      )!,
    );
  }

  @override
  ReviewEvents createAlias(String alias) {
    return ReviewEvents(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY (profile_id, card_id) REFERENCES cards(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ReviewEventRow extends DataClass implements Insertable<ReviewEventRow> {
  final String id;
  final String profileId;
  final String cardId;
  final int rating;
  final int reviewedAt;
  final String studyDay;
  final String timezone;
  final int? durationMs;
  final int priorStateVersion;
  final int resultingDueAt;
  final double resultingStability;
  final double resultingDifficulty;
  final int resultingRepetitions;
  final int resultingLapses;
  final String resultingPhase;
  final int? resultingLearningStep;
  final String algorithmVersion;
  final String parametersVersion;
  const ReviewEventRow({
    required this.id,
    required this.profileId,
    required this.cardId,
    required this.rating,
    required this.reviewedAt,
    required this.studyDay,
    required this.timezone,
    this.durationMs,
    required this.priorStateVersion,
    required this.resultingDueAt,
    required this.resultingStability,
    required this.resultingDifficulty,
    required this.resultingRepetitions,
    required this.resultingLapses,
    required this.resultingPhase,
    this.resultingLearningStep,
    required this.algorithmVersion,
    required this.parametersVersion,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['card_id'] = Variable<String>(cardId);
    map['rating'] = Variable<int>(rating);
    map['reviewed_at'] = Variable<int>(reviewedAt);
    map['study_day'] = Variable<String>(studyDay);
    map['timezone'] = Variable<String>(timezone);
    if (!nullToAbsent || durationMs != null) {
      map['duration_ms'] = Variable<int>(durationMs);
    }
    map['prior_state_version'] = Variable<int>(priorStateVersion);
    map['resulting_due_at'] = Variable<int>(resultingDueAt);
    map['resulting_stability'] = Variable<double>(resultingStability);
    map['resulting_difficulty'] = Variable<double>(resultingDifficulty);
    map['resulting_repetitions'] = Variable<int>(resultingRepetitions);
    map['resulting_lapses'] = Variable<int>(resultingLapses);
    map['resulting_phase'] = Variable<String>(resultingPhase);
    if (!nullToAbsent || resultingLearningStep != null) {
      map['resulting_learning_step'] = Variable<int>(resultingLearningStep);
    }
    map['algorithm_version'] = Variable<String>(algorithmVersion);
    map['parameters_version'] = Variable<String>(parametersVersion);
    return map;
  }

  ReviewEventsCompanion toCompanion(bool nullToAbsent) {
    return ReviewEventsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      cardId: Value(cardId),
      rating: Value(rating),
      reviewedAt: Value(reviewedAt),
      studyDay: Value(studyDay),
      timezone: Value(timezone),
      durationMs: durationMs == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMs),
      priorStateVersion: Value(priorStateVersion),
      resultingDueAt: Value(resultingDueAt),
      resultingStability: Value(resultingStability),
      resultingDifficulty: Value(resultingDifficulty),
      resultingRepetitions: Value(resultingRepetitions),
      resultingLapses: Value(resultingLapses),
      resultingPhase: Value(resultingPhase),
      resultingLearningStep: resultingLearningStep == null && nullToAbsent
          ? const Value.absent()
          : Value(resultingLearningStep),
      algorithmVersion: Value(algorithmVersion),
      parametersVersion: Value(parametersVersion),
    );
  }

  factory ReviewEventRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewEventRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      cardId: serializer.fromJson<String>(json['card_id']),
      rating: serializer.fromJson<int>(json['rating']),
      reviewedAt: serializer.fromJson<int>(json['reviewed_at']),
      studyDay: serializer.fromJson<String>(json['study_day']),
      timezone: serializer.fromJson<String>(json['timezone']),
      durationMs: serializer.fromJson<int?>(json['duration_ms']),
      priorStateVersion: serializer.fromJson<int>(json['prior_state_version']),
      resultingDueAt: serializer.fromJson<int>(json['resulting_due_at']),
      resultingStability: serializer.fromJson<double>(
        json['resulting_stability'],
      ),
      resultingDifficulty: serializer.fromJson<double>(
        json['resulting_difficulty'],
      ),
      resultingRepetitions: serializer.fromJson<int>(
        json['resulting_repetitions'],
      ),
      resultingLapses: serializer.fromJson<int>(json['resulting_lapses']),
      resultingPhase: serializer.fromJson<String>(json['resulting_phase']),
      resultingLearningStep: serializer.fromJson<int?>(
        json['resulting_learning_step'],
      ),
      algorithmVersion: serializer.fromJson<String>(json['algorithm_version']),
      parametersVersion: serializer.fromJson<String>(
        json['parameters_version'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'card_id': serializer.toJson<String>(cardId),
      'rating': serializer.toJson<int>(rating),
      'reviewed_at': serializer.toJson<int>(reviewedAt),
      'study_day': serializer.toJson<String>(studyDay),
      'timezone': serializer.toJson<String>(timezone),
      'duration_ms': serializer.toJson<int?>(durationMs),
      'prior_state_version': serializer.toJson<int>(priorStateVersion),
      'resulting_due_at': serializer.toJson<int>(resultingDueAt),
      'resulting_stability': serializer.toJson<double>(resultingStability),
      'resulting_difficulty': serializer.toJson<double>(resultingDifficulty),
      'resulting_repetitions': serializer.toJson<int>(resultingRepetitions),
      'resulting_lapses': serializer.toJson<int>(resultingLapses),
      'resulting_phase': serializer.toJson<String>(resultingPhase),
      'resulting_learning_step': serializer.toJson<int?>(resultingLearningStep),
      'algorithm_version': serializer.toJson<String>(algorithmVersion),
      'parameters_version': serializer.toJson<String>(parametersVersion),
    };
  }

  ReviewEventRow copyWith({
    String? id,
    String? profileId,
    String? cardId,
    int? rating,
    int? reviewedAt,
    String? studyDay,
    String? timezone,
    Value<int?> durationMs = const Value.absent(),
    int? priorStateVersion,
    int? resultingDueAt,
    double? resultingStability,
    double? resultingDifficulty,
    int? resultingRepetitions,
    int? resultingLapses,
    String? resultingPhase,
    Value<int?> resultingLearningStep = const Value.absent(),
    String? algorithmVersion,
    String? parametersVersion,
  }) => ReviewEventRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    cardId: cardId ?? this.cardId,
    rating: rating ?? this.rating,
    reviewedAt: reviewedAt ?? this.reviewedAt,
    studyDay: studyDay ?? this.studyDay,
    timezone: timezone ?? this.timezone,
    durationMs: durationMs.present ? durationMs.value : this.durationMs,
    priorStateVersion: priorStateVersion ?? this.priorStateVersion,
    resultingDueAt: resultingDueAt ?? this.resultingDueAt,
    resultingStability: resultingStability ?? this.resultingStability,
    resultingDifficulty: resultingDifficulty ?? this.resultingDifficulty,
    resultingRepetitions: resultingRepetitions ?? this.resultingRepetitions,
    resultingLapses: resultingLapses ?? this.resultingLapses,
    resultingPhase: resultingPhase ?? this.resultingPhase,
    resultingLearningStep: resultingLearningStep.present
        ? resultingLearningStep.value
        : this.resultingLearningStep,
    algorithmVersion: algorithmVersion ?? this.algorithmVersion,
    parametersVersion: parametersVersion ?? this.parametersVersion,
  );
  ReviewEventRow copyWithCompanion(ReviewEventsCompanion data) {
    return ReviewEventRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      rating: data.rating.present ? data.rating.value : this.rating,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
      studyDay: data.studyDay.present ? data.studyDay.value : this.studyDay,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      priorStateVersion: data.priorStateVersion.present
          ? data.priorStateVersion.value
          : this.priorStateVersion,
      resultingDueAt: data.resultingDueAt.present
          ? data.resultingDueAt.value
          : this.resultingDueAt,
      resultingStability: data.resultingStability.present
          ? data.resultingStability.value
          : this.resultingStability,
      resultingDifficulty: data.resultingDifficulty.present
          ? data.resultingDifficulty.value
          : this.resultingDifficulty,
      resultingRepetitions: data.resultingRepetitions.present
          ? data.resultingRepetitions.value
          : this.resultingRepetitions,
      resultingLapses: data.resultingLapses.present
          ? data.resultingLapses.value
          : this.resultingLapses,
      resultingPhase: data.resultingPhase.present
          ? data.resultingPhase.value
          : this.resultingPhase,
      resultingLearningStep: data.resultingLearningStep.present
          ? data.resultingLearningStep.value
          : this.resultingLearningStep,
      algorithmVersion: data.algorithmVersion.present
          ? data.algorithmVersion.value
          : this.algorithmVersion,
      parametersVersion: data.parametersVersion.present
          ? data.parametersVersion.value
          : this.parametersVersion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewEventRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('cardId: $cardId, ')
          ..write('rating: $rating, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('studyDay: $studyDay, ')
          ..write('timezone: $timezone, ')
          ..write('durationMs: $durationMs, ')
          ..write('priorStateVersion: $priorStateVersion, ')
          ..write('resultingDueAt: $resultingDueAt, ')
          ..write('resultingStability: $resultingStability, ')
          ..write('resultingDifficulty: $resultingDifficulty, ')
          ..write('resultingRepetitions: $resultingRepetitions, ')
          ..write('resultingLapses: $resultingLapses, ')
          ..write('resultingPhase: $resultingPhase, ')
          ..write('resultingLearningStep: $resultingLearningStep, ')
          ..write('algorithmVersion: $algorithmVersion, ')
          ..write('parametersVersion: $parametersVersion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    cardId,
    rating,
    reviewedAt,
    studyDay,
    timezone,
    durationMs,
    priorStateVersion,
    resultingDueAt,
    resultingStability,
    resultingDifficulty,
    resultingRepetitions,
    resultingLapses,
    resultingPhase,
    resultingLearningStep,
    algorithmVersion,
    parametersVersion,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewEventRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.cardId == this.cardId &&
          other.rating == this.rating &&
          other.reviewedAt == this.reviewedAt &&
          other.studyDay == this.studyDay &&
          other.timezone == this.timezone &&
          other.durationMs == this.durationMs &&
          other.priorStateVersion == this.priorStateVersion &&
          other.resultingDueAt == this.resultingDueAt &&
          other.resultingStability == this.resultingStability &&
          other.resultingDifficulty == this.resultingDifficulty &&
          other.resultingRepetitions == this.resultingRepetitions &&
          other.resultingLapses == this.resultingLapses &&
          other.resultingPhase == this.resultingPhase &&
          other.resultingLearningStep == this.resultingLearningStep &&
          other.algorithmVersion == this.algorithmVersion &&
          other.parametersVersion == this.parametersVersion);
}

class ReviewEventsCompanion extends UpdateCompanion<ReviewEventRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> cardId;
  final Value<int> rating;
  final Value<int> reviewedAt;
  final Value<String> studyDay;
  final Value<String> timezone;
  final Value<int?> durationMs;
  final Value<int> priorStateVersion;
  final Value<int> resultingDueAt;
  final Value<double> resultingStability;
  final Value<double> resultingDifficulty;
  final Value<int> resultingRepetitions;
  final Value<int> resultingLapses;
  final Value<String> resultingPhase;
  final Value<int?> resultingLearningStep;
  final Value<String> algorithmVersion;
  final Value<String> parametersVersion;
  final Value<int> rowid;
  const ReviewEventsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.rating = const Value.absent(),
    this.reviewedAt = const Value.absent(),
    this.studyDay = const Value.absent(),
    this.timezone = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.priorStateVersion = const Value.absent(),
    this.resultingDueAt = const Value.absent(),
    this.resultingStability = const Value.absent(),
    this.resultingDifficulty = const Value.absent(),
    this.resultingRepetitions = const Value.absent(),
    this.resultingLapses = const Value.absent(),
    this.resultingPhase = const Value.absent(),
    this.resultingLearningStep = const Value.absent(),
    this.algorithmVersion = const Value.absent(),
    this.parametersVersion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewEventsCompanion.insert({
    required String id,
    required String profileId,
    required String cardId,
    required int rating,
    required int reviewedAt,
    required String studyDay,
    required String timezone,
    this.durationMs = const Value.absent(),
    required int priorStateVersion,
    required int resultingDueAt,
    required double resultingStability,
    required double resultingDifficulty,
    required int resultingRepetitions,
    required int resultingLapses,
    required String resultingPhase,
    this.resultingLearningStep = const Value.absent(),
    required String algorithmVersion,
    required String parametersVersion,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       cardId = Value(cardId),
       rating = Value(rating),
       reviewedAt = Value(reviewedAt),
       studyDay = Value(studyDay),
       timezone = Value(timezone),
       priorStateVersion = Value(priorStateVersion),
       resultingDueAt = Value(resultingDueAt),
       resultingStability = Value(resultingStability),
       resultingDifficulty = Value(resultingDifficulty),
       resultingRepetitions = Value(resultingRepetitions),
       resultingLapses = Value(resultingLapses),
       resultingPhase = Value(resultingPhase),
       algorithmVersion = Value(algorithmVersion),
       parametersVersion = Value(parametersVersion);
  static Insertable<ReviewEventRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? cardId,
    Expression<int>? rating,
    Expression<int>? reviewedAt,
    Expression<String>? studyDay,
    Expression<String>? timezone,
    Expression<int>? durationMs,
    Expression<int>? priorStateVersion,
    Expression<int>? resultingDueAt,
    Expression<double>? resultingStability,
    Expression<double>? resultingDifficulty,
    Expression<int>? resultingRepetitions,
    Expression<int>? resultingLapses,
    Expression<String>? resultingPhase,
    Expression<int>? resultingLearningStep,
    Expression<String>? algorithmVersion,
    Expression<String>? parametersVersion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (cardId != null) 'card_id': cardId,
      if (rating != null) 'rating': rating,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
      if (studyDay != null) 'study_day': studyDay,
      if (timezone != null) 'timezone': timezone,
      if (durationMs != null) 'duration_ms': durationMs,
      if (priorStateVersion != null) 'prior_state_version': priorStateVersion,
      if (resultingDueAt != null) 'resulting_due_at': resultingDueAt,
      if (resultingStability != null) 'resulting_stability': resultingStability,
      if (resultingDifficulty != null)
        'resulting_difficulty': resultingDifficulty,
      if (resultingRepetitions != null)
        'resulting_repetitions': resultingRepetitions,
      if (resultingLapses != null) 'resulting_lapses': resultingLapses,
      if (resultingPhase != null) 'resulting_phase': resultingPhase,
      if (resultingLearningStep != null)
        'resulting_learning_step': resultingLearningStep,
      if (algorithmVersion != null) 'algorithm_version': algorithmVersion,
      if (parametersVersion != null) 'parameters_version': parametersVersion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewEventsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? cardId,
    Value<int>? rating,
    Value<int>? reviewedAt,
    Value<String>? studyDay,
    Value<String>? timezone,
    Value<int?>? durationMs,
    Value<int>? priorStateVersion,
    Value<int>? resultingDueAt,
    Value<double>? resultingStability,
    Value<double>? resultingDifficulty,
    Value<int>? resultingRepetitions,
    Value<int>? resultingLapses,
    Value<String>? resultingPhase,
    Value<int?>? resultingLearningStep,
    Value<String>? algorithmVersion,
    Value<String>? parametersVersion,
    Value<int>? rowid,
  }) {
    return ReviewEventsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      cardId: cardId ?? this.cardId,
      rating: rating ?? this.rating,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      studyDay: studyDay ?? this.studyDay,
      timezone: timezone ?? this.timezone,
      durationMs: durationMs ?? this.durationMs,
      priorStateVersion: priorStateVersion ?? this.priorStateVersion,
      resultingDueAt: resultingDueAt ?? this.resultingDueAt,
      resultingStability: resultingStability ?? this.resultingStability,
      resultingDifficulty: resultingDifficulty ?? this.resultingDifficulty,
      resultingRepetitions: resultingRepetitions ?? this.resultingRepetitions,
      resultingLapses: resultingLapses ?? this.resultingLapses,
      resultingPhase: resultingPhase ?? this.resultingPhase,
      resultingLearningStep:
          resultingLearningStep ?? this.resultingLearningStep,
      algorithmVersion: algorithmVersion ?? this.algorithmVersion,
      parametersVersion: parametersVersion ?? this.parametersVersion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (rating.present) {
      map['rating'] = Variable<int>(rating.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<int>(reviewedAt.value);
    }
    if (studyDay.present) {
      map['study_day'] = Variable<String>(studyDay.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (priorStateVersion.present) {
      map['prior_state_version'] = Variable<int>(priorStateVersion.value);
    }
    if (resultingDueAt.present) {
      map['resulting_due_at'] = Variable<int>(resultingDueAt.value);
    }
    if (resultingStability.present) {
      map['resulting_stability'] = Variable<double>(resultingStability.value);
    }
    if (resultingDifficulty.present) {
      map['resulting_difficulty'] = Variable<double>(resultingDifficulty.value);
    }
    if (resultingRepetitions.present) {
      map['resulting_repetitions'] = Variable<int>(resultingRepetitions.value);
    }
    if (resultingLapses.present) {
      map['resulting_lapses'] = Variable<int>(resultingLapses.value);
    }
    if (resultingPhase.present) {
      map['resulting_phase'] = Variable<String>(resultingPhase.value);
    }
    if (resultingLearningStep.present) {
      map['resulting_learning_step'] = Variable<int>(
        resultingLearningStep.value,
      );
    }
    if (algorithmVersion.present) {
      map['algorithm_version'] = Variable<String>(algorithmVersion.value);
    }
    if (parametersVersion.present) {
      map['parameters_version'] = Variable<String>(parametersVersion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewEventsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('cardId: $cardId, ')
          ..write('rating: $rating, ')
          ..write('reviewedAt: $reviewedAt, ')
          ..write('studyDay: $studyDay, ')
          ..write('timezone: $timezone, ')
          ..write('durationMs: $durationMs, ')
          ..write('priorStateVersion: $priorStateVersion, ')
          ..write('resultingDueAt: $resultingDueAt, ')
          ..write('resultingStability: $resultingStability, ')
          ..write('resultingDifficulty: $resultingDifficulty, ')
          ..write('resultingRepetitions: $resultingRepetitions, ')
          ..write('resultingLapses: $resultingLapses, ')
          ..write('resultingPhase: $resultingPhase, ')
          ..write('resultingLearningStep: $resultingLearningStep, ')
          ..write('algorithmVersion: $algorithmVersion, ')
          ..write('parametersVersion: $parametersVersion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class PracticeSessions extends Table
    with TableInfo<PracticeSessions, PracticeSessionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PracticeSessions(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  late final GeneratedColumn<int> endedAt = GeneratedColumn<int>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _activeSecondsMeta = const VerificationMeta(
    'activeSeconds',
  );
  late final GeneratedColumn<int> activeSeconds = GeneratedColumn<int>(
    'active_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (active_seconds >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _studyDayMeta = const VerificationMeta(
    'studyDay',
  );
  late final GeneratedColumn<String> studyDay = GeneratedColumn<String>(
    'study_day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(study_day) = 10)',
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _completedMeta = const VerificationMeta(
    'completed',
  );
  late final GeneratedColumn<bool> completed = GeneratedColumn<bool>(
    'completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT FALSE CHECK (completed IN (0, 1))',
    defaultValue: const CustomExpression('FALSE'),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    mode,
    startedAt,
    endedAt,
    activeSeconds,
    studyDay,
    timezone,
    completed,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'practice_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PracticeSessionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('active_seconds')) {
      context.handle(
        _activeSecondsMeta,
        activeSeconds.isAcceptableOrUnknown(
          data['active_seconds']!,
          _activeSecondsMeta,
        ),
      );
    }
    if (data.containsKey('study_day')) {
      context.handle(
        _studyDayMeta,
        studyDay.isAcceptableOrUnknown(data['study_day']!, _studyDayMeta),
      );
    } else if (isInserting) {
      context.missing(_studyDayMeta);
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    } else if (isInserting) {
      context.missing(_timezoneMeta);
    }
    if (data.containsKey('completed')) {
      context.handle(
        _completedMeta,
        completed.isAcceptableOrUnknown(data['completed']!, _completedMeta),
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, id},
  ];
  @override
  PracticeSessionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PracticeSessionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ended_at'],
      ),
      activeSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_seconds'],
      )!,
      studyDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}study_day'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      completed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}completed'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  PracticeSessions createAlias(String alias) {
    return PracticeSessions(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK (ended_at >= started_at)',
    'CHECK (completed = FALSE OR ended_at IS NOT NULL)',
    'UNIQUE (profile_id, id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class PracticeSessionRow extends DataClass
    implements Insertable<PracticeSessionRow> {
  final String id;
  final String profileId;
  final String mode;
  final int startedAt;
  final int? endedAt;
  final int activeSeconds;
  final String studyDay;
  final String timezone;
  final bool completed;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const PracticeSessionRow({
    required this.id,
    required this.profileId,
    required this.mode,
    required this.startedAt,
    this.endedAt,
    required this.activeSeconds,
    required this.studyDay,
    required this.timezone,
    required this.completed,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['mode'] = Variable<String>(mode);
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<int>(endedAt);
    }
    map['active_seconds'] = Variable<int>(activeSeconds);
    map['study_day'] = Variable<String>(studyDay);
    map['timezone'] = Variable<String>(timezone);
    map['completed'] = Variable<bool>(completed);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  PracticeSessionsCompanion toCompanion(bool nullToAbsent) {
    return PracticeSessionsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      mode: Value(mode),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      activeSeconds: Value(activeSeconds),
      studyDay: Value(studyDay),
      timezone: Value(timezone),
      completed: Value(completed),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PracticeSessionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PracticeSessionRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      mode: serializer.fromJson<String>(json['mode']),
      startedAt: serializer.fromJson<int>(json['started_at']),
      endedAt: serializer.fromJson<int?>(json['ended_at']),
      activeSeconds: serializer.fromJson<int>(json['active_seconds']),
      studyDay: serializer.fromJson<String>(json['study_day']),
      timezone: serializer.fromJson<String>(json['timezone']),
      completed: serializer.fromJson<bool>(json['completed']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'mode': serializer.toJson<String>(mode),
      'started_at': serializer.toJson<int>(startedAt),
      'ended_at': serializer.toJson<int?>(endedAt),
      'active_seconds': serializer.toJson<int>(activeSeconds),
      'study_day': serializer.toJson<String>(studyDay),
      'timezone': serializer.toJson<String>(timezone),
      'completed': serializer.toJson<bool>(completed),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  PracticeSessionRow copyWith({
    String? id,
    String? profileId,
    String? mode,
    int? startedAt,
    Value<int?> endedAt = const Value.absent(),
    int? activeSeconds,
    String? studyDay,
    String? timezone,
    bool? completed,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => PracticeSessionRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    mode: mode ?? this.mode,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    activeSeconds: activeSeconds ?? this.activeSeconds,
    studyDay: studyDay ?? this.studyDay,
    timezone: timezone ?? this.timezone,
    completed: completed ?? this.completed,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PracticeSessionRow copyWithCompanion(PracticeSessionsCompanion data) {
    return PracticeSessionRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      mode: data.mode.present ? data.mode.value : this.mode,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      activeSeconds: data.activeSeconds.present
          ? data.activeSeconds.value
          : this.activeSeconds,
      studyDay: data.studyDay.present ? data.studyDay.value : this.studyDay,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      completed: data.completed.present ? data.completed.value : this.completed,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PracticeSessionRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('mode: $mode, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('activeSeconds: $activeSeconds, ')
          ..write('studyDay: $studyDay, ')
          ..write('timezone: $timezone, ')
          ..write('completed: $completed, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    mode,
    startedAt,
    endedAt,
    activeSeconds,
    studyDay,
    timezone,
    completed,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PracticeSessionRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.mode == this.mode &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.activeSeconds == this.activeSeconds &&
          other.studyDay == this.studyDay &&
          other.timezone == this.timezone &&
          other.completed == this.completed &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class PracticeSessionsCompanion extends UpdateCompanion<PracticeSessionRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> mode;
  final Value<int> startedAt;
  final Value<int?> endedAt;
  final Value<int> activeSeconds;
  final Value<String> studyDay;
  final Value<String> timezone;
  final Value<bool> completed;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const PracticeSessionsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.mode = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.activeSeconds = const Value.absent(),
    this.studyDay = const Value.absent(),
    this.timezone = const Value.absent(),
    this.completed = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PracticeSessionsCompanion.insert({
    required String id,
    required String profileId,
    required String mode,
    required int startedAt,
    this.endedAt = const Value.absent(),
    this.activeSeconds = const Value.absent(),
    required String studyDay,
    required String timezone,
    this.completed = const Value.absent(),
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       mode = Value(mode),
       startedAt = Value(startedAt),
       studyDay = Value(studyDay),
       timezone = Value(timezone),
       updatedAt = Value(updatedAt);
  static Insertable<PracticeSessionRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? mode,
    Expression<int>? startedAt,
    Expression<int>? endedAt,
    Expression<int>? activeSeconds,
    Expression<String>? studyDay,
    Expression<String>? timezone,
    Expression<bool>? completed,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (mode != null) 'mode': mode,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (activeSeconds != null) 'active_seconds': activeSeconds,
      if (studyDay != null) 'study_day': studyDay,
      if (timezone != null) 'timezone': timezone,
      if (completed != null) 'completed': completed,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PracticeSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? mode,
    Value<int>? startedAt,
    Value<int?>? endedAt,
    Value<int>? activeSeconds,
    Value<String>? studyDay,
    Value<String>? timezone,
    Value<bool>? completed,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PracticeSessionsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      mode: mode ?? this.mode,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      activeSeconds: activeSeconds ?? this.activeSeconds,
      studyDay: studyDay ?? this.studyDay,
      timezone: timezone ?? this.timezone,
      completed: completed ?? this.completed,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<int>(endedAt.value);
    }
    if (activeSeconds.present) {
      map['active_seconds'] = Variable<int>(activeSeconds.value);
    }
    if (studyDay.present) {
      map['study_day'] = Variable<String>(studyDay.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (completed.present) {
      map['completed'] = Variable<bool>(completed.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PracticeSessionsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('mode: $mode, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('activeSeconds: $activeSeconds, ')
          ..write('studyDay: $studyDay, ')
          ..write('timezone: $timezone, ')
          ..write('completed: $completed, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class PracticeAttempts extends Table
    with TableInfo<PracticeAttempts, PracticeAttemptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  PracticeAttempts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
    'card_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _correctMeta = const VerificationMeta(
    'correct',
  );
  late final GeneratedColumn<bool> correct = GeneratedColumn<bool>(
    'correct',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (correct IN (0, 1))',
  );
  static const VerificationMeta _durationMsMeta = const VerificationMeta(
    'durationMs',
  );
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
    'duration_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (duration_ms >= 0)',
  );
  static const VerificationMeta _attemptedAtMeta = const VerificationMeta(
    'attemptedAt',
  );
  late final GeneratedColumn<int> attemptedAt = GeneratedColumn<int>(
    'attempted_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    sessionId,
    wordId,
    cardId,
    mode,
    correct,
    durationMs,
    attemptedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'practice_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<PracticeAttemptRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('card_id')) {
      context.handle(
        _cardIdMeta,
        cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta),
      );
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('correct')) {
      context.handle(
        _correctMeta,
        correct.isAcceptableOrUnknown(data['correct']!, _correctMeta),
      );
    } else if (isInserting) {
      context.missing(_correctMeta);
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
        _durationMsMeta,
        durationMs.isAcceptableOrUnknown(data['duration_ms']!, _durationMsMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMsMeta);
    }
    if (data.containsKey('attempted_at')) {
      context.handle(
        _attemptedAtMeta,
        attemptedAt.isAcceptableOrUnknown(
          data['attempted_at']!,
          _attemptedAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attemptedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PracticeAttemptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PracticeAttemptRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      cardId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}card_id'],
      ),
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      correct: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}correct'],
      )!,
      durationMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_ms'],
      )!,
      attemptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempted_at'],
      )!,
    );
  }

  @override
  PracticeAttempts createAlias(String alias) {
    return PracticeAttempts(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY (profile_id, session_id) REFERENCES practice_sessions(profile_id, id) ON DELETE CASCADE',
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
    'FOREIGN KEY (profile_id, word_id, card_id) REFERENCES cards(profile_id, word_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class PracticeAttemptRow extends DataClass
    implements Insertable<PracticeAttemptRow> {
  final String id;
  final String profileId;
  final String sessionId;
  final String wordId;
  final String? cardId;
  final String mode;
  final bool correct;
  final int durationMs;
  final int attemptedAt;
  const PracticeAttemptRow({
    required this.id,
    required this.profileId,
    required this.sessionId,
    required this.wordId,
    this.cardId,
    required this.mode,
    required this.correct,
    required this.durationMs,
    required this.attemptedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['session_id'] = Variable<String>(sessionId);
    map['word_id'] = Variable<String>(wordId);
    if (!nullToAbsent || cardId != null) {
      map['card_id'] = Variable<String>(cardId);
    }
    map['mode'] = Variable<String>(mode);
    map['correct'] = Variable<bool>(correct);
    map['duration_ms'] = Variable<int>(durationMs);
    map['attempted_at'] = Variable<int>(attemptedAt);
    return map;
  }

  PracticeAttemptsCompanion toCompanion(bool nullToAbsent) {
    return PracticeAttemptsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      sessionId: Value(sessionId),
      wordId: Value(wordId),
      cardId: cardId == null && nullToAbsent
          ? const Value.absent()
          : Value(cardId),
      mode: Value(mode),
      correct: Value(correct),
      durationMs: Value(durationMs),
      attemptedAt: Value(attemptedAt),
    );
  }

  factory PracticeAttemptRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PracticeAttemptRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      sessionId: serializer.fromJson<String>(json['session_id']),
      wordId: serializer.fromJson<String>(json['word_id']),
      cardId: serializer.fromJson<String?>(json['card_id']),
      mode: serializer.fromJson<String>(json['mode']),
      correct: serializer.fromJson<bool>(json['correct']),
      durationMs: serializer.fromJson<int>(json['duration_ms']),
      attemptedAt: serializer.fromJson<int>(json['attempted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'session_id': serializer.toJson<String>(sessionId),
      'word_id': serializer.toJson<String>(wordId),
      'card_id': serializer.toJson<String?>(cardId),
      'mode': serializer.toJson<String>(mode),
      'correct': serializer.toJson<bool>(correct),
      'duration_ms': serializer.toJson<int>(durationMs),
      'attempted_at': serializer.toJson<int>(attemptedAt),
    };
  }

  PracticeAttemptRow copyWith({
    String? id,
    String? profileId,
    String? sessionId,
    String? wordId,
    Value<String?> cardId = const Value.absent(),
    String? mode,
    bool? correct,
    int? durationMs,
    int? attemptedAt,
  }) => PracticeAttemptRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    sessionId: sessionId ?? this.sessionId,
    wordId: wordId ?? this.wordId,
    cardId: cardId.present ? cardId.value : this.cardId,
    mode: mode ?? this.mode,
    correct: correct ?? this.correct,
    durationMs: durationMs ?? this.durationMs,
    attemptedAt: attemptedAt ?? this.attemptedAt,
  );
  PracticeAttemptRow copyWithCompanion(PracticeAttemptsCompanion data) {
    return PracticeAttemptRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      mode: data.mode.present ? data.mode.value : this.mode,
      correct: data.correct.present ? data.correct.value : this.correct,
      durationMs: data.durationMs.present
          ? data.durationMs.value
          : this.durationMs,
      attemptedAt: data.attemptedAt.present
          ? data.attemptedAt.value
          : this.attemptedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PracticeAttemptRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('sessionId: $sessionId, ')
          ..write('wordId: $wordId, ')
          ..write('cardId: $cardId, ')
          ..write('mode: $mode, ')
          ..write('correct: $correct, ')
          ..write('durationMs: $durationMs, ')
          ..write('attemptedAt: $attemptedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    sessionId,
    wordId,
    cardId,
    mode,
    correct,
    durationMs,
    attemptedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PracticeAttemptRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.sessionId == this.sessionId &&
          other.wordId == this.wordId &&
          other.cardId == this.cardId &&
          other.mode == this.mode &&
          other.correct == this.correct &&
          other.durationMs == this.durationMs &&
          other.attemptedAt == this.attemptedAt);
}

class PracticeAttemptsCompanion extends UpdateCompanion<PracticeAttemptRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> sessionId;
  final Value<String> wordId;
  final Value<String?> cardId;
  final Value<String> mode;
  final Value<bool> correct;
  final Value<int> durationMs;
  final Value<int> attemptedAt;
  final Value<int> rowid;
  const PracticeAttemptsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.cardId = const Value.absent(),
    this.mode = const Value.absent(),
    this.correct = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.attemptedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PracticeAttemptsCompanion.insert({
    required String id,
    required String profileId,
    required String sessionId,
    required String wordId,
    this.cardId = const Value.absent(),
    required String mode,
    required bool correct,
    required int durationMs,
    required int attemptedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       sessionId = Value(sessionId),
       wordId = Value(wordId),
       mode = Value(mode),
       correct = Value(correct),
       durationMs = Value(durationMs),
       attemptedAt = Value(attemptedAt);
  static Insertable<PracticeAttemptRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? sessionId,
    Expression<String>? wordId,
    Expression<String>? cardId,
    Expression<String>? mode,
    Expression<bool>? correct,
    Expression<int>? durationMs,
    Expression<int>? attemptedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (sessionId != null) 'session_id': sessionId,
      if (wordId != null) 'word_id': wordId,
      if (cardId != null) 'card_id': cardId,
      if (mode != null) 'mode': mode,
      if (correct != null) 'correct': correct,
      if (durationMs != null) 'duration_ms': durationMs,
      if (attemptedAt != null) 'attempted_at': attemptedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PracticeAttemptsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? sessionId,
    Value<String>? wordId,
    Value<String?>? cardId,
    Value<String>? mode,
    Value<bool>? correct,
    Value<int>? durationMs,
    Value<int>? attemptedAt,
    Value<int>? rowid,
  }) {
    return PracticeAttemptsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      sessionId: sessionId ?? this.sessionId,
      wordId: wordId ?? this.wordId,
      cardId: cardId ?? this.cardId,
      mode: mode ?? this.mode,
      correct: correct ?? this.correct,
      durationMs: durationMs ?? this.durationMs,
      attemptedAt: attemptedAt ?? this.attemptedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (correct.present) {
      map['correct'] = Variable<bool>(correct.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (attemptedAt.present) {
      map['attempted_at'] = Variable<int>(attemptedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PracticeAttemptsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('sessionId: $sessionId, ')
          ..write('wordId: $wordId, ')
          ..write('cardId: $cardId, ')
          ..write('mode: $mode, ')
          ..write('correct: $correct, ')
          ..write('durationMs: $durationMs, ')
          ..write('attemptedAt: $attemptedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Examples extends Table with TableInfo<Examples, ExampleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Examples(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _senseIdMeta = const VerificationMeta(
    'senseId',
  );
  late final GeneratedColumn<String> senseId = GeneratedColumn<String>(
    'sense_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sentenceEnMeta = const VerificationMeta(
    'sentenceEn',
  );
  late final GeneratedColumn<String> sentenceEn = GeneratedColumn<String>(
    'sentence_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(sentence_en) > 0)',
  );
  static const VerificationMeta _translationFaMeta = const VerificationMeta(
    'translationFa',
  );
  late final GeneratedColumn<String> translationFa = GeneratedColumn<String>(
    'translation_fa',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (position >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    senseId,
    sentenceEn,
    translationFa,
    position,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'examples';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExampleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('sense_id')) {
      context.handle(
        _senseIdMeta,
        senseId.isAcceptableOrUnknown(data['sense_id']!, _senseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_senseIdMeta);
    }
    if (data.containsKey('sentence_en')) {
      context.handle(
        _sentenceEnMeta,
        sentenceEn.isAcceptableOrUnknown(data['sentence_en']!, _sentenceEnMeta),
      );
    } else if (isInserting) {
      context.missing(_sentenceEnMeta);
    }
    if (data.containsKey('translation_fa')) {
      context.handle(
        _translationFaMeta,
        translationFa.isAcceptableOrUnknown(
          data['translation_fa']!,
          _translationFaMeta,
        ),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  ExampleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExampleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      senseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sense_id'],
      )!,
      sentenceEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sentence_en'],
      )!,
      translationFa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_fa'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  Examples createAlias(String alias) {
    return Examples(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY (profile_id, sense_id) REFERENCES word_senses(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ExampleRow extends DataClass implements Insertable<ExampleRow> {
  final String id;
  final String profileId;
  final String senseId;
  final String sentenceEn;
  final String? translationFa;
  final int position;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const ExampleRow({
    required this.id,
    required this.profileId,
    required this.senseId,
    required this.sentenceEn,
    this.translationFa,
    required this.position,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['sense_id'] = Variable<String>(senseId);
    map['sentence_en'] = Variable<String>(sentenceEn);
    if (!nullToAbsent || translationFa != null) {
      map['translation_fa'] = Variable<String>(translationFa);
    }
    map['position'] = Variable<int>(position);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  ExamplesCompanion toCompanion(bool nullToAbsent) {
    return ExamplesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      senseId: Value(senseId),
      sentenceEn: Value(sentenceEn),
      translationFa: translationFa == null && nullToAbsent
          ? const Value.absent()
          : Value(translationFa),
      position: Value(position),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ExampleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExampleRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      senseId: serializer.fromJson<String>(json['sense_id']),
      sentenceEn: serializer.fromJson<String>(json['sentence_en']),
      translationFa: serializer.fromJson<String?>(json['translation_fa']),
      position: serializer.fromJson<int>(json['position']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'sense_id': serializer.toJson<String>(senseId),
      'sentence_en': serializer.toJson<String>(sentenceEn),
      'translation_fa': serializer.toJson<String?>(translationFa),
      'position': serializer.toJson<int>(position),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  ExampleRow copyWith({
    String? id,
    String? profileId,
    String? senseId,
    String? sentenceEn,
    Value<String?> translationFa = const Value.absent(),
    int? position,
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => ExampleRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    senseId: senseId ?? this.senseId,
    sentenceEn: sentenceEn ?? this.sentenceEn,
    translationFa: translationFa.present
        ? translationFa.value
        : this.translationFa,
    position: position ?? this.position,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ExampleRow copyWithCompanion(ExamplesCompanion data) {
    return ExampleRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      senseId: data.senseId.present ? data.senseId.value : this.senseId,
      sentenceEn: data.sentenceEn.present
          ? data.sentenceEn.value
          : this.sentenceEn,
      translationFa: data.translationFa.present
          ? data.translationFa.value
          : this.translationFa,
      position: data.position.present ? data.position.value : this.position,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExampleRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('senseId: $senseId, ')
          ..write('sentenceEn: $sentenceEn, ')
          ..write('translationFa: $translationFa, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    senseId,
    sentenceEn,
    translationFa,
    position,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExampleRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.senseId == this.senseId &&
          other.sentenceEn == this.sentenceEn &&
          other.translationFa == this.translationFa &&
          other.position == this.position &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class ExamplesCompanion extends UpdateCompanion<ExampleRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> senseId;
  final Value<String> sentenceEn;
  final Value<String?> translationFa;
  final Value<int> position;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const ExamplesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.senseId = const Value.absent(),
    this.sentenceEn = const Value.absent(),
    this.translationFa = const Value.absent(),
    this.position = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExamplesCompanion.insert({
    required String id,
    required String profileId,
    required String senseId,
    required String sentenceEn,
    this.translationFa = const Value.absent(),
    this.position = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       senseId = Value(senseId),
       sentenceEn = Value(sentenceEn),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ExampleRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? senseId,
    Expression<String>? sentenceEn,
    Expression<String>? translationFa,
    Expression<int>? position,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (senseId != null) 'sense_id': senseId,
      if (sentenceEn != null) 'sentence_en': sentenceEn,
      if (translationFa != null) 'translation_fa': translationFa,
      if (position != null) 'position': position,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExamplesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? senseId,
    Value<String>? sentenceEn,
    Value<String?>? translationFa,
    Value<int>? position,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ExamplesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      senseId: senseId ?? this.senseId,
      sentenceEn: sentenceEn ?? this.sentenceEn,
      translationFa: translationFa ?? this.translationFa,
      position: position ?? this.position,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (senseId.present) {
      map['sense_id'] = Variable<String>(senseId.value);
    }
    if (sentenceEn.present) {
      map['sentence_en'] = Variable<String>(sentenceEn.value);
    }
    if (translationFa.present) {
      map['translation_fa'] = Variable<String>(translationFa.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExamplesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('senseId: $senseId, ')
          ..write('sentenceEn: $sentenceEn, ')
          ..write('translationFa: $translationFa, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WordRelations extends Table
    with TableInfo<WordRelations, WordRelationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WordRelations(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _relationTypeMeta = const VerificationMeta(
    'relationType',
  );
  late final GeneratedColumn<String> relationType = GeneratedColumn<String>(
    'relation_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL CHECK (relation_type IN (\'synonym\', \'antonym\'))',
  );
  static const VerificationMeta _relatedTextMeta = const VerificationMeta(
    'relatedText',
  );
  late final GeneratedColumn<String> relatedText = GeneratedColumn<String>(
    'related_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(related_text) > 0)',
  );
  static const VerificationMeta _relatedWordIdMeta = const VerificationMeta(
    'relatedWordId',
  );
  late final GeneratedColumn<String> relatedWordId = GeneratedColumn<String>(
    'related_word_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    wordId,
    relationType,
    relatedText,
    relatedWordId,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_relations';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordRelationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('relation_type')) {
      context.handle(
        _relationTypeMeta,
        relationType.isAcceptableOrUnknown(
          data['relation_type']!,
          _relationTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relationTypeMeta);
    }
    if (data.containsKey('related_text')) {
      context.handle(
        _relatedTextMeta,
        relatedText.isAcceptableOrUnknown(
          data['related_text']!,
          _relatedTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relatedTextMeta);
    }
    if (data.containsKey('related_word_id')) {
      context.handle(
        _relatedWordIdMeta,
        relatedWordId.isAcceptableOrUnknown(
          data['related_word_id']!,
          _relatedWordIdMeta,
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  WordRelationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordRelationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      relationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relation_type'],
      )!,
      relatedText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_text'],
      )!,
      relatedWordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}related_word_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  WordRelations createAlias(String alias) {
    return WordRelations(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK (word_id <> related_word_id)',
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
    'FOREIGN KEY (profile_id, related_word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WordRelationRow extends DataClass implements Insertable<WordRelationRow> {
  final String id;
  final String profileId;
  final String wordId;
  final String relationType;
  final String relatedText;
  final String? relatedWordId;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const WordRelationRow({
    required this.id,
    required this.profileId,
    required this.wordId,
    required this.relationType,
    required this.relatedText,
    this.relatedWordId,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['word_id'] = Variable<String>(wordId);
    map['relation_type'] = Variable<String>(relationType);
    map['related_text'] = Variable<String>(relatedText);
    if (!nullToAbsent || relatedWordId != null) {
      map['related_word_id'] = Variable<String>(relatedWordId);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  WordRelationsCompanion toCompanion(bool nullToAbsent) {
    return WordRelationsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      wordId: Value(wordId),
      relationType: Value(relationType),
      relatedText: Value(relatedText),
      relatedWordId: relatedWordId == null && nullToAbsent
          ? const Value.absent()
          : Value(relatedWordId),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory WordRelationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordRelationRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      wordId: serializer.fromJson<String>(json['word_id']),
      relationType: serializer.fromJson<String>(json['relation_type']),
      relatedText: serializer.fromJson<String>(json['related_text']),
      relatedWordId: serializer.fromJson<String?>(json['related_word_id']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'word_id': serializer.toJson<String>(wordId),
      'relation_type': serializer.toJson<String>(relationType),
      'related_text': serializer.toJson<String>(relatedText),
      'related_word_id': serializer.toJson<String?>(relatedWordId),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  WordRelationRow copyWith({
    String? id,
    String? profileId,
    String? wordId,
    String? relationType,
    String? relatedText,
    Value<String?> relatedWordId = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => WordRelationRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    wordId: wordId ?? this.wordId,
    relationType: relationType ?? this.relationType,
    relatedText: relatedText ?? this.relatedText,
    relatedWordId: relatedWordId.present
        ? relatedWordId.value
        : this.relatedWordId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  WordRelationRow copyWithCompanion(WordRelationsCompanion data) {
    return WordRelationRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      relationType: data.relationType.present
          ? data.relationType.value
          : this.relationType,
      relatedText: data.relatedText.present
          ? data.relatedText.value
          : this.relatedText,
      relatedWordId: data.relatedWordId.present
          ? data.relatedWordId.value
          : this.relatedWordId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordRelationRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('relationType: $relationType, ')
          ..write('relatedText: $relatedText, ')
          ..write('relatedWordId: $relatedWordId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    wordId,
    relationType,
    relatedText,
    relatedWordId,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordRelationRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.wordId == this.wordId &&
          other.relationType == this.relationType &&
          other.relatedText == this.relatedText &&
          other.relatedWordId == this.relatedWordId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class WordRelationsCompanion extends UpdateCompanion<WordRelationRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> wordId;
  final Value<String> relationType;
  final Value<String> relatedText;
  final Value<String?> relatedWordId;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const WordRelationsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.relationType = const Value.absent(),
    this.relatedText = const Value.absent(),
    this.relatedWordId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordRelationsCompanion.insert({
    required String id,
    required String profileId,
    required String wordId,
    required String relationType,
    required String relatedText,
    this.relatedWordId = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       wordId = Value(wordId),
       relationType = Value(relationType),
       relatedText = Value(relatedText),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WordRelationRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? wordId,
    Expression<String>? relationType,
    Expression<String>? relatedText,
    Expression<String>? relatedWordId,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (wordId != null) 'word_id': wordId,
      if (relationType != null) 'relation_type': relationType,
      if (relatedText != null) 'related_text': relatedText,
      if (relatedWordId != null) 'related_word_id': relatedWordId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordRelationsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? wordId,
    Value<String>? relationType,
    Value<String>? relatedText,
    Value<String?>? relatedWordId,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WordRelationsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      wordId: wordId ?? this.wordId,
      relationType: relationType ?? this.relationType,
      relatedText: relatedText ?? this.relatedText,
      relatedWordId: relatedWordId ?? this.relatedWordId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (relationType.present) {
      map['relation_type'] = Variable<String>(relationType.value);
    }
    if (relatedText.present) {
      map['related_text'] = Variable<String>(relatedText.value);
    }
    if (relatedWordId.present) {
      map['related_word_id'] = Variable<String>(relatedWordId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordRelationsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('relationType: $relationType, ')
          ..write('relatedText: $relatedText, ')
          ..write('relatedWordId: $relatedWordId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Media extends Table with TableInfo<Media, MediaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Media(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (type IN (\'image\', \'audio\'))',
  );
  static const VerificationMeta _privateFileKeyMeta = const VerificationMeta(
    'privateFileKey',
  );
  late final GeneratedColumn<String> privateFileKey = GeneratedColumn<String>(
    'private_file_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (private_file_key NOT GLOB \'*[^a-zA-Z0-9._-]*\' AND private_file_key NOT IN (\'\', \'.\', \'..\'))',
  );
  static const VerificationMeta _checksumMeta = const VerificationMeta(
    'checksum',
  );
  late final GeneratedColumn<String> checksum = GeneratedColumn<String>(
    'checksum',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _mimeTypeMeta = const VerificationMeta(
    'mimeType',
  );
  late final GeneratedColumn<String> mimeType = GeneratedColumn<String>(
    'mime_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (size_bytes >= 0)',
  );
  static const VerificationMeta _remoteRefMeta = const VerificationMeta(
    'remoteRef',
  );
  late final GeneratedColumn<String> remoteRef = GeneratedColumn<String>(
    'remote_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    type,
    privateFileKey,
    checksum,
    mimeType,
    sizeBytes,
    remoteRef,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'media';
  @override
  VerificationContext validateIntegrity(
    Insertable<MediaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('private_file_key')) {
      context.handle(
        _privateFileKeyMeta,
        privateFileKey.isAcceptableOrUnknown(
          data['private_file_key']!,
          _privateFileKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_privateFileKeyMeta);
    }
    if (data.containsKey('checksum')) {
      context.handle(
        _checksumMeta,
        checksum.isAcceptableOrUnknown(data['checksum']!, _checksumMeta),
      );
    }
    if (data.containsKey('mime_type')) {
      context.handle(
        _mimeTypeMeta,
        mimeType.isAcceptableOrUnknown(data['mime_type']!, _mimeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mimeTypeMeta);
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeBytesMeta);
    }
    if (data.containsKey('remote_ref')) {
      context.handle(
        _remoteRefMeta,
        remoteRef.isAcceptableOrUnknown(data['remote_ref']!, _remoteRefMeta),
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, id, type},
    {privateFileKey},
  ];
  @override
  MediaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MediaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      privateFileKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}private_file_key'],
      )!,
      checksum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checksum'],
      ),
      mimeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mime_type'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      remoteRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}remote_ref'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  Media createAlias(String alias) {
    return Media(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'UNIQUE (profile_id, id, type)',
    'UNIQUE (private_file_key)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class MediaRow extends DataClass implements Insertable<MediaRow> {
  final String id;
  final String profileId;
  final String type;
  final String privateFileKey;
  final String? checksum;
  final String mimeType;
  final int sizeBytes;
  final String? remoteRef;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const MediaRow({
    required this.id,
    required this.profileId,
    required this.type,
    required this.privateFileKey,
    this.checksum,
    required this.mimeType,
    required this.sizeBytes,
    this.remoteRef,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['type'] = Variable<String>(type);
    map['private_file_key'] = Variable<String>(privateFileKey);
    if (!nullToAbsent || checksum != null) {
      map['checksum'] = Variable<String>(checksum);
    }
    map['mime_type'] = Variable<String>(mimeType);
    map['size_bytes'] = Variable<int>(sizeBytes);
    if (!nullToAbsent || remoteRef != null) {
      map['remote_ref'] = Variable<String>(remoteRef);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  MediaCompanion toCompanion(bool nullToAbsent) {
    return MediaCompanion(
      id: Value(id),
      profileId: Value(profileId),
      type: Value(type),
      privateFileKey: Value(privateFileKey),
      checksum: checksum == null && nullToAbsent
          ? const Value.absent()
          : Value(checksum),
      mimeType: Value(mimeType),
      sizeBytes: Value(sizeBytes),
      remoteRef: remoteRef == null && nullToAbsent
          ? const Value.absent()
          : Value(remoteRef),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory MediaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MediaRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      type: serializer.fromJson<String>(json['type']),
      privateFileKey: serializer.fromJson<String>(json['private_file_key']),
      checksum: serializer.fromJson<String?>(json['checksum']),
      mimeType: serializer.fromJson<String>(json['mime_type']),
      sizeBytes: serializer.fromJson<int>(json['size_bytes']),
      remoteRef: serializer.fromJson<String?>(json['remote_ref']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'type': serializer.toJson<String>(type),
      'private_file_key': serializer.toJson<String>(privateFileKey),
      'checksum': serializer.toJson<String?>(checksum),
      'mime_type': serializer.toJson<String>(mimeType),
      'size_bytes': serializer.toJson<int>(sizeBytes),
      'remote_ref': serializer.toJson<String?>(remoteRef),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  MediaRow copyWith({
    String? id,
    String? profileId,
    String? type,
    String? privateFileKey,
    Value<String?> checksum = const Value.absent(),
    String? mimeType,
    int? sizeBytes,
    Value<String?> remoteRef = const Value.absent(),
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => MediaRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    type: type ?? this.type,
    privateFileKey: privateFileKey ?? this.privateFileKey,
    checksum: checksum.present ? checksum.value : this.checksum,
    mimeType: mimeType ?? this.mimeType,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    remoteRef: remoteRef.present ? remoteRef.value : this.remoteRef,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  MediaRow copyWithCompanion(MediaCompanion data) {
    return MediaRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      type: data.type.present ? data.type.value : this.type,
      privateFileKey: data.privateFileKey.present
          ? data.privateFileKey.value
          : this.privateFileKey,
      checksum: data.checksum.present ? data.checksum.value : this.checksum,
      mimeType: data.mimeType.present ? data.mimeType.value : this.mimeType,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      remoteRef: data.remoteRef.present ? data.remoteRef.value : this.remoteRef,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MediaRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('type: $type, ')
          ..write('privateFileKey: $privateFileKey, ')
          ..write('checksum: $checksum, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('remoteRef: $remoteRef, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    type,
    privateFileKey,
    checksum,
    mimeType,
    sizeBytes,
    remoteRef,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MediaRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.type == this.type &&
          other.privateFileKey == this.privateFileKey &&
          other.checksum == this.checksum &&
          other.mimeType == this.mimeType &&
          other.sizeBytes == this.sizeBytes &&
          other.remoteRef == this.remoteRef &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class MediaCompanion extends UpdateCompanion<MediaRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> type;
  final Value<String> privateFileKey;
  final Value<String?> checksum;
  final Value<String> mimeType;
  final Value<int> sizeBytes;
  final Value<String?> remoteRef;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const MediaCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.type = const Value.absent(),
    this.privateFileKey = const Value.absent(),
    this.checksum = const Value.absent(),
    this.mimeType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.remoteRef = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MediaCompanion.insert({
    required String id,
    required String profileId,
    required String type,
    required String privateFileKey,
    this.checksum = const Value.absent(),
    required String mimeType,
    required int sizeBytes,
    this.remoteRef = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       type = Value(type),
       privateFileKey = Value(privateFileKey),
       mimeType = Value(mimeType),
       sizeBytes = Value(sizeBytes),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MediaRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? type,
    Expression<String>? privateFileKey,
    Expression<String>? checksum,
    Expression<String>? mimeType,
    Expression<int>? sizeBytes,
    Expression<String>? remoteRef,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (type != null) 'type': type,
      if (privateFileKey != null) 'private_file_key': privateFileKey,
      if (checksum != null) 'checksum': checksum,
      if (mimeType != null) 'mime_type': mimeType,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (remoteRef != null) 'remote_ref': remoteRef,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MediaCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? type,
    Value<String>? privateFileKey,
    Value<String?>? checksum,
    Value<String>? mimeType,
    Value<int>? sizeBytes,
    Value<String?>? remoteRef,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return MediaCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      type: type ?? this.type,
      privateFileKey: privateFileKey ?? this.privateFileKey,
      checksum: checksum ?? this.checksum,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      remoteRef: remoteRef ?? this.remoteRef,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (privateFileKey.present) {
      map['private_file_key'] = Variable<String>(privateFileKey.value);
    }
    if (checksum.present) {
      map['checksum'] = Variable<String>(checksum.value);
    }
    if (mimeType.present) {
      map['mime_type'] = Variable<String>(mimeType.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (remoteRef.present) {
      map['remote_ref'] = Variable<String>(remoteRef.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MediaCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('type: $type, ')
          ..write('privateFileKey: $privateFileKey, ')
          ..write('checksum: $checksum, ')
          ..write('mimeType: $mimeType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('remoteRef: $remoteRef, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class WordMedia extends Table with TableInfo<WordMedia, WordMediaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  WordMedia(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _mediaIdMeta = const VerificationMeta(
    'mediaId',
  );
  late final GeneratedColumn<String> mediaId = GeneratedColumn<String>(
    'media_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (role IN (\'image\', \'audio\'))',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    wordId,
    mediaId,
    role,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_media';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordMediaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('media_id')) {
      context.handle(
        _mediaIdMeta,
        mediaId.isAcceptableOrUnknown(data['media_id']!, _mediaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_mediaIdMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {wordId, mediaId, role};
  @override
  WordMediaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordMediaRow(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      mediaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}media_id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  WordMedia createAlias(String alias) {
    return WordMedia(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (word_id, media_id, role)',
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
    'FOREIGN KEY (profile_id, media_id, role) REFERENCES media(profile_id, id, type) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class WordMediaRow extends DataClass implements Insertable<WordMediaRow> {
  final String profileId;
  final String wordId;
  final String mediaId;
  final String role;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const WordMediaRow({
    required this.profileId,
    required this.wordId,
    required this.mediaId,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['word_id'] = Variable<String>(wordId);
    map['media_id'] = Variable<String>(mediaId);
    map['role'] = Variable<String>(role);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  WordMediaCompanion toCompanion(bool nullToAbsent) {
    return WordMediaCompanion(
      profileId: Value(profileId),
      wordId: Value(wordId),
      mediaId: Value(mediaId),
      role: Value(role),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory WordMediaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordMediaRow(
      profileId: serializer.fromJson<String>(json['profile_id']),
      wordId: serializer.fromJson<String>(json['word_id']),
      mediaId: serializer.fromJson<String>(json['media_id']),
      role: serializer.fromJson<String>(json['role']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profile_id': serializer.toJson<String>(profileId),
      'word_id': serializer.toJson<String>(wordId),
      'media_id': serializer.toJson<String>(mediaId),
      'role': serializer.toJson<String>(role),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  WordMediaRow copyWith({
    String? profileId,
    String? wordId,
    String? mediaId,
    String? role,
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => WordMediaRow(
    profileId: profileId ?? this.profileId,
    wordId: wordId ?? this.wordId,
    mediaId: mediaId ?? this.mediaId,
    role: role ?? this.role,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  WordMediaRow copyWithCompanion(WordMediaCompanion data) {
    return WordMediaRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      mediaId: data.mediaId.present ? data.mediaId.value : this.mediaId,
      role: data.role.present ? data.role.value : this.role,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordMediaRow(')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('mediaId: $mediaId, ')
          ..write('role: $role, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    profileId,
    wordId,
    mediaId,
    role,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordMediaRow &&
          other.profileId == this.profileId &&
          other.wordId == this.wordId &&
          other.mediaId == this.mediaId &&
          other.role == this.role &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class WordMediaCompanion extends UpdateCompanion<WordMediaRow> {
  final Value<String> profileId;
  final Value<String> wordId;
  final Value<String> mediaId;
  final Value<String> role;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const WordMediaCompanion({
    this.profileId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.mediaId = const Value.absent(),
    this.role = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordMediaCompanion.insert({
    required String profileId,
    required String wordId,
    required String mediaId,
    required String role,
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       wordId = Value(wordId),
       mediaId = Value(mediaId),
       role = Value(role),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WordMediaRow> custom({
    Expression<String>? profileId,
    Expression<String>? wordId,
    Expression<String>? mediaId,
    Expression<String>? role,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (wordId != null) 'word_id': wordId,
      if (mediaId != null) 'media_id': mediaId,
      if (role != null) 'role': role,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordMediaCompanion copyWith({
    Value<String>? profileId,
    Value<String>? wordId,
    Value<String>? mediaId,
    Value<String>? role,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return WordMediaCompanion(
      profileId: profileId ?? this.profileId,
      wordId: wordId ?? this.wordId,
      mediaId: mediaId ?? this.mediaId,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (mediaId.present) {
      map['media_id'] = Variable<String>(mediaId.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordMediaCompanion(')
          ..write('profileId: $profileId, ')
          ..write('wordId: $wordId, ')
          ..write('mediaId: $mediaId, ')
          ..write('role: $role, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Collections extends Table with TableInfo<Collections, CollectionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Collections(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(name) > 0)',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 0 CHECK (position >= 0)',
    defaultValue: const CustomExpression('0'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    parentId,
    name,
    position,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<CollectionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {profileId, id},
  ];
  @override
  CollectionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CollectionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  Collections createAlias(String alias) {
    return Collections(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK (id <> parent_id)',
    'UNIQUE (profile_id, id)',
    'FOREIGN KEY (profile_id, parent_id) REFERENCES collections(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class CollectionRow extends DataClass implements Insertable<CollectionRow> {
  final String id;
  final String profileId;
  final String? parentId;
  final String name;
  final int position;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const CollectionRow({
    required this.id,
    required this.profileId,
    this.parentId,
    required this.name,
    required this.position,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    map['name'] = Variable<String>(name);
    map['position'] = Variable<int>(position);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  CollectionsCompanion toCompanion(bool nullToAbsent) {
    return CollectionsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      name: Value(name),
      position: Value(position),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory CollectionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CollectionRow(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profile_id']),
      parentId: serializer.fromJson<String?>(json['parent_id']),
      name: serializer.fromJson<String>(json['name']),
      position: serializer.fromJson<int>(json['position']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profile_id': serializer.toJson<String>(profileId),
      'parent_id': serializer.toJson<String?>(parentId),
      'name': serializer.toJson<String>(name),
      'position': serializer.toJson<int>(position),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  CollectionRow copyWith({
    String? id,
    String? profileId,
    Value<String?> parentId = const Value.absent(),
    String? name,
    int? position,
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => CollectionRow(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    parentId: parentId.present ? parentId.value : this.parentId,
    name: name ?? this.name,
    position: position ?? this.position,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  CollectionRow copyWithCompanion(CollectionsCompanion data) {
    return CollectionRow(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      name: data.name.present ? data.name.value : this.name,
      position: data.position.present ? data.position.value : this.position,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CollectionRow(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('parentId: $parentId, ')
          ..write('name: $name, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    parentId,
    name,
    position,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CollectionRow &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.parentId == this.parentId &&
          other.name == this.name &&
          other.position == this.position &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class CollectionsCompanion extends UpdateCompanion<CollectionRow> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String?> parentId;
  final Value<String> name;
  final Value<int> position;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const CollectionsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.parentId = const Value.absent(),
    this.name = const Value.absent(),
    this.position = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CollectionsCompanion.insert({
    required String id,
    required String profileId,
    this.parentId = const Value.absent(),
    required String name,
    this.position = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CollectionRow> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? parentId,
    Expression<String>? name,
    Expression<int>? position,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (parentId != null) 'parent_id': parentId,
      if (name != null) 'name': name,
      if (position != null) 'position': position,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CollectionsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String?>? parentId,
    Value<String>? name,
    Value<int>? position,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return CollectionsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      parentId: parentId ?? this.parentId,
      name: name ?? this.name,
      position: position ?? this.position,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('parentId: $parentId, ')
          ..write('name: $name, ')
          ..write('position: $position, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class CollectionWords extends Table
    with TableInfo<CollectionWords, CollectionWordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CollectionWords(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _collectionIdMeta = const VerificationMeta(
    'collectionId',
  );
  late final GeneratedColumn<String> collectionId = GeneratedColumn<String>(
    'collection_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  late final GeneratedColumn<int> addedAt = GeneratedColumn<int>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    collectionId,
    wordId,
    addedAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collection_words';
  @override
  VerificationContext validateIntegrity(
    Insertable<CollectionWordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('collection_id')) {
      context.handle(
        _collectionIdMeta,
        collectionId.isAcceptableOrUnknown(
          data['collection_id']!,
          _collectionIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_collectionIdMeta);
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {collectionId, wordId};
  @override
  CollectionWordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CollectionWordRow(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      collectionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}added_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  CollectionWords createAlias(String alias) {
    return CollectionWords(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (collection_id, word_id)',
    'FOREIGN KEY (profile_id, collection_id) REFERENCES collections(profile_id, id) ON DELETE CASCADE',
    'FOREIGN KEY (profile_id, word_id) REFERENCES words(profile_id, id) ON DELETE CASCADE',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class CollectionWordRow extends DataClass
    implements Insertable<CollectionWordRow> {
  final String profileId;
  final String collectionId;
  final String wordId;
  final int addedAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const CollectionWordRow({
    required this.profileId,
    required this.collectionId,
    required this.wordId,
    required this.addedAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['collection_id'] = Variable<String>(collectionId);
    map['word_id'] = Variable<String>(wordId);
    map['added_at'] = Variable<int>(addedAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  CollectionWordsCompanion toCompanion(bool nullToAbsent) {
    return CollectionWordsCompanion(
      profileId: Value(profileId),
      collectionId: Value(collectionId),
      wordId: Value(wordId),
      addedAt: Value(addedAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory CollectionWordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CollectionWordRow(
      profileId: serializer.fromJson<String>(json['profile_id']),
      collectionId: serializer.fromJson<String>(json['collection_id']),
      wordId: serializer.fromJson<String>(json['word_id']),
      addedAt: serializer.fromJson<int>(json['added_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profile_id': serializer.toJson<String>(profileId),
      'collection_id': serializer.toJson<String>(collectionId),
      'word_id': serializer.toJson<String>(wordId),
      'added_at': serializer.toJson<int>(addedAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  CollectionWordRow copyWith({
    String? profileId,
    String? collectionId,
    String? wordId,
    int? addedAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => CollectionWordRow(
    profileId: profileId ?? this.profileId,
    collectionId: collectionId ?? this.collectionId,
    wordId: wordId ?? this.wordId,
    addedAt: addedAt ?? this.addedAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  CollectionWordRow copyWithCompanion(CollectionWordsCompanion data) {
    return CollectionWordRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      collectionId: data.collectionId.present
          ? data.collectionId.value
          : this.collectionId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CollectionWordRow(')
          ..write('profileId: $profileId, ')
          ..write('collectionId: $collectionId, ')
          ..write('wordId: $wordId, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    profileId,
    collectionId,
    wordId,
    addedAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CollectionWordRow &&
          other.profileId == this.profileId &&
          other.collectionId == this.collectionId &&
          other.wordId == this.wordId &&
          other.addedAt == this.addedAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class CollectionWordsCompanion extends UpdateCompanion<CollectionWordRow> {
  final Value<String> profileId;
  final Value<String> collectionId;
  final Value<String> wordId;
  final Value<int> addedAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const CollectionWordsCompanion({
    this.profileId = const Value.absent(),
    this.collectionId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CollectionWordsCompanion.insert({
    required String profileId,
    required String collectionId,
    required String wordId,
    required int addedAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       collectionId = Value(collectionId),
       wordId = Value(wordId),
       addedAt = Value(addedAt),
       updatedAt = Value(updatedAt);
  static Insertable<CollectionWordRow> custom({
    Expression<String>? profileId,
    Expression<String>? collectionId,
    Expression<String>? wordId,
    Expression<int>? addedAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (collectionId != null) 'collection_id': collectionId,
      if (wordId != null) 'word_id': wordId,
      if (addedAt != null) 'added_at': addedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CollectionWordsCompanion copyWith({
    Value<String>? profileId,
    Value<String>? collectionId,
    Value<String>? wordId,
    Value<int>? addedAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return CollectionWordsCompanion(
      profileId: profileId ?? this.profileId,
      collectionId: collectionId ?? this.collectionId,
      wordId: wordId ?? this.wordId,
      addedAt: addedAt ?? this.addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (collectionId.present) {
      map['collection_id'] = Variable<String>(collectionId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<int>(addedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionWordsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('collectionId: $collectionId, ')
          ..write('wordId: $wordId, ')
          ..write('addedAt: $addedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Preferences extends Table with TableInfo<Preferences, PreferenceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Preferences(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES profiles(id) ON DELETE CASCADE',
  );
  static const VerificationMeta _preferenceKeyMeta = const VerificationMeta(
    'preferenceKey',
  );
  late final GeneratedColumn<String> preferenceKey = GeneratedColumn<String>(
    'preference_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(preference_key) > 0)',
  );
  static const VerificationMeta _valueJsonMeta = const VerificationMeta(
    'valueJson',
  );
  late final GeneratedColumn<String> valueJson = GeneratedColumn<String>(
    'value_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(value_json))',
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta(
    'revision',
  );
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT 1 CHECK (revision >= 1)',
    defaultValue: const CustomExpression('1'),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  late final GeneratedColumn<int> deletedAt = GeneratedColumn<int>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    preferenceKey,
    valueJson,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<PreferenceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('preference_key')) {
      context.handle(
        _preferenceKeyMeta,
        preferenceKey.isAcceptableOrUnknown(
          data['preference_key']!,
          _preferenceKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_preferenceKeyMeta);
    }
    if (data.containsKey('value_json')) {
      context.handle(
        _valueJsonMeta,
        valueJson.isAcceptableOrUnknown(data['value_json']!, _valueJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_valueJsonMeta);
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
    if (data.containsKey('revision')) {
      context.handle(
        _revisionMeta,
        revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta),
      );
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
  Set<GeneratedColumn> get $primaryKey => {profileId, preferenceKey};
  @override
  PreferenceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PreferenceRow(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      preferenceKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}preference_key'],
      )!,
      valueJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      revision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revision'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  Preferences createAlias(String alias) {
    return Preferences(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (profile_id, preference_key)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class PreferenceRow extends DataClass implements Insertable<PreferenceRow> {
  final String profileId;
  final String preferenceKey;
  final String valueJson;
  final int createdAt;
  final int updatedAt;
  final int revision;
  final int? deletedAt;
  const PreferenceRow({
    required this.profileId,
    required this.preferenceKey,
    required this.valueJson,
    required this.createdAt,
    required this.updatedAt,
    required this.revision,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['preference_key'] = Variable<String>(preferenceKey);
    map['value_json'] = Variable<String>(valueJson);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    map['revision'] = Variable<int>(revision);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<int>(deletedAt);
    }
    return map;
  }

  PreferencesCompanion toCompanion(bool nullToAbsent) {
    return PreferencesCompanion(
      profileId: Value(profileId),
      preferenceKey: Value(preferenceKey),
      valueJson: Value(valueJson),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      revision: Value(revision),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PreferenceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PreferenceRow(
      profileId: serializer.fromJson<String>(json['profile_id']),
      preferenceKey: serializer.fromJson<String>(json['preference_key']),
      valueJson: serializer.fromJson<String>(json['value_json']),
      createdAt: serializer.fromJson<int>(json['created_at']),
      updatedAt: serializer.fromJson<int>(json['updated_at']),
      revision: serializer.fromJson<int>(json['revision']),
      deletedAt: serializer.fromJson<int?>(json['deleted_at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profile_id': serializer.toJson<String>(profileId),
      'preference_key': serializer.toJson<String>(preferenceKey),
      'value_json': serializer.toJson<String>(valueJson),
      'created_at': serializer.toJson<int>(createdAt),
      'updated_at': serializer.toJson<int>(updatedAt),
      'revision': serializer.toJson<int>(revision),
      'deleted_at': serializer.toJson<int?>(deletedAt),
    };
  }

  PreferenceRow copyWith({
    String? profileId,
    String? preferenceKey,
    String? valueJson,
    int? createdAt,
    int? updatedAt,
    int? revision,
    Value<int?> deletedAt = const Value.absent(),
  }) => PreferenceRow(
    profileId: profileId ?? this.profileId,
    preferenceKey: preferenceKey ?? this.preferenceKey,
    valueJson: valueJson ?? this.valueJson,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    revision: revision ?? this.revision,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PreferenceRow copyWithCompanion(PreferencesCompanion data) {
    return PreferenceRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      preferenceKey: data.preferenceKey.present
          ? data.preferenceKey.value
          : this.preferenceKey,
      valueJson: data.valueJson.present ? data.valueJson.value : this.valueJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PreferenceRow(')
          ..write('profileId: $profileId, ')
          ..write('preferenceKey: $preferenceKey, ')
          ..write('valueJson: $valueJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    profileId,
    preferenceKey,
    valueJson,
    createdAt,
    updatedAt,
    revision,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PreferenceRow &&
          other.profileId == this.profileId &&
          other.preferenceKey == this.preferenceKey &&
          other.valueJson == this.valueJson &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.revision == this.revision &&
          other.deletedAt == this.deletedAt);
}

class PreferencesCompanion extends UpdateCompanion<PreferenceRow> {
  final Value<String> profileId;
  final Value<String> preferenceKey;
  final Value<String> valueJson;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> revision;
  final Value<int?> deletedAt;
  final Value<int> rowid;
  const PreferencesCompanion({
    this.profileId = const Value.absent(),
    this.preferenceKey = const Value.absent(),
    this.valueJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PreferencesCompanion.insert({
    required String profileId,
    required String preferenceKey,
    required String valueJson,
    required int createdAt,
    required int updatedAt,
    this.revision = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       preferenceKey = Value(preferenceKey),
       valueJson = Value(valueJson),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PreferenceRow> custom({
    Expression<String>? profileId,
    Expression<String>? preferenceKey,
    Expression<String>? valueJson,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? revision,
    Expression<int>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (preferenceKey != null) 'preference_key': preferenceKey,
      if (valueJson != null) 'value_json': valueJson,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (revision != null) 'revision': revision,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PreferencesCompanion copyWith({
    Value<String>? profileId,
    Value<String>? preferenceKey,
    Value<String>? valueJson,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? revision,
    Value<int?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PreferencesCompanion(
      profileId: profileId ?? this.profileId,
      preferenceKey: preferenceKey ?? this.preferenceKey,
      valueJson: valueJson ?? this.valueJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      revision: revision ?? this.revision,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (preferenceKey.present) {
      map['preference_key'] = Variable<String>(preferenceKey.value);
    }
    if (valueJson.present) {
      map['value_json'] = Variable<String>(valueJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<int>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PreferencesCompanion(')
          ..write('profileId: $profileId, ')
          ..write('preferenceKey: $preferenceKey, ')
          ..write('valueJson: $valueJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('revision: $revision, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  late final Profiles profiles = Profiles(this);
  late final SyncOutbox syncOutbox = SyncOutbox(this);
  late final Index syncOutboxPending = Index(
    'sync_outbox_pending',
    'CREATE INDEX sync_outbox_pending ON sync_outbox (profile_id, next_retry_at, queue_position)',
  );
  late final Index syncOutboxByEntity = Index(
    'sync_outbox_by_entity',
    'CREATE INDEX sync_outbox_by_entity ON sync_outbox (profile_id, entity_type, entity_id)',
  );
  late final Index syncOutboxInQueueOrder = Index(
    'sync_outbox_in_queue_order',
    'CREATE INDEX sync_outbox_in_queue_order ON sync_outbox (profile_id, queue_position)',
  );
  late final SyncCursor syncCursor = SyncCursor(this);
  late final ReadingDocuments readingDocuments = ReadingDocuments(this);
  late final Index readingDocumentsByTime = Index(
    'reading_documents_by_time',
    'CREATE INDEX reading_documents_by_time ON reading_documents (profile_id, created_at)',
  );
  late final ScanSessions scanSessions = ScanSessions(this);
  late final Index scanSessionsByDocument = Index(
    'scan_sessions_by_document',
    'CREATE INDEX scan_sessions_by_document ON scan_sessions (profile_id, document_id)',
  );
  late final Index scanSessionsByTime = Index(
    'scan_sessions_by_time',
    'CREATE INDEX scan_sessions_by_time ON scan_sessions (profile_id, created_at)',
  );
  late final Words words = Words(this);
  late final LearningEvents learningEvents = LearningEvents(this);
  late final Index learningEventsByTime = Index(
    'learning_events_by_time',
    'CREATE INDEX learning_events_by_time ON learning_events (profile_id, event_at)',
  );
  late final Index learningEventsByWord = Index(
    'learning_events_by_word',
    'CREATE INDEX learning_events_by_word ON learning_events (profile_id, word_id, event_at)',
  );
  late final Trigger learningEventsNoReplace = Trigger(
    'CREATE TRIGGER learning_events_no_replace BEFORE INSERT ON learning_events WHEN EXISTS (SELECT 1 FROM learning_events WHERE id = NEW.id) BEGIN SELECT RAISE (ABORT, \'Event ID already exists\'); END',
    'learning_events_no_replace',
  );
  late final Trigger learningEventsNoUpdate = Trigger(
    'CREATE TRIGGER learning_events_no_update BEFORE UPDATE ON learning_events BEGIN SELECT RAISE (ABORT, \'Learning events are immutable\'); END',
    'learning_events_no_update',
  );
  late final LearnerFeatures learnerFeatures = LearnerFeatures(this);
  late final Index learnerFeaturesGlobalKey = Index(
    'learner_features_global_key',
    'CREATE UNIQUE INDEX learner_features_global_key ON learner_features (profile_id, feature_key, feature_version) WHERE word_id IS NULL',
  );
  late final Index learnerFeaturesWordKey = Index(
    'learner_features_word_key',
    'CREATE UNIQUE INDEX learner_features_word_key ON learner_features (profile_id, word_id, feature_key, feature_version) WHERE word_id IS NOT NULL',
  );
  late final Index learnerFeaturesByWord = Index(
    'learner_features_by_word',
    'CREATE INDEX learner_features_by_word ON learner_features (profile_id, word_id)',
  );
  late final LexiconEntries lexiconEntries = LexiconEntries(this);
  late final Index lexiconEntriesByLanguage = Index(
    'lexicon_entries_by_language',
    'CREATE INDEX lexicon_entries_by_language ON lexicon_entries (language, normalized_word)',
  );
  late final RecommendationEvents recommendationEvents = RecommendationEvents(
    this,
  );
  late final Index recommendationEventsByCandidate = Index(
    'recommendation_events_by_candidate',
    'CREATE INDEX recommendation_events_by_candidate ON recommendation_events (profile_id, candidate_id, event_at)',
  );
  late final Index recommendationEventsByImpression = Index(
    'recommendation_events_by_impression',
    'CREATE INDEX recommendation_events_by_impression ON recommendation_events (profile_id, impression_id)',
  );
  late final Index recommendationEventsByLexicon = Index(
    'recommendation_events_by_lexicon',
    'CREATE INDEX recommendation_events_by_lexicon ON recommendation_events (lexicon_entry_id)',
  );
  late final Index recommendationEventsOneDecision = Index(
    'recommendation_events_one_decision',
    'CREATE UNIQUE INDEX recommendation_events_one_decision ON recommendation_events (profile_id, impression_id) WHERE kind IN (\'accepted\', \'rejected\', \'ignored\', \'already_known\')',
  );
  late final Trigger recommendationEventsNoReplace = Trigger(
    'CREATE TRIGGER recommendation_events_no_replace BEFORE INSERT ON recommendation_events WHEN EXISTS (SELECT 1 FROM recommendation_events WHERE id = NEW.id OR (profile_id = NEW.profile_id AND impression_id = NEW.impression_id AND kind IN (\'accepted\', \'rejected\', \'ignored\', \'already_known\') AND NEW.kind IN (\'accepted\', \'rejected\', \'ignored\', \'already_known\'))) BEGIN SELECT RAISE (ABORT, \'Recommendation event already exists\'); END',
    'recommendation_events_no_replace',
  );
  late final Trigger recommendationEventsNoUpdate = Trigger(
    'CREATE TRIGGER recommendation_events_no_update BEFORE UPDATE ON recommendation_events BEGIN SELECT RAISE (ABORT, \'Recommendation events are immutable\'); END',
    'recommendation_events_no_update',
  );
  late final WordSenses wordSenses = WordSenses(this);
  late final Cards cards = Cards(this);
  late final Index cardsByWordSense = Index(
    'cards_by_word_sense',
    'CREATE INDEX cards_by_word_sense ON cards (profile_id, word_id, sense_id)',
  );
  late final ReviewState reviewState = ReviewState(this);
  late final Index reviewStateByDue = Index(
    'review_state_by_due',
    'CREATE INDEX review_state_by_due ON review_state (profile_id, due_at, card_id)',
  );
  late final ReviewEvents reviewEvents = ReviewEvents(this);
  late final Index reviewEventsByCardTime = Index(
    'review_events_by_card_time',
    'CREATE INDEX review_events_by_card_time ON review_events (profile_id, card_id, reviewed_at, id)',
  );
  late final Index reviewEventsByDay = Index(
    'review_events_by_day',
    'CREATE INDEX review_events_by_day ON review_events (profile_id, study_day, reviewed_at)',
  );
  late final Trigger reviewEventsNoReplace = Trigger(
    'CREATE TRIGGER review_events_no_replace BEFORE INSERT ON review_events WHEN EXISTS (SELECT 1 FROM review_events WHERE id = NEW.id) BEGIN SELECT RAISE (ABORT, \'Event ID already exists\'); END',
    'review_events_no_replace',
  );
  late final Trigger reviewEventsNoUpdate = Trigger(
    'CREATE TRIGGER review_events_no_update BEFORE UPDATE ON review_events BEGIN SELECT RAISE (ABORT, \'Review events are immutable\'); END',
    'review_events_no_update',
  );
  late final PracticeSessions practiceSessions = PracticeSessions(this);
  late final Index practiceSessionsByDay = Index(
    'practice_sessions_by_day',
    'CREATE INDEX practice_sessions_by_day ON practice_sessions (profile_id, study_day, started_at)',
  );
  late final PracticeAttempts practiceAttempts = PracticeAttempts(this);
  late final Index practiceAttemptsBySession = Index(
    'practice_attempts_by_session',
    'CREATE INDEX practice_attempts_by_session ON practice_attempts (profile_id, session_id, attempted_at)',
  );
  late final Index practiceAttemptsByWord = Index(
    'practice_attempts_by_word',
    'CREATE INDEX practice_attempts_by_word ON practice_attempts (profile_id, word_id, card_id, attempted_at)',
  );
  late final Trigger practiceAttemptsNoReplace = Trigger(
    'CREATE TRIGGER practice_attempts_no_replace BEFORE INSERT ON practice_attempts WHEN EXISTS (SELECT 1 FROM practice_attempts WHERE id = NEW.id) BEGIN SELECT RAISE (ABORT, \'Event ID already exists\'); END',
    'practice_attempts_no_replace',
  );
  late final Trigger practiceAttemptsNoUpdate = Trigger(
    'CREATE TRIGGER practice_attempts_no_update BEFORE UPDATE ON practice_attempts BEGIN SELECT RAISE (ABORT, \'Practice attempts are immutable\'); END',
    'practice_attempts_no_update',
  );
  late final Index wordsActiveIdentity = Index(
    'words_active_identity',
    'CREATE UNIQUE INDEX words_active_identity ON words (profile_id, language, normalized_headword, part_of_speech) WHERE deleted_at IS NULL',
  );
  late final Index wordsByProfileUpdated = Index(
    'words_by_profile_updated',
    'CREATE INDEX words_by_profile_updated ON words (profile_id, updated_at, id)',
  );
  late final Index wordSensesActiveKey = Index(
    'word_senses_active_key',
    'CREATE UNIQUE INDEX word_senses_active_key ON word_senses (profile_id, word_id, sense_key) WHERE deleted_at IS NULL',
  );
  late final Examples examples = Examples(this);
  late final Index examplesBySense = Index(
    'examples_by_sense',
    'CREATE INDEX examples_by_sense ON examples (profile_id, sense_id, position)',
  );
  late final WordRelations wordRelations = WordRelations(this);
  late final Index wordRelationsActiveText = Index(
    'word_relations_active_text',
    'CREATE UNIQUE INDEX word_relations_active_text ON word_relations (profile_id, word_id, relation_type, related_text) WHERE deleted_at IS NULL',
  );
  late final Index wordRelationsByWord = Index(
    'word_relations_by_word',
    'CREATE INDEX word_relations_by_word ON word_relations (profile_id, word_id)',
  );
  late final Index wordRelationsByRelatedWord = Index(
    'word_relations_by_related_word',
    'CREATE INDEX word_relations_by_related_word ON word_relations (profile_id, related_word_id)',
  );
  late final Media media = Media(this);
  late final WordMedia wordMedia = WordMedia(this);
  late final Index wordMediaByWord = Index(
    'word_media_by_word',
    'CREATE INDEX word_media_by_word ON word_media (profile_id, word_id)',
  );
  late final Index wordMediaByMedia = Index(
    'word_media_by_media',
    'CREATE INDEX word_media_by_media ON word_media (profile_id, media_id)',
  );
  late final Collections collections = Collections(this);
  late final Index collectionsByParent = Index(
    'collections_by_parent',
    'CREATE INDEX collections_by_parent ON collections (profile_id, parent_id, position)',
  );
  late final Trigger collectionsNoInsertCycle = Trigger(
    'CREATE TRIGGER collections_no_insert_cycle AFTER INSERT ON collections WHEN NEW.parent_id IS NOT NULL BEGIN SELECT RAISE (ABORT, \'Collection hierarchy cannot contain a cycle\') WHERE NEW.id IN (WITH RECURSIVE ancestors (id) AS (SELECT NEW.parent_id UNION SELECT collections.parent_id FROM collections JOIN ancestors ON collections.id = ancestors.id WHERE collections.profile_id = NEW.profile_id AND collections.parent_id IS NOT NULL) SELECT id FROM ancestors); END',
    'collections_no_insert_cycle',
  );
  late final Trigger collectionsNoUpdateCycle = Trigger(
    'CREATE TRIGGER collections_no_update_cycle AFTER UPDATE OF parent_id ON collections WHEN NEW.parent_id IS NOT NULL BEGIN SELECT RAISE (ABORT, \'Collection hierarchy cannot contain a cycle\') WHERE NEW.id IN (WITH RECURSIVE ancestors (id) AS (SELECT NEW.parent_id UNION SELECT collections.parent_id FROM collections JOIN ancestors ON collections.id = ancestors.id WHERE collections.profile_id = NEW.profile_id AND collections.parent_id IS NOT NULL) SELECT id FROM ancestors); END',
    'collections_no_update_cycle',
  );
  late final CollectionWords collectionWords = CollectionWords(this);
  late final Index collectionWordsByCollection = Index(
    'collection_words_by_collection',
    'CREATE INDEX collection_words_by_collection ON collection_words (profile_id, collection_id)',
  );
  late final Index collectionWordsByWord = Index(
    'collection_words_by_word',
    'CREATE INDEX collection_words_by_word ON collection_words (profile_id, word_id)',
  );
  late final Preferences preferences = Preferences(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    syncOutbox,
    syncOutboxPending,
    syncOutboxByEntity,
    syncOutboxInQueueOrder,
    syncCursor,
    readingDocuments,
    readingDocumentsByTime,
    scanSessions,
    scanSessionsByDocument,
    scanSessionsByTime,
    words,
    learningEvents,
    learningEventsByTime,
    learningEventsByWord,
    learningEventsNoReplace,
    learningEventsNoUpdate,
    learnerFeatures,
    learnerFeaturesGlobalKey,
    learnerFeaturesWordKey,
    learnerFeaturesByWord,
    lexiconEntries,
    lexiconEntriesByLanguage,
    recommendationEvents,
    recommendationEventsByCandidate,
    recommendationEventsByImpression,
    recommendationEventsByLexicon,
    recommendationEventsOneDecision,
    recommendationEventsNoReplace,
    recommendationEventsNoUpdate,
    wordSenses,
    cards,
    cardsByWordSense,
    reviewState,
    reviewStateByDue,
    reviewEvents,
    reviewEventsByCardTime,
    reviewEventsByDay,
    reviewEventsNoReplace,
    reviewEventsNoUpdate,
    practiceSessions,
    practiceSessionsByDay,
    practiceAttempts,
    practiceAttemptsBySession,
    practiceAttemptsByWord,
    practiceAttemptsNoReplace,
    practiceAttemptsNoUpdate,
    wordsActiveIdentity,
    wordsByProfileUpdated,
    wordSensesActiveKey,
    examples,
    examplesBySense,
    wordRelations,
    wordRelationsActiveText,
    wordRelationsByWord,
    wordRelationsByRelatedWord,
    media,
    wordMedia,
    wordMediaByWord,
    wordMediaByMedia,
    collections,
    collectionsByParent,
    collectionsNoInsertCycle,
    collectionsNoUpdateCycle,
    collectionWords,
    collectionWordsByCollection,
    collectionWordsByWord,
    preferences,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sync_outbox', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sync_cursor', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reading_documents', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('scan_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'reading_documents',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('scan_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('words', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('learning_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('learning_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'learning_events',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'learning_events',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('learner_features', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('learner_features', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recommendation_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recommendation_events',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('recommendation_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recommendation_events',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'recommendation_events',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('word_senses', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cards', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'word_senses',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('cards', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('review_state', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('review_events', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'review_events',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'review_events',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('practice_sessions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'practice_sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('practice_attempts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('practice_attempts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'cards',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('practice_attempts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'practice_attempts',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'practice_attempts',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'word_senses',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('examples', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('word_relations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('word_relations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('media', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('word_media', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'media',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('word_media', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('collections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'collections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('collections', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'collections',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'collections',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'collections',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('collection_words', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'words',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('collection_words', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('preferences', kind: UpdateKind.delete)],
    ),
  ]);
}
