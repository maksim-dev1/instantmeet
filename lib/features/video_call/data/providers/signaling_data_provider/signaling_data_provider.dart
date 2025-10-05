import 'package:instantmeet/features/video_call/domain/entities/signaling_message_entity.dart';

abstract interface class SignalingDataProvider {
  Future<void> connect(String url, String clientId, String username);
  Future<void> send(SignalingMessageEntity message);
  Stream<SignalingMessageEntity> get messages;
  Future<void> disconnect();
  bool get isConnected;
}
