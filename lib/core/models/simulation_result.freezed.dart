// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'simulation_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PromoAlert {
  String get cardId;
  String get cardName;
  DateTime get promoExpiresAt;
  int get projectedBalanceAtExpiry;
  double get postPromoApr;

  /// Estimated additional interest if promo is missed.
  int get estimatedAdditionalInterestCents;

  /// Create a copy of PromoAlert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PromoAlertCopyWith<PromoAlert> get copyWith =>
      _$PromoAlertCopyWithImpl<PromoAlert>(this as PromoAlert, _$identity);

  /// Serializes this PromoAlert to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PromoAlert &&
            (identical(other.cardId, cardId) || other.cardId == cardId) &&
            (identical(other.cardName, cardName) ||
                other.cardName == cardName) &&
            (identical(other.promoExpiresAt, promoExpiresAt) ||
                other.promoExpiresAt == promoExpiresAt) &&
            (identical(
                    other.projectedBalanceAtExpiry, projectedBalanceAtExpiry) ||
                other.projectedBalanceAtExpiry == projectedBalanceAtExpiry) &&
            (identical(other.postPromoApr, postPromoApr) ||
                other.postPromoApr == postPromoApr) &&
            (identical(other.estimatedAdditionalInterestCents,
                    estimatedAdditionalInterestCents) ||
                other.estimatedAdditionalInterestCents ==
                    estimatedAdditionalInterestCents));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, cardId, cardName, promoExpiresAt,
      projectedBalanceAtExpiry, postPromoApr, estimatedAdditionalInterestCents);

  @override
  String toString() {
    return 'PromoAlert(cardId: $cardId, cardName: $cardName, promoExpiresAt: $promoExpiresAt, projectedBalanceAtExpiry: $projectedBalanceAtExpiry, postPromoApr: $postPromoApr, estimatedAdditionalInterestCents: $estimatedAdditionalInterestCents)';
  }
}

/// @nodoc
abstract mixin class $PromoAlertCopyWith<$Res> {
  factory $PromoAlertCopyWith(
          PromoAlert value, $Res Function(PromoAlert) _then) =
      _$PromoAlertCopyWithImpl;
  @useResult
  $Res call(
      {String cardId,
      String cardName,
      DateTime promoExpiresAt,
      int projectedBalanceAtExpiry,
      double postPromoApr,
      int estimatedAdditionalInterestCents});
}

/// @nodoc
class _$PromoAlertCopyWithImpl<$Res> implements $PromoAlertCopyWith<$Res> {
  _$PromoAlertCopyWithImpl(this._self, this._then);

  final PromoAlert _self;
  final $Res Function(PromoAlert) _then;

