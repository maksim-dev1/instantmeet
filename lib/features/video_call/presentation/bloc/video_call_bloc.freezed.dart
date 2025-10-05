// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_call_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VideoCallEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoCallEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallEvent()';
}


}

/// @nodoc
class $VideoCallEventCopyWith<$Res>  {
$VideoCallEventCopyWith(VideoCallEvent _, $Res Function(VideoCallEvent) __);
}


/// Adds pattern-matching-related methods to [VideoCallEvent].
extension VideoCallEventPatterns on VideoCallEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CallStarted value)?  callStarted,TResult Function( _ParticipantJoined value)?  participantJoined,TResult Function( _OfferReceived value)?  offerReceived,TResult Function( _AnswerReceived value)?  answerReceived,TResult Function( _IceCandidateReceived value)?  iceCandidateReceived,TResult Function( _ParticipantLeft value)?  participantLeft,TResult Function( _CallEnded value)?  callEnded,TResult Function( _MicrophoneToggled value)?  microphoneToggled,TResult Function( _CameraToggled value)?  cameraToggled,TResult Function( _CameraSwitched value)?  cameraSwitched,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CallStarted() when callStarted != null:
return callStarted(_that);case _ParticipantJoined() when participantJoined != null:
return participantJoined(_that);case _OfferReceived() when offerReceived != null:
return offerReceived(_that);case _AnswerReceived() when answerReceived != null:
return answerReceived(_that);case _IceCandidateReceived() when iceCandidateReceived != null:
return iceCandidateReceived(_that);case _ParticipantLeft() when participantLeft != null:
return participantLeft(_that);case _CallEnded() when callEnded != null:
return callEnded(_that);case _MicrophoneToggled() when microphoneToggled != null:
return microphoneToggled(_that);case _CameraToggled() when cameraToggled != null:
return cameraToggled(_that);case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CallStarted value)  callStarted,required TResult Function( _ParticipantJoined value)  participantJoined,required TResult Function( _OfferReceived value)  offerReceived,required TResult Function( _AnswerReceived value)  answerReceived,required TResult Function( _IceCandidateReceived value)  iceCandidateReceived,required TResult Function( _ParticipantLeft value)  participantLeft,required TResult Function( _CallEnded value)  callEnded,required TResult Function( _MicrophoneToggled value)  microphoneToggled,required TResult Function( _CameraToggled value)  cameraToggled,required TResult Function( _CameraSwitched value)  cameraSwitched,}){
final _that = this;
switch (_that) {
case _CallStarted():
return callStarted(_that);case _ParticipantJoined():
return participantJoined(_that);case _OfferReceived():
return offerReceived(_that);case _AnswerReceived():
return answerReceived(_that);case _IceCandidateReceived():
return iceCandidateReceived(_that);case _ParticipantLeft():
return participantLeft(_that);case _CallEnded():
return callEnded(_that);case _MicrophoneToggled():
return microphoneToggled(_that);case _CameraToggled():
return cameraToggled(_that);case _CameraSwitched():
return cameraSwitched(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CallStarted value)?  callStarted,TResult? Function( _ParticipantJoined value)?  participantJoined,TResult? Function( _OfferReceived value)?  offerReceived,TResult? Function( _AnswerReceived value)?  answerReceived,TResult? Function( _IceCandidateReceived value)?  iceCandidateReceived,TResult? Function( _ParticipantLeft value)?  participantLeft,TResult? Function( _CallEnded value)?  callEnded,TResult? Function( _MicrophoneToggled value)?  microphoneToggled,TResult? Function( _CameraToggled value)?  cameraToggled,TResult? Function( _CameraSwitched value)?  cameraSwitched,}){
final _that = this;
switch (_that) {
case _CallStarted() when callStarted != null:
return callStarted(_that);case _ParticipantJoined() when participantJoined != null:
return participantJoined(_that);case _OfferReceived() when offerReceived != null:
return offerReceived(_that);case _AnswerReceived() when answerReceived != null:
return answerReceived(_that);case _IceCandidateReceived() when iceCandidateReceived != null:
return iceCandidateReceived(_that);case _ParticipantLeft() when participantLeft != null:
return participantLeft(_that);case _CallEnded() when callEnded != null:
return callEnded(_that);case _MicrophoneToggled() when microphoneToggled != null:
return microphoneToggled(_that);case _CameraToggled() when cameraToggled != null:
return cameraToggled(_that);case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String roomId,  String username)?  callStarted,TResult Function( String participantId,  String username)?  participantJoined,TResult Function( String from,  Map<String, dynamic> offerData,  String username)?  offerReceived,TResult Function( String from,  Map<String, dynamic> answerData)?  answerReceived,TResult Function( String from,  Map<String, dynamic> candidateData)?  iceCandidateReceived,TResult Function( String participantId)?  participantLeft,TResult Function()?  callEnded,TResult Function()?  microphoneToggled,TResult Function()?  cameraToggled,TResult Function()?  cameraSwitched,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CallStarted() when callStarted != null:
return callStarted(_that.roomId,_that.username);case _ParticipantJoined() when participantJoined != null:
return participantJoined(_that.participantId,_that.username);case _OfferReceived() when offerReceived != null:
return offerReceived(_that.from,_that.offerData,_that.username);case _AnswerReceived() when answerReceived != null:
return answerReceived(_that.from,_that.answerData);case _IceCandidateReceived() when iceCandidateReceived != null:
return iceCandidateReceived(_that.from,_that.candidateData);case _ParticipantLeft() when participantLeft != null:
return participantLeft(_that.participantId);case _CallEnded() when callEnded != null:
return callEnded();case _MicrophoneToggled() when microphoneToggled != null:
return microphoneToggled();case _CameraToggled() when cameraToggled != null:
return cameraToggled();case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String roomId,  String username)  callStarted,required TResult Function( String participantId,  String username)  participantJoined,required TResult Function( String from,  Map<String, dynamic> offerData,  String username)  offerReceived,required TResult Function( String from,  Map<String, dynamic> answerData)  answerReceived,required TResult Function( String from,  Map<String, dynamic> candidateData)  iceCandidateReceived,required TResult Function( String participantId)  participantLeft,required TResult Function()  callEnded,required TResult Function()  microphoneToggled,required TResult Function()  cameraToggled,required TResult Function()  cameraSwitched,}) {final _that = this;
switch (_that) {
case _CallStarted():
return callStarted(_that.roomId,_that.username);case _ParticipantJoined():
return participantJoined(_that.participantId,_that.username);case _OfferReceived():
return offerReceived(_that.from,_that.offerData,_that.username);case _AnswerReceived():
return answerReceived(_that.from,_that.answerData);case _IceCandidateReceived():
return iceCandidateReceived(_that.from,_that.candidateData);case _ParticipantLeft():
return participantLeft(_that.participantId);case _CallEnded():
return callEnded();case _MicrophoneToggled():
return microphoneToggled();case _CameraToggled():
return cameraToggled();case _CameraSwitched():
return cameraSwitched();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String roomId,  String username)?  callStarted,TResult? Function( String participantId,  String username)?  participantJoined,TResult? Function( String from,  Map<String, dynamic> offerData,  String username)?  offerReceived,TResult? Function( String from,  Map<String, dynamic> answerData)?  answerReceived,TResult? Function( String from,  Map<String, dynamic> candidateData)?  iceCandidateReceived,TResult? Function( String participantId)?  participantLeft,TResult? Function()?  callEnded,TResult? Function()?  microphoneToggled,TResult? Function()?  cameraToggled,TResult? Function()?  cameraSwitched,}) {final _that = this;
switch (_that) {
case _CallStarted() when callStarted != null:
return callStarted(_that.roomId,_that.username);case _ParticipantJoined() when participantJoined != null:
return participantJoined(_that.participantId,_that.username);case _OfferReceived() when offerReceived != null:
return offerReceived(_that.from,_that.offerData,_that.username);case _AnswerReceived() when answerReceived != null:
return answerReceived(_that.from,_that.answerData);case _IceCandidateReceived() when iceCandidateReceived != null:
return iceCandidateReceived(_that.from,_that.candidateData);case _ParticipantLeft() when participantLeft != null:
return participantLeft(_that.participantId);case _CallEnded() when callEnded != null:
return callEnded();case _MicrophoneToggled() when microphoneToggled != null:
return microphoneToggled();case _CameraToggled() when cameraToggled != null:
return cameraToggled();case _CameraSwitched() when cameraSwitched != null:
return cameraSwitched();case _:
  return null;

}
}

}

