// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signaling_message_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SignalingMessageEntity _$SignalingMessageEntityFromJson(
  Map<String, dynamic> json,
) => _SignalingMessageEntity(
  type: json['type'] as String,
  from: json['from'] as String?,
  to: json['to'] as String?,
  roomId: json['roomId'] as String?,
  username: json['username'] as String?,
  data: json['data'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$SignalingMessageEntityToJson(
  _SignalingMessageEntity instance,
) => <String, dynamic>{
  'type': instance.type,
  'from': instance.from,
  'to': instance.to,
  'roomId': instance.roomId,
  'username': instance.username,
  'data': instance.data,
};
