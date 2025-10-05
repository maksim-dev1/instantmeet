import 'package:flutter/material.dart';
import 'package:instantmeet/features/video_call/presentation/view/join_room_screen.dart';

void main() {
  runApp(const InstantMeetApp());
}

class InstantMeetApp extends StatelessWidget {
  const InstantMeetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InstantMeet',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const JoinRoomScreen(),
    );
  }
}