/// @nodoc


class _CallStarted implements VideoCallEvent {
  const _CallStarted({required this.roomId, required this.username});
  

 final  String roomId;
 final  String username;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CallStartedCopyWith<_CallStarted> get copyWith => __$CallStartedCopyWithImpl<_CallStarted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallStarted&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.username, username) || other.username == username));
}


@override
int get hashCode => Object.hash(runtimeType,roomId,username);

@override
String toString() {
  return 'VideoCallEvent.callStarted(roomId: $roomId, username: $username)';
}


}

/// @nodoc
abstract mixin class _$CallStartedCopyWith<$Res> implements $VideoCallEventCopyWith<$Res> {
  factory _$CallStartedCopyWith(_CallStarted value, $Res Function(_CallStarted) _then) = __$CallStartedCopyWithImpl;
@useResult
$Res call({
 String roomId, String username
});




}
/// @nodoc
class __$CallStartedCopyWithImpl<$Res>
    implements _$CallStartedCopyWith<$Res> {
  __$CallStartedCopyWithImpl(this._self, this._then);

  final _CallStarted _self;
  final $Res Function(_CallStarted) _then;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? roomId = null,Object? username = null,}) {
  return _then(_CallStarted(
roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ParticipantJoined implements VideoCallEvent {
  const _ParticipantJoined({required this.participantId, required this.username});
  

 final  String participantId;
 final  String username;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantJoinedCopyWith<_ParticipantJoined> get copyWith => __$ParticipantJoinedCopyWithImpl<_ParticipantJoined>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantJoined&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.username, username) || other.username == username));
}


