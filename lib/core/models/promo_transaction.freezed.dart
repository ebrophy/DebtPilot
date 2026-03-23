// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promo_transaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PromoTransaction {
  String get id;

  /// Portion of the card balance subject to this promo.
  int get balanceCents;

  /// Promotional APR — typically 0.0 for interest-free offers.
  double get promoApr;

  /// The cliff date: after this the [postPromoApr] kicks in.
  DateTime get expiresAt;

  /// Rate that applies once the promo window closes.
  double get postPromoApr;

  /// Optional human-readable label, e.g. "MacBook", "Holiday shopping".
  String? get label;

  /// Create a copy of PromoTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PromoTransactionCopyWith<PromoTransaction> get copyWith =>
      _$PromoTransactionCopyWithImpl<PromoTransaction>(
          this as PromoTransaction, _$identity);

  /// Serializes this PromoTransaction to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PromoTransaction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.balanceCents, balanceCents) ||
                other.balanceCents == balanceCents) &&
            (identical(other.promoApr, promoApr) ||
                other.promoApr == promoApr) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.postPromoApr, postPromoApr) ||
                other.postPromoApr == postPromoApr) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, balanceCents, promoApr, expiresAt, postPromoApr, label);

  @override
  String toString() {
    return 'PromoTransaction(id: $id, balanceCents: $balanceCents, promoApr: $promoApr, expiresAt: $expiresAt, postPromoApr: $postPromoApr, label: $label)';
  }
}

/// @nodoc
abstract mixin class $PromoTransactionCopyWith<$Res> {
  factory $PromoTransactionCopyWith(
          PromoTransaction value, $Res Function(PromoTransaction) _then) =
      _$PromoTransactionCopyWithImpl;
  @useResult
  $Res call(
      {String id,
      int balanceCents,
      double promoApr,
      DateTime expiresAt,
      double postPromoApr,
      String? label});
}

/// @nodoc
class _$PromoTransactionCopyWithImpl<$Res>
    implements $PromoTransactionCopyWith<$Res> {
  _$PromoTransactionCopyWithImpl(this._self, this._then);

  final PromoTransaction _self;
  final $Res Function(PromoTransaction) _then;

  /// Create a copy of PromoTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? balanceCents = null,
    Object? promoApr = null,
    Object? expiresAt = null,
    Object? postPromoApr = null,
    Object? label = freezed,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      balanceCents: null == balanceCents
          ? _self.balanceCents
          : balanceCents // ignore: cast_nullable_to_non_nullable
              as int,
      promoApr: null == promoApr
          ? _self.promoApr
          : promoApr // ignore: cast_nullable_to_non_nullable
              as double,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      postPromoApr: null == postPromoApr
          ? _self.postPromoApr
          : postPromoApr // ignore: cast_nullable_to_non_nullable
              as double,
      label: freezed == label
          ? _self.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [PromoTransaction].
extension PromoTransactionPatterns on PromoTransaction {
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
    TResult Function(_PromoTransaction value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PromoTransaction() when $default != null:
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
    TResult Function(_PromoTransaction value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoTransaction():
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
    TResult? Function(_PromoTransaction value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoTransaction() when $default != null:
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
    TResult Function(String id, int balanceCents, double promoApr,
            DateTime expiresAt, double postPromoApr, String? label)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _PromoTransaction() when $default != null:
        return $default(_that.id, _that.balanceCents, _that.promoApr,
            _that.expiresAt, _that.postPromoApr, _that.label);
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
    TResult Function(String id, int balanceCents, double promoApr,
            DateTime expiresAt, double postPromoApr, String? label)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoTransaction():
        return $default(_that.id, _that.balanceCents, _that.promoApr,
            _that.expiresAt, _that.postPromoApr, _that.label);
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
    TResult? Function(String id, int balanceCents, double promoApr,
            DateTime expiresAt, double postPromoApr, String? label)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _PromoTransaction() when $default != null:
        return $default(_that.id, _that.balanceCents, _that.promoApr,
            _that.expiresAt, _that.postPromoApr, _that.label);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _PromoTransaction implements PromoTransaction {
  const _PromoTransaction(
      {required this.id,
      required this.balanceCents,
      this.promoApr = 0.0,
      required this.expiresAt,
      required this.postPromoApr,
      this.label});
  factory _PromoTransaction.fromJson(Map<String, dynamic> json) =>
      _$PromoTransactionFromJson(json);

  @override
  final String id;

  /// Portion of the card balance subject to this promo.
  @override
  final int balanceCents;

  /// Promotional APR — typically 0.0 for interest-free offers.
  @override
  @JsonKey()
  final double promoApr;

  /// The cliff date: after this the [postPromoApr] kicks in.
  @override
  final DateTime expiresAt;

  /// Rate that applies once the promo window closes.
  @override
  final double postPromoApr;

  /// Optional human-readable label, e.g. "MacBook", "Holiday shopping".
  @override
  final String? label;

  /// Create a copy of PromoTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PromoTransactionCopyWith<_PromoTransaction> get copyWith =>
      __$PromoTransactionCopyWithImpl<_PromoTransaction>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PromoTransactionToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PromoTransaction &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.balanceCents, balanceCents) ||
                other.balanceCents == balanceCents) &&
            (identical(other.promoApr, promoApr) ||
                other.promoApr == promoApr) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.postPromoApr, postPromoApr) ||
                other.postPromoApr == postPromoApr) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, balanceCents, promoApr, expiresAt, postPromoApr, label);

  @override
  String toString() {
    return 'PromoTransaction(id: $id, balanceCents: $balanceCents, promoApr: $promoApr, expiresAt: $expiresAt, postPromoApr: $postPromoApr, label: $label)';
  }
}

/// @nodoc
abstract mixin class _$PromoTransactionCopyWith<$Res>
    implements $PromoTransactionCopyWith<$Res> {
  factory _$PromoTransactionCopyWith(
          _PromoTransaction value, $Res Function(_PromoTransaction) _then) =
      __$PromoTransactionCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String id,
      int balanceCents,
      double promoApr,
      DateTime expiresAt,
      double postPromoApr,
      String? label});
}

/// @nodoc
class __$PromoTransactionCopyWithImpl<$Res>
    implements _$PromoTransactionCopyWith<$Res> {
  __$PromoTransactionCopyWithImpl(this._self, this._then);

  final _PromoTransaction _self;
  final $Res Function(_PromoTransaction) _then;

  /// Create a copy of PromoTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? balanceCents = null,
    Object? promoApr = null,
    Object? expiresAt = null,
    Object? postPromoApr = null,
    Object? label = freezed,
  }) {
    return _then(_PromoTransaction(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      balanceCents: null == balanceCents
          ? _self.balanceCents
          : balanceCents // ignore: cast_nullable_to_non_nullable
              as int,
      promoApr: null == promoApr
          ? _self.promoApr
          : promoApr // ignore: cast_nullable_to_non_nullable
              as double,
      expiresAt: null == expiresAt
          ? _self.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      postPromoApr: null == postPromoApr
          ? _self.postPromoApr
          : postPromoApr // ignore: cast_nullable_to_non_nullable
              as double,
      label: freezed == label
          ? _self.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
