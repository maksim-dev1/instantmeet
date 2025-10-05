import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:instantmeet/features/video_call/domain/entities/participant_entity.dart';
import 'package:instantmeet/features/video_call/presentation/bloc/video_call_bloc.dart';
import 'package:instantmeet/features/video_call/presentation/view/ui/control_buttons.dart';
import 'package:instantmeet/features/video_call/presentation/view/ui/participant_video_view.dart';

class VideoCallScreen extends StatefulWidget {
  final String roomId;
  final String username;

  const VideoCallScreen({
    required this.roomId,
    required this.username,
    super.key,
  });

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  final RTCVideoRenderer _localRenderer = RTCVideoRenderer();

  @override
  void initState() {
    super.initState();
    _initRenderers();
    _startCall();
  }

  Future<void> _initRenderers() async {
    await _localRenderer.initialize();
  }

  void _startCall() {
    context.read<VideoCallBloc>().add(
          VideoCallEvent.callStarted(
            roomId: widget.roomId,
            username: widget.username,
          ),
        );
  }

  @override
  void dispose() {
    _localRenderer.dispose();
    super.dispose();
  }

  void _endCall() {
    context.read<VideoCallBloc>().add(const VideoCallEvent.callEnded());
    Navigator.of(context).pop();
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.black,
    body: BlocConsumer<VideoCallBloc, VideoCallState>(
      listener: (context, state) {
        if (state is Error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        } else if (state is Disconnected) {
          // Закрываем экран с небольшой задержкой
          Future.delayed(const Duration(milliseconds: 500), () {
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          });
        }
      },
      builder: (context, state) {
        return switch (state) {
          Initial() || Connecting() => _buildConnectingView(state),
          Connected() || CallInProgress() => _buildCallView(state),
          Error() => _buildErrorView(state as Error),
          Disconnected() => _buildDisconnectedView(),
        };
      },
    ),
  );
}

  Widget _buildConnectingView(VideoCallState state) {
    final message = state is Connecting ? state.message : 'Инициализация...';
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: Colors.white),
          const SizedBox(height: 24),
          Text(
            message,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildCallView(VideoCallState state) {
    final localStream = state is Connected
        ? state.localStream
        : (state as CallInProgress).localStream;
    final participants = state is Connected
        ? state.participants
        : (state as CallInProgress).participants;
    final isMicEnabled = state is Connected
        ? state.isMicrophoneEnabled
        : (state as CallInProgress).isMicrophoneEnabled;
    final isCameraEnabled = state is Connected
        ? state.isCameraEnabled
        : (state as CallInProgress).isCameraEnabled;

    _localRenderer.srcObject = localStream;

    return Stack(
      children: [
        // Remote participants grid
        if (participants.isEmpty)
          const Center(
            child: Text(
              'Ожидание участников...',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          )
        else
          _buildParticipantsGrid(participants),

        // Local video preview
        Positioned(
          top: 48,
          right: 16,
          child: Container(
            width: 120,
            height: 160,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: RTCVideoView(
                _localRenderer,
                mirror: true,
                objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
              ),
            ),
          ),
        ),

        // Room info
        Positioned(
          top: 48,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.meeting_room, color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Text(
                  widget.roomId,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),

        // Control buttons
        Positioned(
          bottom: 48,
          left: 0,
          right: 0,
          child: ControlButtons(
            isMicEnabled: isMicEnabled,
            isCameraEnabled: isCameraEnabled,
            onMicToggle: () {
              context
                  .read<VideoCallBloc>()
                  .add(const VideoCallEvent.microphoneToggled());
            },
            onCameraToggle: () {
              context
                  .read<VideoCallBloc>()
                  .add(const VideoCallEvent.cameraToggled());
            },
            onCameraSwitch: () {
              context
                  .read<VideoCallBloc>()
                  .add(const VideoCallEvent.cameraSwitched());
            },
            onEndCall: _endCall,
          ),
        ),
      ],
    );
  }

Widget _buildParticipantsGrid(List<ParticipantEntity> participants) {
  if (participants.length == 1) {
    return ParticipantVideoView(participant: participants[0]);
  }

  return GridView.builder(
    padding: const EdgeInsets.all(8),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: participants.length > 2 ? 2 : 1,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      childAspectRatio: 0.75,
    ),
    itemCount: participants.length,
    itemBuilder: (context, index) {
      return ParticipantVideoView(participant: participants[index]);
    },
  );
}


  Widget _buildErrorView(Error state) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 64),
          const SizedBox(height: 24),
          Text(
            state.message,
            style: const TextStyle(color: Colors.white, fontSize: 18),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _endCall,
            child: const Text('Вернуться'),
          ),
        ],
      ),
    );
  }

  Widget _buildDisconnectedView() {
  return const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.call_end, color: Colors.white, size: 64),
        SizedBox(height: 24),
        Text(
          'Звонок завершён',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        SizedBox(height: 16),
        CircularProgressIndicator(color: Colors.white),
      ],
    ),
  );
}

}