@override
int get hashCode => Object.hash(runtimeType,participantId,username);

@override
String toString() {
  return 'VideoCallEvent.participantJoined(participantId: $participantId, username: $username)';
}


}

/// @nodoc
abstract mixin class _$ParticipantJoinedCopyWith<$Res> implements $VideoCallEventCopyWith<$Res> {
  factory _$ParticipantJoinedCopyWith(_ParticipantJoined value, $Res Function(_ParticipantJoined) _then) = __$ParticipantJoinedCopyWithImpl;
@useResult
$Res call({
 String participantId, String username
});




}
/// @nodoc
class __$ParticipantJoinedCopyWithImpl<$Res>
    implements _$ParticipantJoinedCopyWith<$Res> {
  __$ParticipantJoinedCopyWithImpl(this._self, this._then);

  final _ParticipantJoined _self;
  final $Res Function(_ParticipantJoined) _then;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? participantId = null,Object? username = null,}) {
  return _then(_ParticipantJoined(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OfferReceived implements VideoCallEvent {
  const _OfferReceived({required this.from, required final  Map<String, dynamic> offerData, required this.username}): _offerData = offerData;
  

 final  String from;
 final  Map<String, dynamic> _offerData;
 Map<String, dynamic> get offerData {
  if (_offerData is EqualUnmodifiableMapView) return _offerData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_offerData);
}

 final  String username;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferReceivedCopyWith<_OfferReceived> get copyWith => __$OfferReceivedCopyWithImpl<_OfferReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfferReceived&&(identical(other.from, from) || other.from == from)&&const DeepCollectionEquality().equals(other._offerData, _offerData)&&(identical(other.username, username) || other.username == username));
}


@override
int get hashCode => Object.hash(runtimeType,from,const DeepCollectionEquality().hash(_offerData),username);

@override
String toString() {
  return 'VideoCallEvent.offerReceived(from: $from, offerData: $offerData, username: $username)';
}


}

