part of 'video_call_bloc.dart';

@freezed
sealed class VideoCallState with _$VideoCallState {
  const factory VideoCallState.initial() = Initial;

  const factory VideoCallState.connecting({
    required String message,
  }) = Connecting;

  const factory VideoCallState.connected({
    required MediaStream localStream,
    required List<ParticipantEntity> participants,
    required bool isMicrophoneEnabled,
    required bool isCameraEnabled,
  }) = Connected;

  const factory VideoCallState.callInProgress({
    required MediaStream localStream,
    required List<ParticipantEntity> participants,
    required bool isMicrophoneEnabled,
    required bool isCameraEnabled,
  }) = CallInProgress;

  const factory VideoCallState.disconnected() = Disconnected;

  const factory VideoCallState.error({
    required String message,
  }) = Error;
}
