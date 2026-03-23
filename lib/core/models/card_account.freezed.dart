// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardAccount {
  String get id;
  String get name;
  String? get lastFourDigits;
  int get balanceCents;
  double get apr;
  int get minimumPaymentCents;
  int get creditLimitCents;

  /// Zero or more promotional-rate balance segments.
  /// Each segment has its own balance, rate, and expiry date.
  /// The sum of segment balances must not exceed [balanceCents].
  List<PromoTransaction> get promoTransactions; // Metadata
  int get statementCloseDay;
  DateTime get createdAt;
  DateTime get updatedAt;

  /// Create a copy of CardAccount
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CardAccountCopyWith<CardAccount> get copyWith =>
      _$CardAccountCopyWithImpl<CardAccount>(this as CardAccount, _$identity);

  /// Serializes this CardAccount to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CardAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lastFourDigits, lastFourDigits) ||
                other.lastFourDigits == lastFourDigits) &&
            (identical(other.balanceCents, balanceCents) ||
                other.balanceCents == balanceCents) &&
            (identical(other.apr, apr) || other.apr == apr) &&
            (identical(other.minimumPaymentCents, minimumPaymentCents) ||
                other.minimumPaymentCents == minimumPaymentCents) &&
            (identical(other.creditLimitCents, creditLimitCents) ||
                other.creditLimitCents == creditLimitCents) &&
            const DeepCollectionEquality()
                .equals(other.promoTransactions, promoTransactions) &&
            (identical(other.statementCloseDay, statementCloseDay) ||
                other.statementCloseDay == statementCloseDay) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      lastFourDigits,
      balanceCents,
      apr,
      minimumPaymentCents,
      creditLimitCents,
      const DeepCollectionEquality().hash(promoTransactions),
      statementCloseDay,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'CardAccount(id: $id, name: $name, lastFourDigits: $lastFourDigits, balanceCents: $balanceCents, apr: $apr, minimumPaymentCents: $minimumPaymentCents, creditLimitCents: $creditLimitCents, promoTransactions: $promoTransactions, statementCloseDay: $statementCloseDay, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class $CardAccountCopyWith<$Res> {
  factory $CardAccountCopyWith(
          CardAccount value, $Res Function(CardAccount) _then) =
      _$CardAccountCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      String name,
      String? lastFourDigits,
      int balanceCents,
      double apr,
      int minimumPaymentCents,
      int creditLimitCents,
      List<PromoTransaction> promoTransactions,
      int statementCloseDay,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class _$CardAccountCopyWithImpl<$Res> implements $CardAccountCopyWith<$Res> {
  _$CardAccountCopyWithImpl(this._self, this._then);

  final CardAccount _self;
  final $Res Function(CardAccount) _then;

  /// Create a copy of CardAccount
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? lastFourDigits = freezed,
    Object? balanceCents = null,
    Object? apr = null,
    Object? minimumPaymentCents = null,
    Object? creditLimitCents = null,
    Object? promoTransactions = null,
    Object? statementCloseDay = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lastFourDigits: freezed == lastFourDigits
          ? _self.lastFourDigits
          : lastFourDigits // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceCents: null == balanceCents
          ? _self.balanceCents
          : balanceCents // ignore: cast_nullable_to_non_nullable
              as int,
      apr: null == apr
          ? _self.apr
          : apr // ignore: cast_nullable_to_non_nullable
              as double,
      minimumPaymentCents: null == minimumPaymentCents
          ? _self.minimumPaymentCents
          : minimumPaymentCents // ignore: cast_nullable_to_non_nullable
              as int,
      creditLimitCents: null == creditLimitCents
          ? _self.creditLimitCents
          : creditLimitCents // ignore: cast_nullable_to_non_nullable
              as int,
      promoTransactions: null == promoTransactions
          ? _self.promoTransactions
          : promoTransactions // ignore: cast_nullable_to_non_nullable
              as List<PromoTransaction>,
      statementCloseDay: null == statementCloseDay
          ? _self.statementCloseDay
          : statementCloseDay // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// Adds pattern-matching-related methods to [CardAccount].
extension CardAccountPatterns on CardAccount {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_CardAccount value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CardAccount() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_CardAccount value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardAccount():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_CardAccount value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardAccount() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String? lastFourDigits,
            int balanceCents,
            double apr,
            int minimumPaymentCents,
            int creditLimitCents,
            List<PromoTransaction> promoTransactions,
            int statementCloseDay,
            DateTime createdAt,
            DateTime updatedAt)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CardAccount() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.lastFourDigits,
            _that.balanceCents,
            _that.apr,
            _that.minimumPaymentCents,
            _that.creditLimitCents,
            _that.promoTransactions,
            _that.statementCloseDay,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(
            String id,
            String name,
            String? lastFourDigits,
            int balanceCents,
            double apr,
            int minimumPaymentCents,
            int creditLimitCents,
            List<PromoTransaction> promoTransactions,
            int statementCloseDay,
            DateTime createdAt,
            DateTime updatedAt)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardAccount():
        return $default(
            _that.id,
            _that.name,
            _that.lastFourDigits,
            _that.balanceCents,
            _that.apr,
            _that.minimumPaymentCents,
            _that.creditLimitCents,
            _that.promoTransactions,
            _that.statementCloseDay,
            _that.createdAt,
            _that.updatedAt);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            String id,
            String name,
            String? lastFourDigits,
            int balanceCents,
            double apr,
            int minimumPaymentCents,
            int creditLimitCents,
            List<PromoTransaction> promoTransactions,
            int statementCloseDay,
            DateTime createdAt,
            DateTime updatedAt)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardAccount() when $default != null:
        return $default(
            _that.id,
            _that.name,
            _that.lastFourDigits,
            _that.balanceCents,
            _that.apr,
            _that.minimumPaymentCents,
            _that.creditLimitCents,
            _that.promoTransactions,
            _that.statementCloseDay,
            _that.createdAt,
            _that.updatedAt);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CardAccount implements CardAccount {
  const _CardAccount(
      {required this.id,
      required this.name,
      this.lastFourDigits,
      required this.balanceCents,
      required this.apr,
      required this.minimumPaymentCents,
      required this.creditLimitCents,
      final List<PromoTransaction> promoTransactions = const [],
      required this.statementCloseDay,
      required this.createdAt,
      required this.updatedAt})
      : _promoTransactions = promoTransactions;
  factory _CardAccount.fromJson(Map<String, dynamic> json) =>
      _$CardAccountFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? lastFourDigits;
  @override
  final int balanceCents;
  @override
  final double apr;
  @override
  final int minimumPaymentCents;
  @override
  final int creditLimitCents;

  /// Zero or more promotional-rate balance segments.
  /// Each segment has its own balance, rate, and expiry date.
  /// The sum of segment balances must not exceed [balanceCents].
  final List<PromoTransaction> _promoTransactions;

  /// Zero or more promotional-rate balance segments.
  /// Each segment has its own balance, rate, and expiry date.
  /// The sum of segment balances must not exceed [balanceCents].
  @override
  @JsonKey()
  List<PromoTransaction> get promoTransactions {
    if (_promoTransactions is EqualUnmodifiableListView)
      return _promoTransactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_promoTransactions);
  }