  /// Create a copy of PromoAlert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cardId = null,
    Object? cardName = null,
    Object? promoExpiresAt = null,
    Object? projectedBalanceAtExpiry = null,
    Object? postPromoApr = null,
    Object? estimatedAdditionalInterestCents = null,
  }) {
    return _then(_self.copyWith(
      cardId: null == cardId
          ? _self.cardId
          : cardId // ignore: cast_nullable_to_non_nullable
              as String,
      cardName: null == cardName
          ? _self.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      promoExpiresAt: null == promoExpiresAt
          ? _self.promoExpiresAt
          : promoExpiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      projectedBalanceAtExpiry: null == projectedBalanceAtExpiry
          ? _self.projectedBalanceAtExpiry
          : projectedBalanceAtExpiry // ignore: cast_nullable_to_non_nullable
              as int,
      postPromoApr: null == postPromoApr
          ? _self.postPromoApr
          : postPromoApr // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedAdditionalInterestCents: null == estimatedAdditionalInterestCents
          ? _self.estimatedAdditionalInterestCents
          : estimatedAdditionalInterestCents // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [PromoAlert].
extension PromoAlertPatterns on PromoAlert {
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
    TResult Function(_PromoAlert value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PromoAlert() when $default != null:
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
    TResult Function(_PromoAlert value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoAlert():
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
    TResult? Function(_PromoAlert value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoAlert() when $default != null:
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
            String cardId,
            String cardName,
            DateTime promoExpiresAt,
            int projectedBalanceAtExpiry,
            double postPromoApr,
            int estimatedAdditionalInterestCents)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PromoAlert() when $default != null:
        return $default(
            _that.cardId,
            _that.cardName,
            _that.promoExpiresAt,
            _that.projectedBalanceAtExpiry,
            _that.postPromoApr,
            _that.estimatedAdditionalInterestCents);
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
            String cardId,
            String cardName,
            DateTime promoExpiresAt,
            int projectedBalanceAtExpiry,
            double postPromoApr,
            int estimatedAdditionalInterestCents)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoAlert():
        return $default(
            _that.cardId,
            _that.cardName,
            _that.promoExpiresAt,
            _that.projectedBalanceAtExpiry,
            _that.postPromoApr,
            _that.estimatedAdditionalInterestCents);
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
            String cardId,
            String cardName,
            DateTime promoExpiresAt,
            int projectedBalanceAtExpiry,
            double postPromoApr,
            int estimatedAdditionalInterestCents)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoAlert() when $default != null:
        return $default(
            _that.cardId,
            _that.cardName,
            _that.promoExpiresAt,
            _that.projectedBalanceAtExpiry,
            _that.postPromoApr,
            _that.estimatedAdditionalInterestCents);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PromoAlert implements PromoAlert {
  const _PromoAlert(
      {required this.cardId,
      required this.cardName,
      required this.promoExpiresAt,
      required this.projectedBalanceAtExpiry,
      required this.postPromoApr,
      required this.estimatedAdditionalInterestCents});
  factory _PromoAlert.fromJson(Map<String, dynamic> json) =>
      _$PromoAlertFromJson(json);

  @override
  final String cardId;
  @override
  final String cardName;
  @override
  final DateTime promoExpiresAt;
  @override
  final int projectedBalanceAtExpiry;
  @override
  final double postPromoApr;

  /// Estimated additional interest if promo is missed.
  @override
  final int estimatedAdditionalInterestCents;

  /// Create a copy of PromoAlert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PromoAlertCopyWith<_PromoAlert> get copyWith =>
      __$PromoAlertCopyWithImpl<_PromoAlert>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PromoAlertToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PromoAlert &&
            (identical(other.cardId, cardId) || other.cardId == cardId) &&
            (identical(other.cardName, cardName) ||
                other.cardName == cardName) &&
            (identical(other.promoExpiresAt, promoExpiresAt) ||
                other.promoExpiresAt == promoExpiresAt) &&
            (identical(
                    other.projectedBalanceAtExpiry, projectedBalanceAtExpiry) ||
                other.projectedBalanceAtExpiry == projectedBalanceAtExpiry) &&
            (identical(other.postPromoApr, postPromoApr) ||
                other.postPromoApr == postPromoApr) &&
            (identical(other.estimatedAdditionalInterestCents,
                    estimatedAdditionalInterestCents) ||
                other.estimatedAdditionalInterestCents ==
                    estimatedAdditionalInterestCents));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, cardId, cardName, promoExpiresAt,
      projectedBalanceAtExpiry, postPromoApr, estimatedAdditionalInterestCents);

  @override
  String toString() {
    return 'PromoAlert(cardId: $cardId, cardName: $cardName, promoExpiresAt: $promoExpiresAt, projectedBalanceAtExpiry: $projectedBalanceAtExpiry, postPromoApr: $postPromoApr, estimatedAdditionalInterestCents: $estimatedAdditionalInterestCents)';
  }
}

/// @nodoc
abstract mixin class _$PromoAlertCopyWith<$Res>
    implements $PromoAlertCopyWith<$Res> {
  factory _$PromoAlertCopyWith(
          _PromoAlert value, $Res Function(_PromoAlert) _then) =
      __$PromoAlertCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String cardId,
      String cardName,
      DateTime promoExpiresAt,
      int projectedBalanceAtExpiry,
      double postPromoApr,
      int estimatedAdditionalInterestCents});
}

