import 'dart:async';
import 'dart:convert';
import 'package:instantmeet/features/video_call/data/providers/signaling_data_provider/signaling_data_provider.dart';
import 'package:instantmeet/features/video_call/domain/entities/signaling_message_entity.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class SignalingDataProviderImpl implements SignalingDataProvider {
  WebSocketChannel? _channel;
  final StreamController<SignalingMessageEntity> _messageController =
      StreamController<SignalingMessageEntity>.broadcast();

  @override
  Stream<SignalingMessageEntity> get messages => _messageController.stream;

  @override
  bool get isConnected => _channel != null;

  @override
  Future<void> connect(String url, String clientId, String username) async {
    try {
      _channel = WebSocketChannel.connect(Uri.parse(url));

      _channel!.stream.listen(
        (dynamic message) {
          try {
            final decoded = jsonDecode(message as String);
            if (decoded is Map<String, dynamic>) {
              final signalingMessage = SignalingMessageEntity.fromJson(decoded);
              _messageController.add(signalingMessage);
            }
          } catch (e) {
            // Ignore malformed messages
          }
        },
        onError: (Object error) {
          _messageController.addError(error);
        },
        onDone: () {
          _channel = null;
        },
      );

      // НЕ отправляем join здесь
      // Join будет отправлен через метод send() когда вызовется joinRoom()
      
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(Exception('Failed to connect: $e'), stackTrace);
    }
  }

  @override
  Future<void> send(SignalingMessageEntity message) async {
    if (_channel == null) {
      throw Exception('WebSocket not connected');
    }
    
    try {
      final jsonMessage = jsonEncode(message.toJson());
      _channel!.sink.add(jsonMessage);
    } catch (e, stackTrace) {
      Error.throwWithStackTrace(Exception('Failed to send message: $e'), stackTrace);
    }
  }

  @override
  Future<void> disconnect() async {
    await _channel?.sink.close();
    _channel = null;
    await _messageController.close();
  }
}
