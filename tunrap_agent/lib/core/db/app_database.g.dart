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
  static const VerificationMeta _serverIdMeta = const VerificationMeta(
    'serverId',
  );
  @override
  late final GeneratedColumn<String> serverId = GeneratedColumn<String>(
    'server_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    serverId,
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
    if (data.containsKey('server_id')) {
      context.handle(
        _serverIdMeta,
        serverId.isAcceptableOrUnknown(data['server_id']!, _serverIdMeta),
      );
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
      serverId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_id'],
      ),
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
  final String? serverId;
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
    this.serverId,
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
    if (!nullToAbsent || serverId != null) {
      map['server_id'] = Variable<String>(serverId);
    }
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
      serverId: serverId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverId),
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
      serverId: serializer.fromJson<String?>(json['serverId']),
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
      'serverId': serializer.toJson<String?>(serverId),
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
    Value<String?> serverId = const Value.absent(),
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
    serverId: serverId.present ? serverId.value : this.serverId,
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
      serverId: data.serverId.present ? data.serverId.value : this.serverId,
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
          ..write('serverId: $serverId, ')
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
    serverId,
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
          other.serverId == this.serverId &&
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
  final Value<String?> serverId;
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
    this.serverId = const Value.absent(),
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
    this.serverId = const Value.absent(),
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
    Expression<String>? serverId,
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
      if (serverId != null) 'server_id': serverId,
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
    Value<String?>? serverId,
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
      serverId: serverId ?? this.serverId,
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
    if (serverId.present) {
      map['server_id'] = Variable<String>(serverId.value);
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
          ..write('serverId: $serverId, ')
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

class $SurveysTable extends Surveys with TableInfo<$SurveysTable, Survey> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SurveysTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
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
      'REFERENCES missions (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientUuid,
    missionId,
    startedAt,
    endedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'surveys';
  @override
  VerificationContext validateIntegrity(
    Insertable<Survey> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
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
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Survey map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Survey(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
    );
  }

  @override
  $SurveysTable createAlias(String alias) {
    return $SurveysTable(attachedDatabase, alias);
  }
}

