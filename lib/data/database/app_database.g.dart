// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CardsTableTable extends CardsTable
    with TableInfo<$CardsTableTable, CardsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CardsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _lastFourDigitsMeta =
      const VerificationMeta('lastFourDigits');
  @override
  late final GeneratedColumn<String> lastFourDigits = GeneratedColumn<String>(
      'last_four_digits', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _balanceCentsMeta =
      const VerificationMeta('balanceCents');
  @override
  late final GeneratedColumn<int> balanceCents = GeneratedColumn<int>(
      'balance_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _aprMeta = const VerificationMeta('apr');
  @override
  late final GeneratedColumn<double> apr = GeneratedColumn<double>(
      'apr', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _minimumPaymentCentsMeta =
      const VerificationMeta('minimumPaymentCents');
  @override
  late final GeneratedColumn<int> minimumPaymentCents = GeneratedColumn<int>(
      'minimum_payment_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _creditLimitCentsMeta =
      const VerificationMeta('creditLimitCents');
  @override
  late final GeneratedColumn<int> creditLimitCents = GeneratedColumn<int>(
      'credit_limit_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _promoTransactionsJsonMeta =
      const VerificationMeta('promoTransactionsJson');
  @override
  late final GeneratedColumn<String> promoTransactionsJson =
      GeneratedColumn<String>('promo_transactions_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _statementCloseDayMeta =
      const VerificationMeta('statementCloseDay');
  @override
  late final GeneratedColumn<int> statementCloseDay = GeneratedColumn<int>(
      'statement_close_day', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        lastFourDigits,
        balanceCents,
        apr,
        minimumPaymentCents,
        creditLimitCents,
        promoTransactionsJson,
        statementCloseDay,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cards';
  @override
  VerificationContext validateIntegrity(Insertable<CardsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('last_four_digits')) {
      context.handle(
          _lastFourDigitsMeta,
          lastFourDigits.isAcceptableOrUnknown(
              data['last_four_digits']!, _lastFourDigitsMeta));
    }
    if (data.containsKey('balance_cents')) {
      context.handle(
          _balanceCentsMeta,
          balanceCents.isAcceptableOrUnknown(
              data['balance_cents']!, _balanceCentsMeta));
    } else if (isInserting) {
      context.missing(_balanceCentsMeta);
    }
    if (data.containsKey('apr')) {
      context.handle(
          _aprMeta, apr.isAcceptableOrUnknown(data['apr']!, _aprMeta));
    } else if (isInserting) {
      context.missing(_aprMeta);
    }
    if (data.containsKey('minimum_payment_cents')) {
      context.handle(
          _minimumPaymentCentsMeta,
          minimumPaymentCents.isAcceptableOrUnknown(
              data['minimum_payment_cents']!, _minimumPaymentCentsMeta));
    } else if (isInserting) {
      context.missing(_minimumPaymentCentsMeta);
    }
    if (data.containsKey('credit_limit_cents')) {
      context.handle(
          _creditLimitCentsMeta,
          creditLimitCents.isAcceptableOrUnknown(
              data['credit_limit_cents']!, _creditLimitCentsMeta));
    } else if (isInserting) {
      context.missing(_creditLimitCentsMeta);
    }
    if (data.containsKey('promo_transactions_json')) {
      context.handle(
          _promoTransactionsJsonMeta,
          promoTransactionsJson.isAcceptableOrUnknown(
              data['promo_transactions_json']!, _promoTransactionsJsonMeta));
    }
    if (data.containsKey('statement_close_day')) {
      context.handle(
          _statementCloseDayMeta,
          statementCloseDay.isAcceptableOrUnknown(
              data['statement_close_day']!, _statementCloseDayMeta));
    } else if (isInserting) {
      context.missing(_statementCloseDayMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CardsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CardsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      lastFourDigits: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}last_four_digits']),
      balanceCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}balance_cents'])!,
      apr: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}apr'])!,
      minimumPaymentCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}minimum_payment_cents'])!,
      creditLimitCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}credit_limit_cents'])!,
      promoTransactionsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}promo_transactions_json'])!,
      statementCloseDay: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}statement_close_day'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CardsTableTable createAlias(String alias) {
    return $CardsTableTable(attachedDatabase, alias);
  }
}

class CardsTableData extends DataClass implements Insertable<CardsTableData> {
  final String id;
  final String name;
  final String? lastFourDigits;
  final int balanceCents;
  final double apr;
  final int minimumPaymentCents;
  final int creditLimitCents;

