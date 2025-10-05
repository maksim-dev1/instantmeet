import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instantmeet/features/video_call/data/providers/signaling_data_provider/implementations/signaling_data_provider_impl.dart';
import 'package:instantmeet/features/video_call/data/providers/signaling_data_provider/signaling_data_provider.dart';
import 'package:instantmeet/features/video_call/data/providers/webrtc_data_provider/implementations/webrtc_data_provider_impl.dart';
import 'package:instantmeet/features/video_call/data/providers/webrtc_data_provider/webrtc_data_provider.dart';
import 'package:instantmeet/features/video_call/data/repositories/video_call_repository_impl.dart';
import 'package:instantmeet/features/video_call/domain/repositories/video_call_repository.dart';
import 'package:instantmeet/features/video_call/presentation/bloc/video_call_bloc.dart';

class VideoCallProvider extends StatelessWidget {
  final Widget child;
  
  const VideoCallProvider({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<SignalingDataProvider>(
          create: (context) => SignalingDataProviderImpl(),
        ),
        RepositoryProvider<WebRTCDataProvider>(
          create: (context) => WebRTCDataProviderImpl(),
        ),
        RepositoryProvider<VideoCallRepository>(
          create: (context) => VideoCallRepositoryImpl(
            signalingDataProvider: context.read<SignalingDataProvider>(),
            webRTCDataProvider: context.read<WebRTCDataProvider>(),
          ),
        ),
      ],
      child: BlocProvider(
        create: (context) => VideoCallBloc(
          videoCallRepository: context.read<VideoCallRepository>(),
        ),
        child: child,
      ),
    );
  }
}
