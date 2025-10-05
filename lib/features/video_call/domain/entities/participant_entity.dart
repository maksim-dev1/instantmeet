import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'participant_entity.freezed.dart';

@freezed
sealed class ParticipantEntity with _$ParticipantEntity {
  const factory ParticipantEntity({
    required String id,
    required String username,
    @Default(null) RTCVideoRenderer? renderer,
    @Default(null) MediaStream? stream,
  }) = _ParticipantEntity;
}