  /// JSON-encoded list of [PromoTransaction] objects.
  /// Empty array '[]' means no promo segments.
  final String promoTransactionsJson;
  final int statementCloseDay;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CardsTableData(
      {required this.id,
      required this.name,
      this.lastFourDigits,
      required this.balanceCents,
      required this.apr,
      required this.minimumPaymentCents,
      required this.creditLimitCents,
      required this.promoTransactionsJson,
      required this.statementCloseDay,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || lastFourDigits != null) {
      map['last_four_digits'] = Variable<String>(lastFourDigits);
    }
    map['balance_cents'] = Variable<int>(balanceCents);
    map['apr'] = Variable<double>(apr);
    map['minimum_payment_cents'] = Variable<int>(minimumPaymentCents);
    map['credit_limit_cents'] = Variable<int>(creditLimitCents);
    map['promo_transactions_json'] = Variable<String>(promoTransactionsJson);
    map['statement_close_day'] = Variable<int>(statementCloseDay);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CardsTableCompanion toCompanion(bool nullToAbsent) {
    return CardsTableCompanion(
      id: Value(id),
      name: Value(name),
      lastFourDigits: lastFourDigits == null && nullToAbsent
          ? const Value.absent()
          : Value(lastFourDigits),
      balanceCents: Value(balanceCents),
      apr: Value(apr),
      minimumPaymentCents: Value(minimumPaymentCents),
      creditLimitCents: Value(creditLimitCents),
      promoTransactionsJson: Value(promoTransactionsJson),
      statementCloseDay: Value(statementCloseDay),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CardsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CardsTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      lastFourDigits: serializer.fromJson<String?>(json['lastFourDigits']),
      balanceCents: serializer.fromJson<int>(json['balanceCents']),
      apr: serializer.fromJson<double>(json['apr']),
      minimumPaymentCents:
          serializer.fromJson<int>(json['minimumPaymentCents']),
      creditLimitCents: serializer.fromJson<int>(json['creditLimitCents']),
      promoTransactionsJson:
          serializer.fromJson<String>(json['promoTransactionsJson']),
      statementCloseDay: serializer.fromJson<int>(json['statementCloseDay']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'lastFourDigits': serializer.toJson<String?>(lastFourDigits),
      'balanceCents': serializer.toJson<int>(balanceCents),
      'apr': serializer.toJson<double>(apr),
      'minimumPaymentCents': serializer.toJson<int>(minimumPaymentCents),
      'creditLimitCents': serializer.toJson<int>(creditLimitCents),
      'promoTransactionsJson': serializer.toJson<String>(promoTransactionsJson),
      'statementCloseDay': serializer.toJson<int>(statementCloseDay),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CardsTableData copyWith(
          {String? id,
          String? name,
          Value<String?> lastFourDigits = const Value.absent(),
          int? balanceCents,
          double? apr,
          int? minimumPaymentCents,
          int? creditLimitCents,
          String? promoTransactionsJson,
          int? statementCloseDay,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CardsTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        lastFourDigits:
            lastFourDigits.present ? lastFourDigits.value : this.lastFourDigits,
        balanceCents: balanceCents ?? this.balanceCents,
        apr: apr ?? this.apr,
        minimumPaymentCents: minimumPaymentCents ?? this.minimumPaymentCents,
        creditLimitCents: creditLimitCents ?? this.creditLimitCents,
        promoTransactionsJson:
            promoTransactionsJson ?? this.promoTransactionsJson,
        statementCloseDay: statementCloseDay ?? this.statementCloseDay,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CardsTableData copyWithCompanion(CardsTableCompanion data) {
    return CardsTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      lastFourDigits: data.lastFourDigits.present
          ? data.lastFourDigits.value
          : this.lastFourDigits,
      balanceCents: data.balanceCents.present
          ? data.balanceCents.value
          : this.balanceCents,
      apr: data.apr.present ? data.apr.value : this.apr,
      minimumPaymentCents: data.minimumPaymentCents.present
          ? data.minimumPaymentCents.value
          : this.minimumPaymentCents,
      creditLimitCents: data.creditLimitCents.present
          ? data.creditLimitCents.value
          : this.creditLimitCents,
      promoTransactionsJson: data.promoTransactionsJson.present
          ? data.promoTransactionsJson.value
          : this.promoTransactionsJson,
      statementCloseDay: data.statementCloseDay.present
          ? data.statementCloseDay.value
          : this.statementCloseDay,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CardsTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lastFourDigits: $lastFourDigits, ')
          ..write('balanceCents: $balanceCents, ')
          ..write('apr: $apr, ')
          ..write('minimumPaymentCents: $minimumPaymentCents, ')
          ..write('creditLimitCents: $creditLimitCents, ')
          ..write('promoTransactionsJson: $promoTransactionsJson, ')
          ..write('statementCloseDay: $statementCloseDay, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      name,
      lastFourDigits,
      balanceCents,
      apr,
      minimumPaymentCents,
      creditLimitCents,
      promoTransactionsJson,
      statementCloseDay,
      createdAt,
      updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CardsTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.lastFourDigits == this.lastFourDigits &&
          other.balanceCents == this.balanceCents &&
          other.apr == this.apr &&
          other.minimumPaymentCents == this.minimumPaymentCents &&
          other.creditLimitCents == this.creditLimitCents &&
          other.promoTransactionsJson == this.promoTransactionsJson &&
          other.statementCloseDay == this.statementCloseDay &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CardsTableCompanion extends UpdateCompanion<CardsTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> lastFourDigits;
  final Value<int> balanceCents;
  final Value<double> apr;
  final Value<int> minimumPaymentCents;
  final Value<int> creditLimitCents;
  final Value<String> promoTransactionsJson;
  final Value<int> statementCloseDay;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CardsTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.lastFourDigits = const Value.absent(),
    this.balanceCents = const Value.absent(),
    this.apr = const Value.absent(),
    this.minimumPaymentCents = const Value.absent(),
    this.creditLimitCents = const Value.absent(),
    this.promoTransactionsJson = const Value.absent(),
    this.statementCloseDay = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CardsTableCompanion.insert({
    required String id,
    required String name,
    this.lastFourDigits = const Value.absent(),
    required int balanceCents,
    required double apr,
    required int minimumPaymentCents,
    required int creditLimitCents,
    this.promoTransactionsJson = const Value.absent(),
    required int statementCloseDay,
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        balanceCents = Value(balanceCents),
        apr = Value(apr),
        minimumPaymentCents = Value(minimumPaymentCents),
        creditLimitCents = Value(creditLimitCents),
        statementCloseDay = Value(statementCloseDay),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<CardsTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? lastFourDigits,
    Expression<int>? balanceCents,
    Expression<double>? apr,
    Expression<int>? minimumPaymentCents,
    Expression<int>? creditLimitCents,
    Expression<String>? promoTransactionsJson,
    Expression<int>? statementCloseDay,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (lastFourDigits != null) 'last_four_digits': lastFourDigits,
      if (balanceCents != null) 'balance_cents': balanceCents,
      if (apr != null) 'apr': apr,
      if (minimumPaymentCents != null)
        'minimum_payment_cents': minimumPaymentCents,
      if (creditLimitCents != null) 'credit_limit_cents': creditLimitCents,
      if (promoTransactionsJson != null)
        'promo_transactions_json': promoTransactionsJson,
      if (statementCloseDay != null) 'statement_close_day': statementCloseDay,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CardsTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String?>? lastFourDigits,
      Value<int>? balanceCents,
      Value<double>? apr,
      Value<int>? minimumPaymentCents,
      Value<int>? creditLimitCents,
      Value<String>? promoTransactionsJson,
      Value<int>? statementCloseDay,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return CardsTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      lastFourDigits: lastFourDigits ?? this.lastFourDigits,
      balanceCents: balanceCents ?? this.balanceCents,
      apr: apr ?? this.apr,
      minimumPaymentCents: minimumPaymentCents ?? this.minimumPaymentCents,
      creditLimitCents: creditLimitCents ?? this.creditLimitCents,
      promoTransactionsJson:
          promoTransactionsJson ?? this.promoTransactionsJson,
      statementCloseDay: statementCloseDay ?? this.statementCloseDay,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (lastFourDigits.present) {
      map['last_four_digits'] = Variable<String>(lastFourDigits.value);
    }
    if (balanceCents.present) {
      map['balance_cents'] = Variable<int>(balanceCents.value);
    }
    if (apr.present) {
      map['apr'] = Variable<double>(apr.value);
    }
    if (minimumPaymentCents.present) {
      map['minimum_payment_cents'] = Variable<int>(minimumPaymentCents.value);
    }
    if (creditLimitCents.present) {
      map['credit_limit_cents'] = Variable<int>(creditLimitCents.value);
    }
    if (promoTransactionsJson.present) {
      map['promo_transactions_json'] =
          Variable<String>(promoTransactionsJson.value);
    }
    if (statementCloseDay.present) {
      map['statement_close_day'] = Variable<int>(statementCloseDay.value);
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
    return (StringBuffer('CardsTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('lastFourDigits: $lastFourDigits, ')
          ..write('balanceCents: $balanceCents, ')
          ..write('apr: $apr, ')
          ..write('minimumPaymentCents: $minimumPaymentCents, ')
          ..write('creditLimitCents: $creditLimitCents, ')
          ..write('promoTransactionsJson: $promoTransactionsJson, ')
          ..write('statementCloseDay: $statementCloseDay, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CashFlowsTableTable extends CashFlowsTable
    with TableInfo<$CashFlowsTableTable, CashFlowsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CashFlowsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _monthlyIncomeCentsMeta =
      const VerificationMeta('monthlyIncomeCents');
  @override
  late final GeneratedColumn<int> monthlyIncomeCents = GeneratedColumn<int>(
      'monthly_income_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _fixedExpensesCentsMeta =
      const VerificationMeta('fixedExpensesCents');
  @override
  late final GeneratedColumn<int> fixedExpensesCents = GeneratedColumn<int>(
      'fixed_expenses_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _variableExpensesCentsMeta =
      const VerificationMeta('variableExpensesCents');
  @override
  late final GeneratedColumn<int> variableExpensesCents = GeneratedColumn<int>(
      'variable_expenses_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _debtBudgetCentsMeta =
      const VerificationMeta('debtBudgetCents');
  @override
  late final GeneratedColumn<int> debtBudgetCents = GeneratedColumn<int>(
      'debt_budget_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        monthlyIncomeCents,
        fixedExpensesCents,
        variableExpensesCents,
        debtBudgetCents,
        createdAt,
        updatedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cash_flows';
  @override
  VerificationContext validateIntegrity(Insertable<CashFlowsTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('monthly_income_cents')) {
      context.handle(
          _monthlyIncomeCentsMeta,
          monthlyIncomeCents.isAcceptableOrUnknown(
              data['monthly_income_cents']!, _monthlyIncomeCentsMeta));
    } else if (isInserting) {
      context.missing(_monthlyIncomeCentsMeta);
    }
    if (data.containsKey('fixed_expenses_cents')) {
      context.handle(
          _fixedExpensesCentsMeta,
          fixedExpensesCents.isAcceptableOrUnknown(
              data['fixed_expenses_cents']!, _fixedExpensesCentsMeta));
    } else if (isInserting) {
      context.missing(_fixedExpensesCentsMeta);
    }
    if (data.containsKey('variable_expenses_cents')) {
      context.handle(
          _variableExpensesCentsMeta,
          variableExpensesCents.isAcceptableOrUnknown(
              data['variable_expenses_cents']!, _variableExpensesCentsMeta));
    } else if (isInserting) {
      context.missing(_variableExpensesCentsMeta);
    }
    if (data.containsKey('debt_budget_cents')) {
      context.handle(
          _debtBudgetCentsMeta,
          debtBudgetCents.isAcceptableOrUnknown(
              data['debt_budget_cents']!, _debtBudgetCentsMeta));
    } else if (isInserting) {
      context.missing(_debtBudgetCentsMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CashFlowsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CashFlowsTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      monthlyIncomeCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}monthly_income_cents'])!,
      fixedExpensesCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}fixed_expenses_cents'])!,
      variableExpensesCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}variable_expenses_cents'])!,
      debtBudgetCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}debt_budget_cents'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $CashFlowsTableTable createAlias(String alias) {
    return $CashFlowsTableTable(attachedDatabase, alias);
  }
}

class CashFlowsTableData extends DataClass
    implements Insertable<CashFlowsTableData> {
  final int id;
  final int monthlyIncomeCents;
  final int fixedExpensesCents;
  final int variableExpensesCents;
  final int debtBudgetCents;
  final DateTime createdAt;
  final DateTime updatedAt;
  const CashFlowsTableData(
      {required this.id,
      required this.monthlyIncomeCents,
      required this.fixedExpensesCents,
      required this.variableExpensesCents,
      required this.debtBudgetCents,
      required this.createdAt,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['monthly_income_cents'] = Variable<int>(monthlyIncomeCents);
    map['fixed_expenses_cents'] = Variable<int>(fixedExpensesCents);
    map['variable_expenses_cents'] = Variable<int>(variableExpensesCents);
    map['debt_budget_cents'] = Variable<int>(debtBudgetCents);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CashFlowsTableCompanion toCompanion(bool nullToAbsent) {
    return CashFlowsTableCompanion(
      id: Value(id),
      monthlyIncomeCents: Value(monthlyIncomeCents),
      fixedExpensesCents: Value(fixedExpensesCents),
      variableExpensesCents: Value(variableExpensesCents),
      debtBudgetCents: Value(debtBudgetCents),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CashFlowsTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CashFlowsTableData(
      id: serializer.fromJson<int>(json['id']),
      monthlyIncomeCents: serializer.fromJson<int>(json['monthlyIncomeCents']),
      fixedExpensesCents: serializer.fromJson<int>(json['fixedExpensesCents']),
      variableExpensesCents:
          serializer.fromJson<int>(json['variableExpensesCents']),
      debtBudgetCents: serializer.fromJson<int>(json['debtBudgetCents']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthlyIncomeCents': serializer.toJson<int>(monthlyIncomeCents),
      'fixedExpensesCents': serializer.toJson<int>(fixedExpensesCents),
      'variableExpensesCents': serializer.toJson<int>(variableExpensesCents),
      'debtBudgetCents': serializer.toJson<int>(debtBudgetCents),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CashFlowsTableData copyWith(
          {int? id,
          int? monthlyIncomeCents,
          int? fixedExpensesCents,
          int? variableExpensesCents,
          int? debtBudgetCents,
          DateTime? createdAt,
          DateTime? updatedAt}) =>
      CashFlowsTableData(
        id: id ?? this.id,
        monthlyIncomeCents: monthlyIncomeCents ?? this.monthlyIncomeCents,
        fixedExpensesCents: fixedExpensesCents ?? this.fixedExpensesCents,
        variableExpensesCents:
            variableExpensesCents ?? this.variableExpensesCents,
        debtBudgetCents: debtBudgetCents ?? this.debtBudgetCents,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  CashFlowsTableData copyWithCompanion(CashFlowsTableCompanion data) {
    return CashFlowsTableData(
      id: data.id.present ? data.id.value : this.id,
      monthlyIncomeCents: data.monthlyIncomeCents.present
          ? data.monthlyIncomeCents.value
          : this.monthlyIncomeCents,
      fixedExpensesCents: data.fixedExpensesCents.present
          ? data.fixedExpensesCents.value
          : this.fixedExpensesCents,
      variableExpensesCents: data.variableExpensesCents.present
          ? data.variableExpensesCents.value
          : this.variableExpensesCents,
      debtBudgetCents: data.debtBudgetCents.present
          ? data.debtBudgetCents.value
          : this.debtBudgetCents,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CashFlowsTableData(')
          ..write('id: $id, ')
          ..write('monthlyIncomeCents: $monthlyIncomeCents, ')
          ..write('fixedExpensesCents: $fixedExpensesCents, ')
          ..write('variableExpensesCents: $variableExpensesCents, ')
          ..write('debtBudgetCents: $debtBudgetCents, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, monthlyIncomeCents, fixedExpensesCents,
      variableExpensesCents, debtBudgetCents, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CashFlowsTableData &&
          other.id == this.id &&
          other.monthlyIncomeCents == this.monthlyIncomeCents &&
          other.fixedExpensesCents == this.fixedExpensesCents &&
          other.variableExpensesCents == this.variableExpensesCents &&
          other.debtBudgetCents == this.debtBudgetCents &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CashFlowsTableCompanion extends UpdateCompanion<CashFlowsTableData> {
  final Value<int> id;
  final Value<int> monthlyIncomeCents;
  final Value<int> fixedExpensesCents;
  final Value<int> variableExpensesCents;
  final Value<int> debtBudgetCents;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CashFlowsTableCompanion({
    this.id = const Value.absent(),
    this.monthlyIncomeCents = const Value.absent(),
    this.fixedExpensesCents = const Value.absent(),
    this.variableExpensesCents = const Value.absent(),
    this.debtBudgetCents = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CashFlowsTableCompanion.insert({
    this.id = const Value.absent(),
    required int monthlyIncomeCents,
    required int fixedExpensesCents,
    required int variableExpensesCents,
    required int debtBudgetCents,
    required DateTime createdAt,
    required DateTime updatedAt,
  })  : monthlyIncomeCents = Value(monthlyIncomeCents),
        fixedExpensesCents = Value(fixedExpensesCents),
        variableExpensesCents = Value(variableExpensesCents),
        debtBudgetCents = Value(debtBudgetCents),
        createdAt = Value(createdAt),
        updatedAt = Value(updatedAt);
  static Insertable<CashFlowsTableData> custom({
    Expression<int>? id,
    Expression<int>? monthlyIncomeCents,
    Expression<int>? fixedExpensesCents,
    Expression<int>? variableExpensesCents,
    Expression<int>? debtBudgetCents,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthlyIncomeCents != null)
        'monthly_income_cents': monthlyIncomeCents,
      if (fixedExpensesCents != null)
        'fixed_expenses_cents': fixedExpensesCents,
      if (variableExpensesCents != null)
        'variable_expenses_cents': variableExpensesCents,
      if (debtBudgetCents != null) 'debt_budget_cents': debtBudgetCents,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CashFlowsTableCompanion copyWith(
      {Value<int>? id,
      Value<int>? monthlyIncomeCents,
      Value<int>? fixedExpensesCents,
      Value<int>? variableExpensesCents,
      Value<int>? debtBudgetCents,
      Value<DateTime>? createdAt,
      Value<DateTime>? updatedAt}) {
    return CashFlowsTableCompanion(
      id: id ?? this.id,
      monthlyIncomeCents: monthlyIncomeCents ?? this.monthlyIncomeCents,
      fixedExpensesCents: fixedExpensesCents ?? this.fixedExpensesCents,
      variableExpensesCents:
          variableExpensesCents ?? this.variableExpensesCents,
      debtBudgetCents: debtBudgetCents ?? this.debtBudgetCents,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthlyIncomeCents.present) {
      map['monthly_income_cents'] = Variable<int>(monthlyIncomeCents.value);
    }
    if (fixedExpensesCents.present) {
      map['fixed_expenses_cents'] = Variable<int>(fixedExpensesCents.value);
    }
    if (variableExpensesCents.present) {
      map['variable_expenses_cents'] =
          Variable<int>(variableExpensesCents.value);
    }
    if (debtBudgetCents.present) {
      map['debt_budget_cents'] = Variable<int>(debtBudgetCents.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CashFlowsTableCompanion(')
          ..write('id: $id, ')
          ..write('monthlyIncomeCents: $monthlyIncomeCents, ')
          ..write('fixedExpensesCents: $fixedExpensesCents, ')
          ..write('variableExpensesCents: $variableExpensesCents, ')
          ..write('debtBudgetCents: $debtBudgetCents, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PaymentHistoryTableTable extends PaymentHistoryTable
    with TableInfo<$PaymentHistoryTableTable, PaymentHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentHistoryTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _cardIdMeta = const VerificationMeta('cardId');
  @override
  late final GeneratedColumn<String> cardId = GeneratedColumn<String>(
      'card_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _paymentMonthMeta =
      const VerificationMeta('paymentMonth');
  @override
  late final GeneratedColumn<DateTime> paymentMonth = GeneratedColumn<DateTime>(
      'payment_month', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _paymentCentsMeta =
      const VerificationMeta('paymentCents');
  @override
  late final GeneratedColumn<int> paymentCents = GeneratedColumn<int>(
      'payment_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _interestCentsMeta =
      const VerificationMeta('interestCents');
  @override
  late final GeneratedColumn<int> interestCents = GeneratedColumn<int>(
      'interest_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _balanceAfterCentsMeta =
      const VerificationMeta('balanceAfterCents');
  @override
  late final GeneratedColumn<int> balanceAfterCents = GeneratedColumn<int>(
      'balance_after_cents', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        cardId,
        paymentMonth,
        paymentCents,
        interestCents,
        balanceAfterCents,
        recordedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_history';
  @override
  VerificationContext validateIntegrity(
      Insertable<PaymentHistoryTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('card_id')) {
      context.handle(_cardIdMeta,
          cardId.isAcceptableOrUnknown(data['card_id']!, _cardIdMeta));
    } else if (isInserting) {
      context.missing(_cardIdMeta);
    }
    if (data.containsKey('payment_month')) {
      context.handle(
          _paymentMonthMeta,
          paymentMonth.isAcceptableOrUnknown(
              data['payment_month']!, _paymentMonthMeta));
    } else if (isInserting) {
      context.missing(_paymentMonthMeta);
    }
    if (data.containsKey('payment_cents')) {
      context.handle(
          _paymentCentsMeta,
          paymentCents.isAcceptableOrUnknown(
              data['payment_cents']!, _paymentCentsMeta));
    } else if (isInserting) {
      context.missing(_paymentCentsMeta);
    }
    if (data.containsKey('interest_cents')) {
      context.handle(
          _interestCentsMeta,
          interestCents.isAcceptableOrUnknown(
              data['interest_cents']!, _interestCentsMeta));
    } else if (isInserting) {
      context.missing(_interestCentsMeta);
    }
    if (data.containsKey('balance_after_cents')) {
      context.handle(
          _balanceAfterCentsMeta,
          balanceAfterCents.isAcceptableOrUnknown(
              data['balance_after_cents']!, _balanceAfterCentsMeta));
    } else if (isInserting) {
      context.missing(_balanceAfterCentsMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentHistoryTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentHistoryTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      cardId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}card_id'])!,
      paymentMonth: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}payment_month'])!,
      paymentCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}payment_cents'])!,
      interestCents: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}interest_cents'])!,
      balanceAfterCents: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}balance_after_cents'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
    );
  }

  @override
  $PaymentHistoryTableTable createAlias(String alias) {
    return $PaymentHistoryTableTable(attachedDatabase, alias);
  }
}

class PaymentHistoryTableData extends DataClass
    implements Insertable<PaymentHistoryTableData> {
  final int id;
  final String cardId;
  final DateTime paymentMonth;
  final int paymentCents;
  final int interestCents;
  final int balanceAfterCents;
  final DateTime recordedAt;
  const PaymentHistoryTableData(
      {required this.id,
      required this.cardId,
      required this.paymentMonth,
      required this.paymentCents,
      required this.interestCents,
      required this.balanceAfterCents,
      required this.recordedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['card_id'] = Variable<String>(cardId);
    map['payment_month'] = Variable<DateTime>(paymentMonth);
    map['payment_cents'] = Variable<int>(paymentCents);
    map['interest_cents'] = Variable<int>(interestCents);
    map['balance_after_cents'] = Variable<int>(balanceAfterCents);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  PaymentHistoryTableCompanion toCompanion(bool nullToAbsent) {
    return PaymentHistoryTableCompanion(
      id: Value(id),
      cardId: Value(cardId),
      paymentMonth: Value(paymentMonth),
      paymentCents: Value(paymentCents),
      interestCents: Value(interestCents),
      balanceAfterCents: Value(balanceAfterCents),
      recordedAt: Value(recordedAt),
    );
  }

  factory PaymentHistoryTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentHistoryTableData(
      id: serializer.fromJson<int>(json['id']),
      cardId: serializer.fromJson<String>(json['cardId']),
      paymentMonth: serializer.fromJson<DateTime>(json['paymentMonth']),
      paymentCents: serializer.fromJson<int>(json['paymentCents']),
      interestCents: serializer.fromJson<int>(json['interestCents']),
      balanceAfterCents: serializer.fromJson<int>(json['balanceAfterCents']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'cardId': serializer.toJson<String>(cardId),
      'paymentMonth': serializer.toJson<DateTime>(paymentMonth),
      'paymentCents': serializer.toJson<int>(paymentCents),
      'interestCents': serializer.toJson<int>(interestCents),
      'balanceAfterCents': serializer.toJson<int>(balanceAfterCents),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  PaymentHistoryTableData copyWith(
          {int? id,
          String? cardId,
          DateTime? paymentMonth,
          int? paymentCents,
          int? interestCents,
          int? balanceAfterCents,
          DateTime? recordedAt}) =>
      PaymentHistoryTableData(
        id: id ?? this.id,
        cardId: cardId ?? this.cardId,
        paymentMonth: paymentMonth ?? this.paymentMonth,
        paymentCents: paymentCents ?? this.paymentCents,
        interestCents: interestCents ?? this.interestCents,
        balanceAfterCents: balanceAfterCents ?? this.balanceAfterCents,
        recordedAt: recordedAt ?? this.recordedAt,
      );
  PaymentHistoryTableData copyWithCompanion(PaymentHistoryTableCompanion data) {
    return PaymentHistoryTableData(
      id: data.id.present ? data.id.value : this.id,
      cardId: data.cardId.present ? data.cardId.value : this.cardId,
      paymentMonth: data.paymentMonth.present
          ? data.paymentMonth.value
          : this.paymentMonth,
      paymentCents: data.paymentCents.present
          ? data.paymentCents.value
          : this.paymentCents,
      interestCents: data.interestCents.present
          ? data.interestCents.value
          : this.interestCents,
      balanceAfterCents: data.balanceAfterCents.present
          ? data.balanceAfterCents.value
          : this.balanceAfterCents,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentHistoryTableData(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('paymentMonth: $paymentMonth, ')
          ..write('paymentCents: $paymentCents, ')
          ..write('interestCents: $interestCents, ')
          ..write('balanceAfterCents: $balanceAfterCents, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, cardId, paymentMonth, paymentCents,
      interestCents, balanceAfterCents, recordedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentHistoryTableData &&
          other.id == this.id &&
          other.cardId == this.cardId &&
          other.paymentMonth == this.paymentMonth &&
          other.paymentCents == this.paymentCents &&
          other.interestCents == this.interestCents &&
          other.balanceAfterCents == this.balanceAfterCents &&
          other.recordedAt == this.recordedAt);
}

class PaymentHistoryTableCompanion
    extends UpdateCompanion<PaymentHistoryTableData> {
  final Value<int> id;
  final Value<String> cardId;
  final Value<DateTime> paymentMonth;
  final Value<int> paymentCents;
  final Value<int> interestCents;
  final Value<int> balanceAfterCents;
  final Value<DateTime> recordedAt;
  const PaymentHistoryTableCompanion({
    this.id = const Value.absent(),
    this.cardId = const Value.absent(),
    this.paymentMonth = const Value.absent(),
    this.paymentCents = const Value.absent(),
    this.interestCents = const Value.absent(),
    this.balanceAfterCents = const Value.absent(),
    this.recordedAt = const Value.absent(),
  });
  PaymentHistoryTableCompanion.insert({
    this.id = const Value.absent(),
    required String cardId,
    required DateTime paymentMonth,
    required int paymentCents,
    required int interestCents,
    required int balanceAfterCents,
    required DateTime recordedAt,
  })  : cardId = Value(cardId),
        paymentMonth = Value(paymentMonth),
        paymentCents = Value(paymentCents),
        interestCents = Value(interestCents),
        balanceAfterCents = Value(balanceAfterCents),
        recordedAt = Value(recordedAt);
  static Insertable<PaymentHistoryTableData> custom({
    Expression<int>? id,
    Expression<String>? cardId,
    Expression<DateTime>? paymentMonth,
    Expression<int>? paymentCents,
    Expression<int>? interestCents,
    Expression<int>? balanceAfterCents,
    Expression<DateTime>? recordedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cardId != null) 'card_id': cardId,
      if (paymentMonth != null) 'payment_month': paymentMonth,
      if (paymentCents != null) 'payment_cents': paymentCents,
      if (interestCents != null) 'interest_cents': interestCents,
      if (balanceAfterCents != null) 'balance_after_cents': balanceAfterCents,
      if (recordedAt != null) 'recorded_at': recordedAt,
    });
  }

  PaymentHistoryTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? cardId,
      Value<DateTime>? paymentMonth,
      Value<int>? paymentCents,
      Value<int>? interestCents,
      Value<int>? balanceAfterCents,
      Value<DateTime>? recordedAt}) {
    return PaymentHistoryTableCompanion(
      id: id ?? this.id,
      cardId: cardId ?? this.cardId,
      paymentMonth: paymentMonth ?? this.paymentMonth,
      paymentCents: paymentCents ?? this.paymentCents,
      interestCents: interestCents ?? this.interestCents,
      balanceAfterCents: balanceAfterCents ?? this.balanceAfterCents,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (cardId.present) {
      map['card_id'] = Variable<String>(cardId.value);
    }
    if (paymentMonth.present) {
      map['payment_month'] = Variable<DateTime>(paymentMonth.value);
    }
    if (paymentCents.present) {
      map['payment_cents'] = Variable<int>(paymentCents.value);
    }
    if (interestCents.present) {
      map['interest_cents'] = Variable<int>(interestCents.value);
    }
    if (balanceAfterCents.present) {
      map['balance_after_cents'] = Variable<int>(balanceAfterCents.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentHistoryTableCompanion(')
          ..write('id: $id, ')
          ..write('cardId: $cardId, ')
          ..write('paymentMonth: $paymentMonth, ')
          ..write('paymentCents: $paymentCents, ')
          ..write('interestCents: $interestCents, ')
          ..write('balanceAfterCents: $balanceAfterCents, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }
}

class $SavedSchedulesTableTable extends SavedSchedulesTable
    with TableInfo<$SavedSchedulesTableTable, SavedSchedulesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SavedSchedulesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _strategyNameMeta =
      const VerificationMeta('strategyName');
  @override
  late final GeneratedColumn<String> strategyName = GeneratedColumn<String>(
      'strategy_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _scheduleJsonMeta =
      const VerificationMeta('scheduleJson');
  @override
  late final GeneratedColumn<String> scheduleJson = GeneratedColumn<String>(
      'schedule_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _savedAtMeta =
      const VerificationMeta('savedAt');
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
      'saved_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, strategyName, scheduleJson, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'saved_schedules';
  @override
  VerificationContext validateIntegrity(
      Insertable<SavedSchedulesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('strategy_name')) {
      context.handle(
          _strategyNameMeta,
          strategyName.isAcceptableOrUnknown(
              data['strategy_name']!, _strategyNameMeta));
    } else if (isInserting) {
      context.missing(_strategyNameMeta);
    }
    if (data.containsKey('schedule_json')) {
      context.handle(
          _scheduleJsonMeta,
          scheduleJson.isAcceptableOrUnknown(
              data['schedule_json']!, _scheduleJsonMeta));
    } else if (isInserting) {
      context.missing(_scheduleJsonMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(_savedAtMeta,
          savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta));
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SavedSchedulesTableData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SavedSchedulesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      strategyName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}strategy_name'])!,
      scheduleJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}schedule_json'])!,
      savedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}saved_at'])!,
    );
  }

  @override
  $SavedSchedulesTableTable createAlias(String alias) {
    return $SavedSchedulesTableTable(attachedDatabase, alias);
  }
}

class SavedSchedulesTableData extends DataClass
    implements Insertable<SavedSchedulesTableData> {
  final int id;
  final String strategyName;
  final String scheduleJson;
  final DateTime savedAt;
  const SavedSchedulesTableData(
      {required this.id,
      required this.strategyName,
      required this.scheduleJson,
      required this.savedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['strategy_name'] = Variable<String>(strategyName);
    map['schedule_json'] = Variable<String>(scheduleJson);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  SavedSchedulesTableCompanion toCompanion(bool nullToAbsent) {
    return SavedSchedulesTableCompanion(
      id: Value(id),
      strategyName: Value(strategyName),
      scheduleJson: Value(scheduleJson),
      savedAt: Value(savedAt),
    );
  }

  factory SavedSchedulesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SavedSchedulesTableData(
      id: serializer.fromJson<int>(json['id']),
      strategyName: serializer.fromJson<String>(json['strategyName']),
      scheduleJson: serializer.fromJson<String>(json['scheduleJson']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'strategyName': serializer.toJson<String>(strategyName),
      'scheduleJson': serializer.toJson<String>(scheduleJson),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  SavedSchedulesTableData copyWith(
          {int? id,
          String? strategyName,
          String? scheduleJson,
          DateTime? savedAt}) =>
      SavedSchedulesTableData(
        id: id ?? this.id,
        strategyName: strategyName ?? this.strategyName,
        scheduleJson: scheduleJson ?? this.scheduleJson,
        savedAt: savedAt ?? this.savedAt,
      );
  SavedSchedulesTableData copyWithCompanion(SavedSchedulesTableCompanion data) {
    return SavedSchedulesTableData(
      id: data.id.present ? data.id.value : this.id,
      strategyName: data.strategyName.present
          ? data.strategyName.value
          : this.strategyName,
      scheduleJson: data.scheduleJson.present
          ? data.scheduleJson.value
          : this.scheduleJson,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SavedSchedulesTableData(')
          ..write('id: $id, ')
          ..write('strategyName: $strategyName, ')
          ..write('scheduleJson: $scheduleJson, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, strategyName, scheduleJson, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SavedSchedulesTableData &&
          other.id == this.id &&
          other.strategyName == this.strategyName &&
          other.scheduleJson == this.scheduleJson &&
          other.savedAt == this.savedAt);
}

class SavedSchedulesTableCompanion
    extends UpdateCompanion<SavedSchedulesTableData> {
  final Value<int> id;
  final Value<String> strategyName;
  final Value<String> scheduleJson;
  final Value<DateTime> savedAt;
  const SavedSchedulesTableCompanion({
    this.id = const Value.absent(),
    this.strategyName = const Value.absent(),
    this.scheduleJson = const Value.absent(),
    this.savedAt = const Value.absent(),
  });
  SavedSchedulesTableCompanion.insert({
    this.id = const Value.absent(),
    required String strategyName,
    required String scheduleJson,
    required DateTime savedAt,
  })  : strategyName = Value(strategyName),
        scheduleJson = Value(scheduleJson),
        savedAt = Value(savedAt);
  static Insertable<SavedSchedulesTableData> custom({
    Expression<int>? id,
    Expression<String>? strategyName,
    Expression<String>? scheduleJson,
    Expression<DateTime>? savedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (strategyName != null) 'strategy_name': strategyName,
      if (scheduleJson != null) 'schedule_json': scheduleJson,
      if (savedAt != null) 'saved_at': savedAt,
    });
  }

  SavedSchedulesTableCompanion copyWith(
      {Value<int>? id,
      Value<String>? strategyName,
      Value<String>? scheduleJson,
      Value<DateTime>? savedAt}) {
    return SavedSchedulesTableCompanion(
      id: id ?? this.id,
      strategyName: strategyName ?? this.strategyName,
      scheduleJson: scheduleJson ?? this.scheduleJson,
      savedAt: savedAt ?? this.savedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (strategyName.present) {
      map['strategy_name'] = Variable<String>(strategyName.value);
    }
    if (scheduleJson.present) {
      map['schedule_json'] = Variable<String>(scheduleJson.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SavedSchedulesTableCompanion(')
          ..write('id: $id, ')
          ..write('strategyName: $strategyName, ')
          ..write('scheduleJson: $scheduleJson, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CardsTableTable cardsTable = $CardsTableTable(this);
  late final $CashFlowsTableTable cashFlowsTable = $CashFlowsTableTable(this);
  late final $PaymentHistoryTableTable paymentHistoryTable =
      $PaymentHistoryTableTable(this);
  late final $SavedSchedulesTableTable savedSchedulesTable =
      $SavedSchedulesTableTable(this);
  late final CardsDao cardsDao = CardsDao(this as AppDatabase);
  late final CashFlowsDao cashFlowsDao = CashFlowsDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [cardsTable, cashFlowsTable, paymentHistoryTable, savedSchedulesTable];
}

typedef $$CardsTableTableCreateCompanionBuilder = CardsTableCompanion Function({
  required String id,
  required String name,
  Value<String?> lastFourDigits,
  required int balanceCents,
  required double apr,
  required int minimumPaymentCents,
  required int creditLimitCents,
  Value<String> promoTransactionsJson,
  required int statementCloseDay,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$CardsTableTableUpdateCompanionBuilder = CardsTableCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> lastFourDigits,
  Value<int> balanceCents,
  Value<double> apr,
  Value<int> minimumPaymentCents,
  Value<int> creditLimitCents,
  Value<String> promoTransactionsJson,
  Value<int> statementCloseDay,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$CardsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CardsTableTable> {
  $$CardsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get lastFourDigits => $composableBuilder(
      column: $table.lastFourDigits,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get apr => $composableBuilder(
      column: $table.apr, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get minimumPaymentCents => $composableBuilder(
      column: $table.minimumPaymentCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get creditLimitCents => $composableBuilder(
      column: $table.creditLimitCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get promoTransactionsJson => $composableBuilder(
      column: $table.promoTransactionsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get statementCloseDay => $composableBuilder(
      column: $table.statementCloseDay,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CardsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CardsTableTable> {
  $$CardsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lastFourDigits => $composableBuilder(
      column: $table.lastFourDigits,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get apr => $composableBuilder(
      column: $table.apr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get minimumPaymentCents => $composableBuilder(
      column: $table.minimumPaymentCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get creditLimitCents => $composableBuilder(
      column: $table.creditLimitCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get promoTransactionsJson => $composableBuilder(
      column: $table.promoTransactionsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get statementCloseDay => $composableBuilder(
      column: $table.statementCloseDay,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CardsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CardsTableTable> {
  $$CardsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get lastFourDigits => $composableBuilder(
      column: $table.lastFourDigits, builder: (column) => column);

  GeneratedColumn<int> get balanceCents => $composableBuilder(
      column: $table.balanceCents, builder: (column) => column);

  GeneratedColumn<double> get apr =>
      $composableBuilder(column: $table.apr, builder: (column) => column);

  GeneratedColumn<int> get minimumPaymentCents => $composableBuilder(
      column: $table.minimumPaymentCents, builder: (column) => column);

  GeneratedColumn<int> get creditLimitCents => $composableBuilder(
      column: $table.creditLimitCents, builder: (column) => column);

  GeneratedColumn<String> get promoTransactionsJson => $composableBuilder(
      column: $table.promoTransactionsJson, builder: (column) => column);

  GeneratedColumn<int> get statementCloseDay => $composableBuilder(
      column: $table.statementCloseDay, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CardsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CardsTableTable,
    CardsTableData,
    $$CardsTableTableFilterComposer,
    $$CardsTableTableOrderingComposer,
    $$CardsTableTableAnnotationComposer,
    $$CardsTableTableCreateCompanionBuilder,
    $$CardsTableTableUpdateCompanionBuilder,
    (
      CardsTableData,
      BaseReferences<_$AppDatabase, $CardsTableTable, CardsTableData>
    ),
    CardsTableData,
    PrefetchHooks Function()> {
  $$CardsTableTableTableManager(_$AppDatabase db, $CardsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CardsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CardsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CardsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String?> lastFourDigits = const Value.absent(),
            Value<int> balanceCents = const Value.absent(),
            Value<double> apr = const Value.absent(),
            Value<int> minimumPaymentCents = const Value.absent(),
            Value<int> creditLimitCents = const Value.absent(),
            Value<String> promoTransactionsJson = const Value.absent(),
            Value<int> statementCloseDay = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CardsTableCompanion(
            id: id,
            name: name,
            lastFourDigits: lastFourDigits,
            balanceCents: balanceCents,
            apr: apr,
            minimumPaymentCents: minimumPaymentCents,
            creditLimitCents: creditLimitCents,
            promoTransactionsJson: promoTransactionsJson,
            statementCloseDay: statementCloseDay,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            Value<String?> lastFourDigits = const Value.absent(),
            required int balanceCents,
            required double apr,
            required int minimumPaymentCents,
            required int creditLimitCents,
            Value<String> promoTransactionsJson = const Value.absent(),
            required int statementCloseDay,
            required DateTime createdAt,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              CardsTableCompanion.insert(
            id: id,
            name: name,
            lastFourDigits: lastFourDigits,
            balanceCents: balanceCents,
            apr: apr,
            minimumPaymentCents: minimumPaymentCents,
            creditLimitCents: creditLimitCents,
            promoTransactionsJson: promoTransactionsJson,
            statementCloseDay: statementCloseDay,
            createdAt: createdAt,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CardsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CardsTableTable,
    CardsTableData,
    $$CardsTableTableFilterComposer,
    $$CardsTableTableOrderingComposer,
    $$CardsTableTableAnnotationComposer,
    $$CardsTableTableCreateCompanionBuilder,
    $$CardsTableTableUpdateCompanionBuilder,
    (
      CardsTableData,
      BaseReferences<_$AppDatabase, $CardsTableTable, CardsTableData>
    ),
    CardsTableData,
    PrefetchHooks Function()>;
typedef $$CashFlowsTableTableCreateCompanionBuilder = CashFlowsTableCompanion
    Function({
  Value<int> id,
  required int monthlyIncomeCents,
  required int fixedExpensesCents,
  required int variableExpensesCents,
  required int debtBudgetCents,
  required DateTime createdAt,
  required DateTime updatedAt,
});
typedef $$CashFlowsTableTableUpdateCompanionBuilder = CashFlowsTableCompanion
    Function({
  Value<int> id,
  Value<int> monthlyIncomeCents,
  Value<int> fixedExpensesCents,
  Value<int> variableExpensesCents,
  Value<int> debtBudgetCents,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
});

class $$CashFlowsTableTableFilterComposer
    extends Composer<_$AppDatabase, $CashFlowsTableTable> {
  $$CashFlowsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get monthlyIncomeCents => $composableBuilder(
      column: $table.monthlyIncomeCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fixedExpensesCents => $composableBuilder(
      column: $table.fixedExpensesCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get variableExpensesCents => $composableBuilder(
      column: $table.variableExpensesCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get debtBudgetCents => $composableBuilder(
      column: $table.debtBudgetCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$CashFlowsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CashFlowsTableTable> {
  $$CashFlowsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get monthlyIncomeCents => $composableBuilder(
      column: $table.monthlyIncomeCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fixedExpensesCents => $composableBuilder(
      column: $table.fixedExpensesCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get variableExpensesCents => $composableBuilder(
      column: $table.variableExpensesCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get debtBudgetCents => $composableBuilder(
      column: $table.debtBudgetCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$CashFlowsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CashFlowsTableTable> {
  $$CashFlowsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get monthlyIncomeCents => $composableBuilder(
      column: $table.monthlyIncomeCents, builder: (column) => column);

  GeneratedColumn<int> get fixedExpensesCents => $composableBuilder(
      column: $table.fixedExpensesCents, builder: (column) => column);

  GeneratedColumn<int> get variableExpensesCents => $composableBuilder(
      column: $table.variableExpensesCents, builder: (column) => column);

  GeneratedColumn<int> get debtBudgetCents => $composableBuilder(
      column: $table.debtBudgetCents, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CashFlowsTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CashFlowsTableTable,
    CashFlowsTableData,
    $$CashFlowsTableTableFilterComposer,
    $$CashFlowsTableTableOrderingComposer,
    $$CashFlowsTableTableAnnotationComposer,
    $$CashFlowsTableTableCreateCompanionBuilder,
    $$CashFlowsTableTableUpdateCompanionBuilder,
    (
      CashFlowsTableData,
      BaseReferences<_$AppDatabase, $CashFlowsTableTable, CashFlowsTableData>
    ),
    CashFlowsTableData,
    PrefetchHooks Function()> {
  $$CashFlowsTableTableTableManager(
      _$AppDatabase db, $CashFlowsTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CashFlowsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CashFlowsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CashFlowsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> monthlyIncomeCents = const Value.absent(),
            Value<int> fixedExpensesCents = const Value.absent(),
            Value<int> variableExpensesCents = const Value.absent(),
            Value<int> debtBudgetCents = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              CashFlowsTableCompanion(
            id: id,
            monthlyIncomeCents: monthlyIncomeCents,
            fixedExpensesCents: fixedExpensesCents,
            variableExpensesCents: variableExpensesCents,
            debtBudgetCents: debtBudgetCents,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int monthlyIncomeCents,
            required int fixedExpensesCents,
            required int variableExpensesCents,
            required int debtBudgetCents,
            required DateTime createdAt,
            required DateTime updatedAt,
          }) =>
              CashFlowsTableCompanion.insert(
            id: id,
            monthlyIncomeCents: monthlyIncomeCents,
            fixedExpensesCents: fixedExpensesCents,
            variableExpensesCents: variableExpensesCents,
            debtBudgetCents: debtBudgetCents,
            createdAt: createdAt,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CashFlowsTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CashFlowsTableTable,
    CashFlowsTableData,
    $$CashFlowsTableTableFilterComposer,
    $$CashFlowsTableTableOrderingComposer,
    $$CashFlowsTableTableAnnotationComposer,
    $$CashFlowsTableTableCreateCompanionBuilder,
    $$CashFlowsTableTableUpdateCompanionBuilder,
    (
      CashFlowsTableData,
      BaseReferences<_$AppDatabase, $CashFlowsTableTable, CashFlowsTableData>
    ),
    CashFlowsTableData,
    PrefetchHooks Function()>;
typedef $$PaymentHistoryTableTableCreateCompanionBuilder
    = PaymentHistoryTableCompanion Function({
  Value<int> id,
  required String cardId,
  required DateTime paymentMonth,
  required int paymentCents,
  required int interestCents,
  required int balanceAfterCents,
  required DateTime recordedAt,
});
typedef $$PaymentHistoryTableTableUpdateCompanionBuilder
    = PaymentHistoryTableCompanion Function({
  Value<int> id,
  Value<String> cardId,
  Value<DateTime> paymentMonth,
  Value<int> paymentCents,
  Value<int> interestCents,
  Value<int> balanceAfterCents,
  Value<DateTime> recordedAt,
});

class $$PaymentHistoryTableTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentHistoryTableTable> {
  $$PaymentHistoryTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get paymentMonth => $composableBuilder(
      column: $table.paymentMonth, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get paymentCents => $composableBuilder(
      column: $table.paymentCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get interestCents => $composableBuilder(
      column: $table.interestCents, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get balanceAfterCents => $composableBuilder(
      column: $table.balanceAfterCents,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));
}

class $$PaymentHistoryTableTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentHistoryTableTable> {
  $$PaymentHistoryTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get cardId => $composableBuilder(
      column: $table.cardId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get paymentMonth => $composableBuilder(
      column: $table.paymentMonth,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get paymentCents => $composableBuilder(
      column: $table.paymentCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get interestCents => $composableBuilder(
      column: $table.interestCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get balanceAfterCents => $composableBuilder(
      column: $table.balanceAfterCents,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));
}

class $$PaymentHistoryTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentHistoryTableTable> {
  $$PaymentHistoryTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get cardId =>
      $composableBuilder(column: $table.cardId, builder: (column) => column);

  GeneratedColumn<DateTime> get paymentMonth => $composableBuilder(
      column: $table.paymentMonth, builder: (column) => column);

  GeneratedColumn<int> get paymentCents => $composableBuilder(
      column: $table.paymentCents, builder: (column) => column);

  GeneratedColumn<int> get interestCents => $composableBuilder(
      column: $table.interestCents, builder: (column) => column);

  GeneratedColumn<int> get balanceAfterCents => $composableBuilder(
      column: $table.balanceAfterCents, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);
}

class $$PaymentHistoryTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PaymentHistoryTableTable,
    PaymentHistoryTableData,
    $$PaymentHistoryTableTableFilterComposer,
    $$PaymentHistoryTableTableOrderingComposer,
    $$PaymentHistoryTableTableAnnotationComposer,
    $$PaymentHistoryTableTableCreateCompanionBuilder,
    $$PaymentHistoryTableTableUpdateCompanionBuilder,
    (
      PaymentHistoryTableData,
      BaseReferences<_$AppDatabase, $PaymentHistoryTableTable,
          PaymentHistoryTableData>
    ),
    PaymentHistoryTableData,
    PrefetchHooks Function()> {
  $$PaymentHistoryTableTableTableManager(
      _$AppDatabase db, $PaymentHistoryTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentHistoryTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentHistoryTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentHistoryTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> cardId = const Value.absent(),
            Value<DateTime> paymentMonth = const Value.absent(),
            Value<int> paymentCents = const Value.absent(),
            Value<int> interestCents = const Value.absent(),
            Value<int> balanceAfterCents = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
          }) =>
              PaymentHistoryTableCompanion(
            id: id,
            cardId: cardId,
            paymentMonth: paymentMonth,
            paymentCents: paymentCents,
            interestCents: interestCents,
            balanceAfterCents: balanceAfterCents,
            recordedAt: recordedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String cardId,
            required DateTime paymentMonth,
            required int paymentCents,
            required int interestCents,
            required int balanceAfterCents,
            required DateTime recordedAt,
          }) =>
              PaymentHistoryTableCompanion.insert(
            id: id,
            cardId: cardId,
            paymentMonth: paymentMonth,
            paymentCents: paymentCents,
            interestCents: interestCents,
            balanceAfterCents: balanceAfterCents,
            recordedAt: recordedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PaymentHistoryTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PaymentHistoryTableTable,
    PaymentHistoryTableData,
    $$PaymentHistoryTableTableFilterComposer,
    $$PaymentHistoryTableTableOrderingComposer,
    $$PaymentHistoryTableTableAnnotationComposer,
    $$PaymentHistoryTableTableCreateCompanionBuilder,
    $$PaymentHistoryTableTableUpdateCompanionBuilder,
    (
      PaymentHistoryTableData,
      BaseReferences<_$AppDatabase, $PaymentHistoryTableTable,
          PaymentHistoryTableData>
    ),
    PaymentHistoryTableData,
    PrefetchHooks Function()>;
typedef $$SavedSchedulesTableTableCreateCompanionBuilder
    = SavedSchedulesTableCompanion Function({
  Value<int> id,
  required String strategyName,
  required String scheduleJson,
  required DateTime savedAt,
});
typedef $$SavedSchedulesTableTableUpdateCompanionBuilder
    = SavedSchedulesTableCompanion Function({
  Value<int> id,
  Value<String> strategyName,
  Value<String> scheduleJson,
  Value<DateTime> savedAt,
});

class $$SavedSchedulesTableTableFilterComposer
    extends Composer<_$AppDatabase, $SavedSchedulesTableTable> {
  $$SavedSchedulesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get strategyName => $composableBuilder(
      column: $table.strategyName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get scheduleJson => $composableBuilder(
      column: $table.scheduleJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnFilters(column));
}

class $$SavedSchedulesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $SavedSchedulesTableTable> {
  $$SavedSchedulesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get strategyName => $composableBuilder(
      column: $table.strategyName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get scheduleJson => $composableBuilder(
      column: $table.scheduleJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
      column: $table.savedAt, builder: (column) => ColumnOrderings(column));
}

class $$SavedSchedulesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $SavedSchedulesTableTable> {
  $$SavedSchedulesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get strategyName => $composableBuilder(
      column: $table.strategyName, builder: (column) => column);

  GeneratedColumn<String> get scheduleJson => $composableBuilder(
      column: $table.scheduleJson, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$SavedSchedulesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $SavedSchedulesTableTable,
    SavedSchedulesTableData,
    $$SavedSchedulesTableTableFilterComposer,
    $$SavedSchedulesTableTableOrderingComposer,
    $$SavedSchedulesTableTableAnnotationComposer,
    $$SavedSchedulesTableTableCreateCompanionBuilder,
    $$SavedSchedulesTableTableUpdateCompanionBuilder,
    (
      SavedSchedulesTableData,
      BaseReferences<_$AppDatabase, $SavedSchedulesTableTable,
          SavedSchedulesTableData>
    ),
    SavedSchedulesTableData,
    PrefetchHooks Function()> {
  $$SavedSchedulesTableTableTableManager(
      _$AppDatabase db, $SavedSchedulesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SavedSchedulesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SavedSchedulesTableTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SavedSchedulesTableTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> strategyName = const Value.absent(),
            Value<String> scheduleJson = const Value.absent(),
            Value<DateTime> savedAt = const Value.absent(),
          }) =>
              SavedSchedulesTableCompanion(
            id: id,
            strategyName: strategyName,
            scheduleJson: scheduleJson,
            savedAt: savedAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String strategyName,
            required String scheduleJson,
            required DateTime savedAt,
          }) =>
              SavedSchedulesTableCompanion.insert(
            id: id,
            strategyName: strategyName,
            scheduleJson: scheduleJson,
            savedAt: savedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$SavedSchedulesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $SavedSchedulesTableTable,
    SavedSchedulesTableData,
    $$SavedSchedulesTableTableFilterComposer,
    $$SavedSchedulesTableTableOrderingComposer,
    $$SavedSchedulesTableTableAnnotationComposer,
    $$SavedSchedulesTableTableCreateCompanionBuilder,
    $$SavedSchedulesTableTableUpdateCompanionBuilder,
    (
      SavedSchedulesTableData,
      BaseReferences<_$AppDatabase, $SavedSchedulesTableTable,
          SavedSchedulesTableData>
    ),
    SavedSchedulesTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CardsTableTableTableManager get cardsTable =>
      $$CardsTableTableTableManager(_db, _db.cardsTable);
  $$CashFlowsTableTableTableManager get cashFlowsTable =>
      $$CashFlowsTableTableTableManager(_db, _db.cashFlowsTable);
  $$PaymentHistoryTableTableTableManager get paymentHistoryTable =>
      $$PaymentHistoryTableTableTableManager(_db, _db.paymentHistoryTable);
  $$SavedSchedulesTableTableTableManager get savedSchedulesTable =>
      $$SavedSchedulesTableTableTableManager(_db, _db.savedSchedulesTable);
}
