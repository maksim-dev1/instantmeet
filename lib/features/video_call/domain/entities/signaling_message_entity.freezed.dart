// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signaling_message_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignalingMessageEntity {

 String get type; String? get from; String? get to; String? get roomId; String? get username; Map<String, dynamic>? get data;
/// Create a copy of SignalingMessageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignalingMessageEntityCopyWith<SignalingMessageEntity> get copyWith => _$SignalingMessageEntityCopyWithImpl<SignalingMessageEntity>(this as SignalingMessageEntity, _$identity);

  /// Serializes this SignalingMessageEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignalingMessageEntity&&(identical(other.type, type) || other.type == type)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.username, username) || other.username == username)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,from,to,roomId,username,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'SignalingMessageEntity(type: $type, from: $from, to: $to, roomId: $roomId, username: $username, data: $data)';
}


}

/// @nodoc
abstract mixin class $SignalingMessageEntityCopyWith<$Res>  {
  factory $SignalingMessageEntityCopyWith(SignalingMessageEntity value, $Res Function(SignalingMessageEntity) _then) = _$SignalingMessageEntityCopyWithImpl;
@useResult
$Res call({
 String type, String? from, String? to, String? roomId, String? username, Map<String, dynamic>? data
});




}
/// @nodoc
class _$SignalingMessageEntityCopyWithImpl<$Res>
    implements $SignalingMessageEntityCopyWith<$Res> {
  _$SignalingMessageEntityCopyWithImpl(this._self, this._then);

  final SignalingMessageEntity _self;
  final $Res Function(SignalingMessageEntity) _then;

/// Create a copy of SignalingMessageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? from = freezed,Object? to = freezed,Object? roomId = freezed,Object? username = freezed,Object? data = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,roomId: freezed == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignalingMessageEntity].
extension SignalingMessageEntityPatterns on SignalingMessageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignalingMessageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignalingMessageEntity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignalingMessageEntity value)  $default,){
final _that = this;
switch (_that) {
case _SignalingMessageEntity():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignalingMessageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SignalingMessageEntity() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String? from,  String? to,  String? roomId,  String? username,  Map<String, dynamic>? data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignalingMessageEntity() when $default != null:
return $default(_that.type,_that.from,_that.to,_that.roomId,_that.username,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String? from,  String? to,  String? roomId,  String? username,  Map<String, dynamic>? data)  $default,) {final _that = this;
switch (_that) {
case _SignalingMessageEntity():
return $default(_that.type,_that.from,_that.to,_that.roomId,_that.username,_that.data);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String? from,  String? to,  String? roomId,  String? username,  Map<String, dynamic>? data)?  $default,) {final _that = this;
switch (_that) {
case _SignalingMessageEntity() when $default != null:
return $default(_that.type,_that.from,_that.to,_that.roomId,_that.username,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignalingMessageEntity implements SignalingMessageEntity {
  const _SignalingMessageEntity({required this.type, this.from, this.to, this.roomId, this.username, final  Map<String, dynamic>? data}): _data = data;
  factory _SignalingMessageEntity.fromJson(Map<String, dynamic> json) => _$SignalingMessageEntityFromJson(json);

@override final  String type;
@override final  String? from;
@override final  String? to;
@override final  String? roomId;
@override final  String? username;
 final  Map<String, dynamic>? _data;
@override Map<String, dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of SignalingMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignalingMessageEntityCopyWith<_SignalingMessageEntity> get copyWith => __$SignalingMessageEntityCopyWithImpl<_SignalingMessageEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignalingMessageEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignalingMessageEntity&&(identical(other.type, type) || other.type == type)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.username, username) || other.username == username)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,from,to,roomId,username,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'SignalingMessageEntity(type: $type, from: $from, to: $to, roomId: $roomId, username: $username, data: $data)';
}


}

/// @nodoc
abstract mixin class _$SignalingMessageEntityCopyWith<$Res> implements $SignalingMessageEntityCopyWith<$Res> {
  factory _$SignalingMessageEntityCopyWith(_SignalingMessageEntity value, $Res Function(_SignalingMessageEntity) _then) = __$SignalingMessageEntityCopyWithImpl;
@override @useResult
$Res call({
 String type, String? from, String? to, String? roomId, String? username, Map<String, dynamic>? data
});




}
/// @nodoc
class __$SignalingMessageEntityCopyWithImpl<$Res>
    implements _$SignalingMessageEntityCopyWith<$Res> {
  __$SignalingMessageEntityCopyWithImpl(this._self, this._then);

  final _SignalingMessageEntity _self;
  final $Res Function(_SignalingMessageEntity) _then;

/// Create a copy of SignalingMessageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? from = freezed,Object? to = freezed,Object? roomId = freezed,Object? username = freezed,Object? data = freezed,}) {
  return _then(_SignalingMessageEntity(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as String?,roomId: freezed == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String?,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
