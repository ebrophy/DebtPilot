// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_flow.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CashFlow {
  int get monthlyIncomeCents;
  int get fixedExpensesCents;
  int get variableExpensesCents;
  int get debtBudgetCents;

  /// Create a copy of CashFlow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CashFlowCopyWith<CashFlow> get copyWith =>
      _$CashFlowCopyWithImpl<CashFlow>(this as CashFlow, _$identity);

  /// Serializes this CashFlow to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CashFlow &&
            (identical(other.monthlyIncomeCents, monthlyIncomeCents) ||
                other.monthlyIncomeCents == monthlyIncomeCents) &&
            (identical(other.fixedExpensesCents, fixedExpensesCents) ||
                other.fixedExpensesCents == fixedExpensesCents) &&
            (identical(other.variableExpensesCents, variableExpensesCents) ||
                other.variableExpensesCents == variableExpensesCents) &&
            (identical(other.debtBudgetCents, debtBudgetCents) ||
                other.debtBudgetCents == debtBudgetCents));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, monthlyIncomeCents,
      fixedExpensesCents, variableExpensesCents, debtBudgetCents);

  @override
  String toString() {
    return 'CashFlow(monthlyIncomeCents: $monthlyIncomeCents, fixedExpensesCents: $fixedExpensesCents, variableExpensesCents: $variableExpensesCents, debtBudgetCents: $debtBudgetCents)';
  }
}

/// @nodoc
abstract mixin class $CashFlowCopyWith<$Res> {
  factory $CashFlowCopyWith(CashFlow value, $Res Function(CashFlow) _then) =
      _$CashFlowCopyWithImpl;
  @useResult
  $Res call(
      {int monthlyIncomeCents,
      int fixedExpensesCents,
      int variableExpensesCents,
      int debtBudgetCents});
}

/// @nodoc
class _$CashFlowCopyWithImpl<$Res> implements $CashFlowCopyWith<$Res> {
  _$CashFlowCopyWithImpl(this._self, this._then);

  final CashFlow _self;
  final $Res Function(CashFlow) _then;

  /// Create a copy of CashFlow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? monthlyIncomeCents = null,
    Object? fixedExpensesCents = null,
    Object? variableExpensesCents = null,
    Object? debtBudgetCents = null,
  }) {
    return _then(_self.copyWith(
      monthlyIncomeCents: null == monthlyIncomeCents
          ? _self.monthlyIncomeCents
          : monthlyIncomeCents // ignore: cast_nullable_to_non_nullable
              as int,
      fixedExpensesCents: null == fixedExpensesCents
          ? _self.fixedExpensesCents
          : fixedExpensesCents // ignore: cast_nullable_to_non_nullable
              as int,
      variableExpensesCents: null == variableExpensesCents
          ? _self.variableExpensesCents
          : variableExpensesCents // ignore: cast_nullable_to_non_nullable
              as int,
      debtBudgetCents: null == debtBudgetCents
          ? _self.debtBudgetCents
          : debtBudgetCents // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [CashFlow].
extension CashFlowPatterns on CashFlow {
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
    TResult Function(_CashFlow value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashFlow() when $default != null:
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
    TResult Function(_CashFlow value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashFlow():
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
    TResult? Function(_CashFlow value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashFlow() when $default != null:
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
    TResult Function(int monthlyIncomeCents, int fixedExpensesCents,
            int variableExpensesCents, int debtBudgetCents)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CashFlow() when $default != null:
        return $default(_that.monthlyIncomeCents, _that.fixedExpensesCents,
            _that.variableExpensesCents, _that.debtBudgetCents);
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
    TResult Function(int monthlyIncomeCents, int fixedExpensesCents,
            int variableExpensesCents, int debtBudgetCents)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashFlow():
        return $default(_that.monthlyIncomeCents, _that.fixedExpensesCents,
            _that.variableExpensesCents, _that.debtBudgetCents);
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
    TResult? Function(int monthlyIncomeCents, int fixedExpensesCents,
            int variableExpensesCents, int debtBudgetCents)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CashFlow() when $default != null:
        return $default(_that.monthlyIncomeCents, _that.fixedExpensesCents,
            _that.variableExpensesCents, _that.debtBudgetCents);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CashFlow implements CashFlow {
  const _CashFlow(
      {required this.monthlyIncomeCents,
      required this.fixedExpensesCents,
      required this.variableExpensesCents,
      required this.debtBudgetCents});
  factory _CashFlow.fromJson(Map<String, dynamic> json) =>
      _$CashFlowFromJson(json);

  @override
  final int monthlyIncomeCents;
  @override
  final int fixedExpensesCents;
  @override
  final int variableExpensesCents;
  @override
  final int debtBudgetCents;

  /// Create a copy of CashFlow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CashFlowCopyWith<_CashFlow> get copyWith =>
      __$CashFlowCopyWithImpl<_CashFlow>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CashFlowToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CashFlow &&
            (identical(other.monthlyIncomeCents, monthlyIncomeCents) ||
                other.monthlyIncomeCents == monthlyIncomeCents) &&
            (identical(other.fixedExpensesCents, fixedExpensesCents) ||
                other.fixedExpensesCents == fixedExpensesCents) &&
            (identical(other.variableExpensesCents, variableExpensesCents) ||
                other.variableExpensesCents == variableExpensesCents) &&
            (identical(other.debtBudgetCents, debtBudgetCents) ||
                other.debtBudgetCents == debtBudgetCents));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, monthlyIncomeCents,
      fixedExpensesCents, variableExpensesCents, debtBudgetCents);

  @override
  String toString() {
    return 'CashFlow(monthlyIncomeCents: $monthlyIncomeCents, fixedExpensesCents: $fixedExpensesCents, variableExpensesCents: $variableExpensesCents, debtBudgetCents: $debtBudgetCents)';
  }
}

/// @nodoc
abstract mixin class _$CashFlowCopyWith<$Res>
    implements $CashFlowCopyWith<$Res> {
  factory _$CashFlowCopyWith(_CashFlow value, $Res Function(_CashFlow) _then) =
      __$CashFlowCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int monthlyIncomeCents,
      int fixedExpensesCents,
      int variableExpensesCents,
      int debtBudgetCents});
}

/// @nodoc
class __$CashFlowCopyWithImpl<$Res> implements _$CashFlowCopyWith<$Res> {
  __$CashFlowCopyWithImpl(this._self, this._then);

  final _CashFlow _self;
  final $Res Function(_CashFlow) _then;

  /// Create a copy of CashFlow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? monthlyIncomeCents = null,
    Object? fixedExpensesCents = null,
    Object? variableExpensesCents = null,
    Object? debtBudgetCents = null,
  }) {
    return _then(_CashFlow(
      monthlyIncomeCents: null == monthlyIncomeCents
          ? _self.monthlyIncomeCents
          : monthlyIncomeCents // ignore: cast_nullable_to_non_nullable
              as int,
      fixedExpensesCents: null == fixedExpensesCents
          ? _self.fixedExpensesCents
          : fixedExpensesCents // ignore: cast_nullable_to_non_nullable
              as int,
      variableExpensesCents: null == variableExpensesCents
          ? _self.variableExpensesCents
          : variableExpensesCents // ignore: cast_nullable_to_non_nullable
              as int,
      debtBudgetCents: null == debtBudgetCents
          ? _self.debtBudgetCents
          : debtBudgetCents // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
