// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment_schedule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardPayment {
  String get cardId;
  String get cardName;
  int get paymentCents;
  int get interestAccruedCents;
  int get balanceAfterCents;
  bool get isMinimumOnly;

  /// Create a copy of CardPayment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CardPaymentCopyWith<CardPayment> get copyWith =>
      _$CardPaymentCopyWithImpl<CardPayment>(this as CardPayment, _$identity);

  /// Serializes this CardPayment to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CardPayment &&
            (identical(other.cardId, cardId) || other.cardId == cardId) &&
            (identical(other.cardName, cardName) ||
                other.cardName == cardName) &&
            (identical(other.paymentCents, paymentCents) ||
                other.paymentCents == paymentCents) &&
            (identical(other.interestAccruedCents, interestAccruedCents) ||
                other.interestAccruedCents == interestAccruedCents) &&
            (identical(other.balanceAfterCents, balanceAfterCents) ||
                other.balanceAfterCents == balanceAfterCents) &&
            (identical(other.isMinimumOnly, isMinimumOnly) ||
                other.isMinimumOnly == isMinimumOnly));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, cardId, cardName, paymentCents,
      interestAccruedCents, balanceAfterCents, isMinimumOnly);

  @override
  String toString() {
    return 'CardPayment(cardId: $cardId, cardName: $cardName, paymentCents: $paymentCents, interestAccruedCents: $interestAccruedCents, balanceAfterCents: $balanceAfterCents, isMinimumOnly: $isMinimumOnly)';
  }
}

/// @nodoc
abstract mixin class $CardPaymentCopyWith<$Res> {
  factory $CardPaymentCopyWith(
          CardPayment value, $Res Function(CardPayment) _then) =
      _$CardPaymentCopyWithImpl;
  @useResult
  $Res call(
      {String cardId,
      String cardName,
      int paymentCents,
      int interestAccruedCents,
      int balanceAfterCents,
      bool isMinimumOnly});
}

/// @nodoc
class _$CardPaymentCopyWithImpl<$Res> implements $CardPaymentCopyWith<$Res> {
  _$CardPaymentCopyWithImpl(this._self, this._then);

  final CardPayment _self;
  final $Res Function(CardPayment) _then;

  /// Create a copy of CardPayment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cardId = null,
    Object? cardName = null,
    Object? paymentCents = null,
    Object? interestAccruedCents = null,
    Object? balanceAfterCents = null,
    Object? isMinimumOnly = null,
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
      paymentCents: null == paymentCents
          ? _self.paymentCents
          : paymentCents // ignore: cast_nullable_to_non_nullable
              as int,
      interestAccruedCents: null == interestAccruedCents
          ? _self.interestAccruedCents
          : interestAccruedCents // ignore: cast_nullable_to_non_nullable
              as int,
      balanceAfterCents: null == balanceAfterCents
          ? _self.balanceAfterCents
          : balanceAfterCents // ignore: cast_nullable_to_non_nullable
              as int,
      isMinimumOnly: null == isMinimumOnly
          ? _self.isMinimumOnly
          : isMinimumOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [CardPayment].
extension CardPaymentPatterns on CardPayment {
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
    TResult Function(_CardPayment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CardPayment() when $default != null:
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
    TResult Function(_CardPayment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardPayment():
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
    TResult? Function(_CardPayment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardPayment() when $default != null:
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
            int paymentCents,
            int interestAccruedCents,
            int balanceAfterCents,
            bool isMinimumOnly)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CardPayment() when $default != null:
        return $default(
            _that.cardId,
            _that.cardName,
            _that.paymentCents,
            _that.interestAccruedCents,
            _that.balanceAfterCents,
            _that.isMinimumOnly);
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
    TResult Function(String cardId, String cardName, int paymentCents,
            int interestAccruedCents, int balanceAfterCents, bool isMinimumOnly)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardPayment():
        return $default(
            _that.cardId,
            _that.cardName,
            _that.paymentCents,
            _that.interestAccruedCents,
            _that.balanceAfterCents,
            _that.isMinimumOnly);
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
            int paymentCents,
            int interestAccruedCents,
            int balanceAfterCents,
            bool isMinimumOnly)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CardPayment() when $default != null:
        return $default(
            _that.cardId,
            _that.cardName,
            _that.paymentCents,
            _that.interestAccruedCents,
            _that.balanceAfterCents,
            _that.isMinimumOnly);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CardPayment implements CardPayment {
  const _CardPayment(
      {required this.cardId,
      required this.cardName,
      required this.paymentCents,
      required this.interestAccruedCents,
      required this.balanceAfterCents,
      required this.isMinimumOnly});
  factory _CardPayment.fromJson(Map<String, dynamic> json) =>
      _$CardPaymentFromJson(json);

  @override
  final String cardId;
  @override
  final String cardName;
  @override
  final int paymentCents;
  @override
  final int interestAccruedCents;
  @override
  final int balanceAfterCents;
  @override
  final bool isMinimumOnly;

  /// Create a copy of CardPayment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CardPaymentCopyWith<_CardPayment> get copyWith =>
      __$CardPaymentCopyWithImpl<_CardPayment>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CardPaymentToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CardPayment &&
            (identical(other.cardId, cardId) || other.cardId == cardId) &&
            (identical(other.cardName, cardName) ||
                other.cardName == cardName) &&
            (identical(other.paymentCents, paymentCents) ||
                other.paymentCents == paymentCents) &&
            (identical(other.interestAccruedCents, interestAccruedCents) ||
                other.interestAccruedCents == interestAccruedCents) &&
            (identical(other.balanceAfterCents, balanceAfterCents) ||
                other.balanceAfterCents == balanceAfterCents) &&
            (identical(other.isMinimumOnly, isMinimumOnly) ||
                other.isMinimumOnly == isMinimumOnly));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, cardId, cardName, paymentCents,
      interestAccruedCents, balanceAfterCents, isMinimumOnly);

