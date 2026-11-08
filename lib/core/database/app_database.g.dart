// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $EntryRowsTable extends EntryRows
    with TableInfo<$EntryRowsTable, EntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EntryRowsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _emojiMeta = const VerificationMeta('emoji');
  @override
  late final GeneratedColumn<String> emoji = GeneratedColumn<String>(
    'emoji',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EntryColor, String> color =
      GeneratedColumn<String>(
        'color',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EntryColor>($EntryRowsTable.$convertercolor);
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<EntryKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EntryKind>($EntryRowsTable.$converterkind);
  @override
  late final GeneratedColumnWithTypeConverter<EntryGroup, String> entryGroup =
      GeneratedColumn<String>(
        'entry_group',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<EntryGroup>($EntryRowsTable.$converterentryGroup);
  static const VerificationMeta _pinnedMeta = const VerificationMeta('pinned');
  @override
  late final GeneratedColumn<bool> pinned = GeneratedColumn<bool>(
    'pinned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pinned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _protectedMeta = const VerificationMeta(
    'protected',
  );
  @override
  late final GeneratedColumn<bool> protected = GeneratedColumn<bool>(
    'protected',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("protected" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    emoji,
    color,
    payload,
    kind,
    entryGroup,
    pinned,
    protected,
    sortOrder,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'entry_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<EntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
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
    if (data.containsKey('emoji')) {
      context.handle(
        _emojiMeta,
        emoji.isAcceptableOrUnknown(data['emoji']!, _emojiMeta),
      );
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('pinned')) {
      context.handle(
        _pinnedMeta,
        pinned.isAcceptableOrUnknown(data['pinned']!, _pinnedMeta),
      );
    }
    if (data.containsKey('protected')) {
      context.handle(
        _protectedMeta,
        protected.isAcceptableOrUnknown(data['protected']!, _protectedMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    } else if (isInserting) {
      context.missing(_sortOrderMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  EntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return EntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      emoji: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji'],
      ),
      color: $EntryRowsTable.$convertercolor.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}color'],
        )!,
      ),
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      kind: $EntryRowsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      entryGroup: $EntryRowsTable.$converterentryGroup.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}entry_group'],
        )!,
      ),
      pinned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pinned'],
      )!,
      protected: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}protected'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $EntryRowsTable createAlias(String alias) {
    return $EntryRowsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<EntryColor, String, String> $convertercolor =
      const EnumNameConverter<EntryColor>(EntryColor.values);
  static JsonTypeConverter2<EntryKind, String, String> $converterkind =
      const EnumNameConverter<EntryKind>(EntryKind.values);
  static JsonTypeConverter2<EntryGroup, String, String> $converterentryGroup =
      const EnumNameConverter<EntryGroup>(EntryGroup.values);
}