/// @nodoc
class __$PromoAlertCopyWithImpl<$Res> implements _$PromoAlertCopyWith<$Res> {
  __$PromoAlertCopyWithImpl(this._self, this._then);

  final _PromoAlert _self;
  final $Res Function(_PromoAlert) _then;

  /// Create a copy of PromoAlert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? cardId = null,
    Object? cardName = null,
    Object? promoExpiresAt = null,
    Object? projectedBalanceAtExpiry = null,
    Object? postPromoApr = null,
    Object? estimatedAdditionalInterestCents = null,
  }) {
    return _then(_PromoAlert(
      cardId: null == cardId
          ? _self.cardId
          : cardId // ignore: cast_nullable_to_non_nullable
              as String,
      cardName: null == cardName
          ? _self.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      promoExpiresAt: null == promoExpiresAt
          ? _self.promoExpiresAt
          : promoExpiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      projectedBalanceAtExpiry: null == projectedBalanceAtExpiry
          ? _self.projectedBalanceAtExpiry
          : projectedBalanceAtExpiry // ignore: cast_nullable_to_non_nullable
              as int,
      postPromoApr: null == postPromoApr
          ? _self.postPromoApr
          : postPromoApr // ignore: cast_nullable_to_non_nullable
              as double,
      estimatedAdditionalInterestCents: null == estimatedAdditionalInterestCents
          ? _self.estimatedAdditionalInterestCents
          : estimatedAdditionalInterestCents // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$SimulationResult {
  String get strategyName;
  String get strategyDescription;
  List<MonthlyPayment> get schedule;
  int get totalInterestPaidCents;
  int get totalPaidCents;
  int get monthsToDebtFree;
  bool get allPromosCleared;
  List<PromoAlert> get promoAlerts;
  bool get isFeasible;
  String? get infeasibilityReason;

  /// Create a copy of SimulationResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SimulationResultCopyWith<SimulationResult> get copyWith =>
      _$SimulationResultCopyWithImpl<SimulationResult>(
          this as SimulationResult, _$identity);

  /// Serializes this SimulationResult to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SimulationResult &&
            (identical(other.strategyName, strategyName) ||
                other.strategyName == strategyName) &&
            (identical(other.strategyDescription, strategyDescription) ||
                other.strategyDescription == strategyDescription) &&
            const DeepCollectionEquality().equals(other.schedule, schedule) &&
            (identical(other.totalInterestPaidCents, totalInterestPaidCents) ||
                other.totalInterestPaidCents == totalInterestPaidCents) &&
            (identical(other.totalPaidCents, totalPaidCents) ||
                other.totalPaidCents == totalPaidCents) &&
            (identical(other.monthsToDebtFree, monthsToDebtFree) ||
                other.monthsToDebtFree == monthsToDebtFree) &&
            (identical(other.allPromosCleared, allPromosCleared) ||
                other.allPromosCleared == allPromosCleared) &&
            const DeepCollectionEquality()
                .equals(other.promoAlerts, promoAlerts) &&
            (identical(other.isFeasible, isFeasible) ||
                other.isFeasible == isFeasible) &&
            (identical(other.infeasibilityReason, infeasibilityReason) ||
                other.infeasibilityReason == infeasibilityReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      strategyName,
      strategyDescription,
      const DeepCollectionEquality().hash(schedule),
      totalInterestPaidCents,
      totalPaidCents,
      monthsToDebtFree,
      allPromosCleared,
      const DeepCollectionEquality().hash(promoAlerts),
      isFeasible,
      infeasibilityReason);

  @override
  String toString() {
    return 'SimulationResult(strategyName: $strategyName, strategyDescription: $strategyDescription, schedule: $schedule, totalInterestPaidCents: $totalInterestPaidCents, totalPaidCents: $totalPaidCents, monthsToDebtFree: $monthsToDebtFree, allPromosCleared: $allPromosCleared, promoAlerts: $promoAlerts, isFeasible: $isFeasible, infeasibilityReason: $infeasibilityReason)';
  }
}

/// @nodoc
abstract mixin class $SimulationResultCopyWith<$Res> {
  factory $SimulationResultCopyWith(
          SimulationResult value, $Res Function(SimulationResult) _then) =
      _$SimulationResultCopyWithImpl;
  @useResult
  $Res call(
      {String strategyName,
      String strategyDescription,
      List<MonthlyPayment> schedule,
      int totalInterestPaidCents,
      int totalPaidCents,
      int monthsToDebtFree,
      bool allPromosCleared,
      List<PromoAlert> promoAlerts,
      bool isFeasible,
      String? infeasibilityReason});
}

/// @nodoc
class _$SimulationResultCopyWithImpl<$Res>
    implements $SimulationResultCopyWith<$Res> {
  _$SimulationResultCopyWithImpl(this._self, this._then);

  final SimulationResult _self;
  final $Res Function(SimulationResult) _then;

  /// Create a copy of SimulationResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? strategyName = null,
    Object? strategyDescription = null,
    Object? schedule = null,
    Object? totalInterestPaidCents = null,
    Object? totalPaidCents = null,
    Object? monthsToDebtFree = null,
    Object? allPromosCleared = null,
    Object? promoAlerts = null,
    Object? isFeasible = null,
    Object? infeasibilityReason = freezed,
  }) {
    return _then(_self.copyWith(
      strategyName: null == strategyName
          ? _self.strategyName
          : strategyName // ignore: cast_nullable_to_non_nullable
              as String,
      strategyDescription: null == strategyDescription
          ? _self.strategyDescription
          : strategyDescription // ignore: cast_nullable_to_non_nullable
              as String,
      schedule: null == schedule
          ? _self.schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as List<MonthlyPayment>,
      totalInterestPaidCents: null == totalInterestPaidCents
          ? _self.totalInterestPaidCents
          : totalInterestPaidCents // ignore: cast_nullable_to_non_nullable
              as int,
      totalPaidCents: null == totalPaidCents
          ? _self.totalPaidCents
          : totalPaidCents // ignore: cast_nullable_to_non_nullable
              as int,
      monthsToDebtFree: null == monthsToDebtFree
          ? _self.monthsToDebtFree
          : monthsToDebtFree // ignore: cast_nullable_to_non_nullable
              as int,
      allPromosCleared: null == allPromosCleared
          ? _self.allPromosCleared
          : allPromosCleared // ignore: cast_nullable_to_non_nullable
              as bool,
      promoAlerts: null == promoAlerts
          ? _self.promoAlerts
          : promoAlerts // ignore: cast_nullable_to_non_nullable
              as List<PromoAlert>,
      isFeasible: null == isFeasible
          ? _self.isFeasible
          : isFeasible // ignore: cast_nullable_to_non_nullable
              as bool,
      infeasibilityReason: freezed == infeasibilityReason
          ? _self.infeasibilityReason
          : infeasibilityReason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [SimulationResult].
extension SimulationResultPatterns on SimulationResult {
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
    TResult Function(_SimulationResult value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SimulationResult() when $default != null:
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
    TResult Function(_SimulationResult value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SimulationResult():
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
    TResult? Function(_SimulationResult value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SimulationResult() when $default != null:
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
            String strategyName,
            String strategyDescription,
            List<MonthlyPayment> schedule,
            int totalInterestPaidCents,
            int totalPaidCents,
            int monthsToDebtFree,
            bool allPromosCleared,
            List<PromoAlert> promoAlerts,
            bool isFeasible,
            String? infeasibilityReason)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SimulationResult() when $default != null:
        return $default(
            _that.strategyName,
            _that.strategyDescription,
            _that.schedule,
            _that.totalInterestPaidCents,
            _that.totalPaidCents,
            _that.monthsToDebtFree,
            _that.allPromosCleared,
            _that.promoAlerts,
            _that.isFeasible,
            _that.infeasibilityReason);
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
            String strategyName,
            String strategyDescription,
            List<MonthlyPayment> schedule,
            int totalInterestPaidCents,
            int totalPaidCents,
            int monthsToDebtFree,
            bool allPromosCleared,
            List<PromoAlert> promoAlerts,
            bool isFeasible,
            String? infeasibilityReason)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SimulationResult():
        return $default(
            _that.strategyName,
            _that.strategyDescription,
            _that.schedule,
            _that.totalInterestPaidCents,
            _that.totalPaidCents,
            _that.monthsToDebtFree,
            _that.allPromosCleared,
            _that.promoAlerts,
            _that.isFeasible,
            _that.infeasibilityReason);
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
            String strategyName,
            String strategyDescription,
            List<MonthlyPayment> schedule,
            int totalInterestPaidCents,
            int totalPaidCents,
            int monthsToDebtFree,
            bool allPromosCleared,
            List<PromoAlert> promoAlerts,
            bool isFeasible,
            String? infeasibilityReason)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SimulationResult() when $default != null:
        return $default(
            _that.strategyName,
            _that.strategyDescription,
            _that.schedule,
            _that.totalInterestPaidCents,
            _that.totalPaidCents,
            _that.monthsToDebtFree,
            _that.allPromosCleared,
            _that.promoAlerts,
            _that.isFeasible,
            _that.infeasibilityReason);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _SimulationResult implements SimulationResult {
  const _SimulationResult(
      {required this.strategyName,
      required this.strategyDescription,
      required final List<MonthlyPayment> schedule,
      required this.totalInterestPaidCents,
      required this.totalPaidCents,
      required this.monthsToDebtFree,
      required this.allPromosCleared,
      required final List<PromoAlert> promoAlerts,
      required this.isFeasible,
      this.infeasibilityReason})
      : _schedule = schedule,
        _promoAlerts = promoAlerts;
  factory _SimulationResult.fromJson(Map<String, dynamic> json) =>
      _$SimulationResultFromJson(json);

  @override
  final String strategyName;
  @override
  final String strategyDescription;
  final List<MonthlyPayment> _schedule;
  @override
  List<MonthlyPayment> get schedule {
    if (_schedule is EqualUnmodifiableListView) return _schedule;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_schedule);
  }

  @override
  final int totalInterestPaidCents;
  @override
  final int totalPaidCents;
  @override
  final int monthsToDebtFree;
  @override
  final bool allPromosCleared;
  final List<PromoAlert> _promoAlerts;
  @override
  List<PromoAlert> get promoAlerts {
    if (_promoAlerts is EqualUnmodifiableListView) return _promoAlerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_promoAlerts);
  }

  @override
  final bool isFeasible;
  @override
  final String? infeasibilityReason;

  /// Create a copy of SimulationResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SimulationResultCopyWith<_SimulationResult> get copyWith =>
      __$SimulationResultCopyWithImpl<_SimulationResult>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SimulationResultToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SimulationResult &&
            (identical(other.strategyName, strategyName) ||
                other.strategyName == strategyName) &&
            (identical(other.strategyDescription, strategyDescription) ||
                other.strategyDescription == strategyDescription) &&
            const DeepCollectionEquality().equals(other._schedule, _schedule) &&
            (identical(other.totalInterestPaidCents, totalInterestPaidCents) ||
                other.totalInterestPaidCents == totalInterestPaidCents) &&
            (identical(other.totalPaidCents, totalPaidCents) ||
                other.totalPaidCents == totalPaidCents) &&
            (identical(other.monthsToDebtFree, monthsToDebtFree) ||
                other.monthsToDebtFree == monthsToDebtFree) &&
            (identical(other.allPromosCleared, allPromosCleared) ||
                other.allPromosCleared == allPromosCleared) &&
            const DeepCollectionEquality()
                .equals(other._promoAlerts, _promoAlerts) &&
            (identical(other.isFeasible, isFeasible) ||
                other.isFeasible == isFeasible) &&
            (identical(other.infeasibilityReason, infeasibilityReason) ||
                other.infeasibilityReason == infeasibilityReason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      strategyName,
      strategyDescription,
      const DeepCollectionEquality().hash(_schedule),
      totalInterestPaidCents,
      totalPaidCents,
      monthsToDebtFree,
      allPromosCleared,
      const DeepCollectionEquality().hash(_promoAlerts),
      isFeasible,
      infeasibilityReason);

  @override
  String toString() {
    return 'SimulationResult(strategyName: $strategyName, strategyDescription: $strategyDescription, schedule: $schedule, totalInterestPaidCents: $totalInterestPaidCents, totalPaidCents: $totalPaidCents, monthsToDebtFree: $monthsToDebtFree, allPromosCleared: $allPromosCleared, promoAlerts: $promoAlerts, isFeasible: $isFeasible, infeasibilityReason: $infeasibilityReason)';
  }
}

/// @nodoc
abstract mixin class _$SimulationResultCopyWith<$Res>
    implements $SimulationResultCopyWith<$Res> {
  factory _$SimulationResultCopyWith(
          _SimulationResult value, $Res Function(_SimulationResult) _then) =
      __$SimulationResultCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String strategyName,
      String strategyDescription,
      List<MonthlyPayment> schedule,
      int totalInterestPaidCents,
      int totalPaidCents,
      int monthsToDebtFree,
      bool allPromosCleared,
      List<PromoAlert> promoAlerts,
      bool isFeasible,
      String? infeasibilityReason});
}

/// @nodoc
class __$SimulationResultCopyWithImpl<$Res>
    implements _$SimulationResultCopyWith<$Res> {
  __$SimulationResultCopyWithImpl(this._self, this._then);

  final _SimulationResult _self;
  final $Res Function(_SimulationResult) _then;

  /// Create a copy of SimulationResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? strategyName = null,
    Object? strategyDescription = null,
    Object? schedule = null,
    Object? totalInterestPaidCents = null,
    Object? totalPaidCents = null,
    Object? monthsToDebtFree = null,
    Object? allPromosCleared = null,
    Object? promoAlerts = null,
    Object? isFeasible = null,
    Object? infeasibilityReason = freezed,
  }) {
    return _then(_SimulationResult(
      strategyName: null == strategyName
          ? _self.strategyName
          : strategyName // ignore: cast_nullable_to_non_nullable
              as String,
      strategyDescription: null == strategyDescription
          ? _self.strategyDescription
          : strategyDescription // ignore: cast_nullable_to_non_nullable
              as String,
      schedule: null == schedule
          ? _self._schedule
          : schedule // ignore: cast_nullable_to_non_nullable
              as List<MonthlyPayment>,
      totalInterestPaidCents: null == totalInterestPaidCents
          ? _self.totalInterestPaidCents
          : totalInterestPaidCents // ignore: cast_nullable_to_non_nullable
              as int,
      totalPaidCents: null == totalPaidCents
          ? _self.totalPaidCents
          : totalPaidCents // ignore: cast_nullable_to_non_nullable
              as int,
      monthsToDebtFree: null == monthsToDebtFree
          ? _self.monthsToDebtFree
          : monthsToDebtFree // ignore: cast_nullable_to_non_nullable
              as int,
      allPromosCleared: null == allPromosCleared
          ? _self.allPromosCleared
          : allPromosCleared // ignore: cast_nullable_to_non_nullable
              as bool,
      promoAlerts: null == promoAlerts
          ? _self._promoAlerts
          : promoAlerts // ignore: cast_nullable_to_non_nullable
              as List<PromoAlert>,
      isFeasible: null == isFeasible
          ? _self.isFeasible
          : isFeasible // ignore: cast_nullable_to_non_nullable
              as bool,
      infeasibilityReason: freezed == infeasibilityReason
          ? _self.infeasibilityReason
          : infeasibilityReason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
