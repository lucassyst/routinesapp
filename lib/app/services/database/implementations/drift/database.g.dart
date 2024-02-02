// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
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
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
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
  @override
  List<GeneratedColumn> get $columns => [uuid, id, name, description, deadline];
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
  const GoalTableData(
      {required this.uuid,
      required this.id,
      required this.name,
      required this.description,
      required this.deadline});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['UUID'] = Variable<String>(uuid);
    map['ID'] = Variable<int>(id);
    map['NAME'] = Variable<String>(name);
    map['DESCRIPTION'] = Variable<String>(description);
    map['DEADLINE'] = Variable<String>(deadline);
    return map;
  }

  GoalTableCompanion toCompanion(bool nullToAbsent) {
    return GoalTableCompanion(
      uuid: Value(uuid),
      id: Value(id),
      name: Value(name),
      description: Value(description),
      deadline: Value(deadline),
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
    };
  }

  GoalTableData copyWith(
          {String? uuid,
          int? id,
          String? name,
          String? description,
          String? deadline}) =>
      GoalTableData(
        uuid: uuid ?? this.uuid,
        id: id ?? this.id,
        name: name ?? this.name,
        description: description ?? this.description,
        deadline: deadline ?? this.deadline,
      );
  @override
  String toString() {
    return (StringBuffer('GoalTableData(')
          ..write('uuid: $uuid, ')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('deadline: $deadline')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uuid, id, name, description, deadline);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GoalTableData &&
          other.uuid == this.uuid &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.deadline == this.deadline);
}

class GoalTableCompanion extends UpdateCompanion<GoalTableData> {
  final Value<String> uuid;
  final Value<int> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> deadline;
  final Value<int> rowid;
  const GoalTableCompanion({
    this.uuid = const Value.absent(),
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.deadline = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GoalTableCompanion.insert({
    required String uuid,
    required int id,
    required String name,
    required String description,
    required String deadline,
    this.rowid = const Value.absent(),
  })  : uuid = Value(uuid),
        id = Value(id),
        name = Value(name),
        description = Value(description),
        deadline = Value(deadline);
  static Insertable<GoalTableData> custom({
    Expression<String>? uuid,
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? deadline,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'UUID': uuid,
      if (id != null) 'ID': id,
      if (name != null) 'NAME': name,
      if (description != null) 'DESCRIPTION': description,
      if (deadline != null) 'DEADLINE': deadline,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GoalTableCompanion copyWith(
      {Value<String>? uuid,
      Value<int>? id,
      Value<String>? name,
      Value<String>? description,
      Value<String>? deadline,
      Value<int>? rowid}) {
    return GoalTableCompanion(
      uuid: uuid ?? this.uuid,
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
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
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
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
  static const VerificationMeta _goalMeta = const VerificationMeta('goal');
  @override
  late final GeneratedColumn<int> goal = GeneratedColumn<int>(
      'ID_GOAL', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES GOAL (ID)'));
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
        goal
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
    if (data.containsKey('ID_GOAL')) {
      context.handle(
          _goalMeta, goal.isAcceptableOrUnknown(data['ID_GOAL']!, _goalMeta));
    } else if (isInserting) {
      context.missing(_goalMeta);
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
      goal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}ID_GOAL'])!,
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
  final int goal;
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
      required this.goal});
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
    map['ID_GOAL'] = Variable<int>(goal);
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
      goal: Value(goal),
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
      goal: serializer.fromJson<int>(json['goal']),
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
      'goal': serializer.toJson<int>(goal),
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
          int? goal}) =>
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
        goal: goal ?? this.goal,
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
          ..write('goal: $goal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(uuid, id, time, creationDate, beginTaskDate,
      endTaskDate, description, isDone, name, goal);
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
          other.goal == this.goal);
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
  final Value<int> goal;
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
    this.goal = const Value.absent(),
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
    required int goal,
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
        goal = Value(goal);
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
    Expression<int>? goal,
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
      if (goal != null) 'ID_GOAL': goal,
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
      Value<int>? goal,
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
      goal: goal ?? this.goal,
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
    if (goal.present) {
      map['ID_GOAL'] = Variable<int>(goal.value);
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
          ..write('goal: $goal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$DatabaseProvider extends GeneratedDatabase {
  _$DatabaseProvider(QueryExecutor e) : super(e);
  late final $GoalTableTable goalTable = $GoalTableTable(this);
  late final $TaskTableTable taskTable = $TaskTableTable(this);
  late final TaskDAO taskDAO = TaskDAO(this as DatabaseProvider);
  late final GoalDAO goalDAO = GoalDAO(this as DatabaseProvider);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [goalTable, taskTable];
}