/// @nodoc
abstract mixin class _$OfferReceivedCopyWith<$Res> implements $VideoCallEventCopyWith<$Res> {
  factory _$OfferReceivedCopyWith(_OfferReceived value, $Res Function(_OfferReceived) _then) = __$OfferReceivedCopyWithImpl;
@useResult
$Res call({
 String from, Map<String, dynamic> offerData, String username
});




}
/// @nodoc
class __$OfferReceivedCopyWithImpl<$Res>
    implements _$OfferReceivedCopyWith<$Res> {
  __$OfferReceivedCopyWithImpl(this._self, this._then);

  final _OfferReceived _self;
  final $Res Function(_OfferReceived) _then;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? offerData = null,Object? username = null,}) {
  return _then(_OfferReceived(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,offerData: null == offerData ? _self._offerData : offerData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _AnswerReceived implements VideoCallEvent {
  const _AnswerReceived({required this.from, required final  Map<String, dynamic> answerData}): _answerData = answerData;
  

 final  String from;
 final  Map<String, dynamic> _answerData;
 Map<String, dynamic> get answerData {
  if (_answerData is EqualUnmodifiableMapView) return _answerData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_answerData);
}


/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnswerReceivedCopyWith<_AnswerReceived> get copyWith => __$AnswerReceivedCopyWithImpl<_AnswerReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnswerReceived&&(identical(other.from, from) || other.from == from)&&const DeepCollectionEquality().equals(other._answerData, _answerData));
}


@override
int get hashCode => Object.hash(runtimeType,from,const DeepCollectionEquality().hash(_answerData));

@override
String toString() {
  return 'VideoCallEvent.answerReceived(from: $from, answerData: $answerData)';
}


}

/// @nodoc
abstract mixin class _$AnswerReceivedCopyWith<$Res> implements $VideoCallEventCopyWith<$Res> {
  factory _$AnswerReceivedCopyWith(_AnswerReceived value, $Res Function(_AnswerReceived) _then) = __$AnswerReceivedCopyWithImpl;
@useResult
$Res call({
 String from, Map<String, dynamic> answerData
});




}
/// @nodoc
class __$AnswerReceivedCopyWithImpl<$Res>
    implements _$AnswerReceivedCopyWith<$Res> {
  __$AnswerReceivedCopyWithImpl(this._self, this._then);

  final _AnswerReceived _self;
  final $Res Function(_AnswerReceived) _then;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? answerData = null,}) {
  return _then(_AnswerReceived(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,answerData: null == answerData ? _self._answerData : answerData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class _IceCandidateReceived implements VideoCallEvent {
  const _IceCandidateReceived({required this.from, required final  Map<String, dynamic> candidateData}): _candidateData = candidateData;
  

 final  String from;
 final  Map<String, dynamic> _candidateData;
 Map<String, dynamic> get candidateData {
  if (_candidateData is EqualUnmodifiableMapView) return _candidateData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_candidateData);
}


/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IceCandidateReceivedCopyWith<_IceCandidateReceived> get copyWith => __$IceCandidateReceivedCopyWithImpl<_IceCandidateReceived>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IceCandidateReceived&&(identical(other.from, from) || other.from == from)&&const DeepCollectionEquality().equals(other._candidateData, _candidateData));
}


@override
int get hashCode => Object.hash(runtimeType,from,const DeepCollectionEquality().hash(_candidateData));

@override
String toString() {
  return 'VideoCallEvent.iceCandidateReceived(from: $from, candidateData: $candidateData)';
}


}

/// @nodoc
abstract mixin class _$IceCandidateReceivedCopyWith<$Res> implements $VideoCallEventCopyWith<$Res> {
  factory _$IceCandidateReceivedCopyWith(_IceCandidateReceived value, $Res Function(_IceCandidateReceived) _then) = __$IceCandidateReceivedCopyWithImpl;
@useResult
$Res call({
 String from, Map<String, dynamic> candidateData
});




}
/// @nodoc
class __$IceCandidateReceivedCopyWithImpl<$Res>
    implements _$IceCandidateReceivedCopyWith<$Res> {
  __$IceCandidateReceivedCopyWithImpl(this._self, this._then);

  final _IceCandidateReceived _self;
  final $Res Function(_IceCandidateReceived) _then;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? candidateData = null,}) {
  return _then(_IceCandidateReceived(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as String,candidateData: null == candidateData ? _self._candidateData : candidateData // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class _ParticipantLeft implements VideoCallEvent {
  const _ParticipantLeft({required this.participantId});
  

 final  String participantId;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParticipantLeftCopyWith<_ParticipantLeft> get copyWith => __$ParticipantLeftCopyWithImpl<_ParticipantLeft>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParticipantLeft&&(identical(other.participantId, participantId) || other.participantId == participantId));
}


@override
int get hashCode => Object.hash(runtimeType,participantId);

@override
String toString() {
  return 'VideoCallEvent.participantLeft(participantId: $participantId)';
}


}

