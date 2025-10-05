import 'package:freezed_annotation/freezed_annotation.dart';

part 'signaling_message_entity.freezed.dart';
part 'signaling_message_entity.g.dart';

@freezed
sealed class SignalingMessageEntity with _$SignalingMessageEntity {
  const factory SignalingMessageEntity({
    required String type,
    String? from,
    String? to,
    String? roomId,
    String? username,
    Map<String, dynamic>? data,
  }) = _SignalingMessageEntity;

  factory SignalingMessageEntity.fromJson(Map<String, dynamic> json) =>
      _$SignalingMessageEntityFromJson(json);
}