  @override
  String toString() {
    return 'CardPayment(cardId: $cardId, cardName: $cardName, paymentCents: $paymentCents, interestAccruedCents: $interestAccruedCents, balanceAfterCents: $balanceAfterCents, isMinimumOnly: $isMinimumOnly)';
  }
}

/// @nodoc
abstract mixin class _$CardPaymentCopyWith<$Res>
    implements $CardPaymentCopyWith<$Res> {
  factory _$CardPaymentCopyWith(
          _CardPayment value, $Res Function(_CardPayment) _then) =
      __$CardPaymentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String cardId,
      String cardName,
      int paymentCents,
      int interestAccruedCents,
      int balanceAfterCents,
      bool isMinimumOnly});
}

/// @nodoc
class __$CardPaymentCopyWithImpl<$Res> implements _$CardPaymentCopyWith<$Res> {
  __$CardPaymentCopyWithImpl(this._self, this._then);

  final _CardPayment _self;
  final $Res Function(_CardPayment) _then;

  /// Create a copy of CardPayment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? cardId = null,
    Object? cardName = null,
    Object? paymentCents = null,
    Object? interestAccruedCents = null,
    Object? balanceAfterCents = null,
    Object? isMinimumOnly = null,
  }) {
    return _then(_CardPayment(
      cardId: null == cardId
          ? _self.cardId
          : cardId // ignore: cast_nullable_to_non_nullable
              as String,
      cardName: null == cardName
          ? _self.cardName
          : cardName // ignore: cast_nullable_to_non_nullable
              as String,
      paymentCents: null == paymentCents
          ? _self.paymentCents
          : paymentCents // ignore: cast_nullable_to_non_nullable
              as int,
      interestAccruedCents: null == interestAccruedCents
          ? _self.interestAccruedCents
          : interestAccruedCents // ignore: cast_nullable_to_non_nullable
              as int,
      balanceAfterCents: null == balanceAfterCents
          ? _self.balanceAfterCents
          : balanceAfterCents // ignore: cast_nullable_to_non_nullable
              as int,
      isMinimumOnly: null == isMinimumOnly
          ? _self.isMinimumOnly
          : isMinimumOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
mixin _$MonthlyPayment {
  DateTime get month;
  List<CardPayment> get cardPayments;
  int get totalPaidCents;
  int get totalInterestCents;
  int get totalRemainingDebtCents;

  /// Create a copy of MonthlyPayment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MonthlyPaymentCopyWith<MonthlyPayment> get copyWith =>
      _$MonthlyPaymentCopyWithImpl<MonthlyPayment>(
          this as MonthlyPayment, _$identity);

  /// Serializes this MonthlyPayment to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MonthlyPayment &&
            (identical(other.month, month) || other.month == month) &&
            const DeepCollectionEquality()
                .equals(other.cardPayments, cardPayments) &&
            (identical(other.totalPaidCents, totalPaidCents) ||
                other.totalPaidCents == totalPaidCents) &&
            (identical(other.totalInterestCents, totalInterestCents) ||
                other.totalInterestCents == totalInterestCents) &&
            (identical(
                    other.totalRemainingDebtCents, totalRemainingDebtCents) ||
                other.totalRemainingDebtCents == totalRemainingDebtCents));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      month,
      const DeepCollectionEquality().hash(cardPayments),
      totalPaidCents,
      totalInterestCents,
      totalRemainingDebtCents);

  @override
  String toString() {
    return 'MonthlyPayment(month: $month, cardPayments: $cardPayments, totalPaidCents: $totalPaidCents, totalInterestCents: $totalInterestCents, totalRemainingDebtCents: $totalRemainingDebtCents)';
  }
}

/// @nodoc
abstract mixin class $MonthlyPaymentCopyWith<$Res> {
  factory $MonthlyPaymentCopyWith(
          MonthlyPayment value, $Res Function(MonthlyPayment) _then) =
      _$MonthlyPaymentCopyWithImpl;
  @useResult
  $Res call(
      {DateTime month,
      List<CardPayment> cardPayments,
      int totalPaidCents,
      int totalInterestCents,
      int totalRemainingDebtCents});
}

/// @nodoc
class _$MonthlyPaymentCopyWithImpl<$Res>
    implements $MonthlyPaymentCopyWith<$Res> {
  _$MonthlyPaymentCopyWithImpl(this._self, this._then);

  final MonthlyPayment _self;
  final $Res Function(MonthlyPayment) _then;

  /// Create a copy of MonthlyPayment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? cardPayments = null,
    Object? totalPaidCents = null,
    Object? totalInterestCents = null,
    Object? totalRemainingDebtCents = null,
  }) {
    return _then(_self.copyWith(
      month: null == month
          ? _self.month
          : month // ignore: cast_nullable_to_non_nullable
              as DateTime,
      cardPayments: null == cardPayments
          ? _self.cardPayments
          : cardPayments // ignore: cast_nullable_to_non_nullable
              as List<CardPayment>,
      totalPaidCents: null == totalPaidCents
          ? _self.totalPaidCents
          : totalPaidCents // ignore: cast_nullable_to_non_nullable
              as int,
      totalInterestCents: null == totalInterestCents
          ? _self.totalInterestCents
          : totalInterestCents // ignore: cast_nullable_to_non_nullable
              as int,
      totalRemainingDebtCents: null == totalRemainingDebtCents
          ? _self.totalRemainingDebtCents
          : totalRemainingDebtCents // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [MonthlyPayment].
extension MonthlyPaymentPatterns on MonthlyPayment {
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
    TResult Function(_MonthlyPayment value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MonthlyPayment() when $default != null:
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
    TResult Function(_MonthlyPayment value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonthlyPayment():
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
    TResult? Function(_MonthlyPayment value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonthlyPayment() when $default != null:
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
            DateTime month,
            List<CardPayment> cardPayments,
            int totalPaidCents,
            int totalInterestCents,
            int totalRemainingDebtCents)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _MonthlyPayment() when $default != null:
        return $default(_that.month, _that.cardPayments, _that.totalPaidCents,
            _that.totalInterestCents, _that.totalRemainingDebtCents);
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
            DateTime month,
            List<CardPayment> cardPayments,
            int totalPaidCents,
            int totalInterestCents,
            int totalRemainingDebtCents)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonthlyPayment():
        return $default(_that.month, _that.cardPayments, _that.totalPaidCents,
            _that.totalInterestCents, _that.totalRemainingDebtCents);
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
            DateTime month,
            List<CardPayment> cardPayments,
            int totalPaidCents,
            int totalInterestCents,
            int totalRemainingDebtCents)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _MonthlyPayment() when $default != null:
        return $default(_that.month, _that.cardPayments, _that.totalPaidCents,
            _that.totalInterestCents, _that.totalRemainingDebtCents);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _MonthlyPayment implements MonthlyPayment {
  const _MonthlyPayment(
      {required this.month,
      required final List<CardPayment> cardPayments,
      required this.totalPaidCents,
      required this.totalInterestCents,
      required this.totalRemainingDebtCents})
      : _cardPayments = cardPayments;
  factory _MonthlyPayment.fromJson(Map<String, dynamic> json) =>
      _$MonthlyPaymentFromJson(json);

  @override
  final DateTime month;
  final List<CardPayment> _cardPayments;
  @override
  List<CardPayment> get cardPayments {
    if (_cardPayments is EqualUnmodifiableListView) return _cardPayments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cardPayments);
  }

  @override
  final int totalPaidCents;
  @override
  final int totalInterestCents;
  @override
  final int totalRemainingDebtCents;

  /// Create a copy of MonthlyPayment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MonthlyPaymentCopyWith<_MonthlyPayment> get copyWith =>
      __$MonthlyPaymentCopyWithImpl<_MonthlyPayment>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MonthlyPaymentToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MonthlyPayment &&
            (identical(other.month, month) || other.month == month) &&
            const DeepCollectionEquality()
                .equals(other._cardPayments, _cardPayments) &&
            (identical(other.totalPaidCents, totalPaidCents) ||
                other.totalPaidCents == totalPaidCents) &&
            (identical(other.totalInterestCents, totalInterestCents) ||
                other.totalInterestCents == totalInterestCents) &&
            (identical(
                    other.totalRemainingDebtCents, totalRemainingDebtCents) ||
                other.totalRemainingDebtCents == totalRemainingDebtCents));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      month,
      const DeepCollectionEquality().hash(_cardPayments),
      totalPaidCents,
      totalInterestCents,
      totalRemainingDebtCents);

  @override
  String toString() {
    return 'MonthlyPayment(month: $month, cardPayments: $cardPayments, totalPaidCents: $totalPaidCents, totalInterestCents: $totalInterestCents, totalRemainingDebtCents: $totalRemainingDebtCents)';
  }
}

/// @nodoc
abstract mixin class _$MonthlyPaymentCopyWith<$Res>
    implements $MonthlyPaymentCopyWith<$Res> {
  factory _$MonthlyPaymentCopyWith(
          _MonthlyPayment value, $Res Function(_MonthlyPayment) _then) =
      __$MonthlyPaymentCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DateTime month,
      List<CardPayment> cardPayments,
      int totalPaidCents,
      int totalInterestCents,
      int totalRemainingDebtCents});
}