/// @nodoc
abstract mixin class _$ParticipantLeftCopyWith<$Res> implements $VideoCallEventCopyWith<$Res> {
  factory _$ParticipantLeftCopyWith(_ParticipantLeft value, $Res Function(_ParticipantLeft) _then) = __$ParticipantLeftCopyWithImpl;
@useResult
$Res call({
 String participantId
});




}
/// @nodoc
class __$ParticipantLeftCopyWithImpl<$Res>
    implements _$ParticipantLeftCopyWith<$Res> {
  __$ParticipantLeftCopyWithImpl(this._self, this._then);

  final _ParticipantLeft _self;
  final $Res Function(_ParticipantLeft) _then;

/// Create a copy of VideoCallEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? participantId = null,}) {
  return _then(_ParticipantLeft(
participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CallEnded implements VideoCallEvent {
  const _CallEnded();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CallEnded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallEvent.callEnded()';
}


}




/// @nodoc


class _MicrophoneToggled implements VideoCallEvent {
  const _MicrophoneToggled();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicrophoneToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallEvent.microphoneToggled()';
}


}




/// @nodoc


class _CameraToggled implements VideoCallEvent {
  const _CameraToggled();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraToggled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallEvent.cameraToggled()';
}


}




/// @nodoc


class _CameraSwitched implements VideoCallEvent {
  const _CameraSwitched();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CameraSwitched);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallEvent.cameraSwitched()';
}


}




/// @nodoc
mixin _$VideoCallState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VideoCallState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallState()';
}


}

/// @nodoc
class $VideoCallStateCopyWith<$Res>  {
$VideoCallStateCopyWith(VideoCallState _, $Res Function(VideoCallState) __);
}


