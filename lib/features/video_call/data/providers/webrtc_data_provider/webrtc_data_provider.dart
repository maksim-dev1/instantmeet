import 'package:flutter_webrtc/flutter_webrtc.dart';

abstract interface class WebRTCDataProvider {
  Future<MediaStream> getUserMedia(Map<String, dynamic> constraints);
  Future<RTCPeerConnection> createPeerConnection(Map<String, dynamic> configuration);
  Future<RTCSessionDescription> createOffer(
    RTCPeerConnection pc,
    Map<String, dynamic> constraints,
  );
  Future<RTCSessionDescription> createAnswer(
    RTCPeerConnection pc,
    Map<String, dynamic> constraints,
  );
  Future<void> setLocalDescription(RTCPeerConnection pc, RTCSessionDescription description);
  Future<void> setRemoteDescription(RTCPeerConnection pc, RTCSessionDescription description);
  Future<void> addIceCandidate(RTCPeerConnection pc, RTCIceCandidate candidate);
  void dispose();
}
