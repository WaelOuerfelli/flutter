// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $AgentsTable extends Agents with TableInfo<$AgentsTable, Agent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AgentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _badgeMeta = const VerificationMeta('badge');
  @override
  late final GeneratedColumn<String> badge = GeneratedColumn<String>(
    'badge',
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
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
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
  @override
  List<GeneratedColumn> get $columns => [badge, fullName, pinHash, salt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'agents';
  @override
  VerificationContext validateIntegrity(
    Insertable<Agent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('badge')) {
      context.handle(
        _badgeMeta,
        badge.isAcceptableOrUnknown(data['badge']!, _badgeMeta),
      );
    } else if (isInserting) {
      context.missing(_badgeMeta);
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fullNameMeta);
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    } else if (isInserting) {
      context.missing(_pinHashMeta);
    }
    if (data.containsKey('salt')) {
      context.handle(
        _saltMeta,
        salt.isAcceptableOrUnknown(data['salt']!, _saltMeta),
      );
    } else if (isInserting) {
      context.missing(_saltMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {badge};
  @override
  Agent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Agent(
      badge: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}badge'],
      )!,
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      )!,
      salt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}salt'],
      )!,
    );
  }

  @override
  $AgentsTable createAlias(String alias) {
    return $AgentsTable(attachedDatabase, alias);
  }
}

