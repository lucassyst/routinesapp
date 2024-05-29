// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $IconTableTable extends IconTable
    with TableInfo<$IconTableTable, IconTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IconTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
      'UUID', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'ID', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _codePointMeta =
      const VerificationMeta('codePoint');
  @override
  late final GeneratedColumn<int> codePoint = GeneratedColumn<int>(
      'CODE_POINT', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _fontFamilyMeta =
      const VerificationMeta('fontFamily');
  @override
  late final GeneratedColumn<String> fontFamily = GeneratedColumn<String>(
      'FONT_FAMILY', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [uuid, id, codePoint, fontFamily];
  @override
  String get aliasedName => _alias ?? 'ICON';
  @override
  String get actualTableName => 'ICON';
  @override
  VerificationContext validateIntegrity(Insertable<IconTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('UUID')) {
      context.handle(
          _uuidMeta, uuid.isAcceptableOrUnknown(data['UUID']!, _uuidMeta));
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('ID')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['ID']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('CODE_POINT')) {
      context.handle(_codePointMeta,
          codePoint.isAcceptableOrUnknown(data['CODE_POINT']!, _codePointMeta));
    } else if (isInserting) {
      context.missing(_codePointMeta);
    }
    if (data.containsKey('FONT_FAMILY')) {
      context.handle(
          _fontFamilyMeta,
          fontFamily.isAcceptableOrUnknown(
              data['FONT_FAMILY']!, _fontFamilyMeta));
    } else if (isInserting) {
      context.missing(_fontFamilyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  IconTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IconTableData(
      uuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}UUID'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ID'])!,
      codePoint: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}CODE_POINT'])!,
      fontFamily: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}FONT_FAMILY'])!,
    );
  }

  @override
  $IconTableTable createAlias(String alias) {
    return $IconTableTable(attachedDatabase, alias);
  }
}

class IconTableData extends DataClass implements Insertable<IconTableData> {
  final String uuid;
  final int id;
  final int codePoint;
  final String fontFamily;
  const IconTableData(
      {required this.uuid,
      required this.id,
      required this.codePoint,
      required this.fontFamily});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['UUID'] = Variable<String>(uuid);
    map['ID'] = Variable<int>(id);
    map['CODE_POINT'] = Variable<int>(codePoint);
    map['FONT_FAMILY'] = Variable<String>(fontFamily);
    return map;
  }

  IconTableCompanion toCompanion(bool nullToAbsent) {
    return IconTableCompanion(
      uuid: Value(uuid),
      id: Value(id),
      codePoint: Value(codePoint),
      fontFamily: Value(fontFamily),
    );
  }

  factory IconTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IconTableData(
      uuid: serializer.fromJson<String>(json['uuid']),
      id: serializer.fromJson<int>(json['id']),
      codePoint: serializer.fromJson<int>(json['codePoint']),
      fontFamily: serializer.fromJson<String>(json['fontFamily']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'id': serializer.toJson<int>(id),
      'codePoint': serializer.toJson<int>(codePoint),
      'fontFamily': serializer.toJson<String>(fontFamily),
    };
  }

  IconTableData copyWith(
          {String? uuid, int? id, int? codePoint, String? fontFamily}) =>
      IconTableData(
        uuid: uuid ?? this.uuid,
        id: id ?? this.id,
        codePoint: codePoint ?? this.codePoint,
        fontFamily: fontFamily ?? this.fontFamily,
      );
  @override
  String toString() {
    return (StringBuffer('IconTableData(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('codePoint: $codePoint, ')
          ..write('fontFamily: $fontFamily')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uuid, id, codePoint, fontFamily);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IconTableData &&
          other.uuid == this.uuid &&
          other.id == this.id &&
          other.codePoint == this.codePoint &&
          other.fontFamily == this.fontFamily);
}