/// Adds pattern-matching-related methods to [VideoCallState].
extension VideoCallStatePatterns on VideoCallState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( Connecting value)?  connecting,TResult Function( Connected value)?  connected,TResult Function( CallInProgress value)?  callInProgress,TResult Function( Disconnected value)?  disconnected,TResult Function( Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Connecting() when connecting != null:
return connecting(_that);case Connected() when connected != null:
return connected(_that);case CallInProgress() when callInProgress != null:
return callInProgress(_that);case Disconnected() when disconnected != null:
return disconnected(_that);case Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( Connecting value)  connecting,required TResult Function( Connected value)  connected,required TResult Function( CallInProgress value)  callInProgress,required TResult Function( Disconnected value)  disconnected,required TResult Function( Error value)  error,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case Connecting():
return connecting(_that);case Connected():
return connected(_that);case CallInProgress():
return callInProgress(_that);case Disconnected():
return disconnected(_that);case Error():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( Connecting value)?  connecting,TResult? Function( Connected value)?  connected,TResult? Function( CallInProgress value)?  callInProgress,TResult? Function( Disconnected value)?  disconnected,TResult? Function( Error value)?  error,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case Connecting() when connecting != null:
return connecting(_that);case Connected() when connected != null:
return connected(_that);case CallInProgress() when callInProgress != null:
return callInProgress(_that);case Disconnected() when disconnected != null:
return disconnected(_that);case Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( String message)?  connecting,TResult Function( MediaStream localStream,  List<ParticipantEntity> participants,  bool isMicrophoneEnabled,  bool isCameraEnabled)?  connected,TResult Function( MediaStream localStream,  List<ParticipantEntity> participants,  bool isMicrophoneEnabled,  bool isCameraEnabled)?  callInProgress,TResult Function()?  disconnected,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Connecting() when connecting != null:
return connecting(_that.message);case Connected() when connected != null:
return connected(_that.localStream,_that.participants,_that.isMicrophoneEnabled,_that.isCameraEnabled);case CallInProgress() when callInProgress != null:
return callInProgress(_that.localStream,_that.participants,_that.isMicrophoneEnabled,_that.isCameraEnabled);case Disconnected() when disconnected != null:
return disconnected();case Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( String message)  connecting,required TResult Function( MediaStream localStream,  List<ParticipantEntity> participants,  bool isMicrophoneEnabled,  bool isCameraEnabled)  connected,required TResult Function( MediaStream localStream,  List<ParticipantEntity> participants,  bool isMicrophoneEnabled,  bool isCameraEnabled)  callInProgress,required TResult Function()  disconnected,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case Connecting():
return connecting(_that.message);case Connected():
return connected(_that.localStream,_that.participants,_that.isMicrophoneEnabled,_that.isCameraEnabled);case CallInProgress():
return callInProgress(_that.localStream,_that.participants,_that.isMicrophoneEnabled,_that.isCameraEnabled);case Disconnected():
return disconnected();case Error():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( String message)?  connecting,TResult? Function( MediaStream localStream,  List<ParticipantEntity> participants,  bool isMicrophoneEnabled,  bool isCameraEnabled)?  connected,TResult? Function( MediaStream localStream,  List<ParticipantEntity> participants,  bool isMicrophoneEnabled,  bool isCameraEnabled)?  callInProgress,TResult? Function()?  disconnected,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case Connecting() when connecting != null:
return connecting(_that.message);case Connected() when connected != null:
return connected(_that.localStream,_that.participants,_that.isMicrophoneEnabled,_that.isCameraEnabled);case CallInProgress() when callInProgress != null:
return callInProgress(_that.localStream,_that.participants,_that.isMicrophoneEnabled,_that.isCameraEnabled);case Disconnected() when disconnected != null:
return disconnected();case Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial implements VideoCallState {
  const Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallState.initial()';
}


}




/// @nodoc


class Connecting implements VideoCallState {
  const Connecting({required this.message});
  

 final  String message;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectingCopyWith<Connecting> get copyWith => _$ConnectingCopyWithImpl<Connecting>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Connecting&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'VideoCallState.connecting(message: $message)';
}


}