// Metadata
  @override
  final int statementCloseDay;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  /// Create a copy of CardAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CardAccountCopyWith<_CardAccount> get copyWith =>
      __$CardAccountCopyWithImpl<_CardAccount>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CardAccountToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CardAccount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lastFourDigits, lastFourDigits) ||
                other.lastFourDigits == lastFourDigits) &&
            (identical(other.balanceCents, balanceCents) ||
                other.balanceCents == balanceCents) &&
            (identical(other.apr, apr) || other.apr == apr) &&
            (identical(other.minimumPaymentCents, minimumPaymentCents) ||
                other.minimumPaymentCents == minimumPaymentCents) &&
            (identical(other.creditLimitCents, creditLimitCents) ||
                other.creditLimitCents == creditLimitCents) &&
            const DeepCollectionEquality()
                .equals(other._promoTransactions, _promoTransactions) &&
            (identical(other.statementCloseDay, statementCloseDay) ||
                other.statementCloseDay == statementCloseDay) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      lastFourDigits,
      balanceCents,
      apr,
      minimumPaymentCents,
      creditLimitCents,
      const DeepCollectionEquality().hash(_promoTransactions),
      statementCloseDay,
      createdAt,
      updatedAt);

  @override
  String toString() {
    return 'CardAccount(id: $id, name: $name, lastFourDigits: $lastFourDigits, balanceCents: $balanceCents, apr: $apr, minimumPaymentCents: $minimumPaymentCents, creditLimitCents: $creditLimitCents, promoTransactions: $promoTransactions, statementCloseDay: $statementCloseDay, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}

/// @nodoc
abstract mixin class _$CardAccountCopyWith<$Res>
    implements $CardAccountCopyWith<$Res> {
  factory _$CardAccountCopyWith(
          _CardAccount value, $Res Function(_CardAccount) _then) =
      __$CardAccountCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String? lastFourDigits,
      int balanceCents,
      double apr,
      int minimumPaymentCents,
      int creditLimitCents,
      List<PromoTransaction> promoTransactions,
      int statementCloseDay,
      DateTime createdAt,
      DateTime updatedAt});
}

/// @nodoc
class __$CardAccountCopyWithImpl<$Res> implements _$CardAccountCopyWith<$Res> {
  __$CardAccountCopyWithImpl(this._self, this._then);

  final _CardAccount _self;
  final $Res Function(_CardAccount) _then;

  /// Create a copy of CardAccount
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? lastFourDigits = freezed,
    Object? balanceCents = null,
    Object? apr = null,
    Object? minimumPaymentCents = null,
    Object? creditLimitCents = null,
    Object? promoTransactions = null,
    Object? statementCloseDay = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_CardAccount(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lastFourDigits: freezed == lastFourDigits
          ? _self.lastFourDigits
          : lastFourDigits // ignore: cast_nullable_to_non_nullable
              as String?,
      balanceCents: null == balanceCents
          ? _self.balanceCents
          : balanceCents // ignore: cast_nullable_to_non_nullable
              as int,
      apr: null == apr
          ? _self.apr
          : apr // ignore: cast_nullable_to_non_nullable
              as double,
      minimumPaymentCents: null == minimumPaymentCents
          ? _self.minimumPaymentCents
          : minimumPaymentCents // ignore: cast_nullable_to_non_nullable
              as int,
      creditLimitCents: null == creditLimitCents
          ? _self.creditLimitCents
          : creditLimitCents // ignore: cast_nullable_to_non_nullable
              as int,
      promoTransactions: null == promoTransactions
          ? _self._promoTransactions
          : promoTransactions // ignore: cast_nullable_to_non_nullable
              as List<PromoTransaction>,
      statementCloseDay: null == statementCloseDay
          ? _self.statementCloseDay
          : statementCloseDay // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _self.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _self.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

// dart format on
