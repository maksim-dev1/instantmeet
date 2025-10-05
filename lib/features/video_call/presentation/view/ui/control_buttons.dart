import 'package:flutter/material.dart';

class ControlButtons extends StatelessWidget {
  final bool isMicEnabled;
  final bool isCameraEnabled;
  final VoidCallback onMicToggle;
  final VoidCallback onCameraToggle;
  final VoidCallback onCameraSwitch;
  final VoidCallback onEndCall;

  const ControlButtons({
    required this.isMicEnabled,
    required this.isCameraEnabled,
    required this.onMicToggle,
    required this.onCameraToggle,
    required this.onCameraSwitch,
    required this.onEndCall,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildControlButton(
          icon: isMicEnabled ? Icons.mic : Icons.mic_off,
          color: isMicEnabled ? Colors.white : Colors.red,
          onPressed: onMicToggle,
        ),
        _buildControlButton(
          icon: isCameraEnabled ? Icons.videocam : Icons.videocam_off,
          color: isCameraEnabled ? Colors.white : Colors.red,
          onPressed: onCameraToggle,
        ),
        _buildControlButton(
          icon: Icons.cameraswitch,
          color: Colors.white,
          onPressed: onCameraSwitch,
        ),
        _buildControlButton(
          icon: Icons.call_end,
          color: Colors.red,
          onPressed: onEndCall,
          size: 64,
        ),
      ],
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
    double size = 56,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black54,
      ),
      child: IconButton(
        icon: Icon(icon, color: color),
        onPressed: onPressed,
        iconSize: size * 0.5,
      ),
    );
  }
}
