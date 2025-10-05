part of 'video_call_bloc.dart';

@freezed
sealed class VideoCallEvent with _$VideoCallEvent {
  const factory VideoCallEvent.callStarted({
    required String roomId,
    required String username,
  }) = _CallStarted;

  const factory VideoCallEvent.participantJoined({
    required String participantId,
    required String username,
  }) = _ParticipantJoined;

  const factory VideoCallEvent.offerReceived({
    required String from,
    required Map<String, dynamic> offerData,
    required String username,
  }) = _OfferReceived;

  const factory VideoCallEvent.answerReceived({
    required String from,
    required Map<String, dynamic> answerData,
  }) = _AnswerReceived;

  const factory VideoCallEvent.iceCandidateReceived({
    required String from,
    required Map<String, dynamic> candidateData,
  }) = _IceCandidateReceived;

  const factory VideoCallEvent.participantLeft({
    required String participantId,
  }) = _ParticipantLeft;

  const factory VideoCallEvent.callEnded() = _CallEnded;

  const factory VideoCallEvent.microphoneToggled() = _MicrophoneToggled;

  const factory VideoCallEvent.cameraToggled() = _CameraToggled;

  const factory VideoCallEvent.cameraSwitched() = _CameraSwitched;
}