/// @nodoc
abstract mixin class $ConnectingCopyWith<$Res> implements $VideoCallStateCopyWith<$Res> {
  factory $ConnectingCopyWith(Connecting value, $Res Function(Connecting) _then) = _$ConnectingCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ConnectingCopyWithImpl<$Res>
    implements $ConnectingCopyWith<$Res> {
  _$ConnectingCopyWithImpl(this._self, this._then);

  final Connecting _self;
  final $Res Function(Connecting) _then;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Connecting(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Connected implements VideoCallState {
  const Connected({required this.localStream, required final  List<ParticipantEntity> participants, required this.isMicrophoneEnabled, required this.isCameraEnabled}): _participants = participants;
  

 final  MediaStream localStream;
 final  List<ParticipantEntity> _participants;
 List<ParticipantEntity> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}

 final  bool isMicrophoneEnabled;
 final  bool isCameraEnabled;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectedCopyWith<Connected> get copyWith => _$ConnectedCopyWithImpl<Connected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Connected&&(identical(other.localStream, localStream) || other.localStream == localStream)&&const DeepCollectionEquality().equals(other._participants, _participants)&&(identical(other.isMicrophoneEnabled, isMicrophoneEnabled) || other.isMicrophoneEnabled == isMicrophoneEnabled)&&(identical(other.isCameraEnabled, isCameraEnabled) || other.isCameraEnabled == isCameraEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,localStream,const DeepCollectionEquality().hash(_participants),isMicrophoneEnabled,isCameraEnabled);

@override
String toString() {
  return 'VideoCallState.connected(localStream: $localStream, participants: $participants, isMicrophoneEnabled: $isMicrophoneEnabled, isCameraEnabled: $isCameraEnabled)';
}


}

/// @nodoc
abstract mixin class $ConnectedCopyWith<$Res> implements $VideoCallStateCopyWith<$Res> {
  factory $ConnectedCopyWith(Connected value, $Res Function(Connected) _then) = _$ConnectedCopyWithImpl;
@useResult
$Res call({
 MediaStream localStream, List<ParticipantEntity> participants, bool isMicrophoneEnabled, bool isCameraEnabled
});




}
/// @nodoc
class _$ConnectedCopyWithImpl<$Res>
    implements $ConnectedCopyWith<$Res> {
  _$ConnectedCopyWithImpl(this._self, this._then);

  final Connected _self;
  final $Res Function(Connected) _then;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? localStream = null,Object? participants = null,Object? isMicrophoneEnabled = null,Object? isCameraEnabled = null,}) {
  return _then(Connected(
localStream: null == localStream ? _self.localStream : localStream // ignore: cast_nullable_to_non_nullable
as MediaStream,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<ParticipantEntity>,isMicrophoneEnabled: null == isMicrophoneEnabled ? _self.isMicrophoneEnabled : isMicrophoneEnabled // ignore: cast_nullable_to_non_nullable
as bool,isCameraEnabled: null == isCameraEnabled ? _self.isCameraEnabled : isCameraEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class CallInProgress implements VideoCallState {
  const CallInProgress({required this.localStream, required final  List<ParticipantEntity> participants, required this.isMicrophoneEnabled, required this.isCameraEnabled}): _participants = participants;
  

 final  MediaStream localStream;
 final  List<ParticipantEntity> _participants;
 List<ParticipantEntity> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}

 final  bool isMicrophoneEnabled;
 final  bool isCameraEnabled;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallInProgressCopyWith<CallInProgress> get copyWith => _$CallInProgressCopyWithImpl<CallInProgress>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallInProgress&&(identical(other.localStream, localStream) || other.localStream == localStream)&&const DeepCollectionEquality().equals(other._participants, _participants)&&(identical(other.isMicrophoneEnabled, isMicrophoneEnabled) || other.isMicrophoneEnabled == isMicrophoneEnabled)&&(identical(other.isCameraEnabled, isCameraEnabled) || other.isCameraEnabled == isCameraEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,localStream,const DeepCollectionEquality().hash(_participants),isMicrophoneEnabled,isCameraEnabled);

@override
String toString() {
  return 'VideoCallState.callInProgress(localStream: $localStream, participants: $participants, isMicrophoneEnabled: $isMicrophoneEnabled, isCameraEnabled: $isCameraEnabled)';
}


}

/// @nodoc
abstract mixin class $CallInProgressCopyWith<$Res> implements $VideoCallStateCopyWith<$Res> {
  factory $CallInProgressCopyWith(CallInProgress value, $Res Function(CallInProgress) _then) = _$CallInProgressCopyWithImpl;
@useResult
$Res call({
 MediaStream localStream, List<ParticipantEntity> participants, bool isMicrophoneEnabled, bool isCameraEnabled
});




}
/// @nodoc
class _$CallInProgressCopyWithImpl<$Res>
    implements $CallInProgressCopyWith<$Res> {
  _$CallInProgressCopyWithImpl(this._self, this._then);

  final CallInProgress _self;
  final $Res Function(CallInProgress) _then;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? localStream = null,Object? participants = null,Object? isMicrophoneEnabled = null,Object? isCameraEnabled = null,}) {
  return _then(CallInProgress(
localStream: null == localStream ? _self.localStream : localStream // ignore: cast_nullable_to_non_nullable
as MediaStream,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<ParticipantEntity>,isMicrophoneEnabled: null == isMicrophoneEnabled ? _self.isMicrophoneEnabled : isMicrophoneEnabled // ignore: cast_nullable_to_non_nullable
as bool,isCameraEnabled: null == isCameraEnabled ? _self.isCameraEnabled : isCameraEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class Disconnected implements VideoCallState {
  const Disconnected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Disconnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VideoCallState.disconnected()';
}


}




/// @nodoc


class Error implements VideoCallState {
  const Error({required this.message});
  

 final  String message;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Error> get copyWith => _$ErrorCopyWithImpl<Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'VideoCallState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $VideoCallStateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<$Res>
    implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

/// Create a copy of VideoCallState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