class IconTableCompanion extends UpdateCompanion<IconTableData> {
  final Value<String> uuid;
  final Value<int> id;
  final Value<int> codePoint;
  final Value<String> fontFamily;
  final Value<int> rowid;
  const IconTableCompanion({
    this.uuid = const Value.absent(),
    this.id = const Value.absent(),
    this.codePoint = const Value.absent(),
    this.fontFamily = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  IconTableCompanion.insert({
    required String uuid,
    required int id,
    required int codePoint,
    required String fontFamily,
    this.rowid = const Value.absent(),
  })  : uuid = Value(uuid),
        id = Value(id),
        codePoint = Value(codePoint),
        fontFamily = Value(fontFamily);
  static Insertable<IconTableData> custom({
    Expression<String>? uuid,
    Expression<int>? id,
    Expression<int>? codePoint,
    Expression<String>? fontFamily,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'UUID': uuid,
      if (id != null) 'ID': id,
      if (codePoint != null) 'CODE_POINT': codePoint,
      if (fontFamily != null) 'FONT_FAMILY': fontFamily,
      if (rowid != null) 'rowid': rowid,
    });
  }

  IconTableCompanion copyWith(
      {Value<String>? uuid,
      Value<int>? id,
      Value<int>? codePoint,
      Value<String>? fontFamily,
      Value<int>? rowid}) {
    return IconTableCompanion(
      uuid: uuid ?? this.uuid,
      id: id ?? this.id,
      codePoint: codePoint ?? this.codePoint,
      fontFamily: fontFamily ?? this.fontFamily,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['UUID'] = Variable<String>(uuid.value);
    }
    if (id.present) {
      map['ID'] = Variable<int>(id.value);
    }
    if (codePoint.present) {
      map['CODE_POINT'] = Variable<int>(codePoint.value);
    }
    if (fontFamily.present) {
      map['FONT_FAMILY'] = Variable<String>(fontFamily.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IconTableCompanion(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('codePoint: $codePoint, ')
          ..write('fontFamily: $fontFamily, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GoalTableTable extends GoalTable
    with TableInfo<$GoalTableTable, GoalTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GoalTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
      'UUID', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'ID', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'NAME', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'DESCRIPTION', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _deadlineMeta =
      const VerificationMeta('deadline');
  @override
  late final GeneratedColumn<String> deadline = GeneratedColumn<String>(
      'DEADLINE', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _syncMeta = const VerificationMeta('sync');
  @override
  late final GeneratedColumn<int> sync = GeneratedColumn<int>(
      'SYNCHRONIZED', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive =
      GeneratedColumn<bool>('IS_ACTIVE', aliasedName, false,
          type: DriftSqlType.bool,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintsDependsOnDialect({
            SqlDialect.sqlite: 'CHECK ("IS_ACTIVE" IN (0, 1))',
            SqlDialect.mysql: '',
            SqlDialect.postgres: '',
          }));
  static const VerificationMeta _iconUuidMeta =
      const VerificationMeta('iconUuid');
  @override
  late final GeneratedColumn<String> iconUuid = GeneratedColumn<String>(
      'ICON_UUID', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES ICON (UUID)'));
  @override
  List<GeneratedColumn> get $columns =>
      [uuid, id, name, description, deadline, sync, isActive, iconUuid];
  @override
  String get aliasedName => _alias ?? 'GOAL';
  @override
  String get actualTableName => 'GOAL';
  @override
  VerificationContext validateIntegrity(Insertable<GoalTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('UUID')) {
      context.handle(
          _uuidMeta, uuid.isAcceptableOrUnknown(data['UUID']!, _uuidMeta));
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('ID')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['ID']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('NAME')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['NAME']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('DESCRIPTION')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['DESCRIPTION']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('DEADLINE')) {
      context.handle(_deadlineMeta,
          deadline.isAcceptableOrUnknown(data['DEADLINE']!, _deadlineMeta));
    } else if (isInserting) {
      context.missing(_deadlineMeta);
    }
    if (data.containsKey('SYNCHRONIZED')) {
      context.handle(_syncMeta,
          sync.isAcceptableOrUnknown(data['SYNCHRONIZED']!, _syncMeta));
    }
    if (data.containsKey('IS_ACTIVE')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['IS_ACTIVE']!, _isActiveMeta));
    } else if (isInserting) {
      context.missing(_isActiveMeta);
    }
    if (data.containsKey('ICON_UUID')) {
      context.handle(_iconUuidMeta,
          iconUuid.isAcceptableOrUnknown(data['ICON_UUID']!, _iconUuidMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  GoalTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GoalTableData(
      uuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}UUID'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ID'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}NAME'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}DESCRIPTION'])!,
      deadline: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}DEADLINE'])!,
      sync: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}SYNCHRONIZED'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}IS_ACTIVE'])!,
      iconUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ICON_UUID']),
    );
  }

  @override
  $GoalTableTable createAlias(String alias) {
    return $GoalTableTable(attachedDatabase, alias);
  }
}

class GoalTableData extends DataClass implements Insertable<GoalTableData> {
  final String uuid;
  final int id;
  final String name;
  final String description;
  final String deadline;
  final int sync;
  final bool isActive;
  final String? iconUuid;
  const GoalTableData(
      {required this.uuid,
      required this.id,
      required this.name,
      required this.description,
      required this.deadline,
      required this.sync,
      required this.isActive,
      this.iconUuid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['UUID'] = Variable<String>(uuid);
    map['ID'] = Variable<int>(id);
    map['NAME'] = Variable<String>(name);
    map['DESCRIPTION'] = Variable<String>(description);
    map['DEADLINE'] = Variable<String>(deadline);
    map['SYNCHRONIZED'] = Variable<int>(sync);
    map['IS_ACTIVE'] = Variable<bool>(isActive);
    if (!nullToAbsent || iconUuid != null) {
      map['ICON_UUID'] = Variable<String>(iconUuid);
    }
    return map;
  }

  GoalTableCompanion toCompanion(bool nullToAbsent) {
    return GoalTableCompanion(
      uuid: Value(uuid),
      id: Value(id),
      name: Value(name),
      description: Value(description),
      deadline: Value(deadline),
      sync: Value(sync),
      isActive: Value(isActive),
      iconUuid: iconUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(iconUuid),
    );
  }

  factory GoalTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GoalTableData(
      uuid: serializer.fromJson<String>(json['uuid']),
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      deadline: serializer.fromJson<String>(json['deadline']),
      sync: serializer.fromJson<int>(json['sync']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      iconUuid: serializer.fromJson<String?>(json['iconUuid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'deadline': serializer.toJson<String>(deadline),
      'sync': serializer.toJson<int>(sync),
      'isActive': serializer.toJson<bool>(isActive),
      'iconUuid': serializer.toJson<String?>(iconUuid),
    };
  }

  GoalTableData copyWith(
          {String? uuid,
          int? id,
          String? name,
          String? description,
          String? deadline,
          int? sync,
          bool? isActive,
          Value<String?> iconUuid = const Value.absent()}) =>
      GoalTableData(
        uuid: uuid ?? this.uuid,
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        deadline: deadline ?? this.deadline,
        sync: sync ?? this.sync,
        isActive: isActive ?? this.isActive,
        iconUuid: iconUuid.present ? iconUuid.value : this.iconUuid,
      );
  @override
  String toString() {
    return (StringBuffer('GoalTableData(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('deadline: $deadline, ')
          ..write('sync: $sync, ')
          ..write('isActive: $isActive, ')
          ..write('iconUuid: $iconUuid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      uuid, id, name, description, deadline, sync, isActive, iconUuid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalTableData &&
          other.uuid == this.uuid &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.deadline == this.deadline &&
          other.sync == this.sync &&
          other.isActive == this.isActive &&
          other.iconUuid == this.iconUuid);
}

class GoalTableCompanion extends UpdateCompanion<GoalTableData> {
  final Value<String> uuid;
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> deadline;
  final Value<int> sync;
  final Value<bool> isActive;
  final Value<String?> iconUuid;
  final Value<int> rowid;
  const GoalTableCompanion({
    this.uuid = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.deadline = const Value.absent(),
    this.sync = const Value.absent(),
    this.isActive = const Value.absent(),
    this.iconUuid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalTableCompanion.insert({
    required String uuid,
    required int id,
    required String name,
    required String description,
    required String deadline,
    this.sync = const Value.absent(),
    required bool isActive,
    this.iconUuid = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : uuid = Value(uuid),
        id = Value(id),
        name = Value(name),
        description = Value(description),
        deadline = Value(deadline),
        isActive = Value(isActive);
  static Insertable<GoalTableData> custom({
    Expression<String>? uuid,
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? deadline,
    Expression<int>? sync,
    Expression<bool>? isActive,
    Expression<String>? iconUuid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'UUID': uuid,
      if (id != null) 'ID': id,
      if (name != null) 'NAME': name,
      if (description != null) 'DESCRIPTION': description,
      if (deadline != null) 'DEADLINE': deadline,
      if (sync != null) 'SYNCHRONIZED': sync,
      if (isActive != null) 'IS_ACTIVE': isActive,
      if (iconUuid != null) 'ICON_UUID': iconUuid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalTableCompanion copyWith(
      {Value<String>? uuid,
      Value<int>? id,
      Value<String>? name,
      Value<String>? description,
      Value<String>? deadline,
      Value<int>? sync,
      Value<bool>? isActive,
      Value<String?>? iconUuid,
      Value<int>? rowid}) {
    return GoalTableCompanion(
      uuid: uuid ?? this.uuid,
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
      sync: sync ?? this.sync,
      isActive: isActive ?? this.isActive,
      iconUuid: iconUuid ?? this.iconUuid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['UUID'] = Variable<String>(uuid.value);
    }
    if (id.present) {
      map['ID'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['NAME'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['DESCRIPTION'] = Variable<String>(description.value);
    }
    if (deadline.present) {
      map['DEADLINE'] = Variable<String>(deadline.value);
    }
    if (sync.present) {
      map['SYNCHRONIZED'] = Variable<int>(sync.value);
    }
    if (isActive.present) {
      map['IS_ACTIVE'] = Variable<bool>(isActive.value);
    }
    if (iconUuid.present) {
      map['ICON_UUID'] = Variable<String>(iconUuid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GoalTableCompanion(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('deadline: $deadline, ')
          ..write('sync: $sync, ')
          ..write('isActive: $isActive, ')
          ..write('iconUuid: $iconUuid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TaskTableTable extends TaskTable
    with TableInfo<$TaskTableTable, TaskTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaskTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
      'UUID', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'ID', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<int> time = GeneratedColumn<int>(
      'TIME', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _creationDateMeta =
      const VerificationMeta('creationDate');
  @override
  late final GeneratedColumn<String> creationDate = GeneratedColumn<String>(
      'CREATION_DATE', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _beginTaskDateMeta =
      const VerificationMeta('beginTaskDate');
  @override
  late final GeneratedColumn<String> beginTaskDate = GeneratedColumn<String>(
      'BEGIN_DATE', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _endTaskDateMeta =
      const VerificationMeta('endTaskDate');
  @override
  late final GeneratedColumn<String> endTaskDate = GeneratedColumn<String>(
      'END_DATE', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'DESCRIPTION', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone =
      GeneratedColumn<bool>('DONE', aliasedName, false,
          type: DriftSqlType.bool,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintsDependsOnDialect({
            SqlDialect.sqlite: 'CHECK ("DONE" IN (0, 1))',
            SqlDialect.mysql: '',
            SqlDialect.postgres: '',
          }));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'NAME', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _syncMeta = const VerificationMeta('sync');
  @override
  late final GeneratedColumn<int> sync = GeneratedColumn<int>(
      'SYNCHRONIZED', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive =
      GeneratedColumn<bool>('IS_ACTIVE', aliasedName, false,
          type: DriftSqlType.bool,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintsDependsOnDialect({
            SqlDialect.sqlite: 'CHECK ("IS_ACTIVE" IN (0, 1))',
            SqlDialect.mysql: '',
            SqlDialect.postgres: '',
          }));
  static const VerificationMeta _goalUuidMeta =
      const VerificationMeta('goalUuid');
  @override
  late final GeneratedColumn<String> goalUuid = GeneratedColumn<String>(
      'GOAL_UUID', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES GOAL (UUID)'));
  static const VerificationMeta _iconUuidMeta =
      const VerificationMeta('iconUuid');
  @override
  late final GeneratedColumn<String> iconUuid = GeneratedColumn<String>(
      'ICON_UUID', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES ICON (UUID)'));
  @override
  List<GeneratedColumn> get $columns => [
        uuid,
        id,
        time,
        creationDate,
        beginTaskDate,
        endTaskDate,
        description,
        isDone,
        name,
        sync,
        isActive,
        goalUuid,
        iconUuid
      ];
  @override
  String get aliasedName => _alias ?? 'TASK';
  @override
  String get actualTableName => 'TASK';
  @override
  VerificationContext validateIntegrity(Insertable<TaskTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('UUID')) {
      context.handle(
          _uuidMeta, uuid.isAcceptableOrUnknown(data['UUID']!, _uuidMeta));
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('ID')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['ID']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('TIME')) {
      context.handle(
          _timeMeta, time.isAcceptableOrUnknown(data['TIME']!, _timeMeta));
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    if (data.containsKey('CREATION_DATE')) {
      context.handle(
          _creationDateMeta,
          creationDate.isAcceptableOrUnknown(
              data['CREATION_DATE']!, _creationDateMeta));
    } else if (isInserting) {
      context.missing(_creationDateMeta);
    }
    if (data.containsKey('BEGIN_DATE')) {
      context.handle(
          _beginTaskDateMeta,
          beginTaskDate.isAcceptableOrUnknown(
              data['BEGIN_DATE']!, _beginTaskDateMeta));
    } else if (isInserting) {
      context.missing(_beginTaskDateMeta);
    }
    if (data.containsKey('END_DATE')) {
      context.handle(
          _endTaskDateMeta,
          endTaskDate.isAcceptableOrUnknown(
              data['END_DATE']!, _endTaskDateMeta));
    } else if (isInserting) {
      context.missing(_endTaskDateMeta);
    }
    if (data.containsKey('DESCRIPTION')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['DESCRIPTION']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('DONE')) {
      context.handle(_isDoneMeta,
          isDone.isAcceptableOrUnknown(data['DONE']!, _isDoneMeta));
    } else if (isInserting) {
      context.missing(_isDoneMeta);
    }
    if (data.containsKey('NAME')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['NAME']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('SYNCHRONIZED')) {
      context.handle(_syncMeta,
          sync.isAcceptableOrUnknown(data['SYNCHRONIZED']!, _syncMeta));
    }
    if (data.containsKey('IS_ACTIVE')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['IS_ACTIVE']!, _isActiveMeta));
    } else if (isInserting) {
      context.missing(_isActiveMeta);
    }
    if (data.containsKey('GOAL_UUID')) {
      context.handle(_goalUuidMeta,
          goalUuid.isAcceptableOrUnknown(data['GOAL_UUID']!, _goalUuidMeta));
    }
    if (data.containsKey('ICON_UUID')) {
      context.handle(_iconUuidMeta,
          iconUuid.isAcceptableOrUnknown(data['ICON_UUID']!, _iconUuidMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  TaskTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaskTableData(
      uuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}UUID'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ID'])!,
      time: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}TIME'])!,
      creationDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}CREATION_DATE'])!,
      beginTaskDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}BEGIN_DATE'])!,
      endTaskDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}END_DATE'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}DESCRIPTION'])!,
      isDone: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}DONE'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}NAME'])!,
      sync: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}SYNCHRONIZED'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}IS_ACTIVE'])!,
      goalUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}GOAL_UUID']),
      iconUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ICON_UUID']),
    );
  }

  @override
  $TaskTableTable createAlias(String alias) {
    return $TaskTableTable(attachedDatabase, alias);
  }
}

class TaskTableData extends DataClass implements Insertable<TaskTableData> {
  final String uuid;
  final int id;
  final int time;
  final String creationDate;
  final String beginTaskDate;
  final String endTaskDate;
  final String description;
  final bool isDone;
  final String name;
  final int sync;
  final bool isActive;
  final String? goalUuid;
  final String? iconUuid;
  const TaskTableData(
      {required this.uuid,
      required this.id,
      required this.time,
      required this.creationDate,
      required this.beginTaskDate,
      required this.endTaskDate,
      required this.description,
      required this.isDone,
      required this.name,
      required this.sync,
      required this.isActive,
      this.goalUuid,
      this.iconUuid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['UUID'] = Variable<String>(uuid);
    map['ID'] = Variable<int>(id);
    map['TIME'] = Variable<int>(time);
    map['CREATION_DATE'] = Variable<String>(creationDate);
    map['BEGIN_DATE'] = Variable<String>(beginTaskDate);
    map['END_DATE'] = Variable<String>(endTaskDate);
    map['DESCRIPTION'] = Variable<String>(description);
    map['DONE'] = Variable<bool>(isDone);
    map['NAME'] = Variable<String>(name);
    map['SYNCHRONIZED'] = Variable<int>(sync);
    map['IS_ACTIVE'] = Variable<bool>(isActive);
    if (!nullToAbsent || goalUuid != null) {
      map['GOAL_UUID'] = Variable<String>(goalUuid);
    }
    if (!nullToAbsent || iconUuid != null) {
      map['ICON_UUID'] = Variable<String>(iconUuid);
    }
    return map;
  }

  TaskTableCompanion toCompanion(bool nullToAbsent) {
    return TaskTableCompanion(
      uuid: Value(uuid),
      id: Value(id),
      time: Value(time),
      creationDate: Value(creationDate),
      beginTaskDate: Value(beginTaskDate),
      endTaskDate: Value(endTaskDate),
      description: Value(description),
      isDone: Value(isDone),
      name: Value(name),
      sync: Value(sync),
      isActive: Value(isActive),
      goalUuid: goalUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(goalUuid),
      iconUuid: iconUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(iconUuid),
    );
  }

  factory TaskTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaskTableData(
      uuid: serializer.fromJson<String>(json['uuid']),
      id: serializer.fromJson<int>(json['id']),
      time: serializer.fromJson<int>(json['time']),
      creationDate: serializer.fromJson<String>(json['creationDate']),
      beginTaskDate: serializer.fromJson<String>(json['beginTaskDate']),
      endTaskDate: serializer.fromJson<String>(json['endTaskDate']),
      description: serializer.fromJson<String>(json['description']),
      isDone: serializer.fromJson<bool>(json['isDone']),
      name: serializer.fromJson<String>(json['name']),
      sync: serializer.fromJson<int>(json['sync']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      goalUuid: serializer.fromJson<String?>(json['goalUuid']),
      iconUuid: serializer.fromJson<String?>(json['iconUuid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'id': serializer.toJson<int>(id),
      'time': serializer.toJson<int>(time),
      'creationDate': serializer.toJson<String>(creationDate),
      'beginTaskDate': serializer.toJson<String>(beginTaskDate),
      'endTaskDate': serializer.toJson<String>(endTaskDate),
      'description': serializer.toJson<String>(description),
      'isDone': serializer.toJson<bool>(isDone),
      'name': serializer.toJson<String>(name),
      'sync': serializer.toJson<int>(sync),
      'isActive': serializer.toJson<bool>(isActive),
      'goalUuid': serializer.toJson<String?>(goalUuid),
      'iconUuid': serializer.toJson<String?>(iconUuid),
    };
  }

  TaskTableData copyWith(
          {String? uuid,
          int? id,
          int? time,
          String? creationDate,
          String? beginTaskDate,
          String? endTaskDate,
          String? description,
          bool? isDone,
          String? name,
          int? sync,
          bool? isActive,
          Value<String?> goalUuid = const Value.absent(),
          Value<String?> iconUuid = const Value.absent()}) =>
      TaskTableData(
        uuid: uuid ?? this.uuid,
        id: id ?? this.id,
        time: time ?? this.time,
        creationDate: creationDate ?? this.creationDate,
        beginTaskDate: beginTaskDate ?? this.beginTaskDate,
        endTaskDate: endTaskDate ?? this.endTaskDate,
        description: description ?? this.description,
        isDone: isDone ?? this.isDone,
        name: name ?? this.name,
        sync: sync ?? this.sync,
        isActive: isActive ?? this.isActive,
        goalUuid: goalUuid.present ? goalUuid.value : this.goalUuid,
        iconUuid: iconUuid.present ? iconUuid.value : this.iconUuid,
      );
  @override
  String toString() {
    return (StringBuffer('TaskTableData(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('time: $time, ')
          ..write('creationDate: $creationDate, ')
          ..write('beginTaskDate: $beginTaskDate, ')
          ..write('endTaskDate: $endTaskDate, ')
          ..write('description: $description, ')
          ..write('isDone: $isDone, ')
          ..write('name: $name, ')
          ..write('sync: $sync, ')
          ..write('isActive: $isActive, ')
          ..write('goalUuid: $goalUuid, ')
          ..write('iconUuid: $iconUuid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      uuid,
      id,
      time,
      creationDate,
      beginTaskDate,
      endTaskDate,
      description,
      isDone,
      name,
      sync,
      isActive,
      goalUuid,
      iconUuid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaskTableData &&
          other.uuid == this.uuid &&
          other.id == this.id &&
          other.time == this.time &&
          other.creationDate == this.creationDate &&
          other.beginTaskDate == this.beginTaskDate &&
          other.endTaskDate == this.endTaskDate &&
          other.description == this.description &&
          other.isDone == this.isDone &&
          other.name == this.name &&
          other.sync == this.sync &&
          other.isActive == this.isActive &&
          other.goalUuid == this.goalUuid &&
          other.iconUuid == this.iconUuid);
}

class TaskTableCompanion extends UpdateCompanion<TaskTableData> {
  final Value<String> uuid;
  final Value<int> id;
  final Value<int> time;
  final Value<String> creationDate;
  final Value<String> beginTaskDate;
  final Value<String> endTaskDate;
  final Value<String> description;
  final Value<bool> isDone;
  final Value<String> name;
  final Value<int> sync;
  final Value<bool> isActive;
  final Value<String?> goalUuid;
  final Value<String?> iconUuid;
  final Value<int> rowid;
  const TaskTableCompanion({
    this.uuid = const Value.absent(),
    this.id = const Value.absent(),
    this.time = const Value.absent(),
    this.creationDate = const Value.absent(),
    this.beginTaskDate = const Value.absent(),
    this.endTaskDate = const Value.absent(),
    this.description = const Value.absent(),
    this.isDone = const Value.absent(),
    this.name = const Value.absent(),
    this.sync = const Value.absent(),
    this.isActive = const Value.absent(),
    this.goalUuid = const Value.absent(),
    this.iconUuid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TaskTableCompanion.insert({
    required String uuid,
    required int id,
    required int time,
    required String creationDate,
    required String beginTaskDate,
    required String endTaskDate,
    required String description,
    required bool isDone,
    required String name,
    this.sync = const Value.absent(),
    required bool isActive,
    this.goalUuid = const Value.absent(),
    this.iconUuid = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : uuid = Value(uuid),
        id = Value(id),
        time = Value(time),
        creationDate = Value(creationDate),
        beginTaskDate = Value(beginTaskDate),
        endTaskDate = Value(endTaskDate),
        description = Value(description),
        isDone = Value(isDone),
        name = Value(name),
        isActive = Value(isActive);
  static Insertable<TaskTableData> custom({
    Expression<String>? uuid,
    Expression<int>? id,
    Expression<int>? time,
    Expression<String>? creationDate,
    Expression<String>? beginTaskDate,
    Expression<String>? endTaskDate,
    Expression<String>? description,
    Expression<bool>? isDone,
    Expression<String>? name,
    Expression<int>? sync,
    Expression<bool>? isActive,
    Expression<String>? goalUuid,
    Expression<String>? iconUuid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'UUID': uuid,
      if (id != null) 'ID': id,
      if (time != null) 'TIME': time,
      if (creationDate != null) 'CREATION_DATE': creationDate,
      if (beginTaskDate != null) 'BEGIN_DATE': beginTaskDate,
      if (endTaskDate != null) 'END_DATE': endTaskDate,
      if (description != null) 'DESCRIPTION': description,
      if (isDone != null) 'DONE': isDone,
      if (name != null) 'NAME': name,
      if (sync != null) 'SYNCHRONIZED': sync,
      if (isActive != null) 'IS_ACTIVE': isActive,
      if (goalUuid != null) 'GOAL_UUID': goalUuid,
      if (iconUuid != null) 'ICON_UUID': iconUuid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TaskTableCompanion copyWith(
      {Value<String>? uuid,
      Value<int>? id,
      Value<int>? time,
      Value<String>? creationDate,
      Value<String>? beginTaskDate,
      Value<String>? endTaskDate,
      Value<String>? description,
      Value<bool>? isDone,
      Value<String>? name,
      Value<int>? sync,
      Value<bool>? isActive,
      Value<String?>? goalUuid,
      Value<String?>? iconUuid,
      Value<int>? rowid}) {
    return TaskTableCompanion(
      uuid: uuid ?? this.uuid,
      id: id ?? this.id,
      time: time ?? this.time,
      creationDate: creationDate ?? this.creationDate,
      beginTaskDate: beginTaskDate ?? this.beginTaskDate,
      endTaskDate: endTaskDate ?? this.endTaskDate,
      description: description ?? this.description,
      isDone: isDone ?? this.isDone,
      name: name ?? this.name,
      sync: sync ?? this.sync,
      isActive: isActive ?? this.isActive,
      goalUuid: goalUuid ?? this.goalUuid,
      iconUuid: iconUuid ?? this.iconUuid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['UUID'] = Variable<String>(uuid.value);
    }
    if (id.present) {
      map['ID'] = Variable<int>(id.value);
    }
    if (time.present) {
      map['TIME'] = Variable<int>(time.value);
    }
    if (creationDate.present) {
      map['CREATION_DATE'] = Variable<String>(creationDate.value);
    }
    if (beginTaskDate.present) {
      map['BEGIN_DATE'] = Variable<String>(beginTaskDate.value);
    }
    if (endTaskDate.present) {
      map['END_DATE'] = Variable<String>(endTaskDate.value);
    }
    if (description.present) {
      map['DESCRIPTION'] = Variable<String>(description.value);
    }
    if (isDone.present) {
      map['DONE'] = Variable<bool>(isDone.value);
    }
    if (name.present) {
      map['NAME'] = Variable<String>(name.value);
    }
    if (sync.present) {
      map['SYNCHRONIZED'] = Variable<int>(sync.value);
    }
    if (isActive.present) {
      map['IS_ACTIVE'] = Variable<bool>(isActive.value);
    }
    if (goalUuid.present) {
      map['GOAL_UUID'] = Variable<String>(goalUuid.value);
    }
    if (iconUuid.present) {
      map['ICON_UUID'] = Variable<String>(iconUuid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaskTableCompanion(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('time: $time, ')
          ..write('creationDate: $creationDate, ')
          ..write('beginTaskDate: $beginTaskDate, ')
          ..write('endTaskDate: $endTaskDate, ')
          ..write('description: $description, ')
          ..write('isDone: $isDone, ')
          ..write('name: $name, ')
          ..write('sync: $sync, ')
          ..write('isActive: $isActive, ')
          ..write('goalUuid: $goalUuid, ')
          ..write('iconUuid: $iconUuid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HabitTableTable extends HabitTable
    with TableInfo<$HabitTableTable, HabitTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HabitTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
      'UUID', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'ID', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'NAME', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'DESCRIPTION', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<String> hour = GeneratedColumn<String>(
      'HOUR', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _frequencyMeta =
      const VerificationMeta('frequency');
  @override
  late final GeneratedColumnWithTypeConverter<FrequencyEnum, int> frequency =
      GeneratedColumn<int>('FREQUENCY', aliasedName, false,
              type: DriftSqlType.int, requiredDuringInsert: true)
          .withConverter<FrequencyEnum>($HabitTableTable.$converterfrequency);
  static const VerificationMeta _beginDateMeta =
      const VerificationMeta('beginDate');
  @override
  late final GeneratedColumn<String> beginDate = GeneratedColumn<String>(
      'BEGIN_DATE', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cueMeta = const VerificationMeta('cue');
  @override
  late final GeneratedColumn<String> cue = GeneratedColumn<String>(
      'CUE', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
      'ACTION', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _rewardMeta = const VerificationMeta('reward');
  @override
  late final GeneratedColumn<String> reward = GeneratedColumn<String>(
      'REWARD', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sequenceMeta =
      const VerificationMeta('sequence');
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
      'SEQUENCE', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _syncMeta = const VerificationMeta('sync');
  @override
  late final GeneratedColumn<int> sync = GeneratedColumn<int>(
      'SYNCHRONIZED', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _isActiveMeta =
      const VerificationMeta('isActive');
  @override
  late final GeneratedColumn<bool> isActive =
      GeneratedColumn<bool>('IS_ACTIVE', aliasedName, false,
          type: DriftSqlType.bool,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintsDependsOnDialect({
            SqlDialect.sqlite: 'CHECK ("IS_ACTIVE" IN (0, 1))',
            SqlDialect.mysql: '',
            SqlDialect.postgres: '',
          }));
  static const VerificationMeta _isDoneMeta = const VerificationMeta('isDone');
  @override
  late final GeneratedColumn<bool> isDone =
      GeneratedColumn<bool>('IS_DONE', aliasedName, false,
          type: DriftSqlType.bool,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintsDependsOnDialect({
            SqlDialect.sqlite: 'CHECK ("IS_DONE" IN (0, 1))',
            SqlDialect.mysql: '',
            SqlDialect.postgres: '',
          }));
  static const VerificationMeta _iconUuidMeta =
      const VerificationMeta('iconUuid');
  @override
  late final GeneratedColumn<String> iconUuid = GeneratedColumn<String>(
      'ICON_UUID', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES ICON (UUID)'));
  @override
  List<GeneratedColumn> get $columns => [
        uuid,
        id,
        name,
        description,
        hour,
        frequency,
        beginDate,
        cue,
        action,
        reward,
        sequence,
        sync,
        isActive,
        isDone,
        iconUuid
      ];
  @override
  String get aliasedName => _alias ?? 'HABIT';
  @override
  String get actualTableName => 'HABIT';
  @override
  VerificationContext validateIntegrity(Insertable<HabitTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('UUID')) {
      context.handle(
          _uuidMeta, uuid.isAcceptableOrUnknown(data['UUID']!, _uuidMeta));
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('ID')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['ID']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('NAME')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['NAME']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('DESCRIPTION')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['DESCRIPTION']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('HOUR')) {
      context.handle(
          _hourMeta, hour.isAcceptableOrUnknown(data['HOUR']!, _hourMeta));
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    context.handle(_frequencyMeta, const VerificationResult.success());
    if (data.containsKey('BEGIN_DATE')) {
      context.handle(_beginDateMeta,
          beginDate.isAcceptableOrUnknown(data['BEGIN_DATE']!, _beginDateMeta));
    } else if (isInserting) {
      context.missing(_beginDateMeta);
    }
    if (data.containsKey('CUE')) {
      context.handle(
          _cueMeta, cue.isAcceptableOrUnknown(data['CUE']!, _cueMeta));
    } else if (isInserting) {
      context.missing(_cueMeta);
    }
    if (data.containsKey('ACTION')) {
      context.handle(_actionMeta,
          action.isAcceptableOrUnknown(data['ACTION']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('REWARD')) {
      context.handle(_rewardMeta,
          reward.isAcceptableOrUnknown(data['REWARD']!, _rewardMeta));
    } else if (isInserting) {
      context.missing(_rewardMeta);
    }
    if (data.containsKey('SEQUENCE')) {
      context.handle(_sequenceMeta,
          sequence.isAcceptableOrUnknown(data['SEQUENCE']!, _sequenceMeta));
    } else if (isInserting) {
      context.missing(_sequenceMeta);
    }
    if (data.containsKey('SYNCHRONIZED')) {
      context.handle(_syncMeta,
          sync.isAcceptableOrUnknown(data['SYNCHRONIZED']!, _syncMeta));
    }
    if (data.containsKey('IS_ACTIVE')) {
      context.handle(_isActiveMeta,
          isActive.isAcceptableOrUnknown(data['IS_ACTIVE']!, _isActiveMeta));
    } else if (isInserting) {
      context.missing(_isActiveMeta);
    }
    if (data.containsKey('IS_DONE')) {
      context.handle(_isDoneMeta,
          isDone.isAcceptableOrUnknown(data['IS_DONE']!, _isDoneMeta));
    } else if (isInserting) {
      context.missing(_isDoneMeta);
    }
    if (data.containsKey('ICON_UUID')) {
      context.handle(_iconUuidMeta,
          iconUuid.isAcceptableOrUnknown(data['ICON_UUID']!, _iconUuidMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  HabitTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HabitTableData(
      uuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}UUID'])!,
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ID'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}NAME'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}DESCRIPTION'])!,
      hour: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}HOUR'])!,
      frequency: $HabitTableTable.$converterfrequency.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}FREQUENCY'])!),
      beginDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}BEGIN_DATE'])!,
      cue: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}CUE'])!,
      action: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ACTION'])!,
      reward: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}REWARD'])!,
      sequence: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}SEQUENCE'])!,
      sync: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}SYNCHRONIZED'])!,
      isActive: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}IS_ACTIVE'])!,
      isDone: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}IS_DONE'])!,
      iconUuid: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}ICON_UUID']),
    );
  }

  @override
  $HabitTableTable createAlias(String alias) {
    return $HabitTableTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FrequencyEnum, int, int> $converterfrequency =
      const EnumIndexConverter<FrequencyEnum>(FrequencyEnum.values);
}

class HabitTableData extends DataClass implements Insertable<HabitTableData> {
  final String uuid;
  final int id;
  final String name;
  final String description;
  final String hour;
  final FrequencyEnum frequency;
  final String beginDate;
  final String cue;
  final String action;
  final String reward;
  final int sequence;
  final int sync;
  final bool isActive;
  final bool isDone;
  final String? iconUuid;
  const HabitTableData(
      {required this.uuid,
      required this.id,
      required this.name,
      required this.description,
      required this.hour,
      required this.frequency,
      required this.beginDate,
      required this.cue,
      required this.action,
      required this.reward,
      required this.sequence,
      required this.sync,
      required this.isActive,
      required this.isDone,
      this.iconUuid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['UUID'] = Variable<String>(uuid);
    map['ID'] = Variable<int>(id);
    map['NAME'] = Variable<String>(name);
    map['DESCRIPTION'] = Variable<String>(description);
    map['HOUR'] = Variable<String>(hour);
    {
      final converter = $HabitTableTable.$converterfrequency;
      map['FREQUENCY'] = Variable<int>(converter.toSql(frequency));
    }
    map['BEGIN_DATE'] = Variable<String>(beginDate);
    map['CUE'] = Variable<String>(cue);
    map['ACTION'] = Variable<String>(action);
    map['REWARD'] = Variable<String>(reward);
    map['SEQUENCE'] = Variable<int>(sequence);
    map['SYNCHRONIZED'] = Variable<int>(sync);
    map['IS_ACTIVE'] = Variable<bool>(isActive);
    map['IS_DONE'] = Variable<bool>(isDone);
    if (!nullToAbsent || iconUuid != null) {
      map['ICON_UUID'] = Variable<String>(iconUuid);
    }
    return map;
  }

  HabitTableCompanion toCompanion(bool nullToAbsent) {
    return HabitTableCompanion(
      uuid: Value(uuid),
      id: Value(id),
      name: Value(name),
      description: Value(description),
      hour: Value(hour),
      frequency: Value(frequency),
      beginDate: Value(beginDate),
      cue: Value(cue),
      action: Value(action),
      reward: Value(reward),
      sequence: Value(sequence),
      sync: Value(sync),
      isActive: Value(isActive),
      isDone: Value(isDone),
      iconUuid: iconUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(iconUuid),
    );
  }

  factory HabitTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HabitTableData(
      uuid: serializer.fromJson<String>(json['uuid']),
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      hour: serializer.fromJson<String>(json['hour']),
      frequency: $HabitTableTable.$converterfrequency
          .fromJson(serializer.fromJson<int>(json['frequency'])),
      beginDate: serializer.fromJson<String>(json['beginDate']),
      cue: serializer.fromJson<String>(json['cue']),
      action: serializer.fromJson<String>(json['action']),
      reward: serializer.fromJson<String>(json['reward']),
      sequence: serializer.fromJson<int>(json['sequence']),
      sync: serializer.fromJson<int>(json['sync']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isDone: serializer.fromJson<bool>(json['isDone']),
      iconUuid: serializer.fromJson<String?>(json['iconUuid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'hour': serializer.toJson<String>(hour),
      'frequency': serializer
          .toJson<int>($HabitTableTable.$converterfrequency.toJson(frequency)),
      'beginDate': serializer.toJson<String>(beginDate),
      'cue': serializer.toJson<String>(cue),
      'action': serializer.toJson<String>(action),
      'reward': serializer.toJson<String>(reward),
      'sequence': serializer.toJson<int>(sequence),
      'sync': serializer.toJson<int>(sync),
      'isActive': serializer.toJson<bool>(isActive),
      'isDone': serializer.toJson<bool>(isDone),
      'iconUuid': serializer.toJson<String?>(iconUuid),
    };
  }

  HabitTableData copyWith(
          {String? uuid,
          int? id,
          String? name,
          String? description,
          String? hour,
          FrequencyEnum? frequency,
          String? beginDate,
          String? cue,
          String? action,
          String? reward,
          int? sequence,
          int? sync,
          bool? isActive,
          bool? isDone,
          Value<String?> iconUuid = const Value.absent()}) =>
      HabitTableData(
        uuid: uuid ?? this.uuid,
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        hour: hour ?? this.hour,
        frequency: frequency ?? this.frequency,
        beginDate: beginDate ?? this.beginDate,
        cue: cue ?? this.cue,
        action: action ?? this.action,
        reward: reward ?? this.reward,
        sequence: sequence ?? this.sequence,
        sync: sync ?? this.sync,
        isActive: isActive ?? this.isActive,
        isDone: isDone ?? this.isDone,
        iconUuid: iconUuid.present ? iconUuid.value : this.iconUuid,
      );
  @override
  String toString() {
    return (StringBuffer('HabitTableData(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('hour: $hour, ')
          ..write('frequency: $frequency, ')
          ..write('beginDate: $beginDate, ')
          ..write('cue: $cue, ')
          ..write('action: $action, ')
          ..write('reward: $reward, ')
          ..write('sequence: $sequence, ')
          ..write('sync: $sync, ')
          ..write('isActive: $isActive, ')
          ..write('isDone: $isDone, ')
          ..write('iconUuid: $iconUuid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      uuid,
      id,
      name,
      description,
      hour,
      frequency,
      beginDate,
      cue,
      action,
      reward,
      sequence,
      sync,
      isActive,
      isDone,
      iconUuid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HabitTableData &&
          other.uuid == this.uuid &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.hour == this.hour &&
          other.frequency == this.frequency &&
          other.beginDate == this.beginDate &&
          other.cue == this.cue &&
          other.action == this.action &&
          other.reward == this.reward &&
          other.sequence == this.sequence &&
          other.sync == this.sync &&
          other.isActive == this.isActive &&
          other.isDone == this.isDone &&
          other.iconUuid == this.iconUuid);
}

class HabitTableCompanion extends UpdateCompanion<HabitTableData> {
  final Value<String> uuid;
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> hour;
  final Value<FrequencyEnum> frequency;
  final Value<String> beginDate;
  final Value<String> cue;
  final Value<String> action;
  final Value<String> reward;
  final Value<int> sequence;
  final Value<int> sync;
  final Value<bool> isActive;
  final Value<bool> isDone;
  final Value<String?> iconUuid;
  final Value<int> rowid;
  const HabitTableCompanion({
    this.uuid = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.hour = const Value.absent(),
    this.frequency = const Value.absent(),
    this.beginDate = const Value.absent(),
    this.cue = const Value.absent(),
    this.action = const Value.absent(),
    this.reward = const Value.absent(),
    this.sequence = const Value.absent(),
    this.sync = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDone = const Value.absent(),
    this.iconUuid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HabitTableCompanion.insert({
    required String uuid,
    required int id,
    required String name,
    required String description,
    required String hour,
    required FrequencyEnum frequency,
    required String beginDate,
    required String cue,
    required String action,
    required String reward,
    required int sequence,
    this.sync = const Value.absent(),
    required bool isActive,
    required bool isDone,
    this.iconUuid = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : uuid = Value(uuid),
        id = Value(id),
        name = Value(name),
        description = Value(description),
        hour = Value(hour),
        frequency = Value(frequency),
        beginDate = Value(beginDate),
        cue = Value(cue),
        action = Value(action),
        reward = Value(reward),
        sequence = Value(sequence),
        isActive = Value(isActive),
        isDone = Value(isDone);
  static Insertable<HabitTableData> custom({
    Expression<String>? uuid,
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? hour,
    Expression<int>? frequency,
    Expression<String>? beginDate,
    Expression<String>? cue,
    Expression<String>? action,
    Expression<String>? reward,
    Expression<int>? sequence,
    Expression<int>? sync,
    Expression<bool>? isActive,
    Expression<bool>? isDone,
    Expression<String>? iconUuid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'UUID': uuid,
      if (id != null) 'ID': id,
      if (name != null) 'NAME': name,
      if (description != null) 'DESCRIPTION': description,
      if (hour != null) 'HOUR': hour,
      if (frequency != null) 'FREQUENCY': frequency,
      if (beginDate != null) 'BEGIN_DATE': beginDate,
      if (cue != null) 'CUE': cue,
      if (action != null) 'ACTION': action,
      if (reward != null) 'REWARD': reward,
      if (sequence != null) 'SEQUENCE': sequence,
      if (sync != null) 'SYNCHRONIZED': sync,
      if (isActive != null) 'IS_ACTIVE': isActive,
      if (isDone != null) 'IS_DONE': isDone,
      if (iconUuid != null) 'ICON_UUID': iconUuid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HabitTableCompanion copyWith(
      {Value<String>? uuid,
      Value<int>? id,
      Value<String>? name,
      Value<String>? description,
      Value<String>? hour,
      Value<FrequencyEnum>? frequency,
      Value<String>? beginDate,
      Value<String>? cue,
      Value<String>? action,
      Value<String>? reward,
      Value<int>? sequence,
      Value<int>? sync,
      Value<bool>? isActive,
      Value<bool>? isDone,
      Value<String?>? iconUuid,
      Value<int>? rowid}) {
    return HabitTableCompanion(
      uuid: uuid ?? this.uuid,
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      hour: hour ?? this.hour,
      frequency: frequency ?? this.frequency,
      beginDate: beginDate ?? this.beginDate,
      cue: cue ?? this.cue,
      action: action ?? this.action,
      reward: reward ?? this.reward,
      sequence: sequence ?? this.sequence,
      sync: sync ?? this.sync,
      isActive: isActive ?? this.isActive,
      isDone: isDone ?? this.isDone,
      iconUuid: iconUuid ?? this.iconUuid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['UUID'] = Variable<String>(uuid.value);
    }
    if (id.present) {
      map['ID'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['NAME'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['DESCRIPTION'] = Variable<String>(description.value);
    }
    if (hour.present) {
      map['HOUR'] = Variable<String>(hour.value);
    }
    if (frequency.present) {
      final converter = $HabitTableTable.$converterfrequency;
      map['FREQUENCY'] = Variable<int>(converter.toSql(frequency.value));
    }
    if (beginDate.present) {
      map['BEGIN_DATE'] = Variable<String>(beginDate.value);
    }
    if (cue.present) {
      map['CUE'] = Variable<String>(cue.value);
    }
    if (action.present) {
      map['ACTION'] = Variable<String>(action.value);
    }
    if (reward.present) {
      map['REWARD'] = Variable<String>(reward.value);
    }
    if (sequence.present) {
      map['SEQUENCE'] = Variable<int>(sequence.value);
    }
    if (sync.present) {
      map['SYNCHRONIZED'] = Variable<int>(sync.value);
    }
    if (isActive.present) {
      map['IS_ACTIVE'] = Variable<bool>(isActive.value);
    }
    if (isDone.present) {
      map['IS_DONE'] = Variable<bool>(isDone.value);
    }
    if (iconUuid.present) {
      map['ICON_UUID'] = Variable<String>(iconUuid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HabitTableCompanion(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('hour: $hour, ')
          ..write('frequency: $frequency, ')
          ..write('beginDate: $beginDate, ')
          ..write('cue: $cue, ')
          ..write('action: $action, ')
          ..write('reward: $reward, ')
          ..write('sequence: $sequence, ')
          ..write('sync: $sync, ')
          ..write('isActive: $isActive, ')
          ..write('isDone: $isDone, ')
          ..write('iconUuid: $iconUuid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$DatabaseProvider extends GeneratedDatabase {
  _$DatabaseProvider(QueryExecutor e) : super(e);
  late final $IconTableTable iconTable = $IconTableTable(this);
  late final $GoalTableTable goalTable = $GoalTableTable(this);
  late final $TaskTableTable taskTable = $TaskTableTable(this);
  late final $HabitTableTable habitTable = $HabitTableTable(this);
  late final TaskDAO taskDAO = TaskDAO(this as DatabaseProvider);
  late final GoalDAO goalDAO = GoalDAO(this as DatabaseProvider);
  late final HabitDAO habitDAO = HabitDAO(this as DatabaseProvider);
  late final IconDAO iconDAO = IconDAO(this as DatabaseProvider);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [iconTable, goalTable, taskTable, habitTable];
}
