class WebRTCConfig {
  static const String signalingServerUrl = 'wss://signal.progger.pro/ws';
  
  static const Map<String, dynamic> iceServers = {
    'iceServers': [
      {
        'urls': 'stun:213.176.113.154:3478',
      },
      {
        'urls': 'turn:213.176.113.154:3478',
        'username': 'webrtc',
        'credential': 'webrtc1234',
      },
    ],
    'iceCandidatePoolSize': 10,
  };

  static const Map<String, dynamic> mediaConstraints = {
    'audio': true,
    'video': {
      'facingMode': 'user',
      'width': {'ideal': 1280},
      'height': {'ideal': 720},
    },
  };
}
