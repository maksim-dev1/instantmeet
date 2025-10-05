import 'package:flutter_webrtc/flutter_webrtc.dart' as rtc;
import 'package:instantmeet/features/video_call/data/providers/webrtc_data_provider/webrtc_data_provider.dart';

class WebRTCDataProviderImpl implements WebRTCDataProvider {
  final List<rtc.MediaStream> _localStreams = [];

  @override
  Future<rtc.MediaStream> getUserMedia(Map<String, dynamic> constraints) async {
    try {
      final stream = await rtc.navigator.mediaDevices.getUserMedia(constraints);
      _localStreams.add(stream);
      return stream;
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(
        Exception('Failed to get user media: $e'),
        stackTrace,
      );
    }
  }

  @override
  Future<rtc.RTCPeerConnection> createPeerConnection(
    Map<String, dynamic> configuration,
  ) async {
    try {
      // ✅ ПРАВИЛЬНО: вызов глобальной функции из flutter_webrtc
      final pc = await rtc.createPeerConnection(configuration);
      return pc;
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(
        Exception('Failed to create peer connection: $e'),
        stackTrace,
      );
    }
  }

  @override
  Future<rtc.RTCSessionDescription> createOffer(
    rtc.RTCPeerConnection pc,
    Map<String, dynamic> constraints,
  ) async {
    try {
      final offer = await pc.createOffer(constraints);
      return offer;
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(
        Exception('Failed to create offer: $e'),
        stackTrace,
      );
    }
  }

  @override
  Future<rtc.RTCSessionDescription> createAnswer(
    rtc.RTCPeerConnection pc,
    Map<String, dynamic> constraints,
  ) async {
    try {
      final answer = await pc.createAnswer(constraints);
      return answer;
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(
        Exception('Failed to create answer: $e'),
        stackTrace,
      );
    }
  }

  @override
  Future<void> setLocalDescription(
    rtc.RTCPeerConnection pc,
    rtc.RTCSessionDescription description,
  ) async {
    try {
      await pc.setLocalDescription(description);
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(
        Exception('Failed to set local description: $e'),
        stackTrace,
      );
    }
  }

  @override
  Future<void> setRemoteDescription(
    rtc.RTCPeerConnection pc,
    rtc.RTCSessionDescription description,
  ) async {
    try {
      await pc.setRemoteDescription(description);
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(
        Exception('Failed to set remote description: $e'),
        stackTrace,
      );
    }
  }

  @override
  Future<void> addIceCandidate(
    rtc.RTCPeerConnection pc,
    rtc.RTCIceCandidate candidate,
  ) async {
    try {
      await pc.addCandidate(candidate);
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(
        Exception('Failed to add ICE candidate: $e'),
        stackTrace,
      );
    }
  }

  @override
  void dispose() {
    for (final stream in _localStreams) {
      stream.dispose();
    }
    _localStreams.clear();
  }
}