/// @nodoc
class __$MonthlyPaymentCopyWithImpl<$Res>
    implements _$MonthlyPaymentCopyWith<$Res> {
  __$MonthlyPaymentCopyWithImpl(this._self, this._then);

  final _MonthlyPayment _self;
  final $Res Function(_MonthlyPayment) _then;

  /// Create a copy of MonthlyPayment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? month = null,
    Object? cardPayments = null,
    Object? totalPaidCents = null,
    Object? totalInterestCents = null,
    Object? totalRemainingDebtCents = null,
  }) {
    return _then(_MonthlyPayment(
      month: null == month
          ? _self.month
          : month // ignore: cast_nullable_to_non_nullable
              as DateTime,
      cardPayments: null == cardPayments
          ? _self._cardPayments
          : cardPayments // ignore: cast_nullable_to_non_nullable
              as List<CardPayment>,
      totalPaidCents: null == totalPaidCents
          ? _self.totalPaidCents
          : totalPaidCents // ignore: cast_nullable_to_non_nullable
              as int,
      totalInterestCents: null == totalInterestCents
          ? _self.totalInterestCents
          : totalInterestCents // ignore: cast_nullable_to_non_nullable
              as int,
      totalRemainingDebtCents: null == totalRemainingDebtCents
          ? _self.totalRemainingDebtCents
          : totalRemainingDebtCents // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