class Agent extends DataClass implements Insertable<Agent> {
  final String badge;
  final String fullName;
  final String pinHash;
  final String salt;
  const Agent({
    required this.badge,
    required this.fullName,
    required this.pinHash,
    required this.salt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['badge'] = Variable<String>(badge);
    map['full_name'] = Variable<String>(fullName);
    map['pin_hash'] = Variable<String>(pinHash);
    map['salt'] = Variable<String>(salt);
    return map;
  }

  AgentsCompanion toCompanion(bool nullToAbsent) {
    return AgentsCompanion(
      badge: Value(badge),
      fullName: Value(fullName),
      pinHash: Value(pinHash),
      salt: Value(salt),
    );
  }

  factory Agent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Agent(
      badge: serializer.fromJson<String>(json['badge']),
      fullName: serializer.fromJson<String>(json['fullName']),
      pinHash: serializer.fromJson<String>(json['pinHash']),
      salt: serializer.fromJson<String>(json['salt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'badge': serializer.toJson<String>(badge),
      'fullName': serializer.toJson<String>(fullName),
      'pinHash': serializer.toJson<String>(pinHash),
      'salt': serializer.toJson<String>(salt),
    };
  }

  Agent copyWith({
    String? badge,
    String? fullName,
    String? pinHash,
    String? salt,
  }) => Agent(
    badge: badge ?? this.badge,
    fullName: fullName ?? this.fullName,
    pinHash: pinHash ?? this.pinHash,
    salt: salt ?? this.salt,
  );
  Agent copyWithCompanion(AgentsCompanion data) {
    return Agent(
      badge: data.badge.present ? data.badge.value : this.badge,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      salt: data.salt.present ? data.salt.value : this.salt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Agent(')
          ..write('badge: $badge, ')
          ..write('fullName: $fullName, ')
          ..write('pinHash: $pinHash, ')
          ..write('salt: $salt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(badge, fullName, pinHash, salt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Agent &&
          other.badge == this.badge &&
          other.fullName == this.fullName &&
          other.pinHash == this.pinHash &&
          other.salt == this.salt);
}

class AgentsCompanion extends UpdateCompanion<Agent> {
  final Value<String> badge;
  final Value<String> fullName;
  final Value<String> pinHash;
  final Value<String> salt;
  final Value<int> rowid;
  const AgentsCompanion({
    this.badge = const Value.absent(),
    this.fullName = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.salt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AgentsCompanion.insert({
    required String badge,
    required String fullName,
    required String pinHash,
    required String salt,
    this.rowid = const Value.absent(),
  }) : badge = Value(badge),
       fullName = Value(fullName),
       pinHash = Value(pinHash),
       salt = Value(salt);
  static Insertable<Agent> custom({
    Expression<String>? badge,
    Expression<String>? fullName,
    Expression<String>? pinHash,
    Expression<String>? salt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (badge != null) 'badge': badge,
      if (fullName != null) 'full_name': fullName,
      if (pinHash != null) 'pin_hash': pinHash,
      if (salt != null) 'salt': salt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AgentsCompanion copyWith({
    Value<String>? badge,
    Value<String>? fullName,
    Value<String>? pinHash,
    Value<String>? salt,
    Value<int>? rowid,
  }) {
    return AgentsCompanion(
      badge: badge ?? this.badge,
      fullName: fullName ?? this.fullName,
      pinHash: pinHash ?? this.pinHash,
      salt: salt ?? this.salt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (badge.present) {
      map['badge'] = Variable<String>(badge.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (salt.present) {
      map['salt'] = Variable<String>(salt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AgentsCompanion(')
          ..write('badge: $badge, ')
          ..write('fullName: $fullName, ')
          ..write('pinHash: $pinHash, ')
          ..write('salt: $salt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MissionsTable extends Missions with TableInfo<$MissionsTable, Mission> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MissionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fromPkMeta = const VerificationMeta('fromPk');
  @override
  late final GeneratedColumn<int> fromPk = GeneratedColumn<int>(
    'from_pk',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toPkMeta = const VerificationMeta('toPk');
  @override
  late final GeneratedColumn<int> toPk = GeneratedColumn<int>(
    'to_pk',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startLatMeta = const VerificationMeta(
    'startLat',
  );
  @override
  late final GeneratedColumn<double> startLat = GeneratedColumn<double>(
    'start_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startLngMeta = const VerificationMeta(
    'startLng',
  );
  @override
  late final GeneratedColumn<double> startLng = GeneratedColumn<double>(
    'start_lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endLatMeta = const VerificationMeta('endLat');
  @override
  late final GeneratedColumn<double> endLat = GeneratedColumn<double>(
    'end_lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endLngMeta = const VerificationMeta('endLng');
  @override
  late final GeneratedColumn<double> endLng = GeneratedColumn<double>(
    'end_lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalSegmentsMeta = const VerificationMeta(
    'totalSegments',
  );
  @override
  late final GeneratedColumn<int> totalSegments = GeneratedColumn<int>(
    'total_segments',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doneSegmentsMeta = const VerificationMeta(
    'doneSegments',
  );
  @override
  late final GeneratedColumn<int> doneSegments = GeneratedColumn<int>(
    'done_segments',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _speedLimitMeta = const VerificationMeta(
    'speedLimit',
  );
  @override
  late final GeneratedColumn<int> speedLimit = GeneratedColumn<int>(
    'speed_limit',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(90),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('todo'),
  );
  static const VerificationMeta _offlineReadyMeta = const VerificationMeta(
    'offlineReady',
  );
  @override
  late final GeneratedColumn<bool> offlineReady = GeneratedColumn<bool>(
    'offline_ready',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("offline_ready" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    route,
    label,
    fromPk,
    toPk,
    startLat,
    startLng,
    endLat,
    endLng,
    totalSegments,
    doneSegments,
    speedLimit,
    status,
    offlineReady,
    date,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'missions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Mission> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    } else if (isInserting) {
      context.missing(_routeMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('from_pk')) {
      context.handle(
        _fromPkMeta,
        fromPk.isAcceptableOrUnknown(data['from_pk']!, _fromPkMeta),
      );
    } else if (isInserting) {
      context.missing(_fromPkMeta);
    }
    if (data.containsKey('to_pk')) {
      context.handle(
        _toPkMeta,
        toPk.isAcceptableOrUnknown(data['to_pk']!, _toPkMeta),
      );
    } else if (isInserting) {
      context.missing(_toPkMeta);
    }
    if (data.containsKey('start_lat')) {
      context.handle(
        _startLatMeta,
        startLat.isAcceptableOrUnknown(data['start_lat']!, _startLatMeta),
      );
    } else if (isInserting) {
      context.missing(_startLatMeta);
    }
    if (data.containsKey('start_lng')) {
      context.handle(
        _startLngMeta,
        startLng.isAcceptableOrUnknown(data['start_lng']!, _startLngMeta),
      );
    } else if (isInserting) {
      context.missing(_startLngMeta);
    }
    if (data.containsKey('end_lat')) {
      context.handle(
        _endLatMeta,
        endLat.isAcceptableOrUnknown(data['end_lat']!, _endLatMeta),
      );
    } else if (isInserting) {
      context.missing(_endLatMeta);
    }
    if (data.containsKey('end_lng')) {
      context.handle(
        _endLngMeta,
        endLng.isAcceptableOrUnknown(data['end_lng']!, _endLngMeta),
      );
    } else if (isInserting) {
      context.missing(_endLngMeta);
    }
    if (data.containsKey('total_segments')) {
      context.handle(
        _totalSegmentsMeta,
        totalSegments.isAcceptableOrUnknown(
          data['total_segments']!,
          _totalSegmentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_totalSegmentsMeta);
    }
    if (data.containsKey('done_segments')) {
      context.handle(
        _doneSegmentsMeta,
        doneSegments.isAcceptableOrUnknown(
          data['done_segments']!,
          _doneSegmentsMeta,
        ),
      );
    }
    if (data.containsKey('speed_limit')) {
      context.handle(
        _speedLimitMeta,
        speedLimit.isAcceptableOrUnknown(data['speed_limit']!, _speedLimitMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('offline_ready')) {
      context.handle(
        _offlineReadyMeta,
        offlineReady.isAcceptableOrUnknown(
          data['offline_ready']!,
          _offlineReadyMeta,
        ),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Mission map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Mission(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      fromPk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}from_pk'],
      )!,
      toPk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}to_pk'],
      )!,
      startLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_lat'],
      )!,
      startLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}start_lng'],
      )!,
      endLat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}end_lat'],
      )!,
      endLng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}end_lng'],
      )!,
      totalSegments: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_segments'],
      )!,
      doneSegments: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}done_segments'],
      )!,
      speedLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}speed_limit'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      offlineReady: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}offline_ready'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
    );
  }

  @override
  $MissionsTable createAlias(String alias) {
    return $MissionsTable(attachedDatabase, alias);
  }
}

class Mission extends DataClass implements Insertable<Mission> {
  final String id;
  final String route;
  final String label;
  final int fromPk;
  final int toPk;
  final double startLat;
  final double startLng;
  final double endLat;
  final double endLng;
  final int totalSegments;
  final int doneSegments;
  final int speedLimit;
  final String status;
  final bool offlineReady;
  final String date;
  const Mission({
    required this.id,
    required this.route,
    required this.label,
    required this.fromPk,
    required this.toPk,
    required this.startLat,
    required this.startLng,
    required this.endLat,
    required this.endLng,
    required this.totalSegments,
    required this.doneSegments,
    required this.speedLimit,
    required this.status,
    required this.offlineReady,
    required this.date,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['route'] = Variable<String>(route);
    map['label'] = Variable<String>(label);
    map['from_pk'] = Variable<int>(fromPk);
    map['to_pk'] = Variable<int>(toPk);
    map['start_lat'] = Variable<double>(startLat);
    map['start_lng'] = Variable<double>(startLng);
    map['end_lat'] = Variable<double>(endLat);
    map['end_lng'] = Variable<double>(endLng);
    map['total_segments'] = Variable<int>(totalSegments);
    map['done_segments'] = Variable<int>(doneSegments);
    map['speed_limit'] = Variable<int>(speedLimit);
    map['status'] = Variable<String>(status);
    map['offline_ready'] = Variable<bool>(offlineReady);
    map['date'] = Variable<String>(date);
    return map;
  }

  MissionsCompanion toCompanion(bool nullToAbsent) {
    return MissionsCompanion(
      id: Value(id),
      route: Value(route),
      label: Value(label),
      fromPk: Value(fromPk),
      toPk: Value(toPk),
      startLat: Value(startLat),
      startLng: Value(startLng),
      endLat: Value(endLat),
      endLng: Value(endLng),
      totalSegments: Value(totalSegments),
      doneSegments: Value(doneSegments),
      speedLimit: Value(speedLimit),
      status: Value(status),
      offlineReady: Value(offlineReady),
      date: Value(date),
    );
  }

  factory Mission.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Mission(
      id: serializer.fromJson<String>(json['id']),
      route: serializer.fromJson<String>(json['route']),
      label: serializer.fromJson<String>(json['label']),
      fromPk: serializer.fromJson<int>(json['fromPk']),
      toPk: serializer.fromJson<int>(json['toPk']),
      startLat: serializer.fromJson<double>(json['startLat']),
      startLng: serializer.fromJson<double>(json['startLng']),
      endLat: serializer.fromJson<double>(json['endLat']),
      endLng: serializer.fromJson<double>(json['endLng']),
      totalSegments: serializer.fromJson<int>(json['totalSegments']),
      doneSegments: serializer.fromJson<int>(json['doneSegments']),
      speedLimit: serializer.fromJson<int>(json['speedLimit']),
      status: serializer.fromJson<String>(json['status']),
      offlineReady: serializer.fromJson<bool>(json['offlineReady']),
      date: serializer.fromJson<String>(json['date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'route': serializer.toJson<String>(route),
      'label': serializer.toJson<String>(label),
      'fromPk': serializer.toJson<int>(fromPk),
      'toPk': serializer.toJson<int>(toPk),
      'startLat': serializer.toJson<double>(startLat),
      'startLng': serializer.toJson<double>(startLng),
      'endLat': serializer.toJson<double>(endLat),
      'endLng': serializer.toJson<double>(endLng),
      'totalSegments': serializer.toJson<int>(totalSegments),
      'doneSegments': serializer.toJson<int>(doneSegments),
      'speedLimit': serializer.toJson<int>(speedLimit),
      'status': serializer.toJson<String>(status),
      'offlineReady': serializer.toJson<bool>(offlineReady),
      'date': serializer.toJson<String>(date),
    };
  }

  Mission copyWith({
    String? id,
    String? route,
    String? label,
    int? fromPk,
    int? toPk,
    double? startLat,
    double? startLng,
    double? endLat,
    double? endLng,
    int? totalSegments,
    int? doneSegments,
    int? speedLimit,
    String? status,
    bool? offlineReady,
    String? date,
  }) => Mission(
    id: id ?? this.id,
    route: route ?? this.route,
    label: label ?? this.label,
    fromPk: fromPk ?? this.fromPk,
    toPk: toPk ?? this.toPk,
    startLat: startLat ?? this.startLat,
    startLng: startLng ?? this.startLng,
    endLat: endLat ?? this.endLat,
    endLng: endLng ?? this.endLng,
    totalSegments: totalSegments ?? this.totalSegments,
    doneSegments: doneSegments ?? this.doneSegments,
    speedLimit: speedLimit ?? this.speedLimit,
    status: status ?? this.status,
    offlineReady: offlineReady ?? this.offlineReady,
    date: date ?? this.date,
  );
  Mission copyWithCompanion(MissionsCompanion data) {
    return Mission(
      id: data.id.present ? data.id.value : this.id,
      route: data.route.present ? data.route.value : this.route,
      label: data.label.present ? data.label.value : this.label,
      fromPk: data.fromPk.present ? data.fromPk.value : this.fromPk,
      toPk: data.toPk.present ? data.toPk.value : this.toPk,
      startLat: data.startLat.present ? data.startLat.value : this.startLat,
      startLng: data.startLng.present ? data.startLng.value : this.startLng,
      endLat: data.endLat.present ? data.endLat.value : this.endLat,
      endLng: data.endLng.present ? data.endLng.value : this.endLng,
      totalSegments: data.totalSegments.present
          ? data.totalSegments.value
          : this.totalSegments,
      doneSegments: data.doneSegments.present
          ? data.doneSegments.value
          : this.doneSegments,
      speedLimit: data.speedLimit.present
          ? data.speedLimit.value
          : this.speedLimit,
      status: data.status.present ? data.status.value : this.status,
      offlineReady: data.offlineReady.present
          ? data.offlineReady.value
          : this.offlineReady,
      date: data.date.present ? data.date.value : this.date,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Mission(')
          ..write('id: $id, ')
          ..write('route: $route, ')
          ..write('label: $label, ')
          ..write('fromPk: $fromPk, ')
          ..write('toPk: $toPk, ')
          ..write('startLat: $startLat, ')
          ..write('startLng: $startLng, ')
          ..write('endLat: $endLat, ')
          ..write('endLng: $endLng, ')
          ..write('totalSegments: $totalSegments, ')
          ..write('doneSegments: $doneSegments, ')
          ..write('speedLimit: $speedLimit, ')
          ..write('status: $status, ')
          ..write('offlineReady: $offlineReady, ')
          ..write('date: $date')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    route,
    label,
    fromPk,
    toPk,
    startLat,
    startLng,
    endLat,
    endLng,
    totalSegments,
    doneSegments,
    speedLimit,
    status,
    offlineReady,
    date,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Mission &&
          other.id == this.id &&
          other.route == this.route &&
          other.label == this.label &&
          other.fromPk == this.fromPk &&
          other.toPk == this.toPk &&
          other.startLat == this.startLat &&
          other.startLng == this.startLng &&
          other.endLat == this.endLat &&
          other.endLng == this.endLng &&
          other.totalSegments == this.totalSegments &&
          other.doneSegments == this.doneSegments &&
          other.speedLimit == this.speedLimit &&
          other.status == this.status &&
          other.offlineReady == this.offlineReady &&
          other.date == this.date);
}

class MissionsCompanion extends UpdateCompanion<Mission> {
  final Value<String> id;
  final Value<String> route;
  final Value<String> label;
  final Value<int> fromPk;
  final Value<int> toPk;
  final Value<double> startLat;
  final Value<double> startLng;
  final Value<double> endLat;
  final Value<double> endLng;
  final Value<int> totalSegments;
  final Value<int> doneSegments;
  final Value<int> speedLimit;
  final Value<String> status;
  final Value<bool> offlineReady;
  final Value<String> date;
  final Value<int> rowid;
  const MissionsCompanion({
    this.id = const Value.absent(),
    this.route = const Value.absent(),
    this.label = const Value.absent(),
    this.fromPk = const Value.absent(),
    this.toPk = const Value.absent(),
    this.startLat = const Value.absent(),
    this.startLng = const Value.absent(),
    this.endLat = const Value.absent(),
    this.endLng = const Value.absent(),
    this.totalSegments = const Value.absent(),
    this.doneSegments = const Value.absent(),
    this.speedLimit = const Value.absent(),
    this.status = const Value.absent(),
    this.offlineReady = const Value.absent(),
    this.date = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MissionsCompanion.insert({
    required String id,
    required String route,
    required String label,
    required int fromPk,
    required int toPk,
    required double startLat,
    required double startLng,
    required double endLat,
    required double endLng,
    required int totalSegments,
    this.doneSegments = const Value.absent(),
    this.speedLimit = const Value.absent(),
    this.status = const Value.absent(),
    this.offlineReady = const Value.absent(),
    required String date,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       route = Value(route),
       label = Value(label),
       fromPk = Value(fromPk),
       toPk = Value(toPk),
       startLat = Value(startLat),
       startLng = Value(startLng),
       endLat = Value(endLat),
       endLng = Value(endLng),
       totalSegments = Value(totalSegments),
       date = Value(date);
  static Insertable<Mission> custom({
    Expression<String>? id,
    Expression<String>? route,
    Expression<String>? label,
    Expression<int>? fromPk,
    Expression<int>? toPk,
    Expression<double>? startLat,
    Expression<double>? startLng,
    Expression<double>? endLat,
    Expression<double>? endLng,
    Expression<int>? totalSegments,
    Expression<int>? doneSegments,
    Expression<int>? speedLimit,
    Expression<String>? status,
    Expression<bool>? offlineReady,
    Expression<String>? date,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (route != null) 'route': route,
      if (label != null) 'label': label,
      if (fromPk != null) 'from_pk': fromPk,
      if (toPk != null) 'to_pk': toPk,
      if (startLat != null) 'start_lat': startLat,
      if (startLng != null) 'start_lng': startLng,
      if (endLat != null) 'end_lat': endLat,
      if (endLng != null) 'end_lng': endLng,
      if (totalSegments != null) 'total_segments': totalSegments,
      if (doneSegments != null) 'done_segments': doneSegments,
      if (speedLimit != null) 'speed_limit': speedLimit,
      if (status != null) 'status': status,
      if (offlineReady != null) 'offline_ready': offlineReady,
      if (date != null) 'date': date,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MissionsCompanion copyWith({
    Value<String>? id,
    Value<String>? route,
    Value<String>? label,
    Value<int>? fromPk,
    Value<int>? toPk,
    Value<double>? startLat,
    Value<double>? startLng,
    Value<double>? endLat,
    Value<double>? endLng,
    Value<int>? totalSegments,
    Value<int>? doneSegments,
    Value<int>? speedLimit,
    Value<String>? status,
    Value<bool>? offlineReady,
    Value<String>? date,
    Value<int>? rowid,
  }) {
    return MissionsCompanion(
      id: id ?? this.id,
      route: route ?? this.route,
      label: label ?? this.label,
      fromPk: fromPk ?? this.fromPk,
      toPk: toPk ?? this.toPk,
      startLat: startLat ?? this.startLat,
      startLng: startLng ?? this.startLng,
      endLat: endLat ?? this.endLat,
      endLng: endLng ?? this.endLng,
      totalSegments: totalSegments ?? this.totalSegments,
      doneSegments: doneSegments ?? this.doneSegments,
      speedLimit: speedLimit ?? this.speedLimit,
      status: status ?? this.status,
      offlineReady: offlineReady ?? this.offlineReady,
      date: date ?? this.date,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (fromPk.present) {
      map['from_pk'] = Variable<int>(fromPk.value);
    }
    if (toPk.present) {
      map['to_pk'] = Variable<int>(toPk.value);
    }
    if (startLat.present) {
      map['start_lat'] = Variable<double>(startLat.value);
    }
    if (startLng.present) {
      map['start_lng'] = Variable<double>(startLng.value);
    }
    if (endLat.present) {
      map['end_lat'] = Variable<double>(endLat.value);
    }
    if (endLng.present) {
      map['end_lng'] = Variable<double>(endLng.value);
    }
    if (totalSegments.present) {
      map['total_segments'] = Variable<int>(totalSegments.value);
    }
    if (doneSegments.present) {
      map['done_segments'] = Variable<int>(doneSegments.value);
    }
    if (speedLimit.present) {
      map['speed_limit'] = Variable<int>(speedLimit.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (offlineReady.present) {
      map['offline_ready'] = Variable<bool>(offlineReady.value);
    }
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MissionsCompanion(')
          ..write('id: $id, ')
          ..write('route: $route, ')
          ..write('label: $label, ')
          ..write('fromPk: $fromPk, ')
          ..write('toPk: $toPk, ')
          ..write('startLat: $startLat, ')
          ..write('startLng: $startLng, ')
          ..write('endLat: $endLat, ')
          ..write('endLng: $endLng, ')
          ..write('totalSegments: $totalSegments, ')
          ..write('doneSegments: $doneSegments, ')
          ..write('speedLimit: $speedLimit, ')
          ..write('status: $status, ')
          ..write('offlineReady: $offlineReady, ')
          ..write('date: $date, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AnomaliesTable extends Anomalies
    with TableInfo<$AnomaliesTable, Anomaly> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnomaliesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _missionIdMeta = const VerificationMeta(
    'missionId',
  );
  @override
  late final GeneratedColumn<String> missionId = GeneratedColumn<String>(
    'mission_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES missions (id)',
    ),
  );
  static const VerificationMeta _segmentIndexMeta = const VerificationMeta(
    'segmentIndex',
  );
  @override
  late final GeneratedColumn<int> segmentIndex = GeneratedColumn<int>(
    'segment_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pkMeta = const VerificationMeta('pk');
  @override
  late final GeneratedColumn<int> pk = GeneratedColumn<int>(
    'pk',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _sideMeta = const VerificationMeta('side');
  @override
  late final GeneratedColumn<String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('right'),
  );
  static const VerificationMeta _severityMeta = const VerificationMeta(
    'severity',
  );
  @override
  late final GeneratedColumn<String> severity = GeneratedColumn<String>(
    'severity',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('medium'),
  );
  static const VerificationMeta _commentMeta = const VerificationMeta(
    'comment',
  );
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
    'comment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _photosJsonMeta = const VerificationMeta(
    'photosJson',
  );
  @override
  late final GeneratedColumn<String> photosJson = GeneratedColumn<String>(
    'photos_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _validatedByMeta = const VerificationMeta(
    'validatedBy',
  );
  @override
  late final GeneratedColumn<String> validatedBy = GeneratedColumn<String>(
    'validated_by',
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
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    missionId,
    segmentIndex,
    pk,
    type,
    side,
    severity,
    comment,
    photosJson,
    source,
    validatedBy,
    createdAt,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anomalies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Anomaly> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
    }
    if (data.containsKey('segment_index')) {
      context.handle(
        _segmentIndexMeta,
        segmentIndex.isAcceptableOrUnknown(
          data['segment_index']!,
          _segmentIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_segmentIndexMeta);
    }
    if (data.containsKey('pk')) {
      context.handle(_pkMeta, pk.isAcceptableOrUnknown(data['pk']!, _pkMeta));
    } else if (isInserting) {
      context.missing(_pkMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('side')) {
      context.handle(
        _sideMeta,
        side.isAcceptableOrUnknown(data['side']!, _sideMeta),
      );
    }
    if (data.containsKey('severity')) {
      context.handle(
        _severityMeta,
        severity.isAcceptableOrUnknown(data['severity']!, _severityMeta),
      );
    }
    if (data.containsKey('comment')) {
      context.handle(
        _commentMeta,
        comment.isAcceptableOrUnknown(data['comment']!, _commentMeta),
      );
    }
    if (data.containsKey('photos_json')) {
      context.handle(
        _photosJsonMeta,
        photosJson.isAcceptableOrUnknown(data['photos_json']!, _photosJsonMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('validated_by')) {
      context.handle(
        _validatedByMeta,
        validatedBy.isAcceptableOrUnknown(
          data['validated_by']!,
          _validatedByMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_validatedByMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Anomaly map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Anomaly(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      segmentIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segment_index'],
      )!,
      pk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pk'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      side: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side'],
      )!,
      severity: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}severity'],
      )!,
      comment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment'],
      )!,
      photosJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photos_json'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      validatedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}validated_by'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $AnomaliesTable createAlias(String alias) {
    return $AnomaliesTable(attachedDatabase, alias);
  }
}

class Anomaly extends DataClass implements Insertable<Anomaly> {
  final int id;
  final String missionId;
  final int segmentIndex;
  final int pk;
  final String type;
  final String side;
  final String severity;
  final String comment;
  final String photosJson;
  final String source;
  final String validatedBy;
  final DateTime createdAt;
  final bool synced;
  const Anomaly({
    required this.id,
    required this.missionId,
    required this.segmentIndex,
    required this.pk,
    required this.type,
    required this.side,
    required this.severity,
    required this.comment,
    required this.photosJson,
    required this.source,
    required this.validatedBy,
    required this.createdAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mission_id'] = Variable<String>(missionId);
    map['segment_index'] = Variable<int>(segmentIndex);
    map['pk'] = Variable<int>(pk);
    map['type'] = Variable<String>(type);
    map['side'] = Variable<String>(side);
    map['severity'] = Variable<String>(severity);
    map['comment'] = Variable<String>(comment);
    map['photos_json'] = Variable<String>(photosJson);
    map['source'] = Variable<String>(source);
    map['validated_by'] = Variable<String>(validatedBy);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  AnomaliesCompanion toCompanion(bool nullToAbsent) {
    return AnomaliesCompanion(
      id: Value(id),
      missionId: Value(missionId),
      segmentIndex: Value(segmentIndex),
      pk: Value(pk),
      type: Value(type),
      side: Value(side),
      severity: Value(severity),
      comment: Value(comment),
      photosJson: Value(photosJson),
      source: Value(source),
      validatedBy: Value(validatedBy),
      createdAt: Value(createdAt),
      synced: Value(synced),
    );
  }

  factory Anomaly.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Anomaly(
      id: serializer.fromJson<int>(json['id']),
      missionId: serializer.fromJson<String>(json['missionId']),
      segmentIndex: serializer.fromJson<int>(json['segmentIndex']),
      pk: serializer.fromJson<int>(json['pk']),
      type: serializer.fromJson<String>(json['type']),
      side: serializer.fromJson<String>(json['side']),
      severity: serializer.fromJson<String>(json['severity']),
      comment: serializer.fromJson<String>(json['comment']),
      photosJson: serializer.fromJson<String>(json['photosJson']),
      source: serializer.fromJson<String>(json['source']),
      validatedBy: serializer.fromJson<String>(json['validatedBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'missionId': serializer.toJson<String>(missionId),
      'segmentIndex': serializer.toJson<int>(segmentIndex),
      'pk': serializer.toJson<int>(pk),
      'type': serializer.toJson<String>(type),
      'side': serializer.toJson<String>(side),
      'severity': serializer.toJson<String>(severity),
      'comment': serializer.toJson<String>(comment),
      'photosJson': serializer.toJson<String>(photosJson),
      'source': serializer.toJson<String>(source),
      'validatedBy': serializer.toJson<String>(validatedBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  Anomaly copyWith({
    int? id,
    String? missionId,
    int? segmentIndex,
    int? pk,
    String? type,
    String? side,
    String? severity,
    String? comment,
    String? photosJson,
    String? source,
    String? validatedBy,
    DateTime? createdAt,
    bool? synced,
  }) => Anomaly(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    segmentIndex: segmentIndex ?? this.segmentIndex,
    pk: pk ?? this.pk,
    type: type ?? this.type,
    side: side ?? this.side,
    severity: severity ?? this.severity,
    comment: comment ?? this.comment,
    photosJson: photosJson ?? this.photosJson,
    source: source ?? this.source,
    validatedBy: validatedBy ?? this.validatedBy,
    createdAt: createdAt ?? this.createdAt,
    synced: synced ?? this.synced,
  );
  Anomaly copyWithCompanion(AnomaliesCompanion data) {
    return Anomaly(
      id: data.id.present ? data.id.value : this.id,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      segmentIndex: data.segmentIndex.present
          ? data.segmentIndex.value
          : this.segmentIndex,
      pk: data.pk.present ? data.pk.value : this.pk,
      type: data.type.present ? data.type.value : this.type,
      side: data.side.present ? data.side.value : this.side,
      severity: data.severity.present ? data.severity.value : this.severity,
      comment: data.comment.present ? data.comment.value : this.comment,
      photosJson: data.photosJson.present
          ? data.photosJson.value
          : this.photosJson,
      source: data.source.present ? data.source.value : this.source,
      validatedBy: data.validatedBy.present
          ? data.validatedBy.value
          : this.validatedBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Anomaly(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('pk: $pk, ')
          ..write('type: $type, ')
          ..write('side: $side, ')
          ..write('severity: $severity, ')
          ..write('comment: $comment, ')
          ..write('photosJson: $photosJson, ')
          ..write('source: $source, ')
          ..write('validatedBy: $validatedBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    missionId,
    segmentIndex,
    pk,
    type,
    side,
    severity,
    comment,
    photosJson,
    source,
    validatedBy,
    createdAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Anomaly &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.segmentIndex == this.segmentIndex &&
          other.pk == this.pk &&
          other.type == this.type &&
          other.side == this.side &&
          other.severity == this.severity &&
          other.comment == this.comment &&
          other.photosJson == this.photosJson &&
          other.source == this.source &&
          other.validatedBy == this.validatedBy &&
          other.createdAt == this.createdAt &&
          other.synced == this.synced);
}

class AnomaliesCompanion extends UpdateCompanion<Anomaly> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<int> segmentIndex;
  final Value<int> pk;
  final Value<String> type;
  final Value<String> side;
  final Value<String> severity;
  final Value<String> comment;
  final Value<String> photosJson;
  final Value<String> source;
  final Value<String> validatedBy;
  final Value<DateTime> createdAt;
  final Value<bool> synced;
  const AnomaliesCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.segmentIndex = const Value.absent(),
    this.pk = const Value.absent(),
    this.type = const Value.absent(),
    this.side = const Value.absent(),
    this.severity = const Value.absent(),
    this.comment = const Value.absent(),
    this.photosJson = const Value.absent(),
    this.source = const Value.absent(),
    this.validatedBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.synced = const Value.absent(),
  });
  AnomaliesCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    required int segmentIndex,
    required int pk,
    required String type,
    this.side = const Value.absent(),
    this.severity = const Value.absent(),
    this.comment = const Value.absent(),
    this.photosJson = const Value.absent(),
    required String source,
    required String validatedBy,
    required DateTime createdAt,
    this.synced = const Value.absent(),
  }) : missionId = Value(missionId),
       segmentIndex = Value(segmentIndex),
       pk = Value(pk),
       type = Value(type),
       source = Value(source),
       validatedBy = Value(validatedBy),
       createdAt = Value(createdAt);
  static Insertable<Anomaly> custom({
    Expression<int>? id,
    Expression<String>? missionId,
    Expression<int>? segmentIndex,
    Expression<int>? pk,
    Expression<String>? type,
    Expression<String>? side,
    Expression<String>? severity,
    Expression<String>? comment,
    Expression<String>? photosJson,
    Expression<String>? source,
    Expression<String>? validatedBy,
    Expression<DateTime>? createdAt,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (segmentIndex != null) 'segment_index': segmentIndex,
      if (pk != null) 'pk': pk,
      if (type != null) 'type': type,
      if (side != null) 'side': side,
      if (severity != null) 'severity': severity,
      if (comment != null) 'comment': comment,
      if (photosJson != null) 'photos_json': photosJson,
      if (source != null) 'source': source,
      if (validatedBy != null) 'validated_by': validatedBy,
      if (createdAt != null) 'created_at': createdAt,
      if (synced != null) 'synced': synced,
    });
  }

  AnomaliesCompanion copyWith({
    Value<int>? id,
    Value<String>? missionId,
    Value<int>? segmentIndex,
    Value<int>? pk,
    Value<String>? type,
    Value<String>? side,
    Value<String>? severity,
    Value<String>? comment,
    Value<String>? photosJson,
    Value<String>? source,
    Value<String>? validatedBy,
    Value<DateTime>? createdAt,
    Value<bool>? synced,
  }) {
    return AnomaliesCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      segmentIndex: segmentIndex ?? this.segmentIndex,
      pk: pk ?? this.pk,
      type: type ?? this.type,
      side: side ?? this.side,
      severity: severity ?? this.severity,
      comment: comment ?? this.comment,
      photosJson: photosJson ?? this.photosJson,
      source: source ?? this.source,
      validatedBy: validatedBy ?? this.validatedBy,
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (segmentIndex.present) {
      map['segment_index'] = Variable<int>(segmentIndex.value);
    }
    if (pk.present) {
      map['pk'] = Variable<int>(pk.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (side.present) {
      map['side'] = Variable<String>(side.value);
    }
    if (severity.present) {
      map['severity'] = Variable<String>(severity.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    if (photosJson.present) {
      map['photos_json'] = Variable<String>(photosJson.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (validatedBy.present) {
      map['validated_by'] = Variable<String>(validatedBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnomaliesCompanion(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('pk: $pk, ')
          ..write('type: $type, ')
          ..write('side: $side, ')
          ..write('severity: $severity, ')
          ..write('comment: $comment, ')
          ..write('photosJson: $photosJson, ')
          ..write('source: $source, ')
          ..write('validatedBy: $validatedBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $DetectionsTable extends Detections
    with TableInfo<$DetectionsTable, Detection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DetectionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _missionIdMeta = const VerificationMeta(
    'missionId',
  );
  @override
  late final GeneratedColumn<String> missionId = GeneratedColumn<String>(
    'mission_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES missions (id)',
    ),
  );
  static const VerificationMeta _pkMeta = const VerificationMeta('pk');
  @override
  late final GeneratedColumn<int> pk = GeneratedColumn<int>(
    'pk',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frameMsMeta = const VerificationMeta(
    'frameMs',
  );
  @override
  late final GeneratedColumn<int> frameMs = GeneratedColumn<int>(
    'frame_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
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
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    missionId,
    pk,
    type,
    confidence,
    frameMs,
    status,
    createdAt,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'detections';
  @override
  VerificationContext validateIntegrity(
    Insertable<Detection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
    }
    if (data.containsKey('pk')) {
      context.handle(_pkMeta, pk.isAcceptableOrUnknown(data['pk']!, _pkMeta));
    } else if (isInserting) {
      context.missing(_pkMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    } else if (isInserting) {
      context.missing(_confidenceMeta);
    }
    if (data.containsKey('frame_ms')) {
      context.handle(
        _frameMsMeta,
        frameMs.isAcceptableOrUnknown(data['frame_ms']!, _frameMsMeta),
      );
    } else if (isInserting) {
      context.missing(_frameMsMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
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
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Detection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Detection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      pk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pk'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      frameMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frame_ms'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $DetectionsTable createAlias(String alias) {
    return $DetectionsTable(attachedDatabase, alias);
  }
}

class Detection extends DataClass implements Insertable<Detection> {
  final int id;
  final String missionId;
  final int pk;
  final String type;
  final double confidence;
  final int frameMs;
  final String status;
  final DateTime createdAt;
  final bool synced;
  const Detection({
    required this.id,
    required this.missionId,
    required this.pk,
    required this.type,
    required this.confidence,
    required this.frameMs,
    required this.status,
    required this.createdAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mission_id'] = Variable<String>(missionId);
    map['pk'] = Variable<int>(pk);
    map['type'] = Variable<String>(type);
    map['confidence'] = Variable<double>(confidence);
    map['frame_ms'] = Variable<int>(frameMs);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  DetectionsCompanion toCompanion(bool nullToAbsent) {
    return DetectionsCompanion(
      id: Value(id),
      missionId: Value(missionId),
      pk: Value(pk),
      type: Value(type),
      confidence: Value(confidence),
      frameMs: Value(frameMs),
      status: Value(status),
      createdAt: Value(createdAt),
      synced: Value(synced),
    );
  }

  factory Detection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Detection(
      id: serializer.fromJson<int>(json['id']),
      missionId: serializer.fromJson<String>(json['missionId']),
      pk: serializer.fromJson<int>(json['pk']),
      type: serializer.fromJson<String>(json['type']),
      confidence: serializer.fromJson<double>(json['confidence']),
      frameMs: serializer.fromJson<int>(json['frameMs']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'missionId': serializer.toJson<String>(missionId),
      'pk': serializer.toJson<int>(pk),
      'type': serializer.toJson<String>(type),
      'confidence': serializer.toJson<double>(confidence),
      'frameMs': serializer.toJson<int>(frameMs),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  Detection copyWith({
    int? id,
    String? missionId,
    int? pk,
    String? type,
    double? confidence,
    int? frameMs,
    String? status,
    DateTime? createdAt,
    bool? synced,
  }) => Detection(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    pk: pk ?? this.pk,
    type: type ?? this.type,
    confidence: confidence ?? this.confidence,
    frameMs: frameMs ?? this.frameMs,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    synced: synced ?? this.synced,
  );
  Detection copyWithCompanion(DetectionsCompanion data) {
    return Detection(
      id: data.id.present ? data.id.value : this.id,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      pk: data.pk.present ? data.pk.value : this.pk,
      type: data.type.present ? data.type.value : this.type,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      frameMs: data.frameMs.present ? data.frameMs.value : this.frameMs,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Detection(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('pk: $pk, ')
          ..write('type: $type, ')
          ..write('confidence: $confidence, ')
          ..write('frameMs: $frameMs, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    missionId,
    pk,
    type,
    confidence,
    frameMs,
    status,
    createdAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Detection &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.pk == this.pk &&
          other.type == this.type &&
          other.confidence == this.confidence &&
          other.frameMs == this.frameMs &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.synced == this.synced);
}

class DetectionsCompanion extends UpdateCompanion<Detection> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<int> pk;
  final Value<String> type;
  final Value<double> confidence;
  final Value<int> frameMs;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<bool> synced;
  const DetectionsCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.pk = const Value.absent(),
    this.type = const Value.absent(),
    this.confidence = const Value.absent(),
    this.frameMs = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.synced = const Value.absent(),
  });
  DetectionsCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    required int pk,
    required String type,
    required double confidence,
    required int frameMs,
    this.status = const Value.absent(),
    required DateTime createdAt,
    this.synced = const Value.absent(),
  }) : missionId = Value(missionId),
       pk = Value(pk),
       type = Value(type),
       confidence = Value(confidence),
       frameMs = Value(frameMs),
       createdAt = Value(createdAt);
  static Insertable<Detection> custom({
    Expression<int>? id,
    Expression<String>? missionId,
    Expression<int>? pk,
    Expression<String>? type,
    Expression<double>? confidence,
    Expression<int>? frameMs,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (pk != null) 'pk': pk,
      if (type != null) 'type': type,
      if (confidence != null) 'confidence': confidence,
      if (frameMs != null) 'frame_ms': frameMs,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (synced != null) 'synced': synced,
    });
  }

  DetectionsCompanion copyWith({
    Value<int>? id,
    Value<String>? missionId,
    Value<int>? pk,
    Value<String>? type,
    Value<double>? confidence,
    Value<int>? frameMs,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<bool>? synced,
  }) {
    return DetectionsCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      pk: pk ?? this.pk,
      type: type ?? this.type,
      confidence: confidence ?? this.confidence,
      frameMs: frameMs ?? this.frameMs,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (pk.present) {
      map['pk'] = Variable<int>(pk.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (frameMs.present) {
      map['frame_ms'] = Variable<int>(frameMs.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DetectionsCompanion(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('pk: $pk, ')
          ..write('type: $type, ')
          ..write('confidence: $confidence, ')
          ..write('frameMs: $frameMs, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $SpeedMeasuresTable extends SpeedMeasures
    with TableInfo<$SpeedMeasuresTable, SpeedMeasure> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeedMeasuresTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _missionIdMeta = const VerificationMeta(
    'missionId',
  );
  @override
  late final GeneratedColumn<String> missionId = GeneratedColumn<String>(
    'mission_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES missions (id)',
    ),
  );
  static const VerificationMeta _segmentIndexMeta = const VerificationMeta(
    'segmentIndex',
  );
  @override
  late final GeneratedColumn<int> segmentIndex = GeneratedColumn<int>(
    'segment_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _speedKmhMeta = const VerificationMeta(
    'speedKmh',
  );
  @override
  late final GeneratedColumn<double> speedKmh = GeneratedColumn<double>(
    'speed_kmh',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _attachedMeta = const VerificationMeta(
    'attached',
  );
  @override
  late final GeneratedColumn<bool> attached = GeneratedColumn<bool>(
    'attached',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("attached" IN (0, 1))',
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
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    missionId,
    segmentIndex,
    speedKmh,
    attached,
    createdAt,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'speed_measures';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeedMeasure> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
    }
    if (data.containsKey('segment_index')) {
      context.handle(
        _segmentIndexMeta,
        segmentIndex.isAcceptableOrUnknown(
          data['segment_index']!,
          _segmentIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_segmentIndexMeta);
    }
    if (data.containsKey('speed_kmh')) {
      context.handle(
        _speedKmhMeta,
        speedKmh.isAcceptableOrUnknown(data['speed_kmh']!, _speedKmhMeta),
      );
    } else if (isInserting) {
      context.missing(_speedKmhMeta);
    }
    if (data.containsKey('attached')) {
      context.handle(
        _attachedMeta,
        attached.isAcceptableOrUnknown(data['attached']!, _attachedMeta),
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
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeedMeasure map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeedMeasure(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      segmentIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}segment_index'],
      )!,
      speedKmh: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed_kmh'],
      )!,
      attached: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}attached'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $SpeedMeasuresTable createAlias(String alias) {
    return $SpeedMeasuresTable(attachedDatabase, alias);
  }
}

class SpeedMeasure extends DataClass implements Insertable<SpeedMeasure> {
  final int id;
  final String missionId;
  final int segmentIndex;
  final double speedKmh;
  final bool attached;
  final DateTime createdAt;
  final bool synced;
  const SpeedMeasure({
    required this.id,
    required this.missionId,
    required this.segmentIndex,
    required this.speedKmh,
    required this.attached,
    required this.createdAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mission_id'] = Variable<String>(missionId);
    map['segment_index'] = Variable<int>(segmentIndex);
    map['speed_kmh'] = Variable<double>(speedKmh);
    map['attached'] = Variable<bool>(attached);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  SpeedMeasuresCompanion toCompanion(bool nullToAbsent) {
    return SpeedMeasuresCompanion(
      id: Value(id),
      missionId: Value(missionId),
      segmentIndex: Value(segmentIndex),
      speedKmh: Value(speedKmh),
      attached: Value(attached),
      createdAt: Value(createdAt),
      synced: Value(synced),
    );
  }

  factory SpeedMeasure.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeedMeasure(
      id: serializer.fromJson<int>(json['id']),
      missionId: serializer.fromJson<String>(json['missionId']),
      segmentIndex: serializer.fromJson<int>(json['segmentIndex']),
      speedKmh: serializer.fromJson<double>(json['speedKmh']),
      attached: serializer.fromJson<bool>(json['attached']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'missionId': serializer.toJson<String>(missionId),
      'segmentIndex': serializer.toJson<int>(segmentIndex),
      'speedKmh': serializer.toJson<double>(speedKmh),
      'attached': serializer.toJson<bool>(attached),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  SpeedMeasure copyWith({
    int? id,
    String? missionId,
    int? segmentIndex,
    double? speedKmh,
    bool? attached,
    DateTime? createdAt,
    bool? synced,
  }) => SpeedMeasure(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    segmentIndex: segmentIndex ?? this.segmentIndex,
    speedKmh: speedKmh ?? this.speedKmh,
    attached: attached ?? this.attached,
    createdAt: createdAt ?? this.createdAt,
    synced: synced ?? this.synced,
  );
  SpeedMeasure copyWithCompanion(SpeedMeasuresCompanion data) {
    return SpeedMeasure(
      id: data.id.present ? data.id.value : this.id,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      segmentIndex: data.segmentIndex.present
          ? data.segmentIndex.value
          : this.segmentIndex,
      speedKmh: data.speedKmh.present ? data.speedKmh.value : this.speedKmh,
      attached: data.attached.present ? data.attached.value : this.attached,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeedMeasure(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('speedKmh: $speedKmh, ')
          ..write('attached: $attached, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    missionId,
    segmentIndex,
    speedKmh,
    attached,
    createdAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeedMeasure &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.segmentIndex == this.segmentIndex &&
          other.speedKmh == this.speedKmh &&
          other.attached == this.attached &&
          other.createdAt == this.createdAt &&
          other.synced == this.synced);
}

class SpeedMeasuresCompanion extends UpdateCompanion<SpeedMeasure> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<int> segmentIndex;
  final Value<double> speedKmh;
  final Value<bool> attached;
  final Value<DateTime> createdAt;
  final Value<bool> synced;
  const SpeedMeasuresCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.segmentIndex = const Value.absent(),
    this.speedKmh = const Value.absent(),
    this.attached = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.synced = const Value.absent(),
  });
  SpeedMeasuresCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    required int segmentIndex,
    required double speedKmh,
    this.attached = const Value.absent(),
    required DateTime createdAt,
    this.synced = const Value.absent(),
  }) : missionId = Value(missionId),
       segmentIndex = Value(segmentIndex),
       speedKmh = Value(speedKmh),
       createdAt = Value(createdAt);
  static Insertable<SpeedMeasure> custom({
    Expression<int>? id,
    Expression<String>? missionId,
    Expression<int>? segmentIndex,
    Expression<double>? speedKmh,
    Expression<bool>? attached,
    Expression<DateTime>? createdAt,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (segmentIndex != null) 'segment_index': segmentIndex,
      if (speedKmh != null) 'speed_kmh': speedKmh,
      if (attached != null) 'attached': attached,
      if (createdAt != null) 'created_at': createdAt,
      if (synced != null) 'synced': synced,
    });
  }

  SpeedMeasuresCompanion copyWith({
    Value<int>? id,
    Value<String>? missionId,
    Value<int>? segmentIndex,
    Value<double>? speedKmh,
    Value<bool>? attached,
    Value<DateTime>? createdAt,
    Value<bool>? synced,
  }) {
    return SpeedMeasuresCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      segmentIndex: segmentIndex ?? this.segmentIndex,
      speedKmh: speedKmh ?? this.speedKmh,
      attached: attached ?? this.attached,
      createdAt: createdAt ?? this.createdAt,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (segmentIndex.present) {
      map['segment_index'] = Variable<int>(segmentIndex.value);
    }
    if (speedKmh.present) {
      map['speed_kmh'] = Variable<double>(speedKmh.value);
    }
    if (attached.present) {
      map['attached'] = Variable<bool>(attached.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeedMeasuresCompanion(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('speedKmh: $speedKmh, ')
          ..write('attached: $attached, ')
          ..write('createdAt: $createdAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $GpsPointsTable extends GpsPoints
    with TableInfo<$GpsPointsTable, GpsPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GpsPointsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _missionIdMeta = const VerificationMeta(
    'missionId',
  );
  @override
  late final GeneratedColumn<String> missionId = GeneratedColumn<String>(
    'mission_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES missions (id)',
    ),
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
  static const VerificationMeta _pkMeta = const VerificationMeta('pk');
  @override
  late final GeneratedColumn<int> pk = GeneratedColumn<int>(
    'pk',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tsMeta = const VerificationMeta('ts');
  @override
  late final GeneratedColumn<DateTime> ts = GeneratedColumn<DateTime>(
    'ts',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedMeta = const VerificationMeta('synced');
  @override
  late final GeneratedColumn<bool> synced = GeneratedColumn<bool>(
    'synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    missionId,
    lat,
    lng,
    pk,
    ts,
    synced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gps_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<GpsPoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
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
    if (data.containsKey('pk')) {
      context.handle(_pkMeta, pk.isAcceptableOrUnknown(data['pk']!, _pkMeta));
    } else if (isInserting) {
      context.missing(_pkMeta);
    }
    if (data.containsKey('ts')) {
      context.handle(_tsMeta, ts.isAcceptableOrUnknown(data['ts']!, _tsMeta));
    } else if (isInserting) {
      context.missing(_tsMeta);
    }
    if (data.containsKey('synced')) {
      context.handle(
        _syncedMeta,
        synced.isAcceptableOrUnknown(data['synced']!, _syncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GpsPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GpsPoint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
      pk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pk'],
      )!,
      ts: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ts'],
      )!,
      synced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}synced'],
      )!,
    );
  }

  @override
  $GpsPointsTable createAlias(String alias) {
    return $GpsPointsTable(attachedDatabase, alias);
  }
}

class GpsPoint extends DataClass implements Insertable<GpsPoint> {
  final int id;
  final String missionId;
  final double lat;
  final double lng;
  final int pk;
  final DateTime ts;
  final bool synced;
  const GpsPoint({
    required this.id,
    required this.missionId,
    required this.lat,
    required this.lng,
    required this.pk,
    required this.ts,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mission_id'] = Variable<String>(missionId);
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    map['pk'] = Variable<int>(pk);
    map['ts'] = Variable<DateTime>(ts);
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  GpsPointsCompanion toCompanion(bool nullToAbsent) {
    return GpsPointsCompanion(
      id: Value(id),
      missionId: Value(missionId),
      lat: Value(lat),
      lng: Value(lng),
      pk: Value(pk),
      ts: Value(ts),
      synced: Value(synced),
    );
  }

  factory GpsPoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GpsPoint(
      id: serializer.fromJson<int>(json['id']),
      missionId: serializer.fromJson<String>(json['missionId']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      pk: serializer.fromJson<int>(json['pk']),
      ts: serializer.fromJson<DateTime>(json['ts']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'missionId': serializer.toJson<String>(missionId),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'pk': serializer.toJson<int>(pk),
      'ts': serializer.toJson<DateTime>(ts),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  GpsPoint copyWith({
    int? id,
    String? missionId,
    double? lat,
    double? lng,
    int? pk,
    DateTime? ts,
    bool? synced,
  }) => GpsPoint(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    pk: pk ?? this.pk,
    ts: ts ?? this.ts,
    synced: synced ?? this.synced,
  );
  GpsPoint copyWithCompanion(GpsPointsCompanion data) {
    return GpsPoint(
      id: data.id.present ? data.id.value : this.id,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      pk: data.pk.present ? data.pk.value : this.pk,
      ts: data.ts.present ? data.ts.value : this.ts,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GpsPoint(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('pk: $pk, ')
          ..write('ts: $ts, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, missionId, lat, lng, pk, ts, synced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GpsPoint &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.pk == this.pk &&
          other.ts == this.ts &&
          other.synced == this.synced);
}

class GpsPointsCompanion extends UpdateCompanion<GpsPoint> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<double> lat;
  final Value<double> lng;
  final Value<int> pk;
  final Value<DateTime> ts;
  final Value<bool> synced;
  const GpsPointsCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.pk = const Value.absent(),
    this.ts = const Value.absent(),
    this.synced = const Value.absent(),
  });
  GpsPointsCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    required double lat,
    required double lng,
    required int pk,
    required DateTime ts,
    this.synced = const Value.absent(),
  }) : missionId = Value(missionId),
       lat = Value(lat),
       lng = Value(lng),
       pk = Value(pk),
       ts = Value(ts);
  static Insertable<GpsPoint> custom({
    Expression<int>? id,
    Expression<String>? missionId,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<int>? pk,
    Expression<DateTime>? ts,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (pk != null) 'pk': pk,
      if (ts != null) 'ts': ts,
      if (synced != null) 'synced': synced,
    });
  }

  GpsPointsCompanion copyWith({
    Value<int>? id,
    Value<String>? missionId,
    Value<double>? lat,
    Value<double>? lng,
    Value<int>? pk,
    Value<DateTime>? ts,
    Value<bool>? synced,
  }) {
    return GpsPointsCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      pk: pk ?? this.pk,
      ts: ts ?? this.ts,
      synced: synced ?? this.synced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (pk.present) {
      map['pk'] = Variable<int>(pk.value);
    }
    if (ts.present) {
      map['ts'] = Variable<DateTime>(ts.value);
    }
    if (synced.present) {
      map['synced'] = Variable<bool>(synced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GpsPointsCompanion(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('pk: $pk, ')
          ..write('ts: $ts, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }
}

class $SyncItemsTable extends SyncItems
    with TableInfo<$SyncItemsTable, SyncItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _missionIdMeta = const VerificationMeta(
    'missionId',
  );
  @override
  late final GeneratedColumn<String> missionId = GeneratedColumn<String>(
    'mission_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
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
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _filePathMeta = const VerificationMeta(
    'filePath',
  );
  @override
  late final GeneratedColumn<String> filePath = GeneratedColumn<String>(
    'file_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalBytesMeta = const VerificationMeta(
    'totalBytes',
  );
  @override
  late final GeneratedColumn<int> totalBytes = GeneratedColumn<int>(
    'total_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sentBytesMeta = const VerificationMeta(
    'sentBytes',
  );
  @override
  late final GeneratedColumn<int> sentBytes = GeneratedColumn<int>(
    'sent_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    missionId,
    kind,
    detail,
    filePath,
    totalBytes,
    sentBytes,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    if (data.containsKey('file_path')) {
      context.handle(
        _filePathMeta,
        filePath.isAcceptableOrUnknown(data['file_path']!, _filePathMeta),
      );
    }
    if (data.containsKey('total_bytes')) {
      context.handle(
        _totalBytesMeta,
        totalBytes.isAcceptableOrUnknown(data['total_bytes']!, _totalBytesMeta),
      );
    } else if (isInserting) {
      context.missing(_totalBytesMeta);
    }
    if (data.containsKey('sent_bytes')) {
      context.handle(
        _sentBytesMeta,
        sentBytes.isAcceptableOrUnknown(data['sent_bytes']!, _sentBytesMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      )!,
      filePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_path'],
      ),
      totalBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_bytes'],
      )!,
      sentBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sent_bytes'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $SyncItemsTable createAlias(String alias) {
    return $SyncItemsTable(attachedDatabase, alias);
  }
}

class SyncItem extends DataClass implements Insertable<SyncItem> {
  final int id;
  final String missionId;
  final String kind;
  final String detail;
  final String? filePath;
  final int totalBytes;
  final int sentBytes;
  final String status;
  const SyncItem({
    required this.id,
    required this.missionId,
    required this.kind,
    required this.detail,
    this.filePath,
    required this.totalBytes,
    required this.sentBytes,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mission_id'] = Variable<String>(missionId);
    map['kind'] = Variable<String>(kind);
    map['detail'] = Variable<String>(detail);
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    map['total_bytes'] = Variable<int>(totalBytes);
    map['sent_bytes'] = Variable<int>(sentBytes);
    map['status'] = Variable<String>(status);
    return map;
  }

  SyncItemsCompanion toCompanion(bool nullToAbsent) {
    return SyncItemsCompanion(
      id: Value(id),
      missionId: Value(missionId),
      kind: Value(kind),
      detail: Value(detail),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
      totalBytes: Value(totalBytes),
      sentBytes: Value(sentBytes),
      status: Value(status),
    );
  }

  factory SyncItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncItem(
      id: serializer.fromJson<int>(json['id']),
      missionId: serializer.fromJson<String>(json['missionId']),
      kind: serializer.fromJson<String>(json['kind']),
      detail: serializer.fromJson<String>(json['detail']),
      filePath: serializer.fromJson<String?>(json['filePath']),
      totalBytes: serializer.fromJson<int>(json['totalBytes']),
      sentBytes: serializer.fromJson<int>(json['sentBytes']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'missionId': serializer.toJson<String>(missionId),
      'kind': serializer.toJson<String>(kind),
      'detail': serializer.toJson<String>(detail),
      'filePath': serializer.toJson<String?>(filePath),
      'totalBytes': serializer.toJson<int>(totalBytes),
      'sentBytes': serializer.toJson<int>(sentBytes),
      'status': serializer.toJson<String>(status),
    };
  }

  SyncItem copyWith({
    int? id,
    String? missionId,
    String? kind,
    String? detail,
    Value<String?> filePath = const Value.absent(),
    int? totalBytes,
    int? sentBytes,
    String? status,
  }) => SyncItem(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    kind: kind ?? this.kind,
    detail: detail ?? this.detail,
    filePath: filePath.present ? filePath.value : this.filePath,
    totalBytes: totalBytes ?? this.totalBytes,
    sentBytes: sentBytes ?? this.sentBytes,
    status: status ?? this.status,
  );
  SyncItem copyWithCompanion(SyncItemsCompanion data) {
    return SyncItem(
      id: data.id.present ? data.id.value : this.id,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      kind: data.kind.present ? data.kind.value : this.kind,
      detail: data.detail.present ? data.detail.value : this.detail,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      totalBytes: data.totalBytes.present
          ? data.totalBytes.value
          : this.totalBytes,
      sentBytes: data.sentBytes.present ? data.sentBytes.value : this.sentBytes,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncItem(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('kind: $kind, ')
          ..write('detail: $detail, ')
          ..write('filePath: $filePath, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('sentBytes: $sentBytes, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    missionId,
    kind,
    detail,
    filePath,
    totalBytes,
    sentBytes,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncItem &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.kind == this.kind &&
          other.detail == this.detail &&
          other.filePath == this.filePath &&
          other.totalBytes == this.totalBytes &&
          other.sentBytes == this.sentBytes &&
          other.status == this.status);
}

class SyncItemsCompanion extends UpdateCompanion<SyncItem> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<String> kind;
  final Value<String> detail;
  final Value<String?> filePath;
  final Value<int> totalBytes;
  final Value<int> sentBytes;
  final Value<String> status;
  const SyncItemsCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.kind = const Value.absent(),
    this.detail = const Value.absent(),
    this.filePath = const Value.absent(),
    this.totalBytes = const Value.absent(),
    this.sentBytes = const Value.absent(),
    this.status = const Value.absent(),
  });
  SyncItemsCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    required String kind,
    this.detail = const Value.absent(),
    this.filePath = const Value.absent(),
    required int totalBytes,
    this.sentBytes = const Value.absent(),
    this.status = const Value.absent(),
  }) : missionId = Value(missionId),
       kind = Value(kind),
       totalBytes = Value(totalBytes);
  static Insertable<SyncItem> custom({
    Expression<int>? id,
    Expression<String>? missionId,
    Expression<String>? kind,
    Expression<String>? detail,
    Expression<String>? filePath,
    Expression<int>? totalBytes,
    Expression<int>? sentBytes,
    Expression<String>? status,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (kind != null) 'kind': kind,
      if (detail != null) 'detail': detail,
      if (filePath != null) 'file_path': filePath,
      if (totalBytes != null) 'total_bytes': totalBytes,
      if (sentBytes != null) 'sent_bytes': sentBytes,
      if (status != null) 'status': status,
    });
  }

  SyncItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? missionId,
    Value<String>? kind,
    Value<String>? detail,
    Value<String?>? filePath,
    Value<int>? totalBytes,
    Value<int>? sentBytes,
    Value<String>? status,
  }) {
    return SyncItemsCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      kind: kind ?? this.kind,
      detail: detail ?? this.detail,
      filePath: filePath ?? this.filePath,
      totalBytes: totalBytes ?? this.totalBytes,
      sentBytes: sentBytes ?? this.sentBytes,
      status: status ?? this.status,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (filePath.present) {
      map['file_path'] = Variable<String>(filePath.value);
    }
    if (totalBytes.present) {
      map['total_bytes'] = Variable<int>(totalBytes.value);
    }
    if (sentBytes.present) {
      map['sent_bytes'] = Variable<int>(sentBytes.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncItemsCompanion(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('kind: $kind, ')
          ..write('detail: $detail, ')
          ..write('filePath: $filePath, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('sentBytes: $sentBytes, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }
}

class $WorkProofsTable extends WorkProofs
    with TableInfo<$WorkProofsTable, WorkProof> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkProofsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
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
  static const VerificationMeta _locationMeta = const VerificationMeta(
    'location',
  );
  @override
  late final GeneratedColumn<String> location = GeneratedColumn<String>(
    'location',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requiredJsonMeta = const VerificationMeta(
    'requiredJson',
  );
  @override
  late final GeneratedColumn<String> requiredJson = GeneratedColumn<String>(
    'required_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _checklistJsonMeta = const VerificationMeta(
    'checklistJson',
  );
  @override
  late final GeneratedColumn<String> checklistJson = GeneratedColumn<String>(
    'checklist_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _afterPhotoPathMeta = const VerificationMeta(
    'afterPhotoPath',
  );
  @override
  late final GeneratedColumn<String> afterPhotoPath = GeneratedColumn<String>(
    'after_photo_path',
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
    defaultValue: const Constant('toVerify'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    location,
    requiredJson,
    checklistJson,
    afterPhotoPath,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'work_proofs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkProof> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('location')) {
      context.handle(
        _locationMeta,
        location.isAcceptableOrUnknown(data['location']!, _locationMeta),
      );
    } else if (isInserting) {
      context.missing(_locationMeta);
    }
    if (data.containsKey('required_json')) {
      context.handle(
        _requiredJsonMeta,
        requiredJson.isAcceptableOrUnknown(
          data['required_json']!,
          _requiredJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_requiredJsonMeta);
    }
    if (data.containsKey('checklist_json')) {
      context.handle(
        _checklistJsonMeta,
        checklistJson.isAcceptableOrUnknown(
          data['checklist_json']!,
          _checklistJsonMeta,
        ),
      );
    }
    if (data.containsKey('after_photo_path')) {
      context.handle(
        _afterPhotoPathMeta,
        afterPhotoPath.isAcceptableOrUnknown(
          data['after_photo_path']!,
          _afterPhotoPathMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkProof map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkProof(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      location: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}location'],
      )!,
      requiredJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}required_json'],
      )!,
      checklistJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checklist_json'],
      )!,
      afterPhotoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}after_photo_path'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $WorkProofsTable createAlias(String alias) {
    return $WorkProofsTable(attachedDatabase, alias);
  }
}

class WorkProof extends DataClass implements Insertable<WorkProof> {
  final String id;
  final String title;
  final String location;
  final String requiredJson;
  final String checklistJson;
  final String? afterPhotoPath;
  final String status;
  const WorkProof({
    required this.id,
    required this.title,
    required this.location,
    required this.requiredJson,
    required this.checklistJson,
    this.afterPhotoPath,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['location'] = Variable<String>(location);
    map['required_json'] = Variable<String>(requiredJson);
    map['checklist_json'] = Variable<String>(checklistJson);
    if (!nullToAbsent || afterPhotoPath != null) {
      map['after_photo_path'] = Variable<String>(afterPhotoPath);
    }
    map['status'] = Variable<String>(status);
    return map;
  }

  WorkProofsCompanion toCompanion(bool nullToAbsent) {
    return WorkProofsCompanion(
      id: Value(id),
      title: Value(title),
      location: Value(location),
      requiredJson: Value(requiredJson),
      checklistJson: Value(checklistJson),
      afterPhotoPath: afterPhotoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(afterPhotoPath),
      status: Value(status),
    );
  }

  factory WorkProof.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkProof(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      location: serializer.fromJson<String>(json['location']),
      requiredJson: serializer.fromJson<String>(json['requiredJson']),
      checklistJson: serializer.fromJson<String>(json['checklistJson']),
      afterPhotoPath: serializer.fromJson<String?>(json['afterPhotoPath']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'location': serializer.toJson<String>(location),
      'requiredJson': serializer.toJson<String>(requiredJson),
      'checklistJson': serializer.toJson<String>(checklistJson),
      'afterPhotoPath': serializer.toJson<String?>(afterPhotoPath),
      'status': serializer.toJson<String>(status),
    };
  }

  WorkProof copyWith({
    String? id,
    String? title,
    String? location,
    String? requiredJson,
    String? checklistJson,
    Value<String?> afterPhotoPath = const Value.absent(),
    String? status,
  }) => WorkProof(
    id: id ?? this.id,
    title: title ?? this.title,
    location: location ?? this.location,
    requiredJson: requiredJson ?? this.requiredJson,
    checklistJson: checklistJson ?? this.checklistJson,
    afterPhotoPath: afterPhotoPath.present
        ? afterPhotoPath.value
        : this.afterPhotoPath,
    status: status ?? this.status,
  );
  WorkProof copyWithCompanion(WorkProofsCompanion data) {
    return WorkProof(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      location: data.location.present ? data.location.value : this.location,
      requiredJson: data.requiredJson.present
          ? data.requiredJson.value
          : this.requiredJson,
      checklistJson: data.checklistJson.present
          ? data.checklistJson.value
          : this.checklistJson,
      afterPhotoPath: data.afterPhotoPath.present
          ? data.afterPhotoPath.value
          : this.afterPhotoPath,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkProof(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('location: $location, ')
          ..write('requiredJson: $requiredJson, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('afterPhotoPath: $afterPhotoPath, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    location,
    requiredJson,
    checklistJson,
    afterPhotoPath,
    status,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkProof &&
          other.id == this.id &&
          other.title == this.title &&
          other.location == this.location &&
          other.requiredJson == this.requiredJson &&
          other.checklistJson == this.checklistJson &&
          other.afterPhotoPath == this.afterPhotoPath &&
          other.status == this.status);
}

class WorkProofsCompanion extends UpdateCompanion<WorkProof> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> location;
  final Value<String> requiredJson;
  final Value<String> checklistJson;
  final Value<String?> afterPhotoPath;
  final Value<String> status;
  final Value<int> rowid;
  const WorkProofsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.location = const Value.absent(),
    this.requiredJson = const Value.absent(),
    this.checklistJson = const Value.absent(),
    this.afterPhotoPath = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkProofsCompanion.insert({
    required String id,
    required String title,
    required String location,
    required String requiredJson,
    this.checklistJson = const Value.absent(),
    this.afterPhotoPath = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       location = Value(location),
       requiredJson = Value(requiredJson);
  static Insertable<WorkProof> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? location,
    Expression<String>? requiredJson,
    Expression<String>? checklistJson,
    Expression<String>? afterPhotoPath,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (location != null) 'location': location,
      if (requiredJson != null) 'required_json': requiredJson,
      if (checklistJson != null) 'checklist_json': checklistJson,
      if (afterPhotoPath != null) 'after_photo_path': afterPhotoPath,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkProofsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? location,
    Value<String>? requiredJson,
    Value<String>? checklistJson,
    Value<String?>? afterPhotoPath,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return WorkProofsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      location: location ?? this.location,
      requiredJson: requiredJson ?? this.requiredJson,
      checklistJson: checklistJson ?? this.checklistJson,
      afterPhotoPath: afterPhotoPath ?? this.afterPhotoPath,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (location.present) {
      map['location'] = Variable<String>(location.value);
    }
    if (requiredJson.present) {
      map['required_json'] = Variable<String>(requiredJson.value);
    }
    if (checklistJson.present) {
      map['checklist_json'] = Variable<String>(checklistJson.value);
    }
    if (afterPhotoPath.present) {
      map['after_photo_path'] = Variable<String>(afterPhotoPath.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkProofsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('location: $location, ')
          ..write('requiredJson: $requiredJson, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('afterPhotoPath: $afterPhotoPath, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $AgentsTable agents = $AgentsTable(this);
  late final $MissionsTable missions = $MissionsTable(this);
  late final $AnomaliesTable anomalies = $AnomaliesTable(this);
  late final $DetectionsTable detections = $DetectionsTable(this);
  late final $SpeedMeasuresTable speedMeasures = $SpeedMeasuresTable(this);
  late final $GpsPointsTable gpsPoints = $GpsPointsTable(this);
  late final $SyncItemsTable syncItems = $SyncItemsTable(this);
  late final $WorkProofsTable workProofs = $WorkProofsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    agents,
    missions,
    anomalies,
    detections,
    speedMeasures,
    gpsPoints,
    syncItems,
    workProofs,
  ];
}

typedef $$AgentsTableCreateCompanionBuilder = AgentsCompanion Function({
  required String badge,
  required String fullName,
  required String pinHash,
  required String salt,
  Value<int> rowid,
});
typedef $$AgentsTableUpdateCompanionBuilder = AgentsCompanion Function({
  Value<String> badge,
  Value<String> fullName,
  Value<String> pinHash,
  Value<String> salt,
  Value<int> rowid,
});

class $$AgentsTableFilterComposer
    extends Composer<_$AppDatabase, $AgentsTable> {
  $$AgentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get badge => $composableBuilder(
    column: $table.badge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AgentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AgentsTable> {
  $$AgentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get badge => $composableBuilder(
    column: $table.badge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get salt => $composableBuilder(
    column: $table.salt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AgentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AgentsTable> {
  $$AgentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get badge =>
      $composableBuilder(column: $table.badge, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get salt =>
      $composableBuilder(column: $table.salt, builder: (column) => column);
}

class $$AgentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AgentsTable,
          Agent,
          $$AgentsTableFilterComposer,
          $$AgentsTableOrderingComposer,
          $$AgentsTableAnnotationComposer,
          $$AgentsTableCreateCompanionBuilder,
          $$AgentsTableUpdateCompanionBuilder,
          (Agent, BaseReferences<_$AppDatabase, $AgentsTable, Agent>),
          Agent,
          PrefetchHooks Function()
        > {
  $$AgentsTableTableManager(_$AppDatabase db, $AgentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AgentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AgentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AgentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> badge = const Value.absent(),
                Value<String> fullName = const Value.absent(),
                Value<String> pinHash = const Value.absent(),
                Value<String> salt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AgentsCompanion(
                badge: badge,
                fullName: fullName,
                pinHash: pinHash,
                salt: salt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String badge,
                required String fullName,
                required String pinHash,
                required String salt,
                Value<int> rowid = const Value.absent(),
              }) => AgentsCompanion.insert(
                badge: badge,
                fullName: fullName,
                pinHash: pinHash,
                salt: salt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AgentsTable, Agent>(table),
                  BaseReferences<_$AppDatabase, $AgentsTable, Agent>(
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

typedef $$AgentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AgentsTable,
      Agent,
      $$AgentsTableFilterComposer,
      $$AgentsTableOrderingComposer,
      $$AgentsTableAnnotationComposer,
      $$AgentsTableCreateCompanionBuilder,
      $$AgentsTableUpdateCompanionBuilder,
      (Agent, BaseReferences<_$AppDatabase, $AgentsTable, Agent>),
      Agent,
      PrefetchHooks Function()
    >;
typedef $$MissionsTableCreateCompanionBuilder = MissionsCompanion Function({
  required String id,
  required String route,
  required String label,
  required int fromPk,
  required int toPk,
  required double startLat,
  required double startLng,
  required double endLat,
  required double endLng,
  required int totalSegments,
  Value<int> doneSegments,
  Value<int> speedLimit,
  Value<String> status,
  Value<bool> offlineReady,
  required String date,
  Value<int> rowid,
});
typedef $$MissionsTableUpdateCompanionBuilder = MissionsCompanion Function({
  Value<String> id,
  Value<String> route,
  Value<String> label,
  Value<int> fromPk,
  Value<int> toPk,
  Value<double> startLat,
  Value<double> startLng,
  Value<double> endLat,
  Value<double> endLng,
  Value<int> totalSegments,
  Value<int> doneSegments,
  Value<int> speedLimit,
  Value<String> status,
  Value<bool> offlineReady,
  Value<String> date,
  Value<int> rowid,
});

final class $$MissionsTableReferences
    extends BaseReferences<_$AppDatabase, $MissionsTable, Mission> {
  $$MissionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AnomaliesTable, List<Anomaly>>
  _anomaliesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anomalies,
    aliasName: 'missions__id__anomalies__mission_id',
  );

  $$AnomaliesTableProcessedTableManager get anomaliesRefs {
    final manager = $$AnomaliesTableTableManager(
      $_db,
      $_db.anomalies,
    ).filter((f) => f.missionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_anomaliesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DetectionsTable, List<Detection>>
  _detectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.detections,
    aliasName: 'missions__id__detections__mission_id',
  );

  $$DetectionsTableProcessedTableManager get detectionsRefs {
    final manager = $$DetectionsTableTableManager(
      $_db,
      $_db.detections,
    ).filter((f) => f.missionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_detectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SpeedMeasuresTable, List<SpeedMeasure>>
  _speedMeasuresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.speedMeasures,
    aliasName: 'missions__id__speed_measures__mission_id',
  );

  $$SpeedMeasuresTableProcessedTableManager get speedMeasuresRefs {
    final manager = $$SpeedMeasuresTableTableManager(
      $_db,
      $_db.speedMeasures,
    ).filter((f) => f.missionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_speedMeasuresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GpsPointsTable, List<GpsPoint>>
  _gpsPointsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.gpsPoints,
    aliasName: 'missions__id__gps_points__mission_id',
  );

  $$GpsPointsTableProcessedTableManager get gpsPointsRefs {
    final manager = $$GpsPointsTableTableManager(
      $_db,
      $_db.gpsPoints,
    ).filter((f) => f.missionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_gpsPointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MissionsTableFilterComposer
    extends Composer<_$AppDatabase, $MissionsTable> {
  $$MissionsTableFilterComposer({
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

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fromPk => $composableBuilder(
    column: $table.fromPk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get toPk => $composableBuilder(
    column: $table.toPk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startLat => $composableBuilder(
    column: $table.startLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get startLng => $composableBuilder(
    column: $table.startLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get endLat => $composableBuilder(
    column: $table.endLat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get endLng => $composableBuilder(
    column: $table.endLng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalSegments => $composableBuilder(
    column: $table.totalSegments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doneSegments => $composableBuilder(
    column: $table.doneSegments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get speedLimit => $composableBuilder(
    column: $table.speedLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get offlineReady => $composableBuilder(
    column: $table.offlineReady,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> anomaliesRefs(
    Expression<bool> Function($$AnomaliesTableFilterComposer f) f,
  ) {
    final $$AnomaliesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalies,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnomaliesTableFilterComposer(
            $db: $db,
            $table: $db.anomalies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> detectionsRefs(
    Expression<bool> Function($$DetectionsTableFilterComposer f) f,
  ) {
    final $$DetectionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.detections,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DetectionsTableFilterComposer(
            $db: $db,
            $table: $db.detections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> speedMeasuresRefs(
    Expression<bool> Function($$SpeedMeasuresTableFilterComposer f) f,
  ) {
    final $$SpeedMeasuresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedMeasures,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedMeasuresTableFilterComposer(
            $db: $db,
            $table: $db.speedMeasures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> gpsPointsRefs(
    Expression<bool> Function($$GpsPointsTableFilterComposer f) f,
  ) {
    final $$GpsPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gpsPoints,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GpsPointsTableFilterComposer(
            $db: $db,
            $table: $db.gpsPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MissionsTableOrderingComposer
    extends Composer<_$AppDatabase, $MissionsTable> {
  $$MissionsTableOrderingComposer({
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

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fromPk => $composableBuilder(
    column: $table.fromPk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get toPk => $composableBuilder(
    column: $table.toPk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startLat => $composableBuilder(
    column: $table.startLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get startLng => $composableBuilder(
    column: $table.startLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get endLat => $composableBuilder(
    column: $table.endLat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get endLng => $composableBuilder(
    column: $table.endLng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalSegments => $composableBuilder(
    column: $table.totalSegments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doneSegments => $composableBuilder(
    column: $table.doneSegments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get speedLimit => $composableBuilder(
    column: $table.speedLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get offlineReady => $composableBuilder(
    column: $table.offlineReady,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MissionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MissionsTable> {
  $$MissionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get fromPk =>
      $composableBuilder(column: $table.fromPk, builder: (column) => column);

  GeneratedColumn<int> get toPk =>
      $composableBuilder(column: $table.toPk, builder: (column) => column);

  GeneratedColumn<double> get startLat =>
      $composableBuilder(column: $table.startLat, builder: (column) => column);

  GeneratedColumn<double> get startLng =>
      $composableBuilder(column: $table.startLng, builder: (column) => column);

  GeneratedColumn<double> get endLat =>
      $composableBuilder(column: $table.endLat, builder: (column) => column);

  GeneratedColumn<double> get endLng =>
      $composableBuilder(column: $table.endLng, builder: (column) => column);

  GeneratedColumn<int> get totalSegments => $composableBuilder(
    column: $table.totalSegments,
    builder: (column) => column,
  );

  GeneratedColumn<int> get doneSegments => $composableBuilder(
    column: $table.doneSegments,
    builder: (column) => column,
  );

  GeneratedColumn<int> get speedLimit => $composableBuilder(
    column: $table.speedLimit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get offlineReady => $composableBuilder(
    column: $table.offlineReady,
    builder: (column) => column,
  );

  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  Expression<T> anomaliesRefs<T extends Object>(
    Expression<T> Function($$AnomaliesTableAnnotationComposer a) f,
  ) {
    final $$AnomaliesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalies,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnomaliesTableAnnotationComposer(
            $db: $db,
            $table: $db.anomalies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> detectionsRefs<T extends Object>(
    Expression<T> Function($$DetectionsTableAnnotationComposer a) f,
  ) {
    final $$DetectionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.detections,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DetectionsTableAnnotationComposer(
            $db: $db,
            $table: $db.detections,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> speedMeasuresRefs<T extends Object>(
    Expression<T> Function($$SpeedMeasuresTableAnnotationComposer a) f,
  ) {
    final $$SpeedMeasuresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedMeasures,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedMeasuresTableAnnotationComposer(
            $db: $db,
            $table: $db.speedMeasures,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> gpsPointsRefs<T extends Object>(
    Expression<T> Function($$GpsPointsTableAnnotationComposer a) f,
  ) {
    final $$GpsPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.gpsPoints,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GpsPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.gpsPoints,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MissionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MissionsTable,
          Mission,
          $$MissionsTableFilterComposer,
          $$MissionsTableOrderingComposer,
          $$MissionsTableAnnotationComposer,
          $$MissionsTableCreateCompanionBuilder,
          $$MissionsTableUpdateCompanionBuilder,
          (Mission, $$MissionsTableReferences),
          Mission,
          PrefetchHooks Function({
            bool anomaliesRefs,
            bool detectionsRefs,
            bool speedMeasuresRefs,
            bool gpsPointsRefs,
          })
        > {
  $$MissionsTableTableManager(_$AppDatabase db, $MissionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MissionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MissionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MissionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> route = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> fromPk = const Value.absent(),
                Value<int> toPk = const Value.absent(),
                Value<double> startLat = const Value.absent(),
                Value<double> startLng = const Value.absent(),
                Value<double> endLat = const Value.absent(),
                Value<double> endLng = const Value.absent(),
                Value<int> totalSegments = const Value.absent(),
                Value<int> doneSegments = const Value.absent(),
                Value<int> speedLimit = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> offlineReady = const Value.absent(),
                Value<String> date = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MissionsCompanion(
                id: id,
                route: route,
                label: label,
                fromPk: fromPk,
                toPk: toPk,
                startLat: startLat,
                startLng: startLng,
                endLat: endLat,
                endLng: endLng,
                totalSegments: totalSegments,
                doneSegments: doneSegments,
                speedLimit: speedLimit,
                status: status,
                offlineReady: offlineReady,
                date: date,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String route,
                required String label,
                required int fromPk,
                required int toPk,
                required double startLat,
                required double startLng,
                required double endLat,
                required double endLng,
                required int totalSegments,
                Value<int> doneSegments = const Value.absent(),
                Value<int> speedLimit = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> offlineReady = const Value.absent(),
                required String date,
                Value<int> rowid = const Value.absent(),
              }) => MissionsCompanion.insert(
                id: id,
                route: route,
                label: label,
                fromPk: fromPk,
                toPk: toPk,
                startLat: startLat,
                startLng: startLng,
                endLat: endLat,
                endLng: endLng,
                totalSegments: totalSegments,
                doneSegments: doneSegments,
                speedLimit: speedLimit,
                status: status,
                offlineReady: offlineReady,
                date: date,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MissionsTable, Mission>(table),
                  $$MissionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                anomaliesRefs = false,
                detectionsRefs = false,
                speedMeasuresRefs = false,
                gpsPointsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anomaliesRefs) db.anomalies,
                    if (detectionsRefs) db.detections,
                    if (speedMeasuresRefs) db.speedMeasures,
                    if (gpsPointsRefs) db.gpsPoints,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anomaliesRefs)
                        await $_getPrefetchedDataByColumns<
                          Mission,
                          $MissionsTable,
                          Anomaly,
                          $AnomaliesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MissionsTableReferences
                              ._anomaliesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).anomaliesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mission_id',
                          typedResults: items,
                        ),
                      if (detectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mission,
                          $MissionsTable,
                          Detection,
                          $DetectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MissionsTableReferences
                              ._detectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).detectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mission_id',
                          typedResults: items,
                        ),
                      if (speedMeasuresRefs)
                        await $_getPrefetchedDataByColumns<
                          Mission,
                          $MissionsTable,
                          SpeedMeasure,
                          $SpeedMeasuresTable
                        >(
                          currentTable: table,
                          referencedTable: $$MissionsTableReferences
                              ._speedMeasuresRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).speedMeasuresRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mission_id',
                          typedResults: items,
                        ),
                      if (gpsPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mission,
                          $MissionsTable,
                          GpsPoint,
                          $GpsPointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MissionsTableReferences
                              ._gpsPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).gpsPointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mission_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MissionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MissionsTable,
      Mission,
      $$MissionsTableFilterComposer,
      $$MissionsTableOrderingComposer,
      $$MissionsTableAnnotationComposer,
      $$MissionsTableCreateCompanionBuilder,
      $$MissionsTableUpdateCompanionBuilder,
      (Mission, $$MissionsTableReferences),
      Mission,
      PrefetchHooks Function({
        bool anomaliesRefs,
        bool detectionsRefs,
        bool speedMeasuresRefs,
        bool gpsPointsRefs,
      })
    >;
typedef $$AnomaliesTableCreateCompanionBuilder = AnomaliesCompanion Function({
  Value<int> id,
  required String missionId,
  required int segmentIndex,
  required int pk,
  required String type,
  Value<String> side,
  Value<String> severity,
  Value<String> comment,
  Value<String> photosJson,
  required String source,
  required String validatedBy,
  required DateTime createdAt,
  Value<bool> synced,
});
typedef $$AnomaliesTableUpdateCompanionBuilder = AnomaliesCompanion Function({
  Value<int> id,
  Value<String> missionId,
  Value<int> segmentIndex,
  Value<int> pk,
  Value<String> type,
  Value<String> side,
  Value<String> severity,
  Value<String> comment,
  Value<String> photosJson,
  Value<String> source,
  Value<String> validatedBy,
  Value<DateTime> createdAt,
  Value<bool> synced,
});

final class $$AnomaliesTableReferences
    extends BaseReferences<_$AppDatabase, $AnomaliesTable, Anomaly> {
  $$AnomaliesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MissionsTable _missionIdTable(_$AppDatabase db) =>
      db.missions.createAlias('anomalies__mission_id__missions__id');

  $$MissionsTableProcessedTableManager get missionId {
    final $_column = $_itemColumn<String>('mission_id')!;

    final manager = $$MissionsTableTableManager(
      $_db,
      $_db.missions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_missionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnomaliesTableFilterComposer
    extends Composer<_$AppDatabase, $AnomaliesTable> {
  $$AnomaliesTableFilterComposer({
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

  ColumnFilters<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photosJson => $composableBuilder(
    column: $table.photosJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get validatedBy => $composableBuilder(
    column: $table.validatedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  $$MissionsTableFilterComposer get missionId {
    final $$MissionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableFilterComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnomaliesTableOrderingComposer
    extends Composer<_$AppDatabase, $AnomaliesTable> {
  $$AnomaliesTableOrderingComposer({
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

  ColumnOrderings<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get severity => $composableBuilder(
    column: $table.severity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photosJson => $composableBuilder(
    column: $table.photosJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get validatedBy => $composableBuilder(
    column: $table.validatedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  $$MissionsTableOrderingComposer get missionId {
    final $$MissionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableOrderingComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnomaliesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnomaliesTable> {
  $$AnomaliesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pk =>
      $composableBuilder(column: $table.pk, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<String> get severity =>
      $composableBuilder(column: $table.severity, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);

  GeneratedColumn<String> get photosJson => $composableBuilder(
    column: $table.photosJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get validatedBy => $composableBuilder(
    column: $table.validatedBy,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  $$MissionsTableAnnotationComposer get missionId {
    final $$MissionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableAnnotationComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnomaliesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnomaliesTable,
          Anomaly,
          $$AnomaliesTableFilterComposer,
          $$AnomaliesTableOrderingComposer,
          $$AnomaliesTableAnnotationComposer,
          $$AnomaliesTableCreateCompanionBuilder,
          $$AnomaliesTableUpdateCompanionBuilder,
          (Anomaly, $$AnomaliesTableReferences),
          Anomaly,
          PrefetchHooks Function({bool missionId})
        > {
  $$AnomaliesTableTableManager(_$AppDatabase db, $AnomaliesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnomaliesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnomaliesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnomaliesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<int> segmentIndex = const Value.absent(),
                Value<int> pk = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> side = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String> comment = const Value.absent(),
                Value<String> photosJson = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<String> validatedBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => AnomaliesCompanion(
                id: id,
                missionId: missionId,
                segmentIndex: segmentIndex,
                pk: pk,
                type: type,
                side: side,
                severity: severity,
                comment: comment,
                photosJson: photosJson,
                source: source,
                validatedBy: validatedBy,
                createdAt: createdAt,
                synced: synced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String missionId,
                required int segmentIndex,
                required int pk,
                required String type,
                Value<String> side = const Value.absent(),
                Value<String> severity = const Value.absent(),
                Value<String> comment = const Value.absent(),
                Value<String> photosJson = const Value.absent(),
                required String source,
                required String validatedBy,
                required DateTime createdAt,
                Value<bool> synced = const Value.absent(),
              }) => AnomaliesCompanion.insert(
                id: id,
                missionId: missionId,
                segmentIndex: segmentIndex,
                pk: pk,
                type: type,
                side: side,
                severity: severity,
                comment: comment,
                photosJson: photosJson,
                source: source,
                validatedBy: validatedBy,
                createdAt: createdAt,
                synced: synced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnomaliesTable, Anomaly>(table),
                  $$AnomaliesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({missionId = false}) {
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
                    if (missionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.missionId,
                        referencedTable: $$AnomaliesTableReferences
                            ._missionIdTable(db),
                        referencedColumn: $$AnomaliesTableReferences
                            ._missionIdTable(db)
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

typedef $$AnomaliesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnomaliesTable,
      Anomaly,
      $$AnomaliesTableFilterComposer,
      $$AnomaliesTableOrderingComposer,
      $$AnomaliesTableAnnotationComposer,
      $$AnomaliesTableCreateCompanionBuilder,
      $$AnomaliesTableUpdateCompanionBuilder,
      (Anomaly, $$AnomaliesTableReferences),
      Anomaly,
      PrefetchHooks Function({bool missionId})
    >;
typedef $$DetectionsTableCreateCompanionBuilder = DetectionsCompanion Function({
  Value<int> id,
  required String missionId,
  required int pk,
  required String type,
  required double confidence,
  required int frameMs,
  Value<String> status,
  required DateTime createdAt,
  Value<bool> synced,
});
typedef $$DetectionsTableUpdateCompanionBuilder = DetectionsCompanion Function({
  Value<int> id,
  Value<String> missionId,
  Value<int> pk,
  Value<String> type,
  Value<double> confidence,
  Value<int> frameMs,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<bool> synced,
});

final class $$DetectionsTableReferences
    extends BaseReferences<_$AppDatabase, $DetectionsTable, Detection> {
  $$DetectionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MissionsTable _missionIdTable(_$AppDatabase db) =>
      db.missions.createAlias('detections__mission_id__missions__id');

  $$MissionsTableProcessedTableManager get missionId {
    final $_column = $_itemColumn<String>('mission_id')!;

    final manager = $$MissionsTableTableManager(
      $_db,
      $_db.missions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_missionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DetectionsTableFilterComposer
    extends Composer<_$AppDatabase, $DetectionsTable> {
  $$DetectionsTableFilterComposer({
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

  ColumnFilters<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frameMs => $composableBuilder(
    column: $table.frameMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  $$MissionsTableFilterComposer get missionId {
    final $$MissionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableFilterComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DetectionsTable> {
  $$DetectionsTableOrderingComposer({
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

  ColumnOrderings<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frameMs => $composableBuilder(
    column: $table.frameMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  $$MissionsTableOrderingComposer get missionId {
    final $$MissionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableOrderingComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DetectionsTable> {
  $$DetectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get pk =>
      $composableBuilder(column: $table.pk, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<int> get frameMs =>
      $composableBuilder(column: $table.frameMs, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  $$MissionsTableAnnotationComposer get missionId {
    final $$MissionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableAnnotationComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DetectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DetectionsTable,
          Detection,
          $$DetectionsTableFilterComposer,
          $$DetectionsTableOrderingComposer,
          $$DetectionsTableAnnotationComposer,
          $$DetectionsTableCreateCompanionBuilder,
          $$DetectionsTableUpdateCompanionBuilder,
          (Detection, $$DetectionsTableReferences),
          Detection,
          PrefetchHooks Function({bool missionId})
        > {
  $$DetectionsTableTableManager(_$AppDatabase db, $DetectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DetectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DetectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DetectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<int> pk = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<int> frameMs = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => DetectionsCompanion(
                id: id,
                missionId: missionId,
                pk: pk,
                type: type,
                confidence: confidence,
                frameMs: frameMs,
                status: status,
                createdAt: createdAt,
                synced: synced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String missionId,
                required int pk,
                required String type,
                required double confidence,
                required int frameMs,
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                Value<bool> synced = const Value.absent(),
              }) => DetectionsCompanion.insert(
                id: id,
                missionId: missionId,
                pk: pk,
                type: type,
                confidence: confidence,
                frameMs: frameMs,
                status: status,
                createdAt: createdAt,
                synced: synced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DetectionsTable, Detection>(table),
                  $$DetectionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({missionId = false}) {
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
                    if (missionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.missionId,
                        referencedTable: $$DetectionsTableReferences
                            ._missionIdTable(db),
                        referencedColumn: $$DetectionsTableReferences
                            ._missionIdTable(db)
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

typedef $$DetectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DetectionsTable,
      Detection,
      $$DetectionsTableFilterComposer,
      $$DetectionsTableOrderingComposer,
      $$DetectionsTableAnnotationComposer,
      $$DetectionsTableCreateCompanionBuilder,
      $$DetectionsTableUpdateCompanionBuilder,
      (Detection, $$DetectionsTableReferences),
      Detection,
      PrefetchHooks Function({bool missionId})
    >;
typedef $$SpeedMeasuresTableCreateCompanionBuilder =
    SpeedMeasuresCompanion Function({
      Value<int> id,
      required String missionId,
      required int segmentIndex,
      required double speedKmh,
      Value<bool> attached,
      required DateTime createdAt,
      Value<bool> synced,
    });
typedef $$SpeedMeasuresTableUpdateCompanionBuilder =
    SpeedMeasuresCompanion Function({
      Value<int> id,
      Value<String> missionId,
      Value<int> segmentIndex,
      Value<double> speedKmh,
      Value<bool> attached,
      Value<DateTime> createdAt,
      Value<bool> synced,
    });

final class $$SpeedMeasuresTableReferences
    extends BaseReferences<_$AppDatabase, $SpeedMeasuresTable, SpeedMeasure> {
  $$SpeedMeasuresTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MissionsTable _missionIdTable(_$AppDatabase db) =>
      db.missions.createAlias('speed_measures__mission_id__missions__id');

  $$MissionsTableProcessedTableManager get missionId {
    final $_column = $_itemColumn<String>('mission_id')!;

    final manager = $$MissionsTableTableManager(
      $_db,
      $_db.missions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_missionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SpeedMeasuresTableFilterComposer
    extends Composer<_$AppDatabase, $SpeedMeasuresTable> {
  $$SpeedMeasuresTableFilterComposer({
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

  ColumnFilters<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speedKmh => $composableBuilder(
    column: $table.speedKmh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get attached => $composableBuilder(
    column: $table.attached,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  $$MissionsTableFilterComposer get missionId {
    final $$MissionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableFilterComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeedMeasuresTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeedMeasuresTable> {
  $$SpeedMeasuresTableOrderingComposer({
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

  ColumnOrderings<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speedKmh => $composableBuilder(
    column: $table.speedKmh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get attached => $composableBuilder(
    column: $table.attached,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  $$MissionsTableOrderingComposer get missionId {
    final $$MissionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableOrderingComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeedMeasuresTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeedMeasuresTable> {
  $$SpeedMeasuresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get segmentIndex => $composableBuilder(
    column: $table.segmentIndex,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speedKmh =>
      $composableBuilder(column: $table.speedKmh, builder: (column) => column);

  GeneratedColumn<bool> get attached =>
      $composableBuilder(column: $table.attached, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  $$MissionsTableAnnotationComposer get missionId {
    final $$MissionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableAnnotationComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeedMeasuresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpeedMeasuresTable,
          SpeedMeasure,
          $$SpeedMeasuresTableFilterComposer,
          $$SpeedMeasuresTableOrderingComposer,
          $$SpeedMeasuresTableAnnotationComposer,
          $$SpeedMeasuresTableCreateCompanionBuilder,
          $$SpeedMeasuresTableUpdateCompanionBuilder,
          (SpeedMeasure, $$SpeedMeasuresTableReferences),
          SpeedMeasure,
          PrefetchHooks Function({bool missionId})
        > {
  $$SpeedMeasuresTableTableManager(_$AppDatabase db, $SpeedMeasuresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeedMeasuresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeedMeasuresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeedMeasuresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<int> segmentIndex = const Value.absent(),
                Value<double> speedKmh = const Value.absent(),
                Value<bool> attached = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => SpeedMeasuresCompanion(
                id: id,
                missionId: missionId,
                segmentIndex: segmentIndex,
                speedKmh: speedKmh,
                attached: attached,
                createdAt: createdAt,
                synced: synced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String missionId,
                required int segmentIndex,
                required double speedKmh,
                Value<bool> attached = const Value.absent(),
                required DateTime createdAt,
                Value<bool> synced = const Value.absent(),
              }) => SpeedMeasuresCompanion.insert(
                id: id,
                missionId: missionId,
                segmentIndex: segmentIndex,
                speedKmh: speedKmh,
                attached: attached,
                createdAt: createdAt,
                synced: synced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SpeedMeasuresTable, SpeedMeasure>(table),
                  $$SpeedMeasuresTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({missionId = false}) {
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
                    if (missionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.missionId,
                        referencedTable: $$SpeedMeasuresTableReferences
                            ._missionIdTable(db),
                        referencedColumn: $$SpeedMeasuresTableReferences
                            ._missionIdTable(db)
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

typedef $$SpeedMeasuresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpeedMeasuresTable,
      SpeedMeasure,
      $$SpeedMeasuresTableFilterComposer,
      $$SpeedMeasuresTableOrderingComposer,
      $$SpeedMeasuresTableAnnotationComposer,
      $$SpeedMeasuresTableCreateCompanionBuilder,
      $$SpeedMeasuresTableUpdateCompanionBuilder,
      (SpeedMeasure, $$SpeedMeasuresTableReferences),
      SpeedMeasure,
      PrefetchHooks Function({bool missionId})
    >;
typedef $$GpsPointsTableCreateCompanionBuilder = GpsPointsCompanion Function({
  Value<int> id,
  required String missionId,
  required double lat,
  required double lng,
  required int pk,
  required DateTime ts,
  Value<bool> synced,
});
typedef $$GpsPointsTableUpdateCompanionBuilder = GpsPointsCompanion Function({
  Value<int> id,
  Value<String> missionId,
  Value<double> lat,
  Value<double> lng,
  Value<int> pk,
  Value<DateTime> ts,
  Value<bool> synced,
});

final class $$GpsPointsTableReferences
    extends BaseReferences<_$AppDatabase, $GpsPointsTable, GpsPoint> {
  $$GpsPointsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MissionsTable _missionIdTable(_$AppDatabase db) =>
      db.missions.createAlias('gps_points__mission_id__missions__id');

  $$MissionsTableProcessedTableManager get missionId {
    final $_column = $_itemColumn<String>('mission_id')!;

    final manager = $$MissionsTableTableManager(
      $_db,
      $_db.missions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_missionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GpsPointsTableFilterComposer
    extends Composer<_$AppDatabase, $GpsPointsTable> {
  $$GpsPointsTableFilterComposer({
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

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnFilters(column),
  );

  $$MissionsTableFilterComposer get missionId {
    final $$MissionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableFilterComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GpsPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $GpsPointsTable> {
  $$GpsPointsTableOrderingComposer({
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

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ts => $composableBuilder(
    column: $table.ts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get synced => $composableBuilder(
    column: $table.synced,
    builder: (column) => ColumnOrderings(column),
  );

  $$MissionsTableOrderingComposer get missionId {
    final $$MissionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableOrderingComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GpsPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GpsPointsTable> {
  $$GpsPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<int> get pk =>
      $composableBuilder(column: $table.pk, builder: (column) => column);

  GeneratedColumn<DateTime> get ts =>
      $composableBuilder(column: $table.ts, builder: (column) => column);

  GeneratedColumn<bool> get synced =>
      $composableBuilder(column: $table.synced, builder: (column) => column);

  $$MissionsTableAnnotationComposer get missionId {
    final $$MissionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionId,
      referencedTable: $db.missions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MissionsTableAnnotationComposer(
            $db: $db,
            $table: $db.missions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GpsPointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GpsPointsTable,
          GpsPoint,
          $$GpsPointsTableFilterComposer,
          $$GpsPointsTableOrderingComposer,
          $$GpsPointsTableAnnotationComposer,
          $$GpsPointsTableCreateCompanionBuilder,
          $$GpsPointsTableUpdateCompanionBuilder,
          (GpsPoint, $$GpsPointsTableReferences),
          GpsPoint,
          PrefetchHooks Function({bool missionId})
        > {
  $$GpsPointsTableTableManager(_$AppDatabase db, $GpsPointsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GpsPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GpsPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GpsPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<int> pk = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => GpsPointsCompanion(
                id: id,
                missionId: missionId,
                lat: lat,
                lng: lng,
                pk: pk,
                ts: ts,
                synced: synced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String missionId,
                required double lat,
                required double lng,
                required int pk,
                required DateTime ts,
                Value<bool> synced = const Value.absent(),
              }) => GpsPointsCompanion.insert(
                id: id,
                missionId: missionId,
                lat: lat,
                lng: lng,
                pk: pk,
                ts: ts,
                synced: synced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GpsPointsTable, GpsPoint>(table),
                  $$GpsPointsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({missionId = false}) {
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
                    if (missionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.missionId,
                        referencedTable: $$GpsPointsTableReferences
                            ._missionIdTable(db),
                        referencedColumn: $$GpsPointsTableReferences
                            ._missionIdTable(db)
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

typedef $$GpsPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GpsPointsTable,
      GpsPoint,
      $$GpsPointsTableFilterComposer,
      $$GpsPointsTableOrderingComposer,
      $$GpsPointsTableAnnotationComposer,
      $$GpsPointsTableCreateCompanionBuilder,
      $$GpsPointsTableUpdateCompanionBuilder,
      (GpsPoint, $$GpsPointsTableReferences),
      GpsPoint,
      PrefetchHooks Function({bool missionId})
    >;
typedef $$SyncItemsTableCreateCompanionBuilder = SyncItemsCompanion Function({
  Value<int> id,
  required String missionId,
  required String kind,
  Value<String> detail,
  Value<String?> filePath,
  required int totalBytes,
  Value<int> sentBytes,
  Value<String> status,
});
typedef $$SyncItemsTableUpdateCompanionBuilder = SyncItemsCompanion Function({
  Value<int> id,
  Value<String> missionId,
  Value<String> kind,
  Value<String> detail,
  Value<String?> filePath,
  Value<int> totalBytes,
  Value<int> sentBytes,
  Value<String> status,
});

class $$SyncItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncItemsTable> {
  $$SyncItemsTableFilterComposer({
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

  ColumnFilters<String> get missionId => $composableBuilder(
    column: $table.missionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalBytes => $composableBuilder(
    column: $table.totalBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sentBytes => $composableBuilder(
    column: $table.sentBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncItemsTable> {
  $$SyncItemsTableOrderingComposer({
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

  ColumnOrderings<String> get missionId => $composableBuilder(
    column: $table.missionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filePath => $composableBuilder(
    column: $table.filePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalBytes => $composableBuilder(
    column: $table.totalBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sentBytes => $composableBuilder(
    column: $table.sentBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncItemsTable> {
  $$SyncItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get missionId =>
      $composableBuilder(column: $table.missionId, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  GeneratedColumn<String> get filePath =>
      $composableBuilder(column: $table.filePath, builder: (column) => column);

  GeneratedColumn<int> get totalBytes => $composableBuilder(
    column: $table.totalBytes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sentBytes =>
      $composableBuilder(column: $table.sentBytes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$SyncItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncItemsTable,
          SyncItem,
          $$SyncItemsTableFilterComposer,
          $$SyncItemsTableOrderingComposer,
          $$SyncItemsTableAnnotationComposer,
          $$SyncItemsTableCreateCompanionBuilder,
          $$SyncItemsTableUpdateCompanionBuilder,
          (SyncItem, BaseReferences<_$AppDatabase, $SyncItemsTable, SyncItem>),
          SyncItem,
          PrefetchHooks Function()
        > {
  $$SyncItemsTableTableManager(_$AppDatabase db, $SyncItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> detail = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<int> totalBytes = const Value.absent(),
                Value<int> sentBytes = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => SyncItemsCompanion(
                id: id,
                missionId: missionId,
                kind: kind,
                detail: detail,
                filePath: filePath,
                totalBytes: totalBytes,
                sentBytes: sentBytes,
                status: status,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String missionId,
                required String kind,
                Value<String> detail = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                required int totalBytes,
                Value<int> sentBytes = const Value.absent(),
                Value<String> status = const Value.absent(),
              }) => SyncItemsCompanion.insert(
                id: id,
                missionId: missionId,
                kind: kind,
                detail: detail,
                filePath: filePath,
                totalBytes: totalBytes,
                sentBytes: sentBytes,
                status: status,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncItemsTable, SyncItem>(table),
                  BaseReferences<_$AppDatabase, $SyncItemsTable, SyncItem>(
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

typedef $$SyncItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncItemsTable,
      SyncItem,
      $$SyncItemsTableFilterComposer,
      $$SyncItemsTableOrderingComposer,
      $$SyncItemsTableAnnotationComposer,
      $$SyncItemsTableCreateCompanionBuilder,
      $$SyncItemsTableUpdateCompanionBuilder,
      (SyncItem, BaseReferences<_$AppDatabase, $SyncItemsTable, SyncItem>),
      SyncItem,
      PrefetchHooks Function()
    >;
typedef $$WorkProofsTableCreateCompanionBuilder = WorkProofsCompanion Function({
  required String id,
  required String title,
  required String location,
  required String requiredJson,
  Value<String> checklistJson,
  Value<String?> afterPhotoPath,
  Value<String> status,
  Value<int> rowid,
});
typedef $$WorkProofsTableUpdateCompanionBuilder = WorkProofsCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<String> location,
  Value<String> requiredJson,
  Value<String> checklistJson,
  Value<String?> afterPhotoPath,
  Value<String> status,
  Value<int> rowid,
});

class $$WorkProofsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkProofsTable> {
  $$WorkProofsTableFilterComposer({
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

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requiredJson => $composableBuilder(
    column: $table.requiredJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get afterPhotoPath => $composableBuilder(
    column: $table.afterPhotoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WorkProofsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkProofsTable> {
  $$WorkProofsTableOrderingComposer({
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

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get location => $composableBuilder(
    column: $table.location,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requiredJson => $composableBuilder(
    column: $table.requiredJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get afterPhotoPath => $composableBuilder(
    column: $table.afterPhotoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkProofsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkProofsTable> {
  $$WorkProofsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get location =>
      $composableBuilder(column: $table.location, builder: (column) => column);

  GeneratedColumn<String> get requiredJson => $composableBuilder(
    column: $table.requiredJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get checklistJson => $composableBuilder(
    column: $table.checklistJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get afterPhotoPath => $composableBuilder(
    column: $table.afterPhotoPath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);
}

class $$WorkProofsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkProofsTable,
          WorkProof,
          $$WorkProofsTableFilterComposer,
          $$WorkProofsTableOrderingComposer,
          $$WorkProofsTableAnnotationComposer,
          $$WorkProofsTableCreateCompanionBuilder,
          $$WorkProofsTableUpdateCompanionBuilder,
          (
            WorkProof,
            BaseReferences<_$AppDatabase, $WorkProofsTable, WorkProof>,
          ),
          WorkProof,
          PrefetchHooks Function()
        > {
  $$WorkProofsTableTableManager(_$AppDatabase db, $WorkProofsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkProofsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkProofsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkProofsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String> requiredJson = const Value.absent(),
                Value<String> checklistJson = const Value.absent(),
                Value<String?> afterPhotoPath = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkProofsCompanion(
                id: id,
                title: title,
                location: location,
                requiredJson: requiredJson,
                checklistJson: checklistJson,
                afterPhotoPath: afterPhotoPath,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String location,
                required String requiredJson,
                Value<String> checklistJson = const Value.absent(),
                Value<String?> afterPhotoPath = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkProofsCompanion.insert(
                id: id,
                title: title,
                location: location,
                requiredJson: requiredJson,
                checklistJson: checklistJson,
                afterPhotoPath: afterPhotoPath,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkProofsTable, WorkProof>(table),
                  BaseReferences<_$AppDatabase, $WorkProofsTable, WorkProof>(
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

typedef $$WorkProofsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkProofsTable,
      WorkProof,
      $$WorkProofsTableFilterComposer,
      $$WorkProofsTableOrderingComposer,
      $$WorkProofsTableAnnotationComposer,
      $$WorkProofsTableCreateCompanionBuilder,
      $$WorkProofsTableUpdateCompanionBuilder,
      (WorkProof, BaseReferences<_$AppDatabase, $WorkProofsTable, WorkProof>),
      WorkProof,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AgentsTableTableManager get agents =>
      $$AgentsTableTableManager(_db, _db.agents);
  $$MissionsTableTableManager get missions =>
      $$MissionsTableTableManager(_db, _db.missions);
  $$AnomaliesTableTableManager get anomalies =>
      $$AnomaliesTableTableManager(_db, _db.anomalies);
  $$DetectionsTableTableManager get detections =>
      $$DetectionsTableTableManager(_db, _db.detections);
  $$SpeedMeasuresTableTableManager get speedMeasures =>
      $$SpeedMeasuresTableTableManager(_db, _db.speedMeasures);
  $$GpsPointsTableTableManager get gpsPoints =>
      $$GpsPointsTableTableManager(_db, _db.gpsPoints);
  $$SyncItemsTableTableManager get syncItems =>
      $$SyncItemsTableTableManager(_db, _db.syncItems);
  $$WorkProofsTableTableManager get workProofs =>
      $$WorkProofsTableTableManager(_db, _db.workProofs);
}