class EntryRow extends DataClass implements Insertable<EntryRow> {
  final int id;
  final String name;
  final String? emoji;
  final EntryColor color;
  final String payload;
  final EntryKind kind;
  final EntryGroup entryGroup;
  final bool pinned;
  final bool protected;
  final int sortOrder;
  final DateTime createdAt;
  const EntryRow({
    required this.id,
    required this.name,
    this.emoji,
    required this.color,
    required this.payload,
    required this.kind,
    required this.entryGroup,
    required this.pinned,
    required this.protected,
    required this.sortOrder,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || emoji != null) {
      map['emoji'] = Variable<String>(emoji);
    }
    {
      map['color'] = Variable<String>(
        $EntryRowsTable.$convertercolor.toSql(color),
      );
    }
    map['payload'] = Variable<String>(payload);
    {
      map['kind'] = Variable<String>(
        $EntryRowsTable.$converterkind.toSql(kind),
      );
    }
    {
      map['entry_group'] = Variable<String>(
        $EntryRowsTable.$converterentryGroup.toSql(entryGroup),
      );
    }
    map['pinned'] = Variable<bool>(pinned);
    map['protected'] = Variable<bool>(protected);
    map['sort_order'] = Variable<int>(sortOrder);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  EntryRowsCompanion toCompanion(bool nullToAbsent) {
    return EntryRowsCompanion(
      id: Value(id),
      name: Value(name),
      emoji: emoji == null && nullToAbsent
          ? const Value.absent()
          : Value(emoji),
      color: Value(color),
      payload: Value(payload),
      kind: Value(kind),
      entryGroup: Value(entryGroup),
      pinned: Value(pinned),
      protected: Value(protected),
      sortOrder: Value(sortOrder),
      createdAt: Value(createdAt),
    );
  }

  factory EntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return EntryRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      emoji: serializer.fromJson<String?>(json['emoji']),
      color: $EntryRowsTable.$convertercolor.fromJson(
        serializer.fromJson<String>(json['color']),
      ),
      payload: serializer.fromJson<String>(json['payload']),
      kind: $EntryRowsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      entryGroup: $EntryRowsTable.$converterentryGroup.fromJson(
        serializer.fromJson<String>(json['entryGroup']),
      ),
      pinned: serializer.fromJson<bool>(json['pinned']),
      protected: serializer.fromJson<bool>(json['protected']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'emoji': serializer.toJson<String?>(emoji),
      'color': serializer.toJson<String>(
        $EntryRowsTable.$convertercolor.toJson(color),
      ),
      'payload': serializer.toJson<String>(payload),
      'kind': serializer.toJson<String>(
        $EntryRowsTable.$converterkind.toJson(kind),
      ),
      'entryGroup': serializer.toJson<String>(
        $EntryRowsTable.$converterentryGroup.toJson(entryGroup),
      ),
      'pinned': serializer.toJson<bool>(pinned),
      'protected': serializer.toJson<bool>(protected),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  EntryRow copyWith({
    int? id,
    String? name,
    Value<String?> emoji = const Value.absent(),
    EntryColor? color,
    String? payload,
    EntryKind? kind,
    EntryGroup? entryGroup,
    bool? pinned,
    bool? protected,
    int? sortOrder,
    DateTime? createdAt,
  }) => EntryRow(
    id: id ?? this.id,
    name: name ?? this.name,
    emoji: emoji.present ? emoji.value : this.emoji,
    color: color ?? this.color,
    payload: payload ?? this.payload,
    kind: kind ?? this.kind,
    entryGroup: entryGroup ?? this.entryGroup,
    pinned: pinned ?? this.pinned,
    protected: protected ?? this.protected,
    sortOrder: sortOrder ?? this.sortOrder,
    createdAt: createdAt ?? this.createdAt,
  );
  EntryRow copyWithCompanion(EntryRowsCompanion data) {
    return EntryRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      emoji: data.emoji.present ? data.emoji.value : this.emoji,
      color: data.color.present ? data.color.value : this.color,
      payload: data.payload.present ? data.payload.value : this.payload,
      kind: data.kind.present ? data.kind.value : this.kind,
      entryGroup: data.entryGroup.present
          ? data.entryGroup.value
          : this.entryGroup,
      pinned: data.pinned.present ? data.pinned.value : this.pinned,
      protected: data.protected.present ? data.protected.value : this.protected,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('EntryRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('color: $color, ')
          ..write('payload: $payload, ')
          ..write('kind: $kind, ')
          ..write('entryGroup: $entryGroup, ')
          ..write('pinned: $pinned, ')
          ..write('protected: $protected, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    emoji,
    color,
    payload,
    kind,
    entryGroup,
    pinned,
    protected,
    sortOrder,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is EntryRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.emoji == this.emoji &&
          other.color == this.color &&
          other.payload == this.payload &&
          other.kind == this.kind &&
          other.entryGroup == this.entryGroup &&
          other.pinned == this.pinned &&
          other.protected == this.protected &&
          other.sortOrder == this.sortOrder &&
          other.createdAt == this.createdAt);
}

class EntryRowsCompanion extends UpdateCompanion<EntryRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> emoji;
  final Value<EntryColor> color;
  final Value<String> payload;
  final Value<EntryKind> kind;
  final Value<EntryGroup> entryGroup;
  final Value<bool> pinned;
  final Value<bool> protected;
  final Value<int> sortOrder;
  final Value<DateTime> createdAt;
  const EntryRowsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.emoji = const Value.absent(),
    this.color = const Value.absent(),
    this.payload = const Value.absent(),
    this.kind = const Value.absent(),
    this.entryGroup = const Value.absent(),
    this.pinned = const Value.absent(),
    this.protected = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  EntryRowsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.emoji = const Value.absent(),
    required EntryColor color,
    required String payload,
    required EntryKind kind,
    required EntryGroup entryGroup,
    this.pinned = const Value.absent(),
    this.protected = const Value.absent(),
    required int sortOrder,
    required DateTime createdAt,
  }) : name = Value(name),
       color = Value(color),
       payload = Value(payload),
       kind = Value(kind),
       entryGroup = Value(entryGroup),
       sortOrder = Value(sortOrder),
       createdAt = Value(createdAt);
  static Insertable<EntryRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? emoji,
    Expression<String>? color,
    Expression<String>? payload,
    Expression<String>? kind,
    Expression<String>? entryGroup,
    Expression<bool>? pinned,
    Expression<bool>? protected,
    Expression<int>? sortOrder,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (emoji != null) 'emoji': emoji,
      if (color != null) 'color': color,
      if (payload != null) 'payload': payload,
      if (kind != null) 'kind': kind,
      if (entryGroup != null) 'entry_group': entryGroup,
      if (pinned != null) 'pinned': pinned,
      if (protected != null) 'protected': protected,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  EntryRowsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? emoji,
    Value<EntryColor>? color,
    Value<String>? payload,
    Value<EntryKind>? kind,
    Value<EntryGroup>? entryGroup,
    Value<bool>? pinned,
    Value<bool>? protected,
    Value<int>? sortOrder,
    Value<DateTime>? createdAt,
  }) {
    return EntryRowsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      emoji: emoji ?? this.emoji,
      color: color ?? this.color,
      payload: payload ?? this.payload,
      kind: kind ?? this.kind,
      entryGroup: entryGroup ?? this.entryGroup,
      pinned: pinned ?? this.pinned,
      protected: protected ?? this.protected,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (emoji.present) {
      map['emoji'] = Variable<String>(emoji.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(
        $EntryRowsTable.$convertercolor.toSql(color.value),
      );
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $EntryRowsTable.$converterkind.toSql(kind.value),
      );
    }
    if (entryGroup.present) {
      map['entry_group'] = Variable<String>(
        $EntryRowsTable.$converterentryGroup.toSql(entryGroup.value),
      );
    }
    if (pinned.present) {
      map['pinned'] = Variable<bool>(pinned.value);
    }
    if (protected.present) {
      map['protected'] = Variable<bool>(protected.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EntryRowsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('emoji: $emoji, ')
          ..write('color: $color, ')
          ..write('payload: $payload, ')
          ..write('kind: $kind, ')
          ..write('entryGroup: $entryGroup, ')
          ..write('pinned: $pinned, ')
          ..write('protected: $protected, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsRowsTable extends AppSettingsRows
    with TableInfo<$AppSettingsRowsTable, AppSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsRowsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biometricLockMeta = const VerificationMeta(
    'biometricLock',
  );
  @override
  late final GeneratedColumn<bool> biometricLock = GeneratedColumn<bool>(
    'biometric_lock',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometric_lock" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _boostBrightnessMeta = const VerificationMeta(
    'boostBrightness',
  );
  @override
  late final GeneratedColumn<bool> boostBrightness = GeneratedColumn<bool>(
    'boost_brightness',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("boost_brightness" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _keepScreenOnMeta = const VerificationMeta(
    'keepScreenOn',
  );
  @override
  late final GeneratedColumn<bool> keepScreenOn = GeneratedColumn<bool>(
    'keep_screen_on',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("keep_screen_on" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    defaultValue: const Constant('light'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    biometricLock,
    boostBrightness,
    keepScreenOn,
    themeMode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings_rows';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('biometric_lock')) {
      context.handle(
        _biometricLockMeta,
        biometricLock.isAcceptableOrUnknown(
          data['biometric_lock']!,
          _biometricLockMeta,
        ),
      );
    }
    if (data.containsKey('boost_brightness')) {
      context.handle(
        _boostBrightnessMeta,
        boostBrightness.isAcceptableOrUnknown(
          data['boost_brightness']!,
          _boostBrightnessMeta,
        ),
      );
    }
    if (data.containsKey('keep_screen_on')) {
      context.handle(
        _keepScreenOnMeta,
        keepScreenOn.isAcceptableOrUnknown(
          data['keep_screen_on']!,
          _keepScreenOnMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      biometricLock: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_lock'],
      )!,
      boostBrightness: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}boost_brightness'],
      )!,
      keepScreenOn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}keep_screen_on'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
    );
  }

  @override
  $AppSettingsRowsTable createAlias(String alias) {
    return $AppSettingsRowsTable(attachedDatabase, alias);
  }
}

class AppSettingsRow extends DataClass implements Insertable<AppSettingsRow> {
  final int id;
  final bool biometricLock;
  final bool boostBrightness;
  final bool keepScreenOn;

  /// Name of an `AppThemeMode`.
  final String themeMode;
  const AppSettingsRow({
    required this.id,
    required this.biometricLock,
    required this.boostBrightness,
    required this.keepScreenOn,
    required this.themeMode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['biometric_lock'] = Variable<bool>(biometricLock);
    map['boost_brightness'] = Variable<bool>(boostBrightness);
    map['keep_screen_on'] = Variable<bool>(keepScreenOn);
    map['theme_mode'] = Variable<String>(themeMode);
    return map;
  }

  AppSettingsRowsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsRowsCompanion(
      id: Value(id),
      biometricLock: Value(biometricLock),
      boostBrightness: Value(boostBrightness),
      keepScreenOn: Value(keepScreenOn),
      themeMode: Value(themeMode),
    );
  }

  factory AppSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      biometricLock: serializer.fromJson<bool>(json['biometricLock']),
      boostBrightness: serializer.fromJson<bool>(json['boostBrightness']),
      keepScreenOn: serializer.fromJson<bool>(json['keepScreenOn']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'biometricLock': serializer.toJson<bool>(biometricLock),
      'boostBrightness': serializer.toJson<bool>(boostBrightness),
      'keepScreenOn': serializer.toJson<bool>(keepScreenOn),
      'themeMode': serializer.toJson<String>(themeMode),
    };
  }

  AppSettingsRow copyWith({
    int? id,
    bool? biometricLock,
    bool? boostBrightness,
    bool? keepScreenOn,
    String? themeMode,
  }) => AppSettingsRow(
    id: id ?? this.id,
    biometricLock: biometricLock ?? this.biometricLock,
    boostBrightness: boostBrightness ?? this.boostBrightness,
    keepScreenOn: keepScreenOn ?? this.keepScreenOn,
    themeMode: themeMode ?? this.themeMode,
  );
  AppSettingsRow copyWithCompanion(AppSettingsRowsCompanion data) {
    return AppSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      biometricLock: data.biometricLock.present
          ? data.biometricLock.value
          : this.biometricLock,
      boostBrightness: data.boostBrightness.present
          ? data.boostBrightness.value
          : this.boostBrightness,
      keepScreenOn: data.keepScreenOn.present
          ? data.keepScreenOn.value
          : this.keepScreenOn,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsRow(')
          ..write('id: $id, ')
          ..write('biometricLock: $biometricLock, ')
          ..write('boostBrightness: $boostBrightness, ')
          ..write('keepScreenOn: $keepScreenOn, ')
          ..write('themeMode: $themeMode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, biometricLock, boostBrightness, keepScreenOn, themeMode);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsRow &&
          other.id == this.id &&
          other.biometricLock == this.biometricLock &&
          other.boostBrightness == this.boostBrightness &&
          other.keepScreenOn == this.keepScreenOn &&
          other.themeMode == this.themeMode);
}

class AppSettingsRowsCompanion extends UpdateCompanion<AppSettingsRow> {
  final Value<int> id;
  final Value<bool> biometricLock;
  final Value<bool> boostBrightness;
  final Value<bool> keepScreenOn;
  final Value<String> themeMode;
  const AppSettingsRowsCompanion({
    this.id = const Value.absent(),
    this.biometricLock = const Value.absent(),
    this.boostBrightness = const Value.absent(),
    this.keepScreenOn = const Value.absent(),
    this.themeMode = const Value.absent(),
  });
  AppSettingsRowsCompanion.insert({
    this.id = const Value.absent(),
    this.biometricLock = const Value.absent(),
    this.boostBrightness = const Value.absent(),
    this.keepScreenOn = const Value.absent(),
    this.themeMode = const Value.absent(),
  });
  static Insertable<AppSettingsRow> custom({
    Expression<int>? id,
    Expression<bool>? biometricLock,
    Expression<bool>? boostBrightness,
    Expression<bool>? keepScreenOn,
    Expression<String>? themeMode,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (biometricLock != null) 'biometric_lock': biometricLock,
      if (boostBrightness != null) 'boost_brightness': boostBrightness,
      if (keepScreenOn != null) 'keep_screen_on': keepScreenOn,
      if (themeMode != null) 'theme_mode': themeMode,
    });
  }

  AppSettingsRowsCompanion copyWith({
    Value<int>? id,
    Value<bool>? biometricLock,
    Value<bool>? boostBrightness,
    Value<bool>? keepScreenOn,
    Value<String>? themeMode,
  }) {
    return AppSettingsRowsCompanion(
      id: id ?? this.id,
      biometricLock: biometricLock ?? this.biometricLock,
      boostBrightness: boostBrightness ?? this.boostBrightness,
      keepScreenOn: keepScreenOn ?? this.keepScreenOn,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (biometricLock.present) {
      map['biometric_lock'] = Variable<bool>(biometricLock.value);
    }
    if (boostBrightness.present) {
      map['boost_brightness'] = Variable<bool>(boostBrightness.value);
    }
    if (keepScreenOn.present) {
      map['keep_screen_on'] = Variable<bool>(keepScreenOn.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsRowsCompanion(')
          ..write('id: $id, ')
          ..write('biometricLock: $biometricLock, ')
          ..write('boostBrightness: $boostBrightness, ')
          ..write('keepScreenOn: $keepScreenOn, ')
          ..write('themeMode: $themeMode')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $EntryRowsTable entryRows = $EntryRowsTable(this);
  late final $AppSettingsRowsTable appSettingsRows = $AppSettingsRowsTable(
    this,
  );
  late final EntriesDao entriesDao = EntriesDao(this as AppDatabase);
  late final SettingsDao settingsDao = SettingsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    entryRows,
    appSettingsRows,
  ];
}

typedef $$EntryRowsTableCreateCompanionBuilder =
    EntryRowsCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> emoji,
      required EntryColor color,
      required String payload,
      required EntryKind kind,
      required EntryGroup entryGroup,
      Value<bool> pinned,
      Value<bool> protected,
      required int sortOrder,
      required DateTime createdAt,
    });
typedef $$EntryRowsTableUpdateCompanionBuilder =
    EntryRowsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> emoji,
      Value<EntryColor> color,
      Value<String> payload,
      Value<EntryKind> kind,
      Value<EntryGroup> entryGroup,
      Value<bool> pinned,
      Value<bool> protected,
      Value<int> sortOrder,
      Value<DateTime> createdAt,
    });

class $$EntryRowsTableFilterComposer
    extends Composer<_$AppDatabase, $EntryRowsTable> {
  $$EntryRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EntryColor, EntryColor, String> get color =>
      $composableBuilder(
        column: $table.color,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<EntryKind, EntryKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<EntryGroup, EntryGroup, String>
  get entryGroup => $composableBuilder(
    column: $table.entryGroup,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get protected => $composableBuilder(
    column: $table.protected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$EntryRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $EntryRowsTable> {
  $$EntryRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emoji => $composableBuilder(
    column: $table.emoji,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entryGroup => $composableBuilder(
    column: $table.entryGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get protected => $composableBuilder(
    column: $table.protected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$EntryRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $EntryRowsTable> {
  $$EntryRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get emoji =>
      $composableBuilder(column: $table.emoji, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EntryColor, String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EntryKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<EntryGroup, String> get entryGroup =>
      $composableBuilder(
        column: $table.entryGroup,
        builder: (column) => column,
      );

  GeneratedColumn<bool> get pinned =>
      $composableBuilder(column: $table.pinned, builder: (column) => column);

  GeneratedColumn<bool> get protected =>
      $composableBuilder(column: $table.protected, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$EntryRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EntryRowsTable,
          EntryRow,
          $$EntryRowsTableFilterComposer,
          $$EntryRowsTableOrderingComposer,
          $$EntryRowsTableAnnotationComposer,
          $$EntryRowsTableCreateCompanionBuilder,
          $$EntryRowsTableUpdateCompanionBuilder,
          (EntryRow, BaseReferences<_$AppDatabase, $EntryRowsTable, EntryRow>),
          EntryRow,
          PrefetchHooks Function()
        > {
  $$EntryRowsTableTableManager(_$AppDatabase db, $EntryRowsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EntryRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EntryRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EntryRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> emoji = const Value.absent(),
                Value<EntryColor> color = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<EntryKind> kind = const Value.absent(),
                Value<EntryGroup> entryGroup = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
                Value<bool> protected = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => EntryRowsCompanion(
                id: id,
                name: name,
                emoji: emoji,
                color: color,
                payload: payload,
                kind: kind,
                entryGroup: entryGroup,
                pinned: pinned,
                protected: protected,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> emoji = const Value.absent(),
                required EntryColor color,
                required String payload,
                required EntryKind kind,
                required EntryGroup entryGroup,
                Value<bool> pinned = const Value.absent(),
                Value<bool> protected = const Value.absent(),
                required int sortOrder,
                required DateTime createdAt,
              }) => EntryRowsCompanion.insert(
                id: id,
                name: name,
                emoji: emoji,
                color: color,
                payload: payload,
                kind: kind,
                entryGroup: entryGroup,
                pinned: pinned,
                protected: protected,
                sortOrder: sortOrder,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$EntryRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EntryRowsTable,
      EntryRow,
      $$EntryRowsTableFilterComposer,
      $$EntryRowsTableOrderingComposer,
      $$EntryRowsTableAnnotationComposer,
      $$EntryRowsTableCreateCompanionBuilder,
      $$EntryRowsTableUpdateCompanionBuilder,
      (EntryRow, BaseReferences<_$AppDatabase, $EntryRowsTable, EntryRow>),
      EntryRow,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsRowsTableCreateCompanionBuilder =
    AppSettingsRowsCompanion Function({
      Value<int> id,
      Value<bool> biometricLock,
      Value<bool> boostBrightness,
      Value<bool> keepScreenOn,
      Value<String> themeMode,
    });
typedef $$AppSettingsRowsTableUpdateCompanionBuilder =
    AppSettingsRowsCompanion Function({
      Value<int> id,
      Value<bool> biometricLock,
      Value<bool> boostBrightness,
      Value<bool> keepScreenOn,
      Value<String> themeMode,
    });

class $$AppSettingsRowsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsRowsTable> {
  $$AppSettingsRowsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometricLock => $composableBuilder(
    column: $table.biometricLock,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get boostBrightness => $composableBuilder(
    column: $table.boostBrightness,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get keepScreenOn => $composableBuilder(
    column: $table.keepScreenOn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppSettingsRowsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsRowsTable> {
  $$AppSettingsRowsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometricLock => $composableBuilder(
    column: $table.biometricLock,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get boostBrightness => $composableBuilder(
    column: $table.boostBrightness,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get keepScreenOn => $composableBuilder(
    column: $table.keepScreenOn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppSettingsRowsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsRowsTable> {
  $$AppSettingsRowsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get biometricLock => $composableBuilder(
    column: $table.biometricLock,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get boostBrightness => $composableBuilder(
    column: $table.boostBrightness,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get keepScreenOn => $composableBuilder(
    column: $table.keepScreenOn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);
}

class $$AppSettingsRowsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsRowsTable,
          AppSettingsRow,
          $$AppSettingsRowsTableFilterComposer,
          $$AppSettingsRowsTableOrderingComposer,
          $$AppSettingsRowsTableAnnotationComposer,
          $$AppSettingsRowsTableCreateCompanionBuilder,
          $$AppSettingsRowsTableUpdateCompanionBuilder,
          (
            AppSettingsRow,
            BaseReferences<
              _$AppDatabase,
              $AppSettingsRowsTable,
              AppSettingsRow
            >,
          ),
          AppSettingsRow,
          PrefetchHooks Function()
        > {
  $$AppSettingsRowsTableTableManager(
    _$AppDatabase db,
    $AppSettingsRowsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsRowsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsRowsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsRowsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> biometricLock = const Value.absent(),
                Value<bool> boostBrightness = const Value.absent(),
                Value<bool> keepScreenOn = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
              }) => AppSettingsRowsCompanion(
                id: id,
                biometricLock: biometricLock,
                boostBrightness: boostBrightness,
                keepScreenOn: keepScreenOn,
                themeMode: themeMode,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> biometricLock = const Value.absent(),
                Value<bool> boostBrightness = const Value.absent(),
                Value<bool> keepScreenOn = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
              }) => AppSettingsRowsCompanion.insert(
                id: id,
                biometricLock: biometricLock,
                boostBrightness: boostBrightness,
                keepScreenOn: keepScreenOn,
                themeMode: themeMode,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsRowsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsRowsTable,
      AppSettingsRow,
      $$AppSettingsRowsTableFilterComposer,
      $$AppSettingsRowsTableOrderingComposer,
      $$AppSettingsRowsTableAnnotationComposer,
      $$AppSettingsRowsTableCreateCompanionBuilder,
      $$AppSettingsRowsTableUpdateCompanionBuilder,
      (
        AppSettingsRow,
        BaseReferences<_$AppDatabase, $AppSettingsRowsTable, AppSettingsRow>,
      ),
      AppSettingsRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$EntryRowsTableTableManager get entryRows =>
      $$EntryRowsTableTableManager(_db, _db.entryRows);
  $$AppSettingsRowsTableTableManager get appSettingsRows =>
      $$AppSettingsRowsTableTableManager(_db, _db.appSettingsRows);
}