class Survey extends DataClass implements Insertable<Survey> {
  final int id;
  final String clientUuid;
  final String missionId;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String syncStatus;
  const Survey({
    required this.id,
    required this.clientUuid,
    required this.missionId,
    required this.startedAt,
    this.endedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_uuid'] = Variable<String>(clientUuid);
    map['mission_id'] = Variable<String>(missionId);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  SurveysCompanion toCompanion(bool nullToAbsent) {
    return SurveysCompanion(
      id: Value(id),
      clientUuid: Value(clientUuid),
      missionId: Value(missionId),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory Survey.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Survey(
      id: serializer.fromJson<int>(json['id']),
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      missionId: serializer.fromJson<String>(json['missionId']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientUuid': serializer.toJson<String>(clientUuid),
      'missionId': serializer.toJson<String>(missionId),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  Survey copyWith({
    int? id,
    String? clientUuid,
    String? missionId,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    String? syncStatus,
  }) => Survey(
    id: id ?? this.id,
    clientUuid: clientUuid ?? this.clientUuid,
    missionId: missionId ?? this.missionId,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  Survey copyWithCompanion(SurveysCompanion data) {
    return Survey(
      id: data.id.present ? data.id.value : this.id,
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Survey(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('missionId: $missionId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, clientUuid, missionId, startedAt, endedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Survey &&
          other.id == this.id &&
          other.clientUuid == this.clientUuid &&
          other.missionId == this.missionId &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.syncStatus == this.syncStatus);
}

class SurveysCompanion extends UpdateCompanion<Survey> {
  final Value<int> id;
  final Value<String> clientUuid;
  final Value<String> missionId;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String> syncStatus;
  const SurveysCompanion({
    this.id = const Value.absent(),
    this.clientUuid = const Value.absent(),
    this.missionId = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
  });
  SurveysCompanion.insert({
    this.id = const Value.absent(),
    this.clientUuid = const Value.absent(),
    required String missionId,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
  }) : missionId = Value(missionId),
       startedAt = Value(startedAt);
  static Insertable<Survey> custom({
    Expression<int>? id,
    Expression<String>? clientUuid,
    Expression<String>? missionId,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? syncStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (missionId != null) 'mission_id': missionId,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
    });
  }

  SurveysCompanion copyWith({
    Value<int>? id,
    Value<String>? clientUuid,
    Value<String>? missionId,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String>? syncStatus,
  }) {
    return SurveysCompanion(
      id: id ?? this.id,
      clientUuid: clientUuid ?? this.clientUuid,
      missionId: missionId ?? this.missionId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SurveysCompanion(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('missionId: $missionId, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }
}

class $PhotosTable extends Photos with TableInfo<$PhotosTable, Photo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PhotosTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _localPathMeta = const VerificationMeta(
    'localPath',
  );
  @override
  late final GeneratedColumn<String> localPath = GeneratedColumn<String>(
    'local_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentTypeMeta = const VerificationMeta(
    'contentType',
  );
  @override
  late final GeneratedColumn<String> contentType = GeneratedColumn<String>(
    'content_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  @override
  late final GeneratedColumn<String> stage = GeneratedColumn<String>(
    'stage',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uploadStatusMeta = const VerificationMeta(
    'uploadStatus',
  );
  @override
  late final GeneratedColumn<String> uploadStatus = GeneratedColumn<String>(
    'upload_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientUuid,
    localPath,
    contentType,
    sizeBytes,
    takenAt,
    latitude,
    longitude,
    stage,
    uploadStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<Photo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    }
    if (data.containsKey('local_path')) {
      context.handle(
        _localPathMeta,
        localPath.isAcceptableOrUnknown(data['local_path']!, _localPathMeta),
      );
    } else if (isInserting) {
      context.missing(_localPathMeta);
    }
    if (data.containsKey('content_type')) {
      context.handle(
        _contentTypeMeta,
        contentType.isAcceptableOrUnknown(
          data['content_type']!,
          _contentTypeMeta,
        ),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    }
    if (data.containsKey('upload_status')) {
      context.handle(
        _uploadStatusMeta,
        uploadStatus.isAcceptableOrUnknown(
          data['upload_status']!,
          _uploadStatusMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Photo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Photo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      localPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_path'],
      )!,
      contentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_type'],
      ),
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      ),
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      stage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stage'],
      ),
      uploadStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upload_status'],
      )!,
    );
  }

  @override
  $PhotosTable createAlias(String alias) {
    return $PhotosTable(attachedDatabase, alias);
  }
}

class Photo extends DataClass implements Insertable<Photo> {
  final int id;
  final String clientUuid;
  final String localPath;
  final String? contentType;
  final int? sizeBytes;
  final DateTime? takenAt;
  final double? latitude;
  final double? longitude;
  final String? stage;
  final String uploadStatus;
  const Photo({
    required this.id,
    required this.clientUuid,
    required this.localPath,
    this.contentType,
    this.sizeBytes,
    this.takenAt,
    this.latitude,
    this.longitude,
    this.stage,
    required this.uploadStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_uuid'] = Variable<String>(clientUuid);
    map['local_path'] = Variable<String>(localPath);
    if (!nullToAbsent || contentType != null) {
      map['content_type'] = Variable<String>(contentType);
    }
    if (!nullToAbsent || sizeBytes != null) {
      map['size_bytes'] = Variable<int>(sizeBytes);
    }
    if (!nullToAbsent || takenAt != null) {
      map['taken_at'] = Variable<DateTime>(takenAt);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || stage != null) {
      map['stage'] = Variable<String>(stage);
    }
    map['upload_status'] = Variable<String>(uploadStatus);
    return map;
  }

  PhotosCompanion toCompanion(bool nullToAbsent) {
    return PhotosCompanion(
      id: Value(id),
      clientUuid: Value(clientUuid),
      localPath: Value(localPath),
      contentType: contentType == null && nullToAbsent
          ? const Value.absent()
          : Value(contentType),
      sizeBytes: sizeBytes == null && nullToAbsent
          ? const Value.absent()
          : Value(sizeBytes),
      takenAt: takenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(takenAt),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      stage: stage == null && nullToAbsent
          ? const Value.absent()
          : Value(stage),
      uploadStatus: Value(uploadStatus),
    );
  }

  factory Photo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Photo(
      id: serializer.fromJson<int>(json['id']),
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      localPath: serializer.fromJson<String>(json['localPath']),
      contentType: serializer.fromJson<String?>(json['contentType']),
      sizeBytes: serializer.fromJson<int?>(json['sizeBytes']),
      takenAt: serializer.fromJson<DateTime?>(json['takenAt']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      stage: serializer.fromJson<String?>(json['stage']),
      uploadStatus: serializer.fromJson<String>(json['uploadStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientUuid': serializer.toJson<String>(clientUuid),
      'localPath': serializer.toJson<String>(localPath),
      'contentType': serializer.toJson<String?>(contentType),
      'sizeBytes': serializer.toJson<int?>(sizeBytes),
      'takenAt': serializer.toJson<DateTime?>(takenAt),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'stage': serializer.toJson<String?>(stage),
      'uploadStatus': serializer.toJson<String>(uploadStatus),
    };
  }

  Photo copyWith({
    int? id,
    String? clientUuid,
    String? localPath,
    Value<String?> contentType = const Value.absent(),
    Value<int?> sizeBytes = const Value.absent(),
    Value<DateTime?> takenAt = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<String?> stage = const Value.absent(),
    String? uploadStatus,
  }) => Photo(
    id: id ?? this.id,
    clientUuid: clientUuid ?? this.clientUuid,
    localPath: localPath ?? this.localPath,
    contentType: contentType.present ? contentType.value : this.contentType,
    sizeBytes: sizeBytes.present ? sizeBytes.value : this.sizeBytes,
    takenAt: takenAt.present ? takenAt.value : this.takenAt,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    stage: stage.present ? stage.value : this.stage,
    uploadStatus: uploadStatus ?? this.uploadStatus,
  );
  Photo copyWithCompanion(PhotosCompanion data) {
    return Photo(
      id: data.id.present ? data.id.value : this.id,
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      localPath: data.localPath.present ? data.localPath.value : this.localPath,
      contentType: data.contentType.present
          ? data.contentType.value
          : this.contentType,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      stage: data.stage.present ? data.stage.value : this.stage,
      uploadStatus: data.uploadStatus.present
          ? data.uploadStatus.value
          : this.uploadStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Photo(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('localPath: $localPath, ')
          ..write('contentType: $contentType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('takenAt: $takenAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('stage: $stage, ')
          ..write('uploadStatus: $uploadStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientUuid,
    localPath,
    contentType,
    sizeBytes,
    takenAt,
    latitude,
    longitude,
    stage,
    uploadStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Photo &&
          other.id == this.id &&
          other.clientUuid == this.clientUuid &&
          other.localPath == this.localPath &&
          other.contentType == this.contentType &&
          other.sizeBytes == this.sizeBytes &&
          other.takenAt == this.takenAt &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.stage == this.stage &&
          other.uploadStatus == this.uploadStatus);
}

class PhotosCompanion extends UpdateCompanion<Photo> {
  final Value<int> id;
  final Value<String> clientUuid;
  final Value<String> localPath;
  final Value<String?> contentType;
  final Value<int?> sizeBytes;
  final Value<DateTime?> takenAt;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> stage;
  final Value<String> uploadStatus;
  const PhotosCompanion({
    this.id = const Value.absent(),
    this.clientUuid = const Value.absent(),
    this.localPath = const Value.absent(),
    this.contentType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.stage = const Value.absent(),
    this.uploadStatus = const Value.absent(),
  });
  PhotosCompanion.insert({
    this.id = const Value.absent(),
    this.clientUuid = const Value.absent(),
    required String localPath,
    this.contentType = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.stage = const Value.absent(),
    this.uploadStatus = const Value.absent(),
  }) : localPath = Value(localPath);
  static Insertable<Photo> custom({
    Expression<int>? id,
    Expression<String>? clientUuid,
    Expression<String>? localPath,
    Expression<String>? contentType,
    Expression<int>? sizeBytes,
    Expression<DateTime>? takenAt,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? stage,
    Expression<String>? uploadStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (localPath != null) 'local_path': localPath,
      if (contentType != null) 'content_type': contentType,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (takenAt != null) 'taken_at': takenAt,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (stage != null) 'stage': stage,
      if (uploadStatus != null) 'upload_status': uploadStatus,
    });
  }

  PhotosCompanion copyWith({
    Value<int>? id,
    Value<String>? clientUuid,
    Value<String>? localPath,
    Value<String?>? contentType,
    Value<int?>? sizeBytes,
    Value<DateTime?>? takenAt,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String?>? stage,
    Value<String>? uploadStatus,
  }) {
    return PhotosCompanion(
      id: id ?? this.id,
      clientUuid: clientUuid ?? this.clientUuid,
      localPath: localPath ?? this.localPath,
      contentType: contentType ?? this.contentType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      takenAt: takenAt ?? this.takenAt,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      stage: stage ?? this.stage,
      uploadStatus: uploadStatus ?? this.uploadStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (localPath.present) {
      map['local_path'] = Variable<String>(localPath.value);
    }
    if (contentType.present) {
      map['content_type'] = Variable<String>(contentType.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (stage.present) {
      map['stage'] = Variable<String>(stage.value);
    }
    if (uploadStatus.present) {
      map['upload_status'] = Variable<String>(uploadStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PhotosCompanion(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('localPath: $localPath, ')
          ..write('contentType: $contentType, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('takenAt: $takenAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('stage: $stage, ')
          ..write('uploadStatus: $uploadStatus')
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
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _surveyIdMeta = const VerificationMeta(
    'surveyId',
  );
  @override
  late final GeneratedColumn<int> surveyId = GeneratedColumn<int>(
    'survey_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES surveys (id) ON DELETE RESTRICT',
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
    clientUuid,
    surveyId,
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
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    }
    if (data.containsKey('survey_id')) {
      context.handle(
        _surveyIdMeta,
        surveyId.isAcceptableOrUnknown(data['survey_id']!, _surveyIdMeta),
      );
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
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      ),
      surveyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}survey_id'],
      ),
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
  final String? clientUuid;
  final int? surveyId;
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
    this.clientUuid,
    this.surveyId,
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
    if (!nullToAbsent || clientUuid != null) {
      map['client_uuid'] = Variable<String>(clientUuid);
    }
    if (!nullToAbsent || surveyId != null) {
      map['survey_id'] = Variable<int>(surveyId);
    }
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
      clientUuid: clientUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(clientUuid),
      surveyId: surveyId == null && nullToAbsent
          ? const Value.absent()
          : Value(surveyId),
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
      clientUuid: serializer.fromJson<String?>(json['clientUuid']),
      surveyId: serializer.fromJson<int?>(json['surveyId']),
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
      'clientUuid': serializer.toJson<String?>(clientUuid),
      'surveyId': serializer.toJson<int?>(surveyId),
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
    Value<String?> clientUuid = const Value.absent(),
    Value<int?> surveyId = const Value.absent(),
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
    clientUuid: clientUuid.present ? clientUuid.value : this.clientUuid,
    surveyId: surveyId.present ? surveyId.value : this.surveyId,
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
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      surveyId: data.surveyId.present ? data.surveyId.value : this.surveyId,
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
          ..write('clientUuid: $clientUuid, ')
          ..write('surveyId: $surveyId, ')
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
    clientUuid,
    surveyId,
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
          other.clientUuid == this.clientUuid &&
          other.surveyId == this.surveyId &&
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
  final Value<String?> clientUuid;
  final Value<int?> surveyId;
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
    this.clientUuid = const Value.absent(),
    this.surveyId = const Value.absent(),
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
    this.clientUuid = const Value.absent(),
    this.surveyId = const Value.absent(),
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
    Expression<String>? clientUuid,
    Expression<int>? surveyId,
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
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (surveyId != null) 'survey_id': surveyId,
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
    Value<String?>? clientUuid,
    Value<int?>? surveyId,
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
      clientUuid: clientUuid ?? this.clientUuid,
      surveyId: surveyId ?? this.surveyId,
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
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (surveyId.present) {
      map['survey_id'] = Variable<int>(surveyId.value);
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
          ..write('clientUuid: $clientUuid, ')
          ..write('surveyId: $surveyId, ')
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
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
  );
  static const VerificationMeta _surveyIdMeta = const VerificationMeta(
    'surveyId',
  );
  @override
  late final GeneratedColumn<int> surveyId = GeneratedColumn<int>(
    'survey_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES surveys (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _bboxJsonMeta = const VerificationMeta(
    'bboxJson',
  );
  @override
  late final GeneratedColumn<String> bboxJson = GeneratedColumn<String>(
    'bbox_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modelVersionMeta = const VerificationMeta(
    'modelVersion',
  );
  @override
  late final GeneratedColumn<String> modelVersion = GeneratedColumn<String>(
    'model_version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reviewedAtMeta = const VerificationMeta(
    'reviewedAt',
  );
  @override
  late final GeneratedColumn<DateTime> reviewedAt = GeneratedColumn<DateTime>(
    'reviewed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
    clientUuid,
    surveyId,
    bboxJson,
    modelVersion,
    reviewedAt,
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
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    }
    if (data.containsKey('survey_id')) {
      context.handle(
        _surveyIdMeta,
        surveyId.isAcceptableOrUnknown(data['survey_id']!, _surveyIdMeta),
      );
    }
    if (data.containsKey('bbox_json')) {
      context.handle(
        _bboxJsonMeta,
        bboxJson.isAcceptableOrUnknown(data['bbox_json']!, _bboxJsonMeta),
      );
    }
    if (data.containsKey('model_version')) {
      context.handle(
        _modelVersionMeta,
        modelVersion.isAcceptableOrUnknown(
          data['model_version']!,
          _modelVersionMeta,
        ),
      );
    }
    if (data.containsKey('reviewed_at')) {
      context.handle(
        _reviewedAtMeta,
        reviewedAt.isAcceptableOrUnknown(data['reviewed_at']!, _reviewedAtMeta),
      );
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
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      ),
      surveyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}survey_id'],
      ),
      bboxJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bbox_json'],
      ),
      modelVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}model_version'],
      ),
      reviewedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reviewed_at'],
      ),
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
  final String? clientUuid;
  final int? surveyId;
  final String? bboxJson;
  final String? modelVersion;
  final DateTime? reviewedAt;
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
    this.clientUuid,
    this.surveyId,
    this.bboxJson,
    this.modelVersion,
    this.reviewedAt,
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
    if (!nullToAbsent || clientUuid != null) {
      map['client_uuid'] = Variable<String>(clientUuid);
    }
    if (!nullToAbsent || surveyId != null) {
      map['survey_id'] = Variable<int>(surveyId);
    }
    if (!nullToAbsent || bboxJson != null) {
      map['bbox_json'] = Variable<String>(bboxJson);
    }
    if (!nullToAbsent || modelVersion != null) {
      map['model_version'] = Variable<String>(modelVersion);
    }
    if (!nullToAbsent || reviewedAt != null) {
      map['reviewed_at'] = Variable<DateTime>(reviewedAt);
    }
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
      clientUuid: clientUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(clientUuid),
      surveyId: surveyId == null && nullToAbsent
          ? const Value.absent()
          : Value(surveyId),
      bboxJson: bboxJson == null && nullToAbsent
          ? const Value.absent()
          : Value(bboxJson),
      modelVersion: modelVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(modelVersion),
      reviewedAt: reviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(reviewedAt),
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
      clientUuid: serializer.fromJson<String?>(json['clientUuid']),
      surveyId: serializer.fromJson<int?>(json['surveyId']),
      bboxJson: serializer.fromJson<String?>(json['bboxJson']),
      modelVersion: serializer.fromJson<String?>(json['modelVersion']),
      reviewedAt: serializer.fromJson<DateTime?>(json['reviewedAt']),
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
      'clientUuid': serializer.toJson<String?>(clientUuid),
      'surveyId': serializer.toJson<int?>(surveyId),
      'bboxJson': serializer.toJson<String?>(bboxJson),
      'modelVersion': serializer.toJson<String?>(modelVersion),
      'reviewedAt': serializer.toJson<DateTime?>(reviewedAt),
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
    Value<String?> clientUuid = const Value.absent(),
    Value<int?> surveyId = const Value.absent(),
    Value<String?> bboxJson = const Value.absent(),
    Value<String?> modelVersion = const Value.absent(),
    Value<DateTime?> reviewedAt = const Value.absent(),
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
    clientUuid: clientUuid.present ? clientUuid.value : this.clientUuid,
    surveyId: surveyId.present ? surveyId.value : this.surveyId,
    bboxJson: bboxJson.present ? bboxJson.value : this.bboxJson,
    modelVersion: modelVersion.present ? modelVersion.value : this.modelVersion,
    reviewedAt: reviewedAt.present ? reviewedAt.value : this.reviewedAt,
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
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      surveyId: data.surveyId.present ? data.surveyId.value : this.surveyId,
      bboxJson: data.bboxJson.present ? data.bboxJson.value : this.bboxJson,
      modelVersion: data.modelVersion.present
          ? data.modelVersion.value
          : this.modelVersion,
      reviewedAt: data.reviewedAt.present
          ? data.reviewedAt.value
          : this.reviewedAt,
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
          ..write('clientUuid: $clientUuid, ')
          ..write('surveyId: $surveyId, ')
          ..write('bboxJson: $bboxJson, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('reviewedAt: $reviewedAt, ')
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
    clientUuid,
    surveyId,
    bboxJson,
    modelVersion,
    reviewedAt,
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
          other.clientUuid == this.clientUuid &&
          other.surveyId == this.surveyId &&
          other.bboxJson == this.bboxJson &&
          other.modelVersion == this.modelVersion &&
          other.reviewedAt == this.reviewedAt &&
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
  final Value<String?> clientUuid;
  final Value<int?> surveyId;
  final Value<String?> bboxJson;
  final Value<String?> modelVersion;
  final Value<DateTime?> reviewedAt;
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
    this.clientUuid = const Value.absent(),
    this.surveyId = const Value.absent(),
    this.bboxJson = const Value.absent(),
    this.modelVersion = const Value.absent(),
    this.reviewedAt = const Value.absent(),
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
    this.clientUuid = const Value.absent(),
    this.surveyId = const Value.absent(),
    this.bboxJson = const Value.absent(),
    this.modelVersion = const Value.absent(),
    this.reviewedAt = const Value.absent(),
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
    Expression<String>? clientUuid,
    Expression<int>? surveyId,
    Expression<String>? bboxJson,
    Expression<String>? modelVersion,
    Expression<DateTime>? reviewedAt,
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
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (surveyId != null) 'survey_id': surveyId,
      if (bboxJson != null) 'bbox_json': bboxJson,
      if (modelVersion != null) 'model_version': modelVersion,
      if (reviewedAt != null) 'reviewed_at': reviewedAt,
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
    Value<String?>? clientUuid,
    Value<int?>? surveyId,
    Value<String?>? bboxJson,
    Value<String?>? modelVersion,
    Value<DateTime?>? reviewedAt,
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
      clientUuid: clientUuid ?? this.clientUuid,
      surveyId: surveyId ?? this.surveyId,
      bboxJson: bboxJson ?? this.bboxJson,
      modelVersion: modelVersion ?? this.modelVersion,
      reviewedAt: reviewedAt ?? this.reviewedAt,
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
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (surveyId.present) {
      map['survey_id'] = Variable<int>(surveyId.value);
    }
    if (bboxJson.present) {
      map['bbox_json'] = Variable<String>(bboxJson.value);
    }
    if (modelVersion.present) {
      map['model_version'] = Variable<String>(modelVersion.value);
    }
    if (reviewedAt.present) {
      map['reviewed_at'] = Variable<DateTime>(reviewedAt.value);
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
          ..write('clientUuid: $clientUuid, ')
          ..write('surveyId: $surveyId, ')
          ..write('bboxJson: $bboxJson, ')
          ..write('modelVersion: $modelVersion, ')
          ..write('reviewedAt: $reviewedAt, ')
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

class $SpeedPointsTable extends SpeedPoints
    with TableInfo<$SpeedPointsTable, SpeedPoint> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SpeedPointsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => const Uuid().v4(),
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
      'REFERENCES missions (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _surveyIdMeta = const VerificationMeta(
    'surveyId',
  );
  @override
  late final GeneratedColumn<int> surveyId = GeneratedColumn<int>(
    'survey_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES surveys (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _pkMeta = const VerificationMeta('pk');
  @override
  late final GeneratedColumn<int> pk = GeneratedColumn<int>(
    'pk',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientUuid,
    missionId,
    surveyId,
    pk,
    latitude,
    longitude,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'speed_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<SpeedPoint> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    }
    if (data.containsKey('mission_id')) {
      context.handle(
        _missionIdMeta,
        missionId.isAcceptableOrUnknown(data['mission_id']!, _missionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_missionIdMeta);
    }
    if (data.containsKey('survey_id')) {
      context.handle(
        _surveyIdMeta,
        surveyId.isAcceptableOrUnknown(data['survey_id']!, _surveyIdMeta),
      );
    }
    if (data.containsKey('pk')) {
      context.handle(_pkMeta, pk.isAcceptableOrUnknown(data['pk']!, _pkMeta));
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SpeedPoint map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SpeedPoint(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      missionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_id'],
      )!,
      surveyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}survey_id'],
      ),
      pk: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pk'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
    );
  }

  @override
  $SpeedPointsTable createAlias(String alias) {
    return $SpeedPointsTable(attachedDatabase, alias);
  }
}

class SpeedPoint extends DataClass implements Insertable<SpeedPoint> {
  final int id;
  final String clientUuid;
  final String missionId;
  final int? surveyId;
  final int? pk;
  final double? latitude;
  final double? longitude;
  final String syncStatus;
  const SpeedPoint({
    required this.id,
    required this.clientUuid,
    required this.missionId,
    this.surveyId,
    this.pk,
    this.latitude,
    this.longitude,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['client_uuid'] = Variable<String>(clientUuid);
    map['mission_id'] = Variable<String>(missionId);
    if (!nullToAbsent || surveyId != null) {
      map['survey_id'] = Variable<int>(surveyId);
    }
    if (!nullToAbsent || pk != null) {
      map['pk'] = Variable<int>(pk);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  SpeedPointsCompanion toCompanion(bool nullToAbsent) {
    return SpeedPointsCompanion(
      id: Value(id),
      clientUuid: Value(clientUuid),
      missionId: Value(missionId),
      surveyId: surveyId == null && nullToAbsent
          ? const Value.absent()
          : Value(surveyId),
      pk: pk == null && nullToAbsent ? const Value.absent() : Value(pk),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      syncStatus: Value(syncStatus),
    );
  }

  factory SpeedPoint.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SpeedPoint(
      id: serializer.fromJson<int>(json['id']),
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      missionId: serializer.fromJson<String>(json['missionId']),
      surveyId: serializer.fromJson<int?>(json['surveyId']),
      pk: serializer.fromJson<int?>(json['pk']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'clientUuid': serializer.toJson<String>(clientUuid),
      'missionId': serializer.toJson<String>(missionId),
      'surveyId': serializer.toJson<int?>(surveyId),
      'pk': serializer.toJson<int?>(pk),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  SpeedPoint copyWith({
    int? id,
    String? clientUuid,
    String? missionId,
    Value<int?> surveyId = const Value.absent(),
    Value<int?> pk = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? syncStatus,
  }) => SpeedPoint(
    id: id ?? this.id,
    clientUuid: clientUuid ?? this.clientUuid,
    missionId: missionId ?? this.missionId,
    surveyId: surveyId.present ? surveyId.value : this.surveyId,
    pk: pk.present ? pk.value : this.pk,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  SpeedPoint copyWithCompanion(SpeedPointsCompanion data) {
    return SpeedPoint(
      id: data.id.present ? data.id.value : this.id,
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      surveyId: data.surveyId.present ? data.surveyId.value : this.surveyId,
      pk: data.pk.present ? data.pk.value : this.pk,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeedPoint(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('missionId: $missionId, ')
          ..write('surveyId: $surveyId, ')
          ..write('pk: $pk, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientUuid,
    missionId,
    surveyId,
    pk,
    latitude,
    longitude,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeedPoint &&
          other.id == this.id &&
          other.clientUuid == this.clientUuid &&
          other.missionId == this.missionId &&
          other.surveyId == this.surveyId &&
          other.pk == this.pk &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.syncStatus == this.syncStatus);
}

class SpeedPointsCompanion extends UpdateCompanion<SpeedPoint> {
  final Value<int> id;
  final Value<String> clientUuid;
  final Value<String> missionId;
  final Value<int?> surveyId;
  final Value<int?> pk;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> syncStatus;
  const SpeedPointsCompanion({
    this.id = const Value.absent(),
    this.clientUuid = const Value.absent(),
    this.missionId = const Value.absent(),
    this.surveyId = const Value.absent(),
    this.pk = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.syncStatus = const Value.absent(),
  });
  SpeedPointsCompanion.insert({
    this.id = const Value.absent(),
    this.clientUuid = const Value.absent(),
    required String missionId,
    this.surveyId = const Value.absent(),
    this.pk = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.syncStatus = const Value.absent(),
  }) : missionId = Value(missionId);
  static Insertable<SpeedPoint> custom({
    Expression<int>? id,
    Expression<String>? clientUuid,
    Expression<String>? missionId,
    Expression<int>? surveyId,
    Expression<int>? pk,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? syncStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (missionId != null) 'mission_id': missionId,
      if (surveyId != null) 'survey_id': surveyId,
      if (pk != null) 'pk': pk,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (syncStatus != null) 'sync_status': syncStatus,
    });
  }

  SpeedPointsCompanion copyWith({
    Value<int>? id,
    Value<String>? clientUuid,
    Value<String>? missionId,
    Value<int?>? surveyId,
    Value<int?>? pk,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? syncStatus,
  }) {
    return SpeedPointsCompanion(
      id: id ?? this.id,
      clientUuid: clientUuid ?? this.clientUuid,
      missionId: missionId ?? this.missionId,
      surveyId: surveyId ?? this.surveyId,
      pk: pk ?? this.pk,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      syncStatus: syncStatus ?? this.syncStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (missionId.present) {
      map['mission_id'] = Variable<String>(missionId.value);
    }
    if (surveyId.present) {
      map['survey_id'] = Variable<int>(surveyId.value);
    }
    if (pk.present) {
      map['pk'] = Variable<int>(pk.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SpeedPointsCompanion(')
          ..write('id: $id, ')
          ..write('clientUuid: $clientUuid, ')
          ..write('missionId: $missionId, ')
          ..write('surveyId: $surveyId, ')
          ..write('pk: $pk, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('syncStatus: $syncStatus')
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
  static const VerificationMeta _speedPointIdMeta = const VerificationMeta(
    'speedPointId',
  );
  @override
  late final GeneratedColumn<int> speedPointId = GeneratedColumn<int>(
    'speed_point_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES speed_points (id) ON DELETE RESTRICT',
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
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  @override
  late final GeneratedColumn<DateTime> measuredAt = GeneratedColumn<DateTime>(
    'measured_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
    speedPointId,
    segmentIndex,
    speedKmh,
    attached,
    createdAt,
    measuredAt,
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
    if (data.containsKey('speed_point_id')) {
      context.handle(
        _speedPointIdMeta,
        speedPointId.isAcceptableOrUnknown(
          data['speed_point_id']!,
          _speedPointIdMeta,
        ),
      );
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
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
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
      speedPointId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}speed_point_id'],
      ),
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
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}measured_at'],
      ),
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
  final int? speedPointId;
  final int segmentIndex;
  final double speedKmh;
  final bool attached;
  final DateTime createdAt;
  final DateTime? measuredAt;
  final bool synced;
  const SpeedMeasure({
    required this.id,
    required this.missionId,
    this.speedPointId,
    required this.segmentIndex,
    required this.speedKmh,
    required this.attached,
    required this.createdAt,
    this.measuredAt,
    required this.synced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mission_id'] = Variable<String>(missionId);
    if (!nullToAbsent || speedPointId != null) {
      map['speed_point_id'] = Variable<int>(speedPointId);
    }
    map['segment_index'] = Variable<int>(segmentIndex);
    map['speed_kmh'] = Variable<double>(speedKmh);
    map['attached'] = Variable<bool>(attached);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || measuredAt != null) {
      map['measured_at'] = Variable<DateTime>(measuredAt);
    }
    map['synced'] = Variable<bool>(synced);
    return map;
  }

  SpeedMeasuresCompanion toCompanion(bool nullToAbsent) {
    return SpeedMeasuresCompanion(
      id: Value(id),
      missionId: Value(missionId),
      speedPointId: speedPointId == null && nullToAbsent
          ? const Value.absent()
          : Value(speedPointId),
      segmentIndex: Value(segmentIndex),
      speedKmh: Value(speedKmh),
      attached: Value(attached),
      createdAt: Value(createdAt),
      measuredAt: measuredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(measuredAt),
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
      speedPointId: serializer.fromJson<int?>(json['speedPointId']),
      segmentIndex: serializer.fromJson<int>(json['segmentIndex']),
      speedKmh: serializer.fromJson<double>(json['speedKmh']),
      attached: serializer.fromJson<bool>(json['attached']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      measuredAt: serializer.fromJson<DateTime?>(json['measuredAt']),
      synced: serializer.fromJson<bool>(json['synced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'missionId': serializer.toJson<String>(missionId),
      'speedPointId': serializer.toJson<int?>(speedPointId),
      'segmentIndex': serializer.toJson<int>(segmentIndex),
      'speedKmh': serializer.toJson<double>(speedKmh),
      'attached': serializer.toJson<bool>(attached),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'measuredAt': serializer.toJson<DateTime?>(measuredAt),
      'synced': serializer.toJson<bool>(synced),
    };
  }

  SpeedMeasure copyWith({
    int? id,
    String? missionId,
    Value<int?> speedPointId = const Value.absent(),
    int? segmentIndex,
    double? speedKmh,
    bool? attached,
    DateTime? createdAt,
    Value<DateTime?> measuredAt = const Value.absent(),
    bool? synced,
  }) => SpeedMeasure(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    speedPointId: speedPointId.present ? speedPointId.value : this.speedPointId,
    segmentIndex: segmentIndex ?? this.segmentIndex,
    speedKmh: speedKmh ?? this.speedKmh,
    attached: attached ?? this.attached,
    createdAt: createdAt ?? this.createdAt,
    measuredAt: measuredAt.present ? measuredAt.value : this.measuredAt,
    synced: synced ?? this.synced,
  );
  SpeedMeasure copyWithCompanion(SpeedMeasuresCompanion data) {
    return SpeedMeasure(
      id: data.id.present ? data.id.value : this.id,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      speedPointId: data.speedPointId.present
          ? data.speedPointId.value
          : this.speedPointId,
      segmentIndex: data.segmentIndex.present
          ? data.segmentIndex.value
          : this.segmentIndex,
      speedKmh: data.speedKmh.present ? data.speedKmh.value : this.speedKmh,
      attached: data.attached.present ? data.attached.value : this.attached,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
      synced: data.synced.present ? data.synced.value : this.synced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SpeedMeasure(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('speedPointId: $speedPointId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('speedKmh: $speedKmh, ')
          ..write('attached: $attached, ')
          ..write('createdAt: $createdAt, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    missionId,
    speedPointId,
    segmentIndex,
    speedKmh,
    attached,
    createdAt,
    measuredAt,
    synced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SpeedMeasure &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.speedPointId == this.speedPointId &&
          other.segmentIndex == this.segmentIndex &&
          other.speedKmh == this.speedKmh &&
          other.attached == this.attached &&
          other.createdAt == this.createdAt &&
          other.measuredAt == this.measuredAt &&
          other.synced == this.synced);
}

class SpeedMeasuresCompanion extends UpdateCompanion<SpeedMeasure> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<int?> speedPointId;
  final Value<int> segmentIndex;
  final Value<double> speedKmh;
  final Value<bool> attached;
  final Value<DateTime> createdAt;
  final Value<DateTime?> measuredAt;
  final Value<bool> synced;
  const SpeedMeasuresCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.speedPointId = const Value.absent(),
    this.segmentIndex = const Value.absent(),
    this.speedKmh = const Value.absent(),
    this.attached = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.synced = const Value.absent(),
  });
  SpeedMeasuresCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    this.speedPointId = const Value.absent(),
    required int segmentIndex,
    required double speedKmh,
    this.attached = const Value.absent(),
    required DateTime createdAt,
    this.measuredAt = const Value.absent(),
    this.synced = const Value.absent(),
  }) : missionId = Value(missionId),
       segmentIndex = Value(segmentIndex),
       speedKmh = Value(speedKmh),
       createdAt = Value(createdAt);
  static Insertable<SpeedMeasure> custom({
    Expression<int>? id,
    Expression<String>? missionId,
    Expression<int>? speedPointId,
    Expression<int>? segmentIndex,
    Expression<double>? speedKmh,
    Expression<bool>? attached,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? measuredAt,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (speedPointId != null) 'speed_point_id': speedPointId,
      if (segmentIndex != null) 'segment_index': segmentIndex,
      if (speedKmh != null) 'speed_kmh': speedKmh,
      if (attached != null) 'attached': attached,
      if (createdAt != null) 'created_at': createdAt,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (synced != null) 'synced': synced,
    });
  }

  SpeedMeasuresCompanion copyWith({
    Value<int>? id,
    Value<String>? missionId,
    Value<int?>? speedPointId,
    Value<int>? segmentIndex,
    Value<double>? speedKmh,
    Value<bool>? attached,
    Value<DateTime>? createdAt,
    Value<DateTime?>? measuredAt,
    Value<bool>? synced,
  }) {
    return SpeedMeasuresCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      speedPointId: speedPointId ?? this.speedPointId,
      segmentIndex: segmentIndex ?? this.segmentIndex,
      speedKmh: speedKmh ?? this.speedKmh,
      attached: attached ?? this.attached,
      createdAt: createdAt ?? this.createdAt,
      measuredAt: measuredAt ?? this.measuredAt,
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
    if (speedPointId.present) {
      map['speed_point_id'] = Variable<int>(speedPointId.value);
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
    if (measuredAt.present) {
      map['measured_at'] = Variable<DateTime>(measuredAt.value);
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
          ..write('speedPointId: $speedPointId, ')
          ..write('segmentIndex: $segmentIndex, ')
          ..write('speedKmh: $speedKmh, ')
          ..write('attached: $attached, ')
          ..write('createdAt: $createdAt, ')
          ..write('measuredAt: $measuredAt, ')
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
  static const VerificationMeta _surveyIdMeta = const VerificationMeta(
    'surveyId',
  );
  @override
  late final GeneratedColumn<int> surveyId = GeneratedColumn<int>(
    'survey_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES surveys (id) ON DELETE RESTRICT',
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
    surveyId,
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
    if (data.containsKey('survey_id')) {
      context.handle(
        _surveyIdMeta,
        surveyId.isAcceptableOrUnknown(data['survey_id']!, _surveyIdMeta),
      );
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
      surveyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}survey_id'],
      ),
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
  final int? surveyId;
  final double lat;
  final double lng;
  final int pk;
  final DateTime ts;
  final bool synced;
  const GpsPoint({
    required this.id,
    required this.missionId,
    this.surveyId,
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
    if (!nullToAbsent || surveyId != null) {
      map['survey_id'] = Variable<int>(surveyId);
    }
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
      surveyId: surveyId == null && nullToAbsent
          ? const Value.absent()
          : Value(surveyId),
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
      surveyId: serializer.fromJson<int?>(json['surveyId']),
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
      'surveyId': serializer.toJson<int?>(surveyId),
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
    Value<int?> surveyId = const Value.absent(),
    double? lat,
    double? lng,
    int? pk,
    DateTime? ts,
    bool? synced,
  }) => GpsPoint(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    surveyId: surveyId.present ? surveyId.value : this.surveyId,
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
      surveyId: data.surveyId.present ? data.surveyId.value : this.surveyId,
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
          ..write('surveyId: $surveyId, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('pk: $pk, ')
          ..write('ts: $ts, ')
          ..write('synced: $synced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, missionId, surveyId, lat, lng, pk, ts, synced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GpsPoint &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.surveyId == this.surveyId &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.pk == this.pk &&
          other.ts == this.ts &&
          other.synced == this.synced);
}

class GpsPointsCompanion extends UpdateCompanion<GpsPoint> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<int?> surveyId;
  final Value<double> lat;
  final Value<double> lng;
  final Value<int> pk;
  final Value<DateTime> ts;
  final Value<bool> synced;
  const GpsPointsCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.surveyId = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.pk = const Value.absent(),
    this.ts = const Value.absent(),
    this.synced = const Value.absent(),
  });
  GpsPointsCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    this.surveyId = const Value.absent(),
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
    Expression<int>? surveyId,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<int>? pk,
    Expression<DateTime>? ts,
    Expression<bool>? synced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (surveyId != null) 'survey_id': surveyId,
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
    Value<int?>? surveyId,
    Value<double>? lat,
    Value<double>? lng,
    Value<int>? pk,
    Value<DateTime>? ts,
    Value<bool>? synced,
  }) {
    return GpsPointsCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      surveyId: surveyId ?? this.surveyId,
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
    if (surveyId.present) {
      map['survey_id'] = Variable<int>(surveyId.value);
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
          ..write('surveyId: $surveyId, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('pk: $pk, ')
          ..write('ts: $ts, ')
          ..write('synced: $synced')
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
  static const VerificationMeta _proofRequestServerIdMeta =
      const VerificationMeta('proofRequestServerId');
  @override
  late final GeneratedColumn<String> proofRequestServerId =
      GeneratedColumn<String>(
        'proof_request_server_id',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _clientProofUuidMeta = const VerificationMeta(
    'clientProofUuid',
  );
  @override
  late final GeneratedColumn<String> clientProofUuid = GeneratedColumn<String>(
    'client_proof_uuid',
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
  static const VerificationMeta _submittedAtMeta = const VerificationMeta(
    'submittedAt',
  );
  @override
  late final GeneratedColumn<DateTime> submittedAt = GeneratedColumn<DateTime>(
    'submitted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _commentMeta = const VerificationMeta(
    'comment',
  );
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
    'comment',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _checklistAnswersJsonMeta =
      const VerificationMeta('checklistAnswersJson');
  @override
  late final GeneratedColumn<String> checklistAnswersJson =
      GeneratedColumn<String>(
        'checklist_answers_json',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _serverProofStatusMeta = const VerificationMeta(
    'serverProofStatus',
  );
  @override
  late final GeneratedColumn<String> serverProofStatus =
      GeneratedColumn<String>(
        'server_proof_status',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    proofRequestServerId,
    clientProofUuid,
    title,
    location,
    requiredJson,
    checklistJson,
    afterPhotoPath,
    status,
    submittedAt,
    latitude,
    longitude,
    comment,
    checklistAnswersJson,
    serverProofStatus,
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
    if (data.containsKey('proof_request_server_id')) {
      context.handle(
        _proofRequestServerIdMeta,
        proofRequestServerId.isAcceptableOrUnknown(
          data['proof_request_server_id']!,
          _proofRequestServerIdMeta,
        ),
      );
    }
    if (data.containsKey('client_proof_uuid')) {
      context.handle(
        _clientProofUuidMeta,
        clientProofUuid.isAcceptableOrUnknown(
          data['client_proof_uuid']!,
          _clientProofUuidMeta,
        ),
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
    if (data.containsKey('submitted_at')) {
      context.handle(
        _submittedAtMeta,
        submittedAt.isAcceptableOrUnknown(
          data['submitted_at']!,
          _submittedAtMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('comment')) {
      context.handle(
        _commentMeta,
        comment.isAcceptableOrUnknown(data['comment']!, _commentMeta),
      );
    }
    if (data.containsKey('checklist_answers_json')) {
      context.handle(
        _checklistAnswersJsonMeta,
        checklistAnswersJson.isAcceptableOrUnknown(
          data['checklist_answers_json']!,
          _checklistAnswersJsonMeta,
        ),
      );
    }
    if (data.containsKey('server_proof_status')) {
      context.handle(
        _serverProofStatusMeta,
        serverProofStatus.isAcceptableOrUnknown(
          data['server_proof_status']!,
          _serverProofStatusMeta,
        ),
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
      proofRequestServerId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}proof_request_server_id'],
      ),
      clientProofUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_proof_uuid'],
      ),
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
      submittedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}submitted_at'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      comment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}comment'],
      ),
      checklistAnswersJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}checklist_answers_json'],
      ),
      serverProofStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_proof_status'],
      ),
    );
  }

  @override
  $WorkProofsTable createAlias(String alias) {
    return $WorkProofsTable(attachedDatabase, alias);
  }
}

class WorkProof extends DataClass implements Insertable<WorkProof> {
  final String id;
  final String? proofRequestServerId;
  final String? clientProofUuid;
  final String title;
  final String location;
  final String requiredJson;
  final String checklistJson;
  final String? afterPhotoPath;
  final String status;
  final DateTime? submittedAt;
  final double? latitude;
  final double? longitude;
  final String? comment;
  final String? checklistAnswersJson;
  final String? serverProofStatus;
  const WorkProof({
    required this.id,
    this.proofRequestServerId,
    this.clientProofUuid,
    required this.title,
    required this.location,
    required this.requiredJson,
    required this.checklistJson,
    this.afterPhotoPath,
    required this.status,
    this.submittedAt,
    this.latitude,
    this.longitude,
    this.comment,
    this.checklistAnswersJson,
    this.serverProofStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || proofRequestServerId != null) {
      map['proof_request_server_id'] = Variable<String>(proofRequestServerId);
    }
    if (!nullToAbsent || clientProofUuid != null) {
      map['client_proof_uuid'] = Variable<String>(clientProofUuid);
    }
    map['title'] = Variable<String>(title);
    map['location'] = Variable<String>(location);
    map['required_json'] = Variable<String>(requiredJson);
    map['checklist_json'] = Variable<String>(checklistJson);
    if (!nullToAbsent || afterPhotoPath != null) {
      map['after_photo_path'] = Variable<String>(afterPhotoPath);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || submittedAt != null) {
      map['submitted_at'] = Variable<DateTime>(submittedAt);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || comment != null) {
      map['comment'] = Variable<String>(comment);
    }
    if (!nullToAbsent || checklistAnswersJson != null) {
      map['checklist_answers_json'] = Variable<String>(checklistAnswersJson);
    }
    if (!nullToAbsent || serverProofStatus != null) {
      map['server_proof_status'] = Variable<String>(serverProofStatus);
    }
    return map;
  }

  WorkProofsCompanion toCompanion(bool nullToAbsent) {
    return WorkProofsCompanion(
      id: Value(id),
      proofRequestServerId: proofRequestServerId == null && nullToAbsent
          ? const Value.absent()
          : Value(proofRequestServerId),
      clientProofUuid: clientProofUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(clientProofUuid),
      title: Value(title),
      location: Value(location),
      requiredJson: Value(requiredJson),
      checklistJson: Value(checklistJson),
      afterPhotoPath: afterPhotoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(afterPhotoPath),
      status: Value(status),
      submittedAt: submittedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(submittedAt),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      comment: comment == null && nullToAbsent
          ? const Value.absent()
          : Value(comment),
      checklistAnswersJson: checklistAnswersJson == null && nullToAbsent
          ? const Value.absent()
          : Value(checklistAnswersJson),
      serverProofStatus: serverProofStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(serverProofStatus),
    );
  }

  factory WorkProof.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkProof(
      id: serializer.fromJson<String>(json['id']),
      proofRequestServerId: serializer.fromJson<String?>(
        json['proofRequestServerId'],
      ),
      clientProofUuid: serializer.fromJson<String?>(json['clientProofUuid']),
      title: serializer.fromJson<String>(json['title']),
      location: serializer.fromJson<String>(json['location']),
      requiredJson: serializer.fromJson<String>(json['requiredJson']),
      checklistJson: serializer.fromJson<String>(json['checklistJson']),
      afterPhotoPath: serializer.fromJson<String?>(json['afterPhotoPath']),
      status: serializer.fromJson<String>(json['status']),
      submittedAt: serializer.fromJson<DateTime?>(json['submittedAt']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      comment: serializer.fromJson<String?>(json['comment']),
      checklistAnswersJson: serializer.fromJson<String?>(
        json['checklistAnswersJson'],
      ),
      serverProofStatus: serializer.fromJson<String?>(
        json['serverProofStatus'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'proofRequestServerId': serializer.toJson<String?>(proofRequestServerId),
      'clientProofUuid': serializer.toJson<String?>(clientProofUuid),
      'title': serializer.toJson<String>(title),
      'location': serializer.toJson<String>(location),
      'requiredJson': serializer.toJson<String>(requiredJson),
      'checklistJson': serializer.toJson<String>(checklistJson),
      'afterPhotoPath': serializer.toJson<String?>(afterPhotoPath),
      'status': serializer.toJson<String>(status),
      'submittedAt': serializer.toJson<DateTime?>(submittedAt),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'comment': serializer.toJson<String?>(comment),
      'checklistAnswersJson': serializer.toJson<String?>(checklistAnswersJson),
      'serverProofStatus': serializer.toJson<String?>(serverProofStatus),
    };
  }

  WorkProof copyWith({
    String? id,
    Value<String?> proofRequestServerId = const Value.absent(),
    Value<String?> clientProofUuid = const Value.absent(),
    String? title,
    String? location,
    String? requiredJson,
    String? checklistJson,
    Value<String?> afterPhotoPath = const Value.absent(),
    String? status,
    Value<DateTime?> submittedAt = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<String?> comment = const Value.absent(),
    Value<String?> checklistAnswersJson = const Value.absent(),
    Value<String?> serverProofStatus = const Value.absent(),
  }) => WorkProof(
    id: id ?? this.id,
    proofRequestServerId: proofRequestServerId.present
        ? proofRequestServerId.value
        : this.proofRequestServerId,
    clientProofUuid: clientProofUuid.present
        ? clientProofUuid.value
        : this.clientProofUuid,
    title: title ?? this.title,
    location: location ?? this.location,
    requiredJson: requiredJson ?? this.requiredJson,
    checklistJson: checklistJson ?? this.checklistJson,
    afterPhotoPath: afterPhotoPath.present
        ? afterPhotoPath.value
        : this.afterPhotoPath,
    status: status ?? this.status,
    submittedAt: submittedAt.present ? submittedAt.value : this.submittedAt,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    comment: comment.present ? comment.value : this.comment,
    checklistAnswersJson: checklistAnswersJson.present
        ? checklistAnswersJson.value
        : this.checklistAnswersJson,
    serverProofStatus: serverProofStatus.present
        ? serverProofStatus.value
        : this.serverProofStatus,
  );
  WorkProof copyWithCompanion(WorkProofsCompanion data) {
    return WorkProof(
      id: data.id.present ? data.id.value : this.id,
      proofRequestServerId: data.proofRequestServerId.present
          ? data.proofRequestServerId.value
          : this.proofRequestServerId,
      clientProofUuid: data.clientProofUuid.present
          ? data.clientProofUuid.value
          : this.clientProofUuid,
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
      submittedAt: data.submittedAt.present
          ? data.submittedAt.value
          : this.submittedAt,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      comment: data.comment.present ? data.comment.value : this.comment,
      checklistAnswersJson: data.checklistAnswersJson.present
          ? data.checklistAnswersJson.value
          : this.checklistAnswersJson,
      serverProofStatus: data.serverProofStatus.present
          ? data.serverProofStatus.value
          : this.serverProofStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkProof(')
          ..write('id: $id, ')
          ..write('proofRequestServerId: $proofRequestServerId, ')
          ..write('clientProofUuid: $clientProofUuid, ')
          ..write('title: $title, ')
          ..write('location: $location, ')
          ..write('requiredJson: $requiredJson, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('afterPhotoPath: $afterPhotoPath, ')
          ..write('status: $status, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('comment: $comment, ')
          ..write('checklistAnswersJson: $checklistAnswersJson, ')
          ..write('serverProofStatus: $serverProofStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    proofRequestServerId,
    clientProofUuid,
    title,
    location,
    requiredJson,
    checklistJson,
    afterPhotoPath,
    status,
    submittedAt,
    latitude,
    longitude,
    comment,
    checklistAnswersJson,
    serverProofStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkProof &&
          other.id == this.id &&
          other.proofRequestServerId == this.proofRequestServerId &&
          other.clientProofUuid == this.clientProofUuid &&
          other.title == this.title &&
          other.location == this.location &&
          other.requiredJson == this.requiredJson &&
          other.checklistJson == this.checklistJson &&
          other.afterPhotoPath == this.afterPhotoPath &&
          other.status == this.status &&
          other.submittedAt == this.submittedAt &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.comment == this.comment &&
          other.checklistAnswersJson == this.checklistAnswersJson &&
          other.serverProofStatus == this.serverProofStatus);
}

class WorkProofsCompanion extends UpdateCompanion<WorkProof> {
  final Value<String> id;
  final Value<String?> proofRequestServerId;
  final Value<String?> clientProofUuid;
  final Value<String> title;
  final Value<String> location;
  final Value<String> requiredJson;
  final Value<String> checklistJson;
  final Value<String?> afterPhotoPath;
  final Value<String> status;
  final Value<DateTime?> submittedAt;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> comment;
  final Value<String?> checklistAnswersJson;
  final Value<String?> serverProofStatus;
  final Value<int> rowid;
  const WorkProofsCompanion({
    this.id = const Value.absent(),
    this.proofRequestServerId = const Value.absent(),
    this.clientProofUuid = const Value.absent(),
    this.title = const Value.absent(),
    this.location = const Value.absent(),
    this.requiredJson = const Value.absent(),
    this.checklistJson = const Value.absent(),
    this.afterPhotoPath = const Value.absent(),
    this.status = const Value.absent(),
    this.submittedAt = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.comment = const Value.absent(),
    this.checklistAnswersJson = const Value.absent(),
    this.serverProofStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkProofsCompanion.insert({
    required String id,
    this.proofRequestServerId = const Value.absent(),
    this.clientProofUuid = const Value.absent(),
    required String title,
    required String location,
    required String requiredJson,
    this.checklistJson = const Value.absent(),
    this.afterPhotoPath = const Value.absent(),
    this.status = const Value.absent(),
    this.submittedAt = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.comment = const Value.absent(),
    this.checklistAnswersJson = const Value.absent(),
    this.serverProofStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       location = Value(location),
       requiredJson = Value(requiredJson);
  static Insertable<WorkProof> custom({
    Expression<String>? id,
    Expression<String>? proofRequestServerId,
    Expression<String>? clientProofUuid,
    Expression<String>? title,
    Expression<String>? location,
    Expression<String>? requiredJson,
    Expression<String>? checklistJson,
    Expression<String>? afterPhotoPath,
    Expression<String>? status,
    Expression<DateTime>? submittedAt,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? comment,
    Expression<String>? checklistAnswersJson,
    Expression<String>? serverProofStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (proofRequestServerId != null)
        'proof_request_server_id': proofRequestServerId,
      if (clientProofUuid != null) 'client_proof_uuid': clientProofUuid,
      if (title != null) 'title': title,
      if (location != null) 'location': location,
      if (requiredJson != null) 'required_json': requiredJson,
      if (checklistJson != null) 'checklist_json': checklistJson,
      if (afterPhotoPath != null) 'after_photo_path': afterPhotoPath,
      if (status != null) 'status': status,
      if (submittedAt != null) 'submitted_at': submittedAt,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (comment != null) 'comment': comment,
      if (checklistAnswersJson != null)
        'checklist_answers_json': checklistAnswersJson,
      if (serverProofStatus != null) 'server_proof_status': serverProofStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkProofsCompanion copyWith({
    Value<String>? id,
    Value<String?>? proofRequestServerId,
    Value<String?>? clientProofUuid,
    Value<String>? title,
    Value<String>? location,
    Value<String>? requiredJson,
    Value<String>? checklistJson,
    Value<String?>? afterPhotoPath,
    Value<String>? status,
    Value<DateTime?>? submittedAt,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String?>? comment,
    Value<String?>? checklistAnswersJson,
    Value<String?>? serverProofStatus,
    Value<int>? rowid,
  }) {
    return WorkProofsCompanion(
      id: id ?? this.id,
      proofRequestServerId: proofRequestServerId ?? this.proofRequestServerId,
      clientProofUuid: clientProofUuid ?? this.clientProofUuid,
      title: title ?? this.title,
      location: location ?? this.location,
      requiredJson: requiredJson ?? this.requiredJson,
      checklistJson: checklistJson ?? this.checklistJson,
      afterPhotoPath: afterPhotoPath ?? this.afterPhotoPath,
      status: status ?? this.status,
      submittedAt: submittedAt ?? this.submittedAt,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      comment: comment ?? this.comment,
      checklistAnswersJson: checklistAnswersJson ?? this.checklistAnswersJson,
      serverProofStatus: serverProofStatus ?? this.serverProofStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (proofRequestServerId.present) {
      map['proof_request_server_id'] = Variable<String>(
        proofRequestServerId.value,
      );
    }
    if (clientProofUuid.present) {
      map['client_proof_uuid'] = Variable<String>(clientProofUuid.value);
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
    if (submittedAt.present) {
      map['submitted_at'] = Variable<DateTime>(submittedAt.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    if (checklistAnswersJson.present) {
      map['checklist_answers_json'] = Variable<String>(
        checklistAnswersJson.value,
      );
    }
    if (serverProofStatus.present) {
      map['server_proof_status'] = Variable<String>(serverProofStatus.value);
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
          ..write('proofRequestServerId: $proofRequestServerId, ')
          ..write('clientProofUuid: $clientProofUuid, ')
          ..write('title: $title, ')
          ..write('location: $location, ')
          ..write('requiredJson: $requiredJson, ')
          ..write('checklistJson: $checklistJson, ')
          ..write('afterPhotoPath: $afterPhotoPath, ')
          ..write('status: $status, ')
          ..write('submittedAt: $submittedAt, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('comment: $comment, ')
          ..write('checklistAnswersJson: $checklistAnswersJson, ')
          ..write('serverProofStatus: $serverProofStatus, ')
          ..write('rowid: $rowid')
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
  static const VerificationMeta _missionLocalIdMeta = const VerificationMeta(
    'missionLocalId',
  );
  @override
  late final GeneratedColumn<String> missionLocalId = GeneratedColumn<String>(
    'mission_local_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES missions (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _surveyLocalIdMeta = const VerificationMeta(
    'surveyLocalId',
  );
  @override
  late final GeneratedColumn<int> surveyLocalId = GeneratedColumn<int>(
    'survey_local_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES surveys (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _workProofLocalIdMeta = const VerificationMeta(
    'workProofLocalId',
  );
  @override
  late final GeneratedColumn<String> workProofLocalId = GeneratedColumn<String>(
    'work_proof_local_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES work_proofs (id) ON DELETE RESTRICT',
    ),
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
  static const VerificationMeta _sourceSnapshotJsonMeta =
      const VerificationMeta('sourceSnapshotJson');
  @override
  late final GeneratedColumn<String> sourceSnapshotJson =
      GeneratedColumn<String>(
        'source_snapshot_json',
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
  static const VerificationMeta _attemptCountMeta = const VerificationMeta(
    'attemptCount',
  );
  @override
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
    'attempt_count',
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
  static const VerificationMeta _lastAttemptAtMeta = const VerificationMeta(
    'lastAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastAttemptAt =
      GeneratedColumn<DateTime>(
        'last_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    missionId,
    missionLocalId,
    surveyLocalId,
    workProofLocalId,
    kind,
    detail,
    filePath,
    sourceSnapshotJson,
    totalBytes,
    sentBytes,
    status,
    attemptCount,
    lastError,
    lastAttemptAt,
    nextAttemptAt,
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
    if (data.containsKey('mission_local_id')) {
      context.handle(
        _missionLocalIdMeta,
        missionLocalId.isAcceptableOrUnknown(
          data['mission_local_id']!,
          _missionLocalIdMeta,
        ),
      );
    }
    if (data.containsKey('survey_local_id')) {
      context.handle(
        _surveyLocalIdMeta,
        surveyLocalId.isAcceptableOrUnknown(
          data['survey_local_id']!,
          _surveyLocalIdMeta,
        ),
      );
    }
    if (data.containsKey('work_proof_local_id')) {
      context.handle(
        _workProofLocalIdMeta,
        workProofLocalId.isAcceptableOrUnknown(
          data['work_proof_local_id']!,
          _workProofLocalIdMeta,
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
    if (data.containsKey('source_snapshot_json')) {
      context.handle(
        _sourceSnapshotJsonMeta,
        sourceSnapshotJson.isAcceptableOrUnknown(
          data['source_snapshot_json']!,
          _sourceSnapshotJsonMeta,
        ),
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
    if (data.containsKey('attempt_count')) {
      context.handle(
        _attemptCountMeta,
        attemptCount.isAcceptableOrUnknown(
          data['attempt_count']!,
          _attemptCountMeta,
        ),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('last_attempt_at')) {
      context.handle(
        _lastAttemptAtMeta,
        lastAttemptAt.isAcceptableOrUnknown(
          data['last_attempt_at']!,
          _lastAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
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
      missionLocalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mission_local_id'],
      ),
      surveyLocalId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}survey_local_id'],
      ),
      workProofLocalId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_proof_local_id'],
      ),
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
      sourceSnapshotJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_snapshot_json'],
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
      attemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_count'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      lastAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_attempt_at'],
      ),
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      ),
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
  final String? missionLocalId;
  final int? surveyLocalId;
  final String? workProofLocalId;
  final String kind;
  final String detail;
  final String? filePath;
  final String? sourceSnapshotJson;
  final int totalBytes;
  final int sentBytes;
  final String status;
  final int attemptCount;
  final String? lastError;
  final DateTime? lastAttemptAt;
  final DateTime? nextAttemptAt;
  const SyncItem({
    required this.id,
    required this.missionId,
    this.missionLocalId,
    this.surveyLocalId,
    this.workProofLocalId,
    required this.kind,
    required this.detail,
    this.filePath,
    this.sourceSnapshotJson,
    required this.totalBytes,
    required this.sentBytes,
    required this.status,
    required this.attemptCount,
    this.lastError,
    this.lastAttemptAt,
    this.nextAttemptAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['mission_id'] = Variable<String>(missionId);
    if (!nullToAbsent || missionLocalId != null) {
      map['mission_local_id'] = Variable<String>(missionLocalId);
    }
    if (!nullToAbsent || surveyLocalId != null) {
      map['survey_local_id'] = Variable<int>(surveyLocalId);
    }
    if (!nullToAbsent || workProofLocalId != null) {
      map['work_proof_local_id'] = Variable<String>(workProofLocalId);
    }
    map['kind'] = Variable<String>(kind);
    map['detail'] = Variable<String>(detail);
    if (!nullToAbsent || filePath != null) {
      map['file_path'] = Variable<String>(filePath);
    }
    if (!nullToAbsent || sourceSnapshotJson != null) {
      map['source_snapshot_json'] = Variable<String>(sourceSnapshotJson);
    }
    map['total_bytes'] = Variable<int>(totalBytes);
    map['sent_bytes'] = Variable<int>(sentBytes);
    map['status'] = Variable<String>(status);
    map['attempt_count'] = Variable<int>(attemptCount);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || lastAttemptAt != null) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt);
    }
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    return map;
  }

  SyncItemsCompanion toCompanion(bool nullToAbsent) {
    return SyncItemsCompanion(
      id: Value(id),
      missionId: Value(missionId),
      missionLocalId: missionLocalId == null && nullToAbsent
          ? const Value.absent()
          : Value(missionLocalId),
      surveyLocalId: surveyLocalId == null && nullToAbsent
          ? const Value.absent()
          : Value(surveyLocalId),
      workProofLocalId: workProofLocalId == null && nullToAbsent
          ? const Value.absent()
          : Value(workProofLocalId),
      kind: Value(kind),
      detail: Value(detail),
      filePath: filePath == null && nullToAbsent
          ? const Value.absent()
          : Value(filePath),
      sourceSnapshotJson: sourceSnapshotJson == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceSnapshotJson),
      totalBytes: Value(totalBytes),
      sentBytes: Value(sentBytes),
      status: Value(status),
      attemptCount: Value(attemptCount),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastAttemptAt: lastAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAttemptAt),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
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
      missionLocalId: serializer.fromJson<String?>(json['missionLocalId']),
      surveyLocalId: serializer.fromJson<int?>(json['surveyLocalId']),
      workProofLocalId: serializer.fromJson<String?>(json['workProofLocalId']),
      kind: serializer.fromJson<String>(json['kind']),
      detail: serializer.fromJson<String>(json['detail']),
      filePath: serializer.fromJson<String?>(json['filePath']),
      sourceSnapshotJson: serializer.fromJson<String?>(
        json['sourceSnapshotJson'],
      ),
      totalBytes: serializer.fromJson<int>(json['totalBytes']),
      sentBytes: serializer.fromJson<int>(json['sentBytes']),
      status: serializer.fromJson<String>(json['status']),
      attemptCount: serializer.fromJson<int>(json['attemptCount']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastAttemptAt: serializer.fromJson<DateTime?>(json['lastAttemptAt']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'missionId': serializer.toJson<String>(missionId),
      'missionLocalId': serializer.toJson<String?>(missionLocalId),
      'surveyLocalId': serializer.toJson<int?>(surveyLocalId),
      'workProofLocalId': serializer.toJson<String?>(workProofLocalId),
      'kind': serializer.toJson<String>(kind),
      'detail': serializer.toJson<String>(detail),
      'filePath': serializer.toJson<String?>(filePath),
      'sourceSnapshotJson': serializer.toJson<String?>(sourceSnapshotJson),
      'totalBytes': serializer.toJson<int>(totalBytes),
      'sentBytes': serializer.toJson<int>(sentBytes),
      'status': serializer.toJson<String>(status),
      'attemptCount': serializer.toJson<int>(attemptCount),
      'lastError': serializer.toJson<String?>(lastError),
      'lastAttemptAt': serializer.toJson<DateTime?>(lastAttemptAt),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
    };
  }

  SyncItem copyWith({
    int? id,
    String? missionId,
    Value<String?> missionLocalId = const Value.absent(),
    Value<int?> surveyLocalId = const Value.absent(),
    Value<String?> workProofLocalId = const Value.absent(),
    String? kind,
    String? detail,
    Value<String?> filePath = const Value.absent(),
    Value<String?> sourceSnapshotJson = const Value.absent(),
    int? totalBytes,
    int? sentBytes,
    String? status,
    int? attemptCount,
    Value<String?> lastError = const Value.absent(),
    Value<DateTime?> lastAttemptAt = const Value.absent(),
    Value<DateTime?> nextAttemptAt = const Value.absent(),
  }) => SyncItem(
    id: id ?? this.id,
    missionId: missionId ?? this.missionId,
    missionLocalId: missionLocalId.present
        ? missionLocalId.value
        : this.missionLocalId,
    surveyLocalId: surveyLocalId.present
        ? surveyLocalId.value
        : this.surveyLocalId,
    workProofLocalId: workProofLocalId.present
        ? workProofLocalId.value
        : this.workProofLocalId,
    kind: kind ?? this.kind,
    detail: detail ?? this.detail,
    filePath: filePath.present ? filePath.value : this.filePath,
    sourceSnapshotJson: sourceSnapshotJson.present
        ? sourceSnapshotJson.value
        : this.sourceSnapshotJson,
    totalBytes: totalBytes ?? this.totalBytes,
    sentBytes: sentBytes ?? this.sentBytes,
    status: status ?? this.status,
    attemptCount: attemptCount ?? this.attemptCount,
    lastError: lastError.present ? lastError.value : this.lastError,
    lastAttemptAt: lastAttemptAt.present
        ? lastAttemptAt.value
        : this.lastAttemptAt,
    nextAttemptAt: nextAttemptAt.present
        ? nextAttemptAt.value
        : this.nextAttemptAt,
  );
  SyncItem copyWithCompanion(SyncItemsCompanion data) {
    return SyncItem(
      id: data.id.present ? data.id.value : this.id,
      missionId: data.missionId.present ? data.missionId.value : this.missionId,
      missionLocalId: data.missionLocalId.present
          ? data.missionLocalId.value
          : this.missionLocalId,
      surveyLocalId: data.surveyLocalId.present
          ? data.surveyLocalId.value
          : this.surveyLocalId,
      workProofLocalId: data.workProofLocalId.present
          ? data.workProofLocalId.value
          : this.workProofLocalId,
      kind: data.kind.present ? data.kind.value : this.kind,
      detail: data.detail.present ? data.detail.value : this.detail,
      filePath: data.filePath.present ? data.filePath.value : this.filePath,
      sourceSnapshotJson: data.sourceSnapshotJson.present
          ? data.sourceSnapshotJson.value
          : this.sourceSnapshotJson,
      totalBytes: data.totalBytes.present
          ? data.totalBytes.value
          : this.totalBytes,
      sentBytes: data.sentBytes.present ? data.sentBytes.value : this.sentBytes,
      status: data.status.present ? data.status.value : this.status,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastAttemptAt: data.lastAttemptAt.present
          ? data.lastAttemptAt.value
          : this.lastAttemptAt,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncItem(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('missionLocalId: $missionLocalId, ')
          ..write('surveyLocalId: $surveyLocalId, ')
          ..write('workProofLocalId: $workProofLocalId, ')
          ..write('kind: $kind, ')
          ..write('detail: $detail, ')
          ..write('filePath: $filePath, ')
          ..write('sourceSnapshotJson: $sourceSnapshotJson, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('sentBytes: $sentBytes, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('lastError: $lastError, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('nextAttemptAt: $nextAttemptAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    missionId,
    missionLocalId,
    surveyLocalId,
    workProofLocalId,
    kind,
    detail,
    filePath,
    sourceSnapshotJson,
    totalBytes,
    sentBytes,
    status,
    attemptCount,
    lastError,
    lastAttemptAt,
    nextAttemptAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncItem &&
          other.id == this.id &&
          other.missionId == this.missionId &&
          other.missionLocalId == this.missionLocalId &&
          other.surveyLocalId == this.surveyLocalId &&
          other.workProofLocalId == this.workProofLocalId &&
          other.kind == this.kind &&
          other.detail == this.detail &&
          other.filePath == this.filePath &&
          other.sourceSnapshotJson == this.sourceSnapshotJson &&
          other.totalBytes == this.totalBytes &&
          other.sentBytes == this.sentBytes &&
          other.status == this.status &&
          other.attemptCount == this.attemptCount &&
          other.lastError == this.lastError &&
          other.lastAttemptAt == this.lastAttemptAt &&
          other.nextAttemptAt == this.nextAttemptAt);
}

class SyncItemsCompanion extends UpdateCompanion<SyncItem> {
  final Value<int> id;
  final Value<String> missionId;
  final Value<String?> missionLocalId;
  final Value<int?> surveyLocalId;
  final Value<String?> workProofLocalId;
  final Value<String> kind;
  final Value<String> detail;
  final Value<String?> filePath;
  final Value<String?> sourceSnapshotJson;
  final Value<int> totalBytes;
  final Value<int> sentBytes;
  final Value<String> status;
  final Value<int> attemptCount;
  final Value<String?> lastError;
  final Value<DateTime?> lastAttemptAt;
  final Value<DateTime?> nextAttemptAt;
  const SyncItemsCompanion({
    this.id = const Value.absent(),
    this.missionId = const Value.absent(),
    this.missionLocalId = const Value.absent(),
    this.surveyLocalId = const Value.absent(),
    this.workProofLocalId = const Value.absent(),
    this.kind = const Value.absent(),
    this.detail = const Value.absent(),
    this.filePath = const Value.absent(),
    this.sourceSnapshotJson = const Value.absent(),
    this.totalBytes = const Value.absent(),
    this.sentBytes = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
  });
  SyncItemsCompanion.insert({
    this.id = const Value.absent(),
    required String missionId,
    this.missionLocalId = const Value.absent(),
    this.surveyLocalId = const Value.absent(),
    this.workProofLocalId = const Value.absent(),
    required String kind,
    this.detail = const Value.absent(),
    this.filePath = const Value.absent(),
    this.sourceSnapshotJson = const Value.absent(),
    required int totalBytes,
    this.sentBytes = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
  }) : missionId = Value(missionId),
       kind = Value(kind),
       totalBytes = Value(totalBytes);
  static Insertable<SyncItem> custom({
    Expression<int>? id,
    Expression<String>? missionId,
    Expression<String>? missionLocalId,
    Expression<int>? surveyLocalId,
    Expression<String>? workProofLocalId,
    Expression<String>? kind,
    Expression<String>? detail,
    Expression<String>? filePath,
    Expression<String>? sourceSnapshotJson,
    Expression<int>? totalBytes,
    Expression<int>? sentBytes,
    Expression<String>? status,
    Expression<int>? attemptCount,
    Expression<String>? lastError,
    Expression<DateTime>? lastAttemptAt,
    Expression<DateTime>? nextAttemptAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (missionId != null) 'mission_id': missionId,
      if (missionLocalId != null) 'mission_local_id': missionLocalId,
      if (surveyLocalId != null) 'survey_local_id': surveyLocalId,
      if (workProofLocalId != null) 'work_proof_local_id': workProofLocalId,
      if (kind != null) 'kind': kind,
      if (detail != null) 'detail': detail,
      if (filePath != null) 'file_path': filePath,
      if (sourceSnapshotJson != null)
        'source_snapshot_json': sourceSnapshotJson,
      if (totalBytes != null) 'total_bytes': totalBytes,
      if (sentBytes != null) 'sent_bytes': sentBytes,
      if (status != null) 'status': status,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (lastError != null) 'last_error': lastError,
      if (lastAttemptAt != null) 'last_attempt_at': lastAttemptAt,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
    });
  }

  SyncItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? missionId,
    Value<String?>? missionLocalId,
    Value<int?>? surveyLocalId,
    Value<String?>? workProofLocalId,
    Value<String>? kind,
    Value<String>? detail,
    Value<String?>? filePath,
    Value<String?>? sourceSnapshotJson,
    Value<int>? totalBytes,
    Value<int>? sentBytes,
    Value<String>? status,
    Value<int>? attemptCount,
    Value<String?>? lastError,
    Value<DateTime?>? lastAttemptAt,
    Value<DateTime?>? nextAttemptAt,
  }) {
    return SyncItemsCompanion(
      id: id ?? this.id,
      missionId: missionId ?? this.missionId,
      missionLocalId: missionLocalId ?? this.missionLocalId,
      surveyLocalId: surveyLocalId ?? this.surveyLocalId,
      workProofLocalId: workProofLocalId ?? this.workProofLocalId,
      kind: kind ?? this.kind,
      detail: detail ?? this.detail,
      filePath: filePath ?? this.filePath,
      sourceSnapshotJson: sourceSnapshotJson ?? this.sourceSnapshotJson,
      totalBytes: totalBytes ?? this.totalBytes,
      sentBytes: sentBytes ?? this.sentBytes,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      lastError: lastError ?? this.lastError,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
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
    if (missionLocalId.present) {
      map['mission_local_id'] = Variable<String>(missionLocalId.value);
    }
    if (surveyLocalId.present) {
      map['survey_local_id'] = Variable<int>(surveyLocalId.value);
    }
    if (workProofLocalId.present) {
      map['work_proof_local_id'] = Variable<String>(workProofLocalId.value);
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
    if (sourceSnapshotJson.present) {
      map['source_snapshot_json'] = Variable<String>(sourceSnapshotJson.value);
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
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastAttemptAt.present) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncItemsCompanion(')
          ..write('id: $id, ')
          ..write('missionId: $missionId, ')
          ..write('missionLocalId: $missionLocalId, ')
          ..write('surveyLocalId: $surveyLocalId, ')
          ..write('workProofLocalId: $workProofLocalId, ')
          ..write('kind: $kind, ')
          ..write('detail: $detail, ')
          ..write('filePath: $filePath, ')
          ..write('sourceSnapshotJson: $sourceSnapshotJson, ')
          ..write('totalBytes: $totalBytes, ')
          ..write('sentBytes: $sentBytes, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('lastError: $lastError, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('nextAttemptAt: $nextAttemptAt')
          ..write(')'))
        .toString();
  }
}

class $AnomalyPhotosTable extends AnomalyPhotos
    with TableInfo<$AnomalyPhotosTable, AnomalyPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AnomalyPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _anomalyIdMeta = const VerificationMeta(
    'anomalyId',
  );
  @override
  late final GeneratedColumn<int> anomalyId = GeneratedColumn<int>(
    'anomaly_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES anomalies (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _photoIdMeta = const VerificationMeta(
    'photoId',
  );
  @override
  late final GeneratedColumn<int> photoId = GeneratedColumn<int>(
    'photo_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES photos (id) ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [anomalyId, photoId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anomaly_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<AnomalyPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('anomaly_id')) {
      context.handle(
        _anomalyIdMeta,
        anomalyId.isAcceptableOrUnknown(data['anomaly_id']!, _anomalyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_anomalyIdMeta);
    }
    if (data.containsKey('photo_id')) {
      context.handle(
        _photoIdMeta,
        photoId.isAcceptableOrUnknown(data['photo_id']!, _photoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_photoIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {anomalyId, photoId};
  @override
  AnomalyPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AnomalyPhoto(
      anomalyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anomaly_id'],
      )!,
      photoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photo_id'],
      )!,
    );
  }

  @override
  $AnomalyPhotosTable createAlias(String alias) {
    return $AnomalyPhotosTable(attachedDatabase, alias);
  }
}

class AnomalyPhoto extends DataClass implements Insertable<AnomalyPhoto> {
  final int anomalyId;
  final int photoId;
  const AnomalyPhoto({required this.anomalyId, required this.photoId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['anomaly_id'] = Variable<int>(anomalyId);
    map['photo_id'] = Variable<int>(photoId);
    return map;
  }

  AnomalyPhotosCompanion toCompanion(bool nullToAbsent) {
    return AnomalyPhotosCompanion(
      anomalyId: Value(anomalyId),
      photoId: Value(photoId),
    );
  }

  factory AnomalyPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AnomalyPhoto(
      anomalyId: serializer.fromJson<int>(json['anomalyId']),
      photoId: serializer.fromJson<int>(json['photoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'anomalyId': serializer.toJson<int>(anomalyId),
      'photoId': serializer.toJson<int>(photoId),
    };
  }

  AnomalyPhoto copyWith({int? anomalyId, int? photoId}) => AnomalyPhoto(
    anomalyId: anomalyId ?? this.anomalyId,
    photoId: photoId ?? this.photoId,
  );
  AnomalyPhoto copyWithCompanion(AnomalyPhotosCompanion data) {
    return AnomalyPhoto(
      anomalyId: data.anomalyId.present ? data.anomalyId.value : this.anomalyId,
      photoId: data.photoId.present ? data.photoId.value : this.photoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AnomalyPhoto(')
          ..write('anomalyId: $anomalyId, ')
          ..write('photoId: $photoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(anomalyId, photoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AnomalyPhoto &&
          other.anomalyId == this.anomalyId &&
          other.photoId == this.photoId);
}

class AnomalyPhotosCompanion extends UpdateCompanion<AnomalyPhoto> {
  final Value<int> anomalyId;
  final Value<int> photoId;
  final Value<int> rowid;
  const AnomalyPhotosCompanion({
    this.anomalyId = const Value.absent(),
    this.photoId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AnomalyPhotosCompanion.insert({
    required int anomalyId,
    required int photoId,
    this.rowid = const Value.absent(),
  }) : anomalyId = Value(anomalyId),
       photoId = Value(photoId);
  static Insertable<AnomalyPhoto> custom({
    Expression<int>? anomalyId,
    Expression<int>? photoId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (anomalyId != null) 'anomaly_id': anomalyId,
      if (photoId != null) 'photo_id': photoId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AnomalyPhotosCompanion copyWith({
    Value<int>? anomalyId,
    Value<int>? photoId,
    Value<int>? rowid,
  }) {
    return AnomalyPhotosCompanion(
      anomalyId: anomalyId ?? this.anomalyId,
      photoId: photoId ?? this.photoId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (anomalyId.present) {
      map['anomaly_id'] = Variable<int>(anomalyId.value);
    }
    if (photoId.present) {
      map['photo_id'] = Variable<int>(photoId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AnomalyPhotosCompanion(')
          ..write('anomalyId: $anomalyId, ')
          ..write('photoId: $photoId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProofPhotosTable extends ProofPhotos
    with TableInfo<$ProofPhotosTable, ProofPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProofPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _workProofIdMeta = const VerificationMeta(
    'workProofId',
  );
  @override
  late final GeneratedColumn<String> workProofId = GeneratedColumn<String>(
    'work_proof_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES work_proofs (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _photoIdMeta = const VerificationMeta(
    'photoId',
  );
  @override
  late final GeneratedColumn<int> photoId = GeneratedColumn<int>(
    'photo_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES photos (id) ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [workProofId, photoId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'proof_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProofPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('work_proof_id')) {
      context.handle(
        _workProofIdMeta,
        workProofId.isAcceptableOrUnknown(
          data['work_proof_id']!,
          _workProofIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workProofIdMeta);
    }
    if (data.containsKey('photo_id')) {
      context.handle(
        _photoIdMeta,
        photoId.isAcceptableOrUnknown(data['photo_id']!, _photoIdMeta),
      );
    } else if (isInserting) {
      context.missing(_photoIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {workProofId, photoId};
  @override
  ProofPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProofPhoto(
      workProofId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}work_proof_id'],
      )!,
      photoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photo_id'],
      )!,
    );
  }

  @override
  $ProofPhotosTable createAlias(String alias) {
    return $ProofPhotosTable(attachedDatabase, alias);
  }
}

class ProofPhoto extends DataClass implements Insertable<ProofPhoto> {
  final String workProofId;
  final int photoId;
  const ProofPhoto({required this.workProofId, required this.photoId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['work_proof_id'] = Variable<String>(workProofId);
    map['photo_id'] = Variable<int>(photoId);
    return map;
  }

  ProofPhotosCompanion toCompanion(bool nullToAbsent) {
    return ProofPhotosCompanion(
      workProofId: Value(workProofId),
      photoId: Value(photoId),
    );
  }

  factory ProofPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProofPhoto(
      workProofId: serializer.fromJson<String>(json['workProofId']),
      photoId: serializer.fromJson<int>(json['photoId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'workProofId': serializer.toJson<String>(workProofId),
      'photoId': serializer.toJson<int>(photoId),
    };
  }

  ProofPhoto copyWith({String? workProofId, int? photoId}) => ProofPhoto(
    workProofId: workProofId ?? this.workProofId,
    photoId: photoId ?? this.photoId,
  );
  ProofPhoto copyWithCompanion(ProofPhotosCompanion data) {
    return ProofPhoto(
      workProofId: data.workProofId.present
          ? data.workProofId.value
          : this.workProofId,
      photoId: data.photoId.present ? data.photoId.value : this.photoId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProofPhoto(')
          ..write('workProofId: $workProofId, ')
          ..write('photoId: $photoId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(workProofId, photoId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProofPhoto &&
          other.workProofId == this.workProofId &&
          other.photoId == this.photoId);
}

class ProofPhotosCompanion extends UpdateCompanion<ProofPhoto> {
  final Value<String> workProofId;
  final Value<int> photoId;
  final Value<int> rowid;
  const ProofPhotosCompanion({
    this.workProofId = const Value.absent(),
    this.photoId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProofPhotosCompanion.insert({
    required String workProofId,
    required int photoId,
    this.rowid = const Value.absent(),
  }) : workProofId = Value(workProofId),
       photoId = Value(photoId);
  static Insertable<ProofPhoto> custom({
    Expression<String>? workProofId,
    Expression<int>? photoId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (workProofId != null) 'work_proof_id': workProofId,
      if (photoId != null) 'photo_id': photoId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProofPhotosCompanion copyWith({
    Value<String>? workProofId,
    Value<int>? photoId,
    Value<int>? rowid,
  }) {
    return ProofPhotosCompanion(
      workProofId: workProofId ?? this.workProofId,
      photoId: photoId ?? this.photoId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (workProofId.present) {
      map['work_proof_id'] = Variable<String>(workProofId.value);
    }
    if (photoId.present) {
      map['photo_id'] = Variable<int>(photoId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProofPhotosCompanion(')
          ..write('workProofId: $workProofId, ')
          ..write('photoId: $photoId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncItemDependenciesTable extends SyncItemDependencies
    with TableInfo<$SyncItemDependenciesTable, SyncItemDependency> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncItemDependenciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _syncItemIdMeta = const VerificationMeta(
    'syncItemId',
  );
  @override
  late final GeneratedColumn<int> syncItemId = GeneratedColumn<int>(
    'sync_item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sync_items (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _dependsOnSyncItemIdMeta =
      const VerificationMeta('dependsOnSyncItemId');
  @override
  late final GeneratedColumn<int> dependsOnSyncItemId = GeneratedColumn<int>(
    'depends_on_sync_item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sync_items (id) ON DELETE RESTRICT',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [syncItemId, dependsOnSyncItemId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_item_dependencies';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncItemDependency> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('sync_item_id')) {
      context.handle(
        _syncItemIdMeta,
        syncItemId.isAcceptableOrUnknown(
          data['sync_item_id']!,
          _syncItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_syncItemIdMeta);
    }
    if (data.containsKey('depends_on_sync_item_id')) {
      context.handle(
        _dependsOnSyncItemIdMeta,
        dependsOnSyncItemId.isAcceptableOrUnknown(
          data['depends_on_sync_item_id']!,
          _dependsOnSyncItemIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dependsOnSyncItemIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {syncItemId, dependsOnSyncItemId};
  @override
  SyncItemDependency map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncItemDependency(
      syncItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_item_id'],
      )!,
      dependsOnSyncItemId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}depends_on_sync_item_id'],
      )!,
    );
  }

  @override
  $SyncItemDependenciesTable createAlias(String alias) {
    return $SyncItemDependenciesTable(attachedDatabase, alias);
  }
}

class SyncItemDependency extends DataClass
    implements Insertable<SyncItemDependency> {
  final int syncItemId;
  final int dependsOnSyncItemId;
  const SyncItemDependency({
    required this.syncItemId,
    required this.dependsOnSyncItemId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['sync_item_id'] = Variable<int>(syncItemId);
    map['depends_on_sync_item_id'] = Variable<int>(dependsOnSyncItemId);
    return map;
  }

  SyncItemDependenciesCompanion toCompanion(bool nullToAbsent) {
    return SyncItemDependenciesCompanion(
      syncItemId: Value(syncItemId),
      dependsOnSyncItemId: Value(dependsOnSyncItemId),
    );
  }

  factory SyncItemDependency.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncItemDependency(
      syncItemId: serializer.fromJson<int>(json['syncItemId']),
      dependsOnSyncItemId: serializer.fromJson<int>(
        json['dependsOnSyncItemId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'syncItemId': serializer.toJson<int>(syncItemId),
      'dependsOnSyncItemId': serializer.toJson<int>(dependsOnSyncItemId),
    };
  }

  SyncItemDependency copyWith({int? syncItemId, int? dependsOnSyncItemId}) =>
      SyncItemDependency(
        syncItemId: syncItemId ?? this.syncItemId,
        dependsOnSyncItemId: dependsOnSyncItemId ?? this.dependsOnSyncItemId,
      );
  SyncItemDependency copyWithCompanion(SyncItemDependenciesCompanion data) {
    return SyncItemDependency(
      syncItemId: data.syncItemId.present
          ? data.syncItemId.value
          : this.syncItemId,
      dependsOnSyncItemId: data.dependsOnSyncItemId.present
          ? data.dependsOnSyncItemId.value
          : this.dependsOnSyncItemId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncItemDependency(')
          ..write('syncItemId: $syncItemId, ')
          ..write('dependsOnSyncItemId: $dependsOnSyncItemId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(syncItemId, dependsOnSyncItemId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncItemDependency &&
          other.syncItemId == this.syncItemId &&
          other.dependsOnSyncItemId == this.dependsOnSyncItemId);
}

class SyncItemDependenciesCompanion
    extends UpdateCompanion<SyncItemDependency> {
  final Value<int> syncItemId;
  final Value<int> dependsOnSyncItemId;
  final Value<int> rowid;
  const SyncItemDependenciesCompanion({
    this.syncItemId = const Value.absent(),
    this.dependsOnSyncItemId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncItemDependenciesCompanion.insert({
    required int syncItemId,
    required int dependsOnSyncItemId,
    this.rowid = const Value.absent(),
  }) : syncItemId = Value(syncItemId),
       dependsOnSyncItemId = Value(dependsOnSyncItemId);
  static Insertable<SyncItemDependency> custom({
    Expression<int>? syncItemId,
    Expression<int>? dependsOnSyncItemId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (syncItemId != null) 'sync_item_id': syncItemId,
      if (dependsOnSyncItemId != null)
        'depends_on_sync_item_id': dependsOnSyncItemId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncItemDependenciesCompanion copyWith({
    Value<int>? syncItemId,
    Value<int>? dependsOnSyncItemId,
    Value<int>? rowid,
  }) {
    return SyncItemDependenciesCompanion(
      syncItemId: syncItemId ?? this.syncItemId,
      dependsOnSyncItemId: dependsOnSyncItemId ?? this.dependsOnSyncItemId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (syncItemId.present) {
      map['sync_item_id'] = Variable<int>(syncItemId.value);
    }
    if (dependsOnSyncItemId.present) {
      map['depends_on_sync_item_id'] = Variable<int>(dependsOnSyncItemId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncItemDependenciesCompanion(')
          ..write('syncItemId: $syncItemId, ')
          ..write('dependsOnSyncItemId: $dependsOnSyncItemId, ')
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
  late final $SurveysTable surveys = $SurveysTable(this);
  late final $PhotosTable photos = $PhotosTable(this);
  late final $AnomaliesTable anomalies = $AnomaliesTable(this);
  late final $DetectionsTable detections = $DetectionsTable(this);
  late final $SpeedPointsTable speedPoints = $SpeedPointsTable(this);
  late final $SpeedMeasuresTable speedMeasures = $SpeedMeasuresTable(this);
  late final $GpsPointsTable gpsPoints = $GpsPointsTable(this);
  late final $WorkProofsTable workProofs = $WorkProofsTable(this);
  late final $SyncItemsTable syncItems = $SyncItemsTable(this);
  late final $AnomalyPhotosTable anomalyPhotos = $AnomalyPhotosTable(this);
  late final $ProofPhotosTable proofPhotos = $ProofPhotosTable(this);
  late final $SyncItemDependenciesTable syncItemDependencies =
      $SyncItemDependenciesTable(this);
  late final Index missionsServerIdUq = Index(
    'missions_server_id_uq',
    'CREATE UNIQUE INDEX missions_server_id_uq ON missions (server_id)',
  );
  late final Index surveysClientUuidUq = Index(
    'surveys_client_uuid_uq',
    'CREATE UNIQUE INDEX surveys_client_uuid_uq ON surveys (client_uuid)',
  );
  late final Index surveysMissionIdIdx = Index(
    'surveys_mission_id_idx',
    'CREATE INDEX surveys_mission_id_idx ON surveys (mission_id)',
  );
  late final Index photosClientUuidUq = Index(
    'photos_client_uuid_uq',
    'CREATE UNIQUE INDEX photos_client_uuid_uq ON photos (client_uuid)',
  );
  late final Index photosLocalPathUq = Index(
    'photos_local_path_uq',
    'CREATE UNIQUE INDEX photos_local_path_uq ON photos (local_path)',
  );
  late final Index anomaliesMissionIdIdx = Index(
    'anomalies_mission_id_idx',
    'CREATE INDEX anomalies_mission_id_idx ON anomalies (mission_id)',
  );
  late final Index anomaliesClientUuidUq = Index(
    'anomalies_client_uuid_uq',
    'CREATE UNIQUE INDEX anomalies_client_uuid_uq ON anomalies (client_uuid)',
  );
  late final Index anomaliesSurveyIdIdx = Index(
    'anomalies_survey_id_idx',
    'CREATE INDEX anomalies_survey_id_idx ON anomalies (survey_id)',
  );
  late final Index detectionsMissionIdIdx = Index(
    'detections_mission_id_idx',
    'CREATE INDEX detections_mission_id_idx ON detections (mission_id)',
  );
  late final Index detectionsClientUuidUq = Index(
    'detections_client_uuid_uq',
    'CREATE UNIQUE INDEX detections_client_uuid_uq ON detections (client_uuid)',
  );
  late final Index detectionsSurveyIdIdx = Index(
    'detections_survey_id_idx',
    'CREATE INDEX detections_survey_id_idx ON detections (survey_id)',
  );
  late final Index speedPointsClientUuidUq = Index(
    'speed_points_client_uuid_uq',
    'CREATE UNIQUE INDEX speed_points_client_uuid_uq ON speed_points (client_uuid)',
  );
  late final Index speedPointsMissionIdIdx = Index(
    'speed_points_mission_id_idx',
    'CREATE INDEX speed_points_mission_id_idx ON speed_points (mission_id)',
  );
  late final Index speedPointsSurveyIdIdx = Index(
    'speed_points_survey_id_idx',
    'CREATE INDEX speed_points_survey_id_idx ON speed_points (survey_id)',
  );
  late final Index speedMeasuresMissionIdIdx = Index(
    'speed_measures_mission_id_idx',
    'CREATE INDEX speed_measures_mission_id_idx ON speed_measures (mission_id)',
  );
  late final Index speedMeasuresSpeedPointIdIdx = Index(
    'speed_measures_speed_point_id_idx',
    'CREATE INDEX speed_measures_speed_point_id_idx ON speed_measures (speed_point_id)',
  );
  late final Index gpsPointsMissionIdIdx = Index(
    'gps_points_mission_id_idx',
    'CREATE INDEX gps_points_mission_id_idx ON gps_points (mission_id)',
  );
  late final Index gpsPointsSurveyIdIdx = Index(
    'gps_points_survey_id_idx',
    'CREATE INDEX gps_points_survey_id_idx ON gps_points (survey_id)',
  );
  late final Index workProofsRequestServerIdUq = Index(
    'work_proofs_request_server_id_uq',
    'CREATE UNIQUE INDEX work_proofs_request_server_id_uq ON work_proofs (proof_request_server_id)',
  );
  late final Index workProofsClientProofUuidUq = Index(
    'work_proofs_client_proof_uuid_uq',
    'CREATE UNIQUE INDEX work_proofs_client_proof_uuid_uq ON work_proofs (client_proof_uuid)',
  );
  late final Index syncItemsMissionLocalIdIdx = Index(
    'sync_items_mission_local_id_idx',
    'CREATE INDEX sync_items_mission_local_id_idx ON sync_items (mission_local_id)',
  );
  late final Index syncItemsSurveyLocalIdIdx = Index(
    'sync_items_survey_local_id_idx',
    'CREATE INDEX sync_items_survey_local_id_idx ON sync_items (survey_local_id)',
  );
  late final Index syncItemsWorkProofLocalIdIdx = Index(
    'sync_items_work_proof_local_id_idx',
    'CREATE INDEX sync_items_work_proof_local_id_idx ON sync_items (work_proof_local_id)',
  );
  late final Index anomalyPhotosPhotoIdIdx = Index(
    'anomaly_photos_photo_id_idx',
    'CREATE INDEX anomaly_photos_photo_id_idx ON anomaly_photos (photo_id)',
  );
  late final Index proofPhotosPhotoIdIdx = Index(
    'proof_photos_photo_id_idx',
    'CREATE INDEX proof_photos_photo_id_idx ON proof_photos (photo_id)',
  );
  late final Index syncItemDependenciesDependsOnIdx = Index(
    'sync_item_dependencies_depends_on_idx',
    'CREATE INDEX sync_item_dependencies_depends_on_idx ON sync_item_dependencies (depends_on_sync_item_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    agents,
    missions,
    surveys,
    photos,
    anomalies,
    detections,
    speedPoints,
    speedMeasures,
    gpsPoints,
    workProofs,
    syncItems,
    anomalyPhotos,
    proofPhotos,
    syncItemDependencies,
    missionsServerIdUq,
    surveysClientUuidUq,
    surveysMissionIdIdx,
    photosClientUuidUq,
    photosLocalPathUq,
    anomaliesMissionIdIdx,
    anomaliesClientUuidUq,
    anomaliesSurveyIdIdx,
    detectionsMissionIdIdx,
    detectionsClientUuidUq,
    detectionsSurveyIdIdx,
    speedPointsClientUuidUq,
    speedPointsMissionIdIdx,
    speedPointsSurveyIdIdx,
    speedMeasuresMissionIdIdx,
    speedMeasuresSpeedPointIdIdx,
    gpsPointsMissionIdIdx,
    gpsPointsSurveyIdIdx,
    workProofsRequestServerIdUq,
    workProofsClientProofUuidUq,
    syncItemsMissionLocalIdIdx,
    syncItemsSurveyLocalIdIdx,
    syncItemsWorkProofLocalIdIdx,
    anomalyPhotosPhotoIdIdx,
    proofPhotosPhotoIdIdx,
    syncItemDependenciesDependsOnIdx,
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
  Value<String?> serverId,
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
  Value<String?> serverId,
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

  static MultiTypedResultKey<$SurveysTable, List<Survey>> _surveysRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.surveys,
    aliasName: 'missions__id__surveys__mission_id',
  );

  $$SurveysTableProcessedTableManager get surveysRefs {
    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.missionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_surveysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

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

  static MultiTypedResultKey<$SpeedPointsTable, List<SpeedPoint>>
  _speedPointsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.speedPoints,
    aliasName: 'missions__id__speed_points__mission_id',
  );

  $$SpeedPointsTableProcessedTableManager get speedPointsRefs {
    final manager = $$SpeedPointsTableTableManager(
      $_db,
      $_db.speedPoints,
    ).filter((f) => f.missionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_speedPointsRefsTable($_db));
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

  static MultiTypedResultKey<$SyncItemsTable, List<SyncItem>>
  _syncItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.syncItems,
    aliasName: 'missions__id__sync_items__mission_local_id',
  );

  $$SyncItemsTableProcessedTableManager get syncItemsRefs {
    final manager = $$SyncItemsTableTableManager(
      $_db,
      $_db.syncItems,
    ).filter((f) => f.missionLocalId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_syncItemsRefsTable($_db));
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

  ColumnFilters<String> get serverId => $composableBuilder(
    column: $table.serverId,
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

  Expression<bool> surveysRefs(
    Expression<bool> Function($$SurveysTableFilterComposer f) f,
  ) {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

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

  Expression<bool> speedPointsRefs(
    Expression<bool> Function($$SpeedPointsTableFilterComposer f) f,
  ) {
    final $$SpeedPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedPoints,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedPointsTableFilterComposer(
            $db: $db,
            $table: $db.speedPoints,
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

  Expression<bool> syncItemsRefs(
    Expression<bool> Function($$SyncItemsTableFilterComposer f) f,
  ) {
    final $$SyncItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.missionLocalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableFilterComposer(
            $db: $db,
            $table: $db.syncItems,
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

  ColumnOrderings<String> get serverId => $composableBuilder(
    column: $table.serverId,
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

  GeneratedColumn<String> get serverId =>
      $composableBuilder(column: $table.serverId, builder: (column) => column);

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

  Expression<T> surveysRefs<T extends Object>(
    Expression<T> Function($$SurveysTableAnnotationComposer a) f,
  ) {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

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

  Expression<T> speedPointsRefs<T extends Object>(
    Expression<T> Function($$SpeedPointsTableAnnotationComposer a) f,
  ) {
    final $$SpeedPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedPoints,
      getReferencedColumn: (t) => t.missionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.speedPoints,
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

  Expression<T> syncItemsRefs<T extends Object>(
    Expression<T> Function($$SyncItemsTableAnnotationComposer a) f,
  ) {
    final $$SyncItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.missionLocalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.syncItems,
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
            bool surveysRefs,
            bool anomaliesRefs,
            bool detectionsRefs,
            bool speedPointsRefs,
            bool speedMeasuresRefs,
            bool gpsPointsRefs,
            bool syncItemsRefs,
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
                Value<String?> serverId = const Value.absent(),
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
                serverId: serverId,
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
                Value<String?> serverId = const Value.absent(),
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
                serverId: serverId,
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
                surveysRefs = false,
                anomaliesRefs = false,
                detectionsRefs = false,
                speedPointsRefs = false,
                speedMeasuresRefs = false,
                gpsPointsRefs = false,
                syncItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (surveysRefs) db.surveys,
                    if (anomaliesRefs) db.anomalies,
                    if (detectionsRefs) db.detections,
                    if (speedPointsRefs) db.speedPoints,
                    if (speedMeasuresRefs) db.speedMeasures,
                    if (gpsPointsRefs) db.gpsPoints,
                    if (syncItemsRefs) db.syncItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (surveysRefs)
                        await $_getPrefetchedDataByColumns<
                          Mission,
                          $MissionsTable,
                          Survey,
                          $SurveysTable
                        >(
                          currentTable: table,
                          referencedTable: $$MissionsTableReferences
                              ._surveysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).surveysRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mission_id',
                          typedResults: items,
                        ),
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
                      if (speedPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mission,
                          $MissionsTable,
                          SpeedPoint,
                          $SpeedPointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MissionsTableReferences
                              ._speedPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).speedPointsRefs,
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
                      if (syncItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Mission,
                          $MissionsTable,
                          SyncItem,
                          $SyncItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MissionsTableReferences
                              ._syncItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MissionsTableReferences(
                                db,
                                table,
                                p0,
                              ).syncItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'mission_local_id',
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
        bool surveysRefs,
        bool anomaliesRefs,
        bool detectionsRefs,
        bool speedPointsRefs,
        bool speedMeasuresRefs,
        bool gpsPointsRefs,
        bool syncItemsRefs,
      })
    >;
typedef $$SurveysTableCreateCompanionBuilder = SurveysCompanion Function({
  Value<int> id,
  Value<String> clientUuid,
  required String missionId,
  required DateTime startedAt,
  Value<DateTime?> endedAt,
  Value<String> syncStatus,
});
typedef $$SurveysTableUpdateCompanionBuilder = SurveysCompanion Function({
  Value<int> id,
  Value<String> clientUuid,
  Value<String> missionId,
  Value<DateTime> startedAt,
  Value<DateTime?> endedAt,
  Value<String> syncStatus,
});

final class $$SurveysTableReferences
    extends BaseReferences<_$AppDatabase, $SurveysTable, Survey> {
  $$SurveysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MissionsTable _missionIdTable(_$AppDatabase db) =>
      db.missions.createAlias('surveys__mission_id__missions__id');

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

  static MultiTypedResultKey<$AnomaliesTable, List<Anomaly>>
  _anomaliesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anomalies,
    aliasName: 'surveys__id__anomalies__survey_id',
  );

  $$AnomaliesTableProcessedTableManager get anomaliesRefs {
    final manager = $$AnomaliesTableTableManager(
      $_db,
      $_db.anomalies,
    ).filter((f) => f.surveyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_anomaliesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DetectionsTable, List<Detection>>
  _detectionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.detections,
    aliasName: 'surveys__id__detections__survey_id',
  );

  $$DetectionsTableProcessedTableManager get detectionsRefs {
    final manager = $$DetectionsTableTableManager(
      $_db,
      $_db.detections,
    ).filter((f) => f.surveyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_detectionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SpeedPointsTable, List<SpeedPoint>>
  _speedPointsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.speedPoints,
    aliasName: 'surveys__id__speed_points__survey_id',
  );

  $$SpeedPointsTableProcessedTableManager get speedPointsRefs {
    final manager = $$SpeedPointsTableTableManager(
      $_db,
      $_db.speedPoints,
    ).filter((f) => f.surveyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_speedPointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$GpsPointsTable, List<GpsPoint>>
  _gpsPointsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.gpsPoints,
    aliasName: 'surveys__id__gps_points__survey_id',
  );

  $$GpsPointsTableProcessedTableManager get gpsPointsRefs {
    final manager = $$GpsPointsTableTableManager(
      $_db,
      $_db.gpsPoints,
    ).filter((f) => f.surveyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_gpsPointsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SyncItemsTable, List<SyncItem>>
  _syncItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.syncItems,
    aliasName: 'surveys__id__sync_items__survey_local_id',
  );

  $$SyncItemsTableProcessedTableManager get syncItemsRefs {
    final manager = $$SyncItemsTableTableManager(
      $_db,
      $_db.syncItems,
    ).filter((f) => f.surveyLocalId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_syncItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SurveysTableFilterComposer
    extends Composer<_$AppDatabase, $SurveysTable> {
  $$SurveysTableFilterComposer({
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

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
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

  Expression<bool> anomaliesRefs(
    Expression<bool> Function($$AnomaliesTableFilterComposer f) f,
  ) {
    final $$AnomaliesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalies,
      getReferencedColumn: (t) => t.surveyId,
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
      getReferencedColumn: (t) => t.surveyId,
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

  Expression<bool> speedPointsRefs(
    Expression<bool> Function($$SpeedPointsTableFilterComposer f) f,
  ) {
    final $$SpeedPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedPoints,
      getReferencedColumn: (t) => t.surveyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedPointsTableFilterComposer(
            $db: $db,
            $table: $db.speedPoints,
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
      getReferencedColumn: (t) => t.surveyId,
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

  Expression<bool> syncItemsRefs(
    Expression<bool> Function($$SyncItemsTableFilterComposer f) f,
  ) {
    final $$SyncItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.surveyLocalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableFilterComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SurveysTableOrderingComposer
    extends Composer<_$AppDatabase, $SurveysTable> {
  $$SurveysTableOrderingComposer({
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

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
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

class $$SurveysTableAnnotationComposer
    extends Composer<_$AppDatabase, $SurveysTable> {
  $$SurveysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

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

  Expression<T> anomaliesRefs<T extends Object>(
    Expression<T> Function($$AnomaliesTableAnnotationComposer a) f,
  ) {
    final $$AnomaliesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalies,
      getReferencedColumn: (t) => t.surveyId,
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
      getReferencedColumn: (t) => t.surveyId,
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

  Expression<T> speedPointsRefs<T extends Object>(
    Expression<T> Function($$SpeedPointsTableAnnotationComposer a) f,
  ) {
    final $$SpeedPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedPoints,
      getReferencedColumn: (t) => t.surveyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.speedPoints,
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
      getReferencedColumn: (t) => t.surveyId,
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

  Expression<T> syncItemsRefs<T extends Object>(
    Expression<T> Function($$SyncItemsTableAnnotationComposer a) f,
  ) {
    final $$SyncItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.surveyLocalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SurveysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SurveysTable,
          Survey,
          $$SurveysTableFilterComposer,
          $$SurveysTableOrderingComposer,
          $$SurveysTableAnnotationComposer,
          $$SurveysTableCreateCompanionBuilder,
          $$SurveysTableUpdateCompanionBuilder,
          (Survey, $$SurveysTableReferences),
          Survey,
          PrefetchHooks Function({
            bool missionId,
            bool anomaliesRefs,
            bool detectionsRefs,
            bool speedPointsRefs,
            bool gpsPointsRefs,
            bool syncItemsRefs,
          })
        > {
  $$SurveysTableTableManager(_$AppDatabase db, $SurveysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SurveysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SurveysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SurveysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
              }) => SurveysCompanion(
                id: id,
                clientUuid: clientUuid,
                missionId: missionId,
                startedAt: startedAt,
                endedAt: endedAt,
                syncStatus: syncStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                required String missionId,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
              }) => SurveysCompanion.insert(
                id: id,
                clientUuid: clientUuid,
                missionId: missionId,
                startedAt: startedAt,
                endedAt: endedAt,
                syncStatus: syncStatus,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SurveysTable, Survey>(table),
                  $$SurveysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                missionId = false,
                anomaliesRefs = false,
                detectionsRefs = false,
                speedPointsRefs = false,
                gpsPointsRefs = false,
                syncItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anomaliesRefs) db.anomalies,
                    if (detectionsRefs) db.detections,
                    if (speedPointsRefs) db.speedPoints,
                    if (gpsPointsRefs) db.gpsPoints,
                    if (syncItemsRefs) db.syncItems,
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
                        if (missionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.missionId,
                            referencedTable: $$SurveysTableReferences
                                ._missionIdTable(db),
                            referencedColumn: $$SurveysTableReferences
                                ._missionIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anomaliesRefs)
                        await $_getPrefetchedDataByColumns<
                          Survey,
                          $SurveysTable,
                          Anomaly,
                          $AnomaliesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveysTableReferences
                              ._anomaliesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveysTableReferences(
                                db,
                                table,
                                p0,
                              ).anomaliesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'survey_id',
                          typedResults: items,
                        ),
                      if (detectionsRefs)
                        await $_getPrefetchedDataByColumns<
                          Survey,
                          $SurveysTable,
                          Detection,
                          $DetectionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveysTableReferences
                              ._detectionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveysTableReferences(
                                db,
                                table,
                                p0,
                              ).detectionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'survey_id',
                          typedResults: items,
                        ),
                      if (speedPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          Survey,
                          $SurveysTable,
                          SpeedPoint,
                          $SpeedPointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveysTableReferences
                              ._speedPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveysTableReferences(
                                db,
                                table,
                                p0,
                              ).speedPointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'survey_id',
                          typedResults: items,
                        ),
                      if (gpsPointsRefs)
                        await $_getPrefetchedDataByColumns<
                          Survey,
                          $SurveysTable,
                          GpsPoint,
                          $GpsPointsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveysTableReferences
                              ._gpsPointsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveysTableReferences(
                                db,
                                table,
                                p0,
                              ).gpsPointsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'survey_id',
                          typedResults: items,
                        ),
                      if (syncItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Survey,
                          $SurveysTable,
                          SyncItem,
                          $SyncItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SurveysTableReferences
                              ._syncItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SurveysTableReferences(
                                db,
                                table,
                                p0,
                              ).syncItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'survey_local_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SurveysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SurveysTable,
      Survey,
      $$SurveysTableFilterComposer,
      $$SurveysTableOrderingComposer,
      $$SurveysTableAnnotationComposer,
      $$SurveysTableCreateCompanionBuilder,
      $$SurveysTableUpdateCompanionBuilder,
      (Survey, $$SurveysTableReferences),
      Survey,
      PrefetchHooks Function({
        bool missionId,
        bool anomaliesRefs,
        bool detectionsRefs,
        bool speedPointsRefs,
        bool gpsPointsRefs,
        bool syncItemsRefs,
      })
    >;
typedef $$PhotosTableCreateCompanionBuilder = PhotosCompanion Function({
  Value<int> id,
  Value<String> clientUuid,
  required String localPath,
  Value<String?> contentType,
  Value<int?> sizeBytes,
  Value<DateTime?> takenAt,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> stage,
  Value<String> uploadStatus,
});
typedef $$PhotosTableUpdateCompanionBuilder = PhotosCompanion Function({
  Value<int> id,
  Value<String> clientUuid,
  Value<String> localPath,
  Value<String?> contentType,
  Value<int?> sizeBytes,
  Value<DateTime?> takenAt,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> stage,
  Value<String> uploadStatus,
});

final class $$PhotosTableReferences
    extends BaseReferences<_$AppDatabase, $PhotosTable, Photo> {
  $$PhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$AnomalyPhotosTable, List<AnomalyPhoto>>
  _anomalyPhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anomalyPhotos,
    aliasName: 'photos__id__anomaly_photos__photo_id',
  );

  $$AnomalyPhotosTableProcessedTableManager get anomalyPhotosRefs {
    final manager = $$AnomalyPhotosTableTableManager(
      $_db,
      $_db.anomalyPhotos,
    ).filter((f) => f.photoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_anomalyPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProofPhotosTable, List<ProofPhoto>>
  _proofPhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.proofPhotos,
    aliasName: 'photos__id__proof_photos__photo_id',
  );

  $$ProofPhotosTableProcessedTableManager get proofPhotosRefs {
    final manager = $$ProofPhotosTableTableManager(
      $_db,
      $_db.proofPhotos,
    ).filter((f) => f.photoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_proofPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PhotosTableFilterComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableFilterComposer({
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

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> anomalyPhotosRefs(
    Expression<bool> Function($$AnomalyPhotosTableFilterComposer f) f,
  ) {
    final $$AnomalyPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalyPhotos,
      getReferencedColumn: (t) => t.photoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnomalyPhotosTableFilterComposer(
            $db: $db,
            $table: $db.anomalyPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> proofPhotosRefs(
    Expression<bool> Function($$ProofPhotosTableFilterComposer f) f,
  ) {
    final $$ProofPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.proofPhotos,
      getReferencedColumn: (t) => t.photoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofPhotosTableFilterComposer(
            $db: $db,
            $table: $db.proofPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableOrderingComposer({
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

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localPath => $composableBuilder(
    column: $table.localPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $PhotosTable> {
  $$PhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localPath =>
      $composableBuilder(column: $table.localPath, builder: (column) => column);

  GeneratedColumn<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<String> get uploadStatus => $composableBuilder(
    column: $table.uploadStatus,
    builder: (column) => column,
  );

  Expression<T> anomalyPhotosRefs<T extends Object>(
    Expression<T> Function($$AnomalyPhotosTableAnnotationComposer a) f,
  ) {
    final $$AnomalyPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalyPhotos,
      getReferencedColumn: (t) => t.photoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnomalyPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.anomalyPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> proofPhotosRefs<T extends Object>(
    Expression<T> Function($$ProofPhotosTableAnnotationComposer a) f,
  ) {
    final $$ProofPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.proofPhotos,
      getReferencedColumn: (t) => t.photoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.proofPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PhotosTable,
          Photo,
          $$PhotosTableFilterComposer,
          $$PhotosTableOrderingComposer,
          $$PhotosTableAnnotationComposer,
          $$PhotosTableCreateCompanionBuilder,
          $$PhotosTableUpdateCompanionBuilder,
          (Photo, $$PhotosTableReferences),
          Photo,
          PrefetchHooks Function({bool anomalyPhotosRefs, bool proofPhotosRefs})
        > {
  $$PhotosTableTableManager(_$AppDatabase db, $PhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                Value<String> localPath = const Value.absent(),
                Value<String?> contentType = const Value.absent(),
                Value<int?> sizeBytes = const Value.absent(),
                Value<DateTime?> takenAt = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> stage = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
              }) => PhotosCompanion(
                id: id,
                clientUuid: clientUuid,
                localPath: localPath,
                contentType: contentType,
                sizeBytes: sizeBytes,
                takenAt: takenAt,
                latitude: latitude,
                longitude: longitude,
                stage: stage,
                uploadStatus: uploadStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                required String localPath,
                Value<String?> contentType = const Value.absent(),
                Value<int?> sizeBytes = const Value.absent(),
                Value<DateTime?> takenAt = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> stage = const Value.absent(),
                Value<String> uploadStatus = const Value.absent(),
              }) => PhotosCompanion.insert(
                id: id,
                clientUuid: clientUuid,
                localPath: localPath,
                contentType: contentType,
                sizeBytes: sizeBytes,
                takenAt: takenAt,
                latitude: latitude,
                longitude: longitude,
                stage: stage,
                uploadStatus: uploadStatus,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PhotosTable, Photo>(table),
                  $$PhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({anomalyPhotosRefs = false, proofPhotosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anomalyPhotosRefs) db.anomalyPhotos,
                    if (proofPhotosRefs) db.proofPhotos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anomalyPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          Photo,
                          $PhotosTable,
                          AnomalyPhoto,
                          $AnomalyPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$PhotosTableReferences
                              ._anomalyPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PhotosTableReferences(
                                db,
                                table,
                                p0,
                              ).anomalyPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'photo_id',
                          typedResults: items,
                        ),
                      if (proofPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          Photo,
                          $PhotosTable,
                          ProofPhoto,
                          $ProofPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$PhotosTableReferences
                              ._proofPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PhotosTableReferences(
                                db,
                                table,
                                p0,
                              ).proofPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'photo_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PhotosTable,
      Photo,
      $$PhotosTableFilterComposer,
      $$PhotosTableOrderingComposer,
      $$PhotosTableAnnotationComposer,
      $$PhotosTableCreateCompanionBuilder,
      $$PhotosTableUpdateCompanionBuilder,
      (Photo, $$PhotosTableReferences),
      Photo,
      PrefetchHooks Function({bool anomalyPhotosRefs, bool proofPhotosRefs})
    >;
typedef $$AnomaliesTableCreateCompanionBuilder = AnomaliesCompanion Function({
  Value<int> id,
  required String missionId,
  Value<String?> clientUuid,
  Value<int?> surveyId,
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
  Value<String?> clientUuid,
  Value<int?> surveyId,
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

  static $SurveysTable _surveyIdTable(_$AppDatabase db) =>
      db.surveys.createAlias('anomalies__survey_id__surveys__id');

  $$SurveysTableProcessedTableManager? get surveyId {
    final $_column = $_itemColumn<int>('survey_id');
    if ($_column == null) return null;
    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surveyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$AnomalyPhotosTable, List<AnomalyPhoto>>
  _anomalyPhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.anomalyPhotos,
    aliasName: 'anomalies__id__anomaly_photos__anomaly_id',
  );

  $$AnomalyPhotosTableProcessedTableManager get anomalyPhotosRefs {
    final manager = $$AnomalyPhotosTableTableManager(
      $_db,
      $_db.anomalyPhotos,
    ).filter((f) => f.anomalyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_anomalyPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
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

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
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

  $$SurveysTableFilterComposer get surveyId {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> anomalyPhotosRefs(
    Expression<bool> Function($$AnomalyPhotosTableFilterComposer f) f,
  ) {
    final $$AnomalyPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalyPhotos,
      getReferencedColumn: (t) => t.anomalyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnomalyPhotosTableFilterComposer(
            $db: $db,
            $table: $db.anomalyPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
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

  $$SurveysTableOrderingComposer get surveyId {
    final $$SurveysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableOrderingComposer(
            $db: $db,
            $table: $db.surveys,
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

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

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

  $$SurveysTableAnnotationComposer get surveyId {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> anomalyPhotosRefs<T extends Object>(
    Expression<T> Function($$AnomalyPhotosTableAnnotationComposer a) f,
  ) {
    final $$AnomalyPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.anomalyPhotos,
      getReferencedColumn: (t) => t.anomalyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnomalyPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.anomalyPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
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
          PrefetchHooks Function({
            bool missionId,
            bool surveyId,
            bool anomalyPhotosRefs,
          })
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
                Value<String?> clientUuid = const Value.absent(),
                Value<int?> surveyId = const Value.absent(),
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
                clientUuid: clientUuid,
                surveyId: surveyId,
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
                Value<String?> clientUuid = const Value.absent(),
                Value<int?> surveyId = const Value.absent(),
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
                clientUuid: clientUuid,
                surveyId: surveyId,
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
          prefetchHooksCallback:
              ({
                missionId = false,
                surveyId = false,
                anomalyPhotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (anomalyPhotosRefs) db.anomalyPhotos,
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
                        if (surveyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.surveyId,
                            referencedTable: $$AnomaliesTableReferences
                                ._surveyIdTable(db),
                            referencedColumn: $$AnomaliesTableReferences
                                ._surveyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (anomalyPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          Anomaly,
                          $AnomaliesTable,
                          AnomalyPhoto,
                          $AnomalyPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$AnomaliesTableReferences
                              ._anomalyPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$AnomaliesTableReferences(
                                db,
                                table,
                                p0,
                              ).anomalyPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'anomaly_id',
                          typedResults: items,
                        ),
                    ];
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
      PrefetchHooks Function({
        bool missionId,
        bool surveyId,
        bool anomalyPhotosRefs,
      })
    >;
typedef $$DetectionsTableCreateCompanionBuilder = DetectionsCompanion Function({
  Value<int> id,
  required String missionId,
  Value<String?> clientUuid,
  Value<int?> surveyId,
  Value<String?> bboxJson,
  Value<String?> modelVersion,
  Value<DateTime?> reviewedAt,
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
  Value<String?> clientUuid,
  Value<int?> surveyId,
  Value<String?> bboxJson,
  Value<String?> modelVersion,
  Value<DateTime?> reviewedAt,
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

  static $SurveysTable _surveyIdTable(_$AppDatabase db) =>
      db.surveys.createAlias('detections__survey_id__surveys__id');

  $$SurveysTableProcessedTableManager? get surveyId {
    final $_column = $_itemColumn<int>('survey_id');
    if ($_column == null) return null;
    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surveyIdTable($_db));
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

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bboxJson => $composableBuilder(
    column: $table.bboxJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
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

  $$SurveysTableFilterComposer get surveyId {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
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

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bboxJson => $composableBuilder(
    column: $table.bboxJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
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

  $$SurveysTableOrderingComposer get surveyId {
    final $$SurveysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableOrderingComposer(
            $db: $db,
            $table: $db.surveys,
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

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bboxJson =>
      $composableBuilder(column: $table.bboxJson, builder: (column) => column);

  GeneratedColumn<String> get modelVersion => $composableBuilder(
    column: $table.modelVersion,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get reviewedAt => $composableBuilder(
    column: $table.reviewedAt,
    builder: (column) => column,
  );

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

  $$SurveysTableAnnotationComposer get surveyId {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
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
          PrefetchHooks Function({bool missionId, bool surveyId})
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
                Value<String?> clientUuid = const Value.absent(),
                Value<int?> surveyId = const Value.absent(),
                Value<String?> bboxJson = const Value.absent(),
                Value<String?> modelVersion = const Value.absent(),
                Value<DateTime?> reviewedAt = const Value.absent(),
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
                clientUuid: clientUuid,
                surveyId: surveyId,
                bboxJson: bboxJson,
                modelVersion: modelVersion,
                reviewedAt: reviewedAt,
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
                Value<String?> clientUuid = const Value.absent(),
                Value<int?> surveyId = const Value.absent(),
                Value<String?> bboxJson = const Value.absent(),
                Value<String?> modelVersion = const Value.absent(),
                Value<DateTime?> reviewedAt = const Value.absent(),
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
                clientUuid: clientUuid,
                surveyId: surveyId,
                bboxJson: bboxJson,
                modelVersion: modelVersion,
                reviewedAt: reviewedAt,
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
          prefetchHooksCallback: ({missionId = false, surveyId = false}) {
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
                    if (surveyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.surveyId,
                        referencedTable: $$DetectionsTableReferences
                            ._surveyIdTable(db),
                        referencedColumn: $$DetectionsTableReferences
                            ._surveyIdTable(db)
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
      PrefetchHooks Function({bool missionId, bool surveyId})
    >;
typedef $$SpeedPointsTableCreateCompanionBuilder =
    SpeedPointsCompanion Function({
      Value<int> id,
      Value<String> clientUuid,
      required String missionId,
      Value<int?> surveyId,
      Value<int?> pk,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> syncStatus,
    });
typedef $$SpeedPointsTableUpdateCompanionBuilder =
    SpeedPointsCompanion Function({
      Value<int> id,
      Value<String> clientUuid,
      Value<String> missionId,
      Value<int?> surveyId,
      Value<int?> pk,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> syncStatus,
    });

final class $$SpeedPointsTableReferences
    extends BaseReferences<_$AppDatabase, $SpeedPointsTable, SpeedPoint> {
  $$SpeedPointsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MissionsTable _missionIdTable(_$AppDatabase db) =>
      db.missions.createAlias('speed_points__mission_id__missions__id');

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

  static $SurveysTable _surveyIdTable(_$AppDatabase db) =>
      db.surveys.createAlias('speed_points__survey_id__surveys__id');

  $$SurveysTableProcessedTableManager? get surveyId {
    final $_column = $_itemColumn<int>('survey_id');
    if ($_column == null) return null;
    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surveyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SpeedMeasuresTable, List<SpeedMeasure>>
  _speedMeasuresRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.speedMeasures,
    aliasName: 'speed_points__id__speed_measures__speed_point_id',
  );

  $$SpeedMeasuresTableProcessedTableManager get speedMeasuresRefs {
    final manager = $$SpeedMeasuresTableTableManager(
      $_db,
      $_db.speedMeasures,
    ).filter((f) => f.speedPointId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_speedMeasuresRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SpeedPointsTableFilterComposer
    extends Composer<_$AppDatabase, $SpeedPointsTable> {
  $$SpeedPointsTableFilterComposer({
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

  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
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

  $$SurveysTableFilterComposer get surveyId {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> speedMeasuresRefs(
    Expression<bool> Function($$SpeedMeasuresTableFilterComposer f) f,
  ) {
    final $$SpeedMeasuresTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedMeasures,
      getReferencedColumn: (t) => t.speedPointId,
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
}

class $$SpeedPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $SpeedPointsTable> {
  $$SpeedPointsTableOrderingComposer({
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

  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pk => $composableBuilder(
    column: $table.pk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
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

  $$SurveysTableOrderingComposer get surveyId {
    final $$SurveysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableOrderingComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SpeedPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SpeedPointsTable> {
  $$SpeedPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pk =>
      $composableBuilder(column: $table.pk, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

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

  $$SurveysTableAnnotationComposer get surveyId {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> speedMeasuresRefs<T extends Object>(
    Expression<T> Function($$SpeedMeasuresTableAnnotationComposer a) f,
  ) {
    final $$SpeedMeasuresTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.speedMeasures,
      getReferencedColumn: (t) => t.speedPointId,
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
}

class $$SpeedPointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SpeedPointsTable,
          SpeedPoint,
          $$SpeedPointsTableFilterComposer,
          $$SpeedPointsTableOrderingComposer,
          $$SpeedPointsTableAnnotationComposer,
          $$SpeedPointsTableCreateCompanionBuilder,
          $$SpeedPointsTableUpdateCompanionBuilder,
          (SpeedPoint, $$SpeedPointsTableReferences),
          SpeedPoint,
          PrefetchHooks Function({
            bool missionId,
            bool surveyId,
            bool speedMeasuresRefs,
          })
        > {
  $$SpeedPointsTableTableManager(_$AppDatabase db, $SpeedPointsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SpeedPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SpeedPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SpeedPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                Value<String> missionId = const Value.absent(),
                Value<int?> surveyId = const Value.absent(),
                Value<int?> pk = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
              }) => SpeedPointsCompanion(
                id: id,
                clientUuid: clientUuid,
                missionId: missionId,
                surveyId: surveyId,
                pk: pk,
                latitude: latitude,
                longitude: longitude,
                syncStatus: syncStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> clientUuid = const Value.absent(),
                required String missionId,
                Value<int?> surveyId = const Value.absent(),
                Value<int?> pk = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
              }) => SpeedPointsCompanion.insert(
                id: id,
                clientUuid: clientUuid,
                missionId: missionId,
                surveyId: surveyId,
                pk: pk,
                latitude: latitude,
                longitude: longitude,
                syncStatus: syncStatus,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SpeedPointsTable, SpeedPoint>(table),
                  $$SpeedPointsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                missionId = false,
                surveyId = false,
                speedMeasuresRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (speedMeasuresRefs) db.speedMeasures,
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
                        if (missionId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.missionId,
                            referencedTable: $$SpeedPointsTableReferences
                                ._missionIdTable(db),
                            referencedColumn: $$SpeedPointsTableReferences
                                ._missionIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (surveyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.surveyId,
                            referencedTable: $$SpeedPointsTableReferences
                                ._surveyIdTable(db),
                            referencedColumn: $$SpeedPointsTableReferences
                                ._surveyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (speedMeasuresRefs)
                        await $_getPrefetchedDataByColumns<
                          SpeedPoint,
                          $SpeedPointsTable,
                          SpeedMeasure,
                          $SpeedMeasuresTable
                        >(
                          currentTable: table,
                          referencedTable: $$SpeedPointsTableReferences
                              ._speedMeasuresRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SpeedPointsTableReferences(
                                db,
                                table,
                                p0,
                              ).speedMeasuresRefs,
                          currentColumn: 'id',
                          referencedColumn: 'speed_point_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SpeedPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SpeedPointsTable,
      SpeedPoint,
      $$SpeedPointsTableFilterComposer,
      $$SpeedPointsTableOrderingComposer,
      $$SpeedPointsTableAnnotationComposer,
      $$SpeedPointsTableCreateCompanionBuilder,
      $$SpeedPointsTableUpdateCompanionBuilder,
      (SpeedPoint, $$SpeedPointsTableReferences),
      SpeedPoint,
      PrefetchHooks Function({
        bool missionId,
        bool surveyId,
        bool speedMeasuresRefs,
      })
    >;
typedef $$SpeedMeasuresTableCreateCompanionBuilder =
    SpeedMeasuresCompanion Function({
      Value<int> id,
      required String missionId,
      Value<int?> speedPointId,
      required int segmentIndex,
      required double speedKmh,
      Value<bool> attached,
      required DateTime createdAt,
      Value<DateTime?> measuredAt,
      Value<bool> synced,
    });
typedef $$SpeedMeasuresTableUpdateCompanionBuilder =
    SpeedMeasuresCompanion Function({
      Value<int> id,
      Value<String> missionId,
      Value<int?> speedPointId,
      Value<int> segmentIndex,
      Value<double> speedKmh,
      Value<bool> attached,
      Value<DateTime> createdAt,
      Value<DateTime?> measuredAt,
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

  static $SpeedPointsTable _speedPointIdTable(_$AppDatabase db) => db
      .speedPoints
      .createAlias('speed_measures__speed_point_id__speed_points__id');

  $$SpeedPointsTableProcessedTableManager? get speedPointId {
    final $_column = $_itemColumn<int>('speed_point_id');
    if ($_column == null) return null;
    final manager = $$SpeedPointsTableTableManager(
      $_db,
      $_db.speedPoints,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_speedPointIdTable($_db));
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

  ColumnFilters<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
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

  $$SpeedPointsTableFilterComposer get speedPointId {
    final $$SpeedPointsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speedPointId,
      referencedTable: $db.speedPoints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedPointsTableFilterComposer(
            $db: $db,
            $table: $db.speedPoints,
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

  ColumnOrderings<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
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

  $$SpeedPointsTableOrderingComposer get speedPointId {
    final $$SpeedPointsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speedPointId,
      referencedTable: $db.speedPoints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedPointsTableOrderingComposer(
            $db: $db,
            $table: $db.speedPoints,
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

  GeneratedColumn<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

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

  $$SpeedPointsTableAnnotationComposer get speedPointId {
    final $$SpeedPointsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.speedPointId,
      referencedTable: $db.speedPoints,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SpeedPointsTableAnnotationComposer(
            $db: $db,
            $table: $db.speedPoints,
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
          PrefetchHooks Function({bool missionId, bool speedPointId})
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
                Value<int?> speedPointId = const Value.absent(),
                Value<int> segmentIndex = const Value.absent(),
                Value<double> speedKmh = const Value.absent(),
                Value<bool> attached = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> measuredAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => SpeedMeasuresCompanion(
                id: id,
                missionId: missionId,
                speedPointId: speedPointId,
                segmentIndex: segmentIndex,
                speedKmh: speedKmh,
                attached: attached,
                createdAt: createdAt,
                measuredAt: measuredAt,
                synced: synced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String missionId,
                Value<int?> speedPointId = const Value.absent(),
                required int segmentIndex,
                required double speedKmh,
                Value<bool> attached = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> measuredAt = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => SpeedMeasuresCompanion.insert(
                id: id,
                missionId: missionId,
                speedPointId: speedPointId,
                segmentIndex: segmentIndex,
                speedKmh: speedKmh,
                attached: attached,
                createdAt: createdAt,
                measuredAt: measuredAt,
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
          prefetchHooksCallback: ({missionId = false, speedPointId = false}) {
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
                    if (speedPointId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.speedPointId,
                        referencedTable: $$SpeedMeasuresTableReferences
                            ._speedPointIdTable(db),
                        referencedColumn: $$SpeedMeasuresTableReferences
                            ._speedPointIdTable(db)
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
      PrefetchHooks Function({bool missionId, bool speedPointId})
    >;
typedef $$GpsPointsTableCreateCompanionBuilder = GpsPointsCompanion Function({
  Value<int> id,
  required String missionId,
  Value<int?> surveyId,
  required double lat,
  required double lng,
  required int pk,
  required DateTime ts,
  Value<bool> synced,
});
typedef $$GpsPointsTableUpdateCompanionBuilder = GpsPointsCompanion Function({
  Value<int> id,
  Value<String> missionId,
  Value<int?> surveyId,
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

  static $SurveysTable _surveyIdTable(_$AppDatabase db) =>
      db.surveys.createAlias('gps_points__survey_id__surveys__id');

  $$SurveysTableProcessedTableManager? get surveyId {
    final $_column = $_itemColumn<int>('survey_id');
    if ($_column == null) return null;
    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surveyIdTable($_db));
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

  $$SurveysTableFilterComposer get surveyId {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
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

  $$SurveysTableOrderingComposer get surveyId {
    final $$SurveysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableOrderingComposer(
            $db: $db,
            $table: $db.surveys,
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

  $$SurveysTableAnnotationComposer get surveyId {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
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
          PrefetchHooks Function({bool missionId, bool surveyId})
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
                Value<int?> surveyId = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<int> pk = const Value.absent(),
                Value<DateTime> ts = const Value.absent(),
                Value<bool> synced = const Value.absent(),
              }) => GpsPointsCompanion(
                id: id,
                missionId: missionId,
                surveyId: surveyId,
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
                Value<int?> surveyId = const Value.absent(),
                required double lat,
                required double lng,
                required int pk,
                required DateTime ts,
                Value<bool> synced = const Value.absent(),
              }) => GpsPointsCompanion.insert(
                id: id,
                missionId: missionId,
                surveyId: surveyId,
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
          prefetchHooksCallback: ({missionId = false, surveyId = false}) {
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
                    if (surveyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.surveyId,
                        referencedTable: $$GpsPointsTableReferences
                            ._surveyIdTable(db),
                        referencedColumn: $$GpsPointsTableReferences
                            ._surveyIdTable(db)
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
      PrefetchHooks Function({bool missionId, bool surveyId})
    >;
typedef $$WorkProofsTableCreateCompanionBuilder = WorkProofsCompanion Function({
  required String id,
  Value<String?> proofRequestServerId,
  Value<String?> clientProofUuid,
  required String title,
  required String location,
  required String requiredJson,
  Value<String> checklistJson,
  Value<String?> afterPhotoPath,
  Value<String> status,
  Value<DateTime?> submittedAt,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> comment,
  Value<String?> checklistAnswersJson,
  Value<String?> serverProofStatus,
  Value<int> rowid,
});
typedef $$WorkProofsTableUpdateCompanionBuilder = WorkProofsCompanion Function({
  Value<String> id,
  Value<String?> proofRequestServerId,
  Value<String?> clientProofUuid,
  Value<String> title,
  Value<String> location,
  Value<String> requiredJson,
  Value<String> checklistJson,
  Value<String?> afterPhotoPath,
  Value<String> status,
  Value<DateTime?> submittedAt,
  Value<double?> latitude,
  Value<double?> longitude,
  Value<String?> comment,
  Value<String?> checklistAnswersJson,
  Value<String?> serverProofStatus,
  Value<int> rowid,
});

final class $$WorkProofsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkProofsTable, WorkProof> {
  $$WorkProofsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SyncItemsTable, List<SyncItem>>
  _syncItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.syncItems,
    aliasName: 'work_proofs__id__sync_items__work_proof_local_id',
  );

  $$SyncItemsTableProcessedTableManager get syncItemsRefs {
    final manager = $$SyncItemsTableTableManager($_db, $_db.syncItems).filter(
      (f) => f.workProofLocalId.id.sqlEquals($_itemColumn<String>('id')!),
    );

    final cache = $_typedResult.readTableOrNull(_syncItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProofPhotosTable, List<ProofPhoto>>
  _proofPhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.proofPhotos,
    aliasName: 'work_proofs__id__proof_photos__work_proof_id',
  );

  $$ProofPhotosTableProcessedTableManager get proofPhotosRefs {
    final manager = $$ProofPhotosTableTableManager(
      $_db,
      $_db.proofPhotos,
    ).filter((f) => f.workProofId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_proofPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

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

  ColumnFilters<String> get proofRequestServerId => $composableBuilder(
    column: $table.proofRequestServerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientProofUuid => $composableBuilder(
    column: $table.clientProofUuid,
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

  ColumnFilters<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checklistAnswersJson => $composableBuilder(
    column: $table.checklistAnswersJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverProofStatus => $composableBuilder(
    column: $table.serverProofStatus,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> syncItemsRefs(
    Expression<bool> Function($$SyncItemsTableFilterComposer f) f,
  ) {
    final $$SyncItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.workProofLocalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableFilterComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> proofPhotosRefs(
    Expression<bool> Function($$ProofPhotosTableFilterComposer f) f,
  ) {
    final $$ProofPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.proofPhotos,
      getReferencedColumn: (t) => t.workProofId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofPhotosTableFilterComposer(
            $db: $db,
            $table: $db.proofPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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

  ColumnOrderings<String> get proofRequestServerId => $composableBuilder(
    column: $table.proofRequestServerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientProofUuid => $composableBuilder(
    column: $table.clientProofUuid,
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

  ColumnOrderings<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get comment => $composableBuilder(
    column: $table.comment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checklistAnswersJson => $composableBuilder(
    column: $table.checklistAnswersJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverProofStatus => $composableBuilder(
    column: $table.serverProofStatus,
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

  GeneratedColumn<String> get proofRequestServerId => $composableBuilder(
    column: $table.proofRequestServerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clientProofUuid => $composableBuilder(
    column: $table.clientProofUuid,
    builder: (column) => column,
  );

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

  GeneratedColumn<DateTime> get submittedAt => $composableBuilder(
    column: $table.submittedAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);

  GeneratedColumn<String> get checklistAnswersJson => $composableBuilder(
    column: $table.checklistAnswersJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serverProofStatus => $composableBuilder(
    column: $table.serverProofStatus,
    builder: (column) => column,
  );

  Expression<T> syncItemsRefs<T extends Object>(
    Expression<T> Function($$SyncItemsTableAnnotationComposer a) f,
  ) {
    final $$SyncItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.workProofLocalId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> proofPhotosRefs<T extends Object>(
    Expression<T> Function($$ProofPhotosTableAnnotationComposer a) f,
  ) {
    final $$ProofPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.proofPhotos,
      getReferencedColumn: (t) => t.workProofId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProofPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.proofPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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
          (WorkProof, $$WorkProofsTableReferences),
          WorkProof,
          PrefetchHooks Function({bool syncItemsRefs, bool proofPhotosRefs})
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
                Value<String?> proofRequestServerId = const Value.absent(),
                Value<String?> clientProofUuid = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> location = const Value.absent(),
                Value<String> requiredJson = const Value.absent(),
                Value<String> checklistJson = const Value.absent(),
                Value<String?> afterPhotoPath = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> comment = const Value.absent(),
                Value<String?> checklistAnswersJson = const Value.absent(),
                Value<String?> serverProofStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkProofsCompanion(
                id: id,
                proofRequestServerId: proofRequestServerId,
                clientProofUuid: clientProofUuid,
                title: title,
                location: location,
                requiredJson: requiredJson,
                checklistJson: checklistJson,
                afterPhotoPath: afterPhotoPath,
                status: status,
                submittedAt: submittedAt,
                latitude: latitude,
                longitude: longitude,
                comment: comment,
                checklistAnswersJson: checklistAnswersJson,
                serverProofStatus: serverProofStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> proofRequestServerId = const Value.absent(),
                Value<String?> clientProofUuid = const Value.absent(),
                required String title,
                required String location,
                required String requiredJson,
                Value<String> checklistJson = const Value.absent(),
                Value<String?> afterPhotoPath = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> submittedAt = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> comment = const Value.absent(),
                Value<String?> checklistAnswersJson = const Value.absent(),
                Value<String?> serverProofStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkProofsCompanion.insert(
                id: id,
                proofRequestServerId: proofRequestServerId,
                clientProofUuid: clientProofUuid,
                title: title,
                location: location,
                requiredJson: requiredJson,
                checklistJson: checklistJson,
                afterPhotoPath: afterPhotoPath,
                status: status,
                submittedAt: submittedAt,
                latitude: latitude,
                longitude: longitude,
                comment: comment,
                checklistAnswersJson: checklistAnswersJson,
                serverProofStatus: serverProofStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkProofsTable, WorkProof>(table),
                  $$WorkProofsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({syncItemsRefs = false, proofPhotosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (syncItemsRefs) db.syncItems,
                    if (proofPhotosRefs) db.proofPhotos,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (syncItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkProof,
                          $WorkProofsTable,
                          SyncItem,
                          $SyncItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorkProofsTableReferences
                              ._syncItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkProofsTableReferences(
                                db,
                                table,
                                p0,
                              ).syncItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'work_proof_local_id',
                          typedResults: items,
                        ),
                      if (proofPhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkProof,
                          $WorkProofsTable,
                          ProofPhoto,
                          $ProofPhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorkProofsTableReferences
                              ._proofPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkProofsTableReferences(
                                db,
                                table,
                                p0,
                              ).proofPhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'work_proof_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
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
      (WorkProof, $$WorkProofsTableReferences),
      WorkProof,
      PrefetchHooks Function({bool syncItemsRefs, bool proofPhotosRefs})
    >;
typedef $$SyncItemsTableCreateCompanionBuilder = SyncItemsCompanion Function({
  Value<int> id,
  required String missionId,
  Value<String?> missionLocalId,
  Value<int?> surveyLocalId,
  Value<String?> workProofLocalId,
  required String kind,
  Value<String> detail,
  Value<String?> filePath,
  Value<String?> sourceSnapshotJson,
  required int totalBytes,
  Value<int> sentBytes,
  Value<String> status,
  Value<int> attemptCount,
  Value<String?> lastError,
  Value<DateTime?> lastAttemptAt,
  Value<DateTime?> nextAttemptAt,
});
typedef $$SyncItemsTableUpdateCompanionBuilder = SyncItemsCompanion Function({
  Value<int> id,
  Value<String> missionId,
  Value<String?> missionLocalId,
  Value<int?> surveyLocalId,
  Value<String?> workProofLocalId,
  Value<String> kind,
  Value<String> detail,
  Value<String?> filePath,
  Value<String?> sourceSnapshotJson,
  Value<int> totalBytes,
  Value<int> sentBytes,
  Value<String> status,
  Value<int> attemptCount,
  Value<String?> lastError,
  Value<DateTime?> lastAttemptAt,
  Value<DateTime?> nextAttemptAt,
});

final class $$SyncItemsTableReferences
    extends BaseReferences<_$AppDatabase, $SyncItemsTable, SyncItem> {
  $$SyncItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MissionsTable _missionLocalIdTable(_$AppDatabase db) =>
      db.missions.createAlias('sync_items__mission_local_id__missions__id');

  $$MissionsTableProcessedTableManager? get missionLocalId {
    final $_column = $_itemColumn<String>('mission_local_id');
    if ($_column == null) return null;
    final manager = $$MissionsTableTableManager(
      $_db,
      $_db.missions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_missionLocalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SurveysTable _surveyLocalIdTable(_$AppDatabase db) =>
      db.surveys.createAlias('sync_items__survey_local_id__surveys__id');

  $$SurveysTableProcessedTableManager? get surveyLocalId {
    final $_column = $_itemColumn<int>('survey_local_id');
    if ($_column == null) return null;
    final manager = $$SurveysTableTableManager(
      $_db,
      $_db.surveys,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surveyLocalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WorkProofsTable _workProofLocalIdTable(_$AppDatabase db) => db
      .workProofs
      .createAlias('sync_items__work_proof_local_id__work_proofs__id');

  $$WorkProofsTableProcessedTableManager? get workProofLocalId {
    final $_column = $_itemColumn<String>('work_proof_local_id');
    if ($_column == null) return null;
    final manager = $$WorkProofsTableTableManager(
      $_db,
      $_db.workProofs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workProofLocalIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $SyncItemDependenciesTable,
    List<SyncItemDependency>
  >
  _dependentItemsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.syncItemDependencies,
    aliasName: 'sync_items__id__sync_item_dependencies__sync_item_id',
  );

  $$SyncItemDependenciesTableProcessedTableManager get dependentItems {
    final manager = $$SyncItemDependenciesTableTableManager(
      $_db,
      $_db.syncItemDependencies,
    ).filter((f) => f.syncItemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_dependentItemsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $SyncItemDependenciesTable,
    List<SyncItemDependency>
  >
  _prerequisiteItemsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.syncItemDependencies,
    aliasName:
        'sync_items__id__sync_item_dependencies__depends_on_sync_item_id',
  );

  $$SyncItemDependenciesTableProcessedTableManager get prerequisiteItems {
    final manager =
        $$SyncItemDependenciesTableTableManager(
          $_db,
          $_db.syncItemDependencies,
        ).filter(
          (f) => f.dependsOnSyncItemId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(_prerequisiteItemsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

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

  ColumnFilters<String> get sourceSnapshotJson => $composableBuilder(
    column: $table.sourceSnapshotJson,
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

  ColumnFilters<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MissionsTableFilterComposer get missionLocalId {
    final $$MissionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionLocalId,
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

  $$SurveysTableFilterComposer get surveyLocalId {
    final $$SurveysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyLocalId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableFilterComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorkProofsTableFilterComposer get workProofLocalId {
    final $$WorkProofsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workProofLocalId,
      referencedTable: $db.workProofs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkProofsTableFilterComposer(
            $db: $db,
            $table: $db.workProofs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> dependentItems(
    Expression<bool> Function($$SyncItemDependenciesTableFilterComposer f) f,
  ) {
    final $$SyncItemDependenciesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItemDependencies,
      getReferencedColumn: (t) => t.syncItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemDependenciesTableFilterComposer(
            $db: $db,
            $table: $db.syncItemDependencies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> prerequisiteItems(
    Expression<bool> Function($$SyncItemDependenciesTableFilterComposer f) f,
  ) {
    final $$SyncItemDependenciesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.syncItemDependencies,
      getReferencedColumn: (t) => t.dependsOnSyncItemId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemDependenciesTableFilterComposer(
            $db: $db,
            $table: $db.syncItemDependencies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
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

  ColumnOrderings<String> get sourceSnapshotJson => $composableBuilder(
    column: $table.sourceSnapshotJson,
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

  ColumnOrderings<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MissionsTableOrderingComposer get missionLocalId {
    final $$MissionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionLocalId,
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

  $$SurveysTableOrderingComposer get surveyLocalId {
    final $$SurveysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyLocalId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableOrderingComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorkProofsTableOrderingComposer get workProofLocalId {
    final $$WorkProofsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workProofLocalId,
      referencedTable: $db.workProofs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkProofsTableOrderingComposer(
            $db: $db,
            $table: $db.workProofs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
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

  GeneratedColumn<String> get sourceSnapshotJson => $composableBuilder(
    column: $table.sourceSnapshotJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalBytes => $composableBuilder(
    column: $table.totalBytes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sentBytes =>
      $composableBuilder(column: $table.sentBytes, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  $$MissionsTableAnnotationComposer get missionLocalId {
    final $$MissionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.missionLocalId,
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

  $$SurveysTableAnnotationComposer get surveyLocalId {
    final $$SurveysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surveyLocalId,
      referencedTable: $db.surveys,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SurveysTableAnnotationComposer(
            $db: $db,
            $table: $db.surveys,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorkProofsTableAnnotationComposer get workProofLocalId {
    final $$WorkProofsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workProofLocalId,
      referencedTable: $db.workProofs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkProofsTableAnnotationComposer(
            $db: $db,
            $table: $db.workProofs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> dependentItems<T extends Object>(
    Expression<T> Function($$SyncItemDependenciesTableAnnotationComposer a) f,
  ) {
    final $$SyncItemDependenciesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.syncItemDependencies,
          getReferencedColumn: (t) => t.syncItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SyncItemDependenciesTableAnnotationComposer(
                $db: $db,
                $table: $db.syncItemDependencies,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> prerequisiteItems<T extends Object>(
    Expression<T> Function($$SyncItemDependenciesTableAnnotationComposer a) f,
  ) {
    final $$SyncItemDependenciesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.syncItemDependencies,
          getReferencedColumn: (t) => t.dependsOnSyncItemId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SyncItemDependenciesTableAnnotationComposer(
                $db: $db,
                $table: $db.syncItemDependencies,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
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
          (SyncItem, $$SyncItemsTableReferences),
          SyncItem,
          PrefetchHooks Function({
            bool missionLocalId,
            bool surveyLocalId,
            bool workProofLocalId,
            bool dependentItems,
            bool prerequisiteItems,
          })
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
                Value<String?> missionLocalId = const Value.absent(),
                Value<int?> surveyLocalId = const Value.absent(),
                Value<String?> workProofLocalId = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> detail = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<String?> sourceSnapshotJson = const Value.absent(),
                Value<int> totalBytes = const Value.absent(),
                Value<int> sentBytes = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime?> lastAttemptAt = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
              }) => SyncItemsCompanion(
                id: id,
                missionId: missionId,
                missionLocalId: missionLocalId,
                surveyLocalId: surveyLocalId,
                workProofLocalId: workProofLocalId,
                kind: kind,
                detail: detail,
                filePath: filePath,
                sourceSnapshotJson: sourceSnapshotJson,
                totalBytes: totalBytes,
                sentBytes: sentBytes,
                status: status,
                attemptCount: attemptCount,
                lastError: lastError,
                lastAttemptAt: lastAttemptAt,
                nextAttemptAt: nextAttemptAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String missionId,
                Value<String?> missionLocalId = const Value.absent(),
                Value<int?> surveyLocalId = const Value.absent(),
                Value<String?> workProofLocalId = const Value.absent(),
                required String kind,
                Value<String> detail = const Value.absent(),
                Value<String?> filePath = const Value.absent(),
                Value<String?> sourceSnapshotJson = const Value.absent(),
                required int totalBytes,
                Value<int> sentBytes = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime?> lastAttemptAt = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
              }) => SyncItemsCompanion.insert(
                id: id,
                missionId: missionId,
                missionLocalId: missionLocalId,
                surveyLocalId: surveyLocalId,
                workProofLocalId: workProofLocalId,
                kind: kind,
                detail: detail,
                filePath: filePath,
                sourceSnapshotJson: sourceSnapshotJson,
                totalBytes: totalBytes,
                sentBytes: sentBytes,
                status: status,
                attemptCount: attemptCount,
                lastError: lastError,
                lastAttemptAt: lastAttemptAt,
                nextAttemptAt: nextAttemptAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncItemsTable, SyncItem>(table),
                  $$SyncItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                missionLocalId = false,
                surveyLocalId = false,
                workProofLocalId = false,
                dependentItems = false,
                prerequisiteItems = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (dependentItems) db.syncItemDependencies,
                    if (prerequisiteItems) db.syncItemDependencies,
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
                        if (missionLocalId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.missionLocalId,
                            referencedTable: $$SyncItemsTableReferences
                                ._missionLocalIdTable(db),
                            referencedColumn: $$SyncItemsTableReferences
                                ._missionLocalIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (surveyLocalId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.surveyLocalId,
                            referencedTable: $$SyncItemsTableReferences
                                ._surveyLocalIdTable(db),
                            referencedColumn: $$SyncItemsTableReferences
                                ._surveyLocalIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (workProofLocalId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.workProofLocalId,
                            referencedTable: $$SyncItemsTableReferences
                                ._workProofLocalIdTable(db),
                            referencedColumn: $$SyncItemsTableReferences
                                ._workProofLocalIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (dependentItems)
                        await $_getPrefetchedDataByColumns<
                          SyncItem,
                          $SyncItemsTable,
                          SyncItemDependency,
                          $SyncItemDependenciesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SyncItemsTableReferences
                              ._dependentItemsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SyncItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).dependentItems,
                          currentColumn: 'id',
                          referencedColumn: 'sync_item_id',
                          typedResults: items,
                        ),
                      if (prerequisiteItems)
                        await $_getPrefetchedDataByColumns<
                          SyncItem,
                          $SyncItemsTable,
                          SyncItemDependency,
                          $SyncItemDependenciesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SyncItemsTableReferences
                              ._prerequisiteItemsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SyncItemsTableReferences(
                                db,
                                table,
                                p0,
                              ).prerequisiteItems,
                          currentColumn: 'id',
                          referencedColumn: 'depends_on_sync_item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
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
      (SyncItem, $$SyncItemsTableReferences),
      SyncItem,
      PrefetchHooks Function({
        bool missionLocalId,
        bool surveyLocalId,
        bool workProofLocalId,
        bool dependentItems,
        bool prerequisiteItems,
      })
    >;
typedef $$AnomalyPhotosTableCreateCompanionBuilder =
    AnomalyPhotosCompanion Function({
      required int anomalyId,
      required int photoId,
      Value<int> rowid,
    });
typedef $$AnomalyPhotosTableUpdateCompanionBuilder =
    AnomalyPhotosCompanion Function({
      Value<int> anomalyId,
      Value<int> photoId,
      Value<int> rowid,
    });

final class $$AnomalyPhotosTableReferences
    extends BaseReferences<_$AppDatabase, $AnomalyPhotosTable, AnomalyPhoto> {
  $$AnomalyPhotosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AnomaliesTable _anomalyIdTable(_$AppDatabase db) =>
      db.anomalies.createAlias('anomaly_photos__anomaly_id__anomalies__id');

  $$AnomaliesTableProcessedTableManager get anomalyId {
    final $_column = $_itemColumn<int>('anomaly_id')!;

    final manager = $$AnomaliesTableTableManager(
      $_db,
      $_db.anomalies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_anomalyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PhotosTable _photoIdTable(_$AppDatabase db) =>
      db.photos.createAlias('anomaly_photos__photo_id__photos__id');

  $$PhotosTableProcessedTableManager get photoId {
    final $_column = $_itemColumn<int>('photo_id')!;

    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_photoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AnomalyPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $AnomalyPhotosTable> {
  $$AnomalyPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$AnomaliesTableFilterComposer get anomalyId {
    final $$AnomaliesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anomalyId,
      referencedTable: $db.anomalies,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }

  $$PhotosTableFilterComposer get photoId {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnomalyPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $AnomalyPhotosTable> {
  $$AnomalyPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$AnomaliesTableOrderingComposer get anomalyId {
    final $$AnomaliesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anomalyId,
      referencedTable: $db.anomalies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AnomaliesTableOrderingComposer(
            $db: $db,
            $table: $db.anomalies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PhotosTableOrderingComposer get photoId {
    final $$PhotosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableOrderingComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnomalyPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $AnomalyPhotosTable> {
  $$AnomalyPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$AnomaliesTableAnnotationComposer get anomalyId {
    final $$AnomaliesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anomalyId,
      referencedTable: $db.anomalies,
      getReferencedColumn: (t) => t.id,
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
    return composer;
  }

  $$PhotosTableAnnotationComposer get photoId {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AnomalyPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AnomalyPhotosTable,
          AnomalyPhoto,
          $$AnomalyPhotosTableFilterComposer,
          $$AnomalyPhotosTableOrderingComposer,
          $$AnomalyPhotosTableAnnotationComposer,
          $$AnomalyPhotosTableCreateCompanionBuilder,
          $$AnomalyPhotosTableUpdateCompanionBuilder,
          (AnomalyPhoto, $$AnomalyPhotosTableReferences),
          AnomalyPhoto,
          PrefetchHooks Function({bool anomalyId, bool photoId})
        > {
  $$AnomalyPhotosTableTableManager(_$AppDatabase db, $AnomalyPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AnomalyPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AnomalyPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AnomalyPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> anomalyId = const Value.absent(),
                Value<int> photoId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AnomalyPhotosCompanion(
                anomalyId: anomalyId,
                photoId: photoId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int anomalyId,
                required int photoId,
                Value<int> rowid = const Value.absent(),
              }) => AnomalyPhotosCompanion.insert(
                anomalyId: anomalyId,
                photoId: photoId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AnomalyPhotosTable, AnomalyPhoto>(table),
                  $$AnomalyPhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({anomalyId = false, photoId = false}) {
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
                    if (anomalyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.anomalyId,
                        referencedTable: $$AnomalyPhotosTableReferences
                            ._anomalyIdTable(db),
                        referencedColumn: $$AnomalyPhotosTableReferences
                            ._anomalyIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (photoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.photoId,
                        referencedTable: $$AnomalyPhotosTableReferences
                            ._photoIdTable(db),
                        referencedColumn: $$AnomalyPhotosTableReferences
                            ._photoIdTable(db)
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

typedef $$AnomalyPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AnomalyPhotosTable,
      AnomalyPhoto,
      $$AnomalyPhotosTableFilterComposer,
      $$AnomalyPhotosTableOrderingComposer,
      $$AnomalyPhotosTableAnnotationComposer,
      $$AnomalyPhotosTableCreateCompanionBuilder,
      $$AnomalyPhotosTableUpdateCompanionBuilder,
      (AnomalyPhoto, $$AnomalyPhotosTableReferences),
      AnomalyPhoto,
      PrefetchHooks Function({bool anomalyId, bool photoId})
    >;
typedef $$ProofPhotosTableCreateCompanionBuilder =
    ProofPhotosCompanion Function({
      required String workProofId,
      required int photoId,
      Value<int> rowid,
    });
typedef $$ProofPhotosTableUpdateCompanionBuilder =
    ProofPhotosCompanion Function({
      Value<String> workProofId,
      Value<int> photoId,
      Value<int> rowid,
    });

final class $$ProofPhotosTableReferences
    extends BaseReferences<_$AppDatabase, $ProofPhotosTable, ProofPhoto> {
  $$ProofPhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkProofsTable _workProofIdTable(_$AppDatabase db) =>
      db.workProofs.createAlias('proof_photos__work_proof_id__work_proofs__id');

  $$WorkProofsTableProcessedTableManager get workProofId {
    final $_column = $_itemColumn<String>('work_proof_id')!;

    final manager = $$WorkProofsTableTableManager(
      $_db,
      $_db.workProofs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workProofIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PhotosTable _photoIdTable(_$AppDatabase db) =>
      db.photos.createAlias('proof_photos__photo_id__photos__id');

  $$PhotosTableProcessedTableManager get photoId {
    final $_column = $_itemColumn<int>('photo_id')!;

    final manager = $$PhotosTableTableManager(
      $_db,
      $_db.photos,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_photoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProofPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ProofPhotosTable> {
  $$ProofPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WorkProofsTableFilterComposer get workProofId {
    final $$WorkProofsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workProofId,
      referencedTable: $db.workProofs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkProofsTableFilterComposer(
            $db: $db,
            $table: $db.workProofs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PhotosTableFilterComposer get photoId {
    final $$PhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableFilterComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProofPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ProofPhotosTable> {
  $$ProofPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WorkProofsTableOrderingComposer get workProofId {
    final $$WorkProofsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workProofId,
      referencedTable: $db.workProofs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkProofsTableOrderingComposer(
            $db: $db,
            $table: $db.workProofs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PhotosTableOrderingComposer get photoId {
    final $$PhotosTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableOrderingComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProofPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProofPhotosTable> {
  $$ProofPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$WorkProofsTableAnnotationComposer get workProofId {
    final $$WorkProofsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workProofId,
      referencedTable: $db.workProofs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkProofsTableAnnotationComposer(
            $db: $db,
            $table: $db.workProofs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PhotosTableAnnotationComposer get photoId {
    final $$PhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.photoId,
      referencedTable: $db.photos,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.photos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProofPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProofPhotosTable,
          ProofPhoto,
          $$ProofPhotosTableFilterComposer,
          $$ProofPhotosTableOrderingComposer,
          $$ProofPhotosTableAnnotationComposer,
          $$ProofPhotosTableCreateCompanionBuilder,
          $$ProofPhotosTableUpdateCompanionBuilder,
          (ProofPhoto, $$ProofPhotosTableReferences),
          ProofPhoto,
          PrefetchHooks Function({bool workProofId, bool photoId})
        > {
  $$ProofPhotosTableTableManager(_$AppDatabase db, $ProofPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProofPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProofPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProofPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> workProofId = const Value.absent(),
                Value<int> photoId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProofPhotosCompanion(
                workProofId: workProofId,
                photoId: photoId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String workProofId,
                required int photoId,
                Value<int> rowid = const Value.absent(),
              }) => ProofPhotosCompanion.insert(
                workProofId: workProofId,
                photoId: photoId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProofPhotosTable, ProofPhoto>(table),
                  $$ProofPhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workProofId = false, photoId = false}) {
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
                    if (workProofId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.workProofId,
                        referencedTable: $$ProofPhotosTableReferences
                            ._workProofIdTable(db),
                        referencedColumn: $$ProofPhotosTableReferences
                            ._workProofIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (photoId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.photoId,
                        referencedTable: $$ProofPhotosTableReferences
                            ._photoIdTable(db),
                        referencedColumn: $$ProofPhotosTableReferences
                            ._photoIdTable(db)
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

typedef $$ProofPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProofPhotosTable,
      ProofPhoto,
      $$ProofPhotosTableFilterComposer,
      $$ProofPhotosTableOrderingComposer,
      $$ProofPhotosTableAnnotationComposer,
      $$ProofPhotosTableCreateCompanionBuilder,
      $$ProofPhotosTableUpdateCompanionBuilder,
      (ProofPhoto, $$ProofPhotosTableReferences),
      ProofPhoto,
      PrefetchHooks Function({bool workProofId, bool photoId})
    >;
typedef $$SyncItemDependenciesTableCreateCompanionBuilder =
    SyncItemDependenciesCompanion Function({
      required int syncItemId,
      required int dependsOnSyncItemId,
      Value<int> rowid,
    });
typedef $$SyncItemDependenciesTableUpdateCompanionBuilder =
    SyncItemDependenciesCompanion Function({
      Value<int> syncItemId,
      Value<int> dependsOnSyncItemId,
      Value<int> rowid,
    });

final class $$SyncItemDependenciesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SyncItemDependenciesTable,
          SyncItemDependency
        > {
  $$SyncItemDependenciesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SyncItemsTable _syncItemIdTable(_$AppDatabase db) => db.syncItems
      .createAlias('sync_item_dependencies__sync_item_id__sync_items__id');

  $$SyncItemsTableProcessedTableManager get syncItemId {
    final $_column = $_itemColumn<int>('sync_item_id')!;

    final manager = $$SyncItemsTableTableManager(
      $_db,
      $_db.syncItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_syncItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SyncItemsTable _dependsOnSyncItemIdTable(_$AppDatabase db) =>
      db.syncItems.createAlias(
        'sync_item_dependencies__depends_on_sync_item_id__sync_items__id',
      );

  $$SyncItemsTableProcessedTableManager get dependsOnSyncItemId {
    final $_column = $_itemColumn<int>('depends_on_sync_item_id')!;

    final manager = $$SyncItemsTableTableManager(
      $_db,
      $_db.syncItems,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dependsOnSyncItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SyncItemDependenciesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncItemDependenciesTable> {
  $$SyncItemDependenciesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SyncItemsTableFilterComposer get syncItemId {
    final $$SyncItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.syncItemId,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableFilterComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SyncItemsTableFilterComposer get dependsOnSyncItemId {
    final $$SyncItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dependsOnSyncItemId,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableFilterComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SyncItemDependenciesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncItemDependenciesTable> {
  $$SyncItemDependenciesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SyncItemsTableOrderingComposer get syncItemId {
    final $$SyncItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.syncItemId,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableOrderingComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SyncItemsTableOrderingComposer get dependsOnSyncItemId {
    final $$SyncItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dependsOnSyncItemId,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableOrderingComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SyncItemDependenciesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncItemDependenciesTable> {
  $$SyncItemDependenciesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$SyncItemsTableAnnotationComposer get syncItemId {
    final $$SyncItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.syncItemId,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SyncItemsTableAnnotationComposer get dependsOnSyncItemId {
    final $$SyncItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dependsOnSyncItemId,
      referencedTable: $db.syncItems,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.syncItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SyncItemDependenciesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncItemDependenciesTable,
          SyncItemDependency,
          $$SyncItemDependenciesTableFilterComposer,
          $$SyncItemDependenciesTableOrderingComposer,
          $$SyncItemDependenciesTableAnnotationComposer,
          $$SyncItemDependenciesTableCreateCompanionBuilder,
          $$SyncItemDependenciesTableUpdateCompanionBuilder,
          (SyncItemDependency, $$SyncItemDependenciesTableReferences),
          SyncItemDependency,
          PrefetchHooks Function({bool syncItemId, bool dependsOnSyncItemId})
        > {
  $$SyncItemDependenciesTableTableManager(
    _$AppDatabase db,
    $SyncItemDependenciesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncItemDependenciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncItemDependenciesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$SyncItemDependenciesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> syncItemId = const Value.absent(),
                Value<int> dependsOnSyncItemId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncItemDependenciesCompanion(
                syncItemId: syncItemId,
                dependsOnSyncItemId: dependsOnSyncItemId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int syncItemId,
                required int dependsOnSyncItemId,
                Value<int> rowid = const Value.absent(),
              }) => SyncItemDependenciesCompanion.insert(
                syncItemId: syncItemId,
                dependsOnSyncItemId: dependsOnSyncItemId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncItemDependenciesTable, SyncItemDependency>(
                    table,
                  ),
                  $$SyncItemDependenciesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({syncItemId = false, dependsOnSyncItemId = false}) {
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
                        if (syncItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.syncItemId,
                            referencedTable:
                                $$SyncItemDependenciesTableReferences
                                    ._syncItemIdTable(db),
                            referencedColumn:
                                $$SyncItemDependenciesTableReferences
                                    ._syncItemIdTable(db)
                                    .id,
                          ) as T;
                        }
                        if (dependsOnSyncItemId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.dependsOnSyncItemId,
                            referencedTable:
                                $$SyncItemDependenciesTableReferences
                                    ._dependsOnSyncItemIdTable(db),
                            referencedColumn:
                                $$SyncItemDependenciesTableReferences
                                    ._dependsOnSyncItemIdTable(db)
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

typedef $$SyncItemDependenciesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncItemDependenciesTable,
      SyncItemDependency,
      $$SyncItemDependenciesTableFilterComposer,
      $$SyncItemDependenciesTableOrderingComposer,
      $$SyncItemDependenciesTableAnnotationComposer,
      $$SyncItemDependenciesTableCreateCompanionBuilder,
      $$SyncItemDependenciesTableUpdateCompanionBuilder,
      (SyncItemDependency, $$SyncItemDependenciesTableReferences),
      SyncItemDependency,
      PrefetchHooks Function({bool syncItemId, bool dependsOnSyncItemId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$AgentsTableTableManager get agents =>
      $$AgentsTableTableManager(_db, _db.agents);
  $$MissionsTableTableManager get missions =>
      $$MissionsTableTableManager(_db, _db.missions);
  $$SurveysTableTableManager get surveys =>
      $$SurveysTableTableManager(_db, _db.surveys);
  $$PhotosTableTableManager get photos =>
      $$PhotosTableTableManager(_db, _db.photos);
  $$AnomaliesTableTableManager get anomalies =>
      $$AnomaliesTableTableManager(_db, _db.anomalies);
  $$DetectionsTableTableManager get detections =>
      $$DetectionsTableTableManager(_db, _db.detections);
  $$SpeedPointsTableTableManager get speedPoints =>
      $$SpeedPointsTableTableManager(_db, _db.speedPoints);
  $$SpeedMeasuresTableTableManager get speedMeasures =>
      $$SpeedMeasuresTableTableManager(_db, _db.speedMeasures);
  $$GpsPointsTableTableManager get gpsPoints =>
      $$GpsPointsTableTableManager(_db, _db.gpsPoints);
  $$WorkProofsTableTableManager get workProofs =>
      $$WorkProofsTableTableManager(_db, _db.workProofs);
  $$SyncItemsTableTableManager get syncItems =>
      $$SyncItemsTableTableManager(_db, _db.syncItems);
  $$AnomalyPhotosTableTableManager get anomalyPhotos =>
      $$AnomalyPhotosTableTableManager(_db, _db.anomalyPhotos);
  $$ProofPhotosTableTableManager get proofPhotos =>
      $$ProofPhotosTableTableManager(_db, _db.proofPhotos);
  $$SyncItemDependenciesTableTableManager get syncItemDependencies =>
      $$SyncItemDependenciesTableTableManager(_db, _db.syncItemDependencies);
}
