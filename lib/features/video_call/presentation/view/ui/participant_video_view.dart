import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:instantmeet/features/video_call/domain/entities/participant_entity.dart';

class ParticipantVideoView extends StatelessWidget {
  final ParticipantEntity participant;

  const ParticipantVideoView({
    required this.participant,
    super.key,
  });

  @override
Widget build(BuildContext context) {
  print('DEBUG: ParticipantVideoView build для ${participant.username}');
  print('DEBUG: renderer != null: ${participant.renderer != null}');
  if (participant.renderer != null) {
    print('DEBUG: renderer.srcObject != null: ${participant.renderer!.srcObject != null}');
  }
  
  return Container(
    decoration: BoxDecoration(
      color: Colors.grey[900],
      borderRadius: BorderRadius.circular(12),
    ),
    child: Stack(
      children: [
        if (participant.renderer != null && participant.renderer!.srcObject != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: RTCVideoView(
              participant.renderer!,
              objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
            ),
          )
        else
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(color: Colors.white),
                SizedBox(height: 16),
                Text(
                  'Ожидание видео...',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        
        // Username label
        Positioned(
          bottom: 8,
          left: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              participant.username,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
}