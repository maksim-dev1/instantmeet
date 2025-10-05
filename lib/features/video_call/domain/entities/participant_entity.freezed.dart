// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'participant_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ParticipantEntity {

 String get id; String get username; RTCVideoRenderer? get renderer; MediaStream? get stream;
/// Create a copy of ParticipantEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParticipantEntityCopyWith<ParticipantEntity> get copyWith => _$ParticipantEntityCopyWithImpl<ParticipantEntity>(this as ParticipantEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParticipantEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.renderer, renderer) || other.renderer == renderer)&&(identical(other.stream, stream) || other.stream == stream));
}


@override
int get hashCode => Object.hash(runtimeType,id,username,renderer,stream);

@override
String toString() {
  return 'ParticipantEntity(id: $id, username: $username, renderer: $renderer, stream: $stream)';
}


}

/// @nodoc
abstract mixin class $ParticipantEntityCopyWith<$Res>  {
  factory $ParticipantEntityCopyWith(ParticipantEntity value, $Res Function(ParticipantEntity) _then) = _$ParticipantEntityCopyWithImpl;
@useResult
$Res call({
 String id, String username, RTCVideoRenderer? renderer, MediaStream? stream
});




}
/// @nodoc
class _$ParticipantEntityCopyWithImpl<$Res>
    implements $ParticipantEntityCopyWith<$Res> {
  _$ParticipantEntityCopyWithImpl(this._self, this._then);

  final ParticipantEntity _self;
  final $Res Function(ParticipantEntity) _then;

/// Create a copy of ParticipantEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? renderer = freezed,Object? stream = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,renderer: freezed == renderer ? _self.renderer : renderer // ignore: cast_nullable_to_non_nullable
as RTCVideoRenderer?,stream: freezed == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as MediaStream?,
  ));
}

}


/// Adds pattern-matching-related methods to [ParticipantEntity].
extension ParticipantEntityPatterns on ParticipantEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParticipantEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParticipantEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParticipantEntity value)  $default,){
final _that = this;
switch (_that) {
case _ParticipantEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParticipantEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ParticipantEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  RTCVideoRenderer? renderer,  MediaStream? stream)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParticipantEntity() when $default != null:
return $default(_that.id,_that.username,_that.renderer,_that.stream);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  RTCVideoRenderer? renderer,  MediaStream? stream)  $default,) {final _that = this;
switch (_that) {
case _ParticipantEntity():
return $default(_that.id,_that.username,_that.renderer,_that.stream);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  RTCVideoRenderer? renderer,  MediaStream? stream)?  $default,) {final _that = this;
switch (_that) {
case _ParticipantEntity() when $default != null:
return $default(_that.id,_that.username,_that.renderer,_that.stream);case _:
  return null;

}
}

}

/// @nodoc


class _ParticipantEntity implements ParticipantEntity {
  const _ParticipantEntity({required this.id, required this.username, this.renderer = null, this.stream = null});
  

@override final  String id;
@override final  String username;
@override@JsonKey() final  RTCVideoRenderer? renderer;
@override@JsonKey() final  MediaStream? stream;

/// Create a copy of ParticipantEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantEntityCopyWith<_ParticipantEntity> get copyWith => __$ParticipantEntityCopyWithImpl<_ParticipantEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.renderer, renderer) || other.renderer == renderer)&&(identical(other.stream, stream) || other.stream == stream));
}


@override
int get hashCode => Object.hash(runtimeType,id,username,renderer,stream);

@override
String toString() {
  return 'ParticipantEntity(id: $id, username: $username, renderer: $renderer, stream: $stream)';
}


}

/// @nodoc
abstract mixin class _$ParticipantEntityCopyWith<$Res> implements $ParticipantEntityCopyWith<$Res> {
  factory _$ParticipantEntityCopyWith(_ParticipantEntity value, $Res Function(_ParticipantEntity) _then) = __$ParticipantEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, RTCVideoRenderer? renderer, MediaStream? stream
});




}
/// @nodoc
class __$ParticipantEntityCopyWithImpl<$Res>
    implements _$ParticipantEntityCopyWith<$Res> {
  __$ParticipantEntityCopyWithImpl(this._self, this._then);

  final _ParticipantEntity _self;
  final $Res Function(_ParticipantEntity) _then;

/// Create a copy of ParticipantEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? renderer = freezed,Object? stream = freezed,}) {
  return _then(_ParticipantEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,renderer: freezed == renderer ? _self.renderer : renderer // ignore: cast_nullable_to_non_nullable
as RTCVideoRenderer?,stream: freezed == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as MediaStream?,
  ));
}


}

// dart format on
