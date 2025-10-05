import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:instantmeet/features/video_call/domain/entities/participant_entity.dart';
import 'package:instantmeet/features/video_call/domain/entities/signaling_message_entity.dart';

abstract interface class VideoCallRepository {
  // Signaling
  Future<void> connectToSignaling(String clientId, String username);
  Future<void> joinRoom(String roomId);
  Future<void> leaveRoom();
  Stream<SignalingMessageEntity> get signalingMessages;
  
  // WebRTC
  Future<MediaStream> getUserMedia();
  Future<RTCPeerConnection> createPeerConnection();
  Future<void> createOffer(RTCPeerConnection pc, String targetId);
  Future<void> createAnswer(RTCPeerConnection pc, String targetId);
  Future<void> addIceCandidate(RTCPeerConnection pc, RTCIceCandidate candidate);
  Future<void> handleRemoteDescription(
    RTCPeerConnection pc,
    RTCSessionDescription description,
  );
  
  // ICE candidate signaling
  Future<void> sendIceCandidate(String targetId, RTCIceCandidate candidate);
  
  void dispose();
}
