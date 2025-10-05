import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:instantmeet/core/config/webrtc_config.dart';
import 'package:instantmeet/features/video_call/data/providers/signaling_data_provider/signaling_data_provider.dart';
import 'package:instantmeet/features/video_call/data/providers/webrtc_data_provider/webrtc_data_provider.dart';
import 'package:instantmeet/features/video_call/domain/entities/signaling_message_entity.dart';
import 'package:instantmeet/features/video_call/domain/repositories/video_call_repository.dart';

class VideoCallRepositoryImpl implements VideoCallRepository {
  final SignalingDataProvider _signalingDataProvider;
  final WebRTCDataProvider _webRTCDataProvider;

  String? _clientId;
  String? _username;

  VideoCallRepositoryImpl({
    required SignalingDataProvider signalingDataProvider,
    required WebRTCDataProvider webRTCDataProvider,
  })  : _signalingDataProvider = signalingDataProvider,
        _webRTCDataProvider = webRTCDataProvider;

  @override
  Future<void> connectToSignaling(String clientId, String username) async {
    _clientId = clientId;
    _username = username;
    await _signalingDataProvider.connect(
      WebRTCConfig.signalingServerUrl,
      clientId,
      username,
    );
  }

  @override
  Future<void> joinRoom(String roomId) async {
    if (_clientId == null) throw Exception('Not connected to signaling server');
    
    await _signalingDataProvider.send(
      SignalingMessageEntity(
        type: 'join',
        from: _clientId!,
        roomId: roomId,
        username: _username ?? '',
      ),
    );
  }

  @override
  Future<void> leaveRoom() async {
    if (_clientId == null) return;
    
    await _signalingDataProvider.send(
      SignalingMessageEntity(
        type: 'leave',
        from: _clientId!,
      ),
    );
  }

  @override
  Stream<SignalingMessageEntity> get signalingMessages =>
      _signalingDataProvider.messages;

  @override
  Future<MediaStream> getUserMedia() async {
    return await _webRTCDataProvider.getUserMedia(
      WebRTCConfig.mediaConstraints,
    );
  }

  @override
  Future<RTCPeerConnection> createPeerConnection() async {
    return await _webRTCDataProvider.createPeerConnection(
      WebRTCConfig.iceServers,
    );
  }

  @override
  Future<void> createOffer(RTCPeerConnection pc, String targetId) async {
    final offer = await _webRTCDataProvider.createOffer(pc, {});
    await _webRTCDataProvider.setLocalDescription(pc, offer);

    await _signalingDataProvider.send(
      SignalingMessageEntity(
        type: 'offer',
        from: _clientId!,
        to: targetId,
        data: {
          'type': offer.type,
          'sdp': offer.sdp,
        },
      ),
    );
  }

  @override
  Future<void> createAnswer(RTCPeerConnection pc, String targetId) async {
    final answer = await _webRTCDataProvider.createAnswer(pc, {});
    await _webRTCDataProvider.setLocalDescription(pc, answer);

    await _signalingDataProvider.send(
      SignalingMessageEntity(
        type: 'answer',
        from: _clientId!,
        to: targetId,
        data: {
          'type': answer.type,
          'sdp': answer.sdp,
        },
      ),
    );
  }

  @override
  Future<void> addIceCandidate(
    RTCPeerConnection pc,
    RTCIceCandidate candidate,
  ) async {
    await _webRTCDataProvider.addIceCandidate(pc, candidate);
  }

  @override
  Future<void> handleRemoteDescription(
    RTCPeerConnection pc,
    RTCSessionDescription description,
  ) async {
    await _webRTCDataProvider.setRemoteDescription(pc, description);
  }

  @override
  Future<void> sendIceCandidate(String targetId, RTCIceCandidate candidate) async {
    if (_clientId == null) throw Exception('Not connected to signaling server');
    
    await _signalingDataProvider.send(
      SignalingMessageEntity(
        type: 'ice-candidate',
        from: _clientId!,
        to: targetId,
        data: {
          'candidate': candidate.candidate,
          'sdpMid': candidate.sdpMid,
          'sdpMLineIndex': candidate.sdpMLineIndex,
        },
      ),
    );
  }

  @override
  void dispose() {
    _webRTCDataProvider.dispose();
    _signalingDataProvider.disconnect();
  }
}
