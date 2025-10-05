import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:instantmeet/features/video_call/domain/entities/participant_entity.dart';
import 'package:instantmeet/features/video_call/domain/entities/signaling_message_entity.dart';
import 'package:instantmeet/features/video_call/domain/repositories/video_call_repository.dart';
import 'package:uuid/uuid.dart';

part 'video_call_event.dart';
part 'video_call_state.dart';
part 'video_call_bloc.freezed.dart';

class VideoCallBloc extends Bloc<VideoCallEvent, VideoCallState> {
  final VideoCallRepository _videoCallRepository;
  final String _clientId = const Uuid().v4();

  MediaStream? _localStream;
  final Map<String, RTCPeerConnection> _peerConnections = {};
  final Map<String, List<RTCIceCandidate>> _pendingIceCandidates = {}; // ✅ Добавь это
  final List<ParticipantEntity> _participants = [];
  bool _isMicrophoneEnabled = true;
  bool _isCameraEnabled = true;

  StreamSubscription<dynamic>? _signalingSubscription;

  VideoCallBloc({required VideoCallRepository videoCallRepository})
    : _videoCallRepository = videoCallRepository,
      super(const VideoCallState.initial()) {
    on<VideoCallEvent>(
      (event, emit) => switch (event) {
        _CallStarted() => _onCallStarted(event, emit),
        _ParticipantJoined() => _onParticipantJoined(event, emit),
        _OfferReceived() => _onOfferReceived(event, emit),
        _AnswerReceived() => _onAnswerReceived(event, emit),
        _IceCandidateReceived() => _onIceCandidateReceived(event, emit),
        _ParticipantLeft() => _onParticipantLeft(event, emit),
        _CallEnded() => _onCallEnded(event, emit),
        _MicrophoneToggled() => _onMicrophoneToggled(event, emit),
        _CameraToggled() => _onCameraToggled(event, emit),
        _CameraSwitched() => _onCameraSwitched(event, emit),
      },
    );
  }

Future<void> _onCallStarted(
  _CallStarted event,
  Emitter<VideoCallState> emit,
) async {
  try {
    emit(const VideoCallState.connecting(message: 'Подключение...'));

    print('DEBUG: Подключение к signaling серверу...');
    await _videoCallRepository.connectToSignaling(_clientId, event.username);

    print('DEBUG: Получение локального медиа потока...');
    _localStream = await _videoCallRepository.getUserMedia();

    // ✅ ДОБАВЬ ЭТО: Проверяем треки
    print('DEBUG: Локальный stream получен. ID: ${_localStream!.id}');
    final tracks = _localStream!.getTracks();
    print('DEBUG: Количество треков в локальном stream: ${tracks.length}');
    for (final track in tracks) {
      print('DEBUG: Track: kind=${track.kind}, enabled=${track.enabled}, muted=${track.muted}');
    }

    print('DEBUG: Присоединение к комнате ${event.roomId}...');
      await _videoCallRepository.joinRoom(event.roomId);

      print('DEBUG: Подписка на signaling сообщения...');

      // Listen to signaling messages
      _signalingSubscription = _videoCallRepository.signalingMessages.listen(
        (message) {
          print('DEBUG: Получено сообщение от signaling stream: ${message.type}');
          _handleSignalingMessage(message);
        },
        onError: (error) {
          print('DEBUG: Ошибка signaling stream: $error');
        },
      );

      print('DEBUG: Успешно подключено к комнате');

      emit(
        VideoCallState.connected(
          localStream: _localStream!,
          participants: _participants,
          isMicrophoneEnabled: _isMicrophoneEnabled,
          isCameraEnabled: _isCameraEnabled,
        ),
      );
    } catch (e) {
    print('DEBUG: Ошибка при подключении: $e');
    emit(VideoCallState.error(message: 'Ошибка подключения: $e'));
  }

  }

  void _handleSignalingMessage(SignalingMessageEntity message) {
    final type = message.type;

    print('DEBUG: Получено signaling сообщение типа: $type');

    switch (type) {
      case 'joined':
        // Подтверждение что мы присоединились - просто игнорируем
        print('DEBUG: Успешно присоединились к комнате');

      case 'user-joined':
        print('DEBUG: Обработка user-joined от ${message.from}, username: ${message.username}');
        add(
          VideoCallEvent.participantJoined(
            participantId: message.from ?? '',
            username: message.username ?? 'Unknown',
          ),
        );

      case 'offer':
        print('DEBUG: Обработка offer от ${message.from}');
        final offerData = message.data is Map<String, dynamic>
            ? message.data as Map<String, dynamic>
            : <String, dynamic>{};
        add(VideoCallEvent.offerReceived(from: message.from ?? '', offerData: offerData, username: message.username ?? 'Unknown',));

      case 'answer':
        print('DEBUG: Обработка answer от ${message.from}');
        final answerData = message.data is Map<String, dynamic>
            ? message.data as Map<String, dynamic>
            : <String, dynamic>{};
        add(VideoCallEvent.answerReceived(from: message.from ?? '', answerData: answerData));

      case 'ice-candidate':
        print('DEBUG: Обработка ice-candidate от ${message.from}');
        final candidateData = message.data is Map<String, dynamic>
            ? message.data as Map<String, dynamic>
            : <String, dynamic>{};
        add(
          VideoCallEvent.iceCandidateReceived(
            from: message.from ?? '',
            candidateData: candidateData,
          ),
        );

      case 'user-left':
        print('DEBUG: Обработка user-left от ${message.from}');
        add(VideoCallEvent.participantLeft(participantId: message.from ?? ''));

      default:
        print('DEBUG: Неизвестный тип сообщения: $type');
    }
  }

  Future<void> _onParticipantJoined(
  _ParticipantJoined event,
  Emitter<VideoCallState> emit,
) async {
  try {
    print('=== DEBUG: _onParticipantJoined вызван для ${event.participantId} ===');
    
    print('DEBUG: Создание peer connection...');
    final pc = await _videoCallRepository.createPeerConnection();
    print('DEBUG: Peer connection создан успешно');
    
    _peerConnections[event.participantId] = pc;

    // ✅ ДОБАВЬ ЭТО: Добавляем локальные треки
    print('DEBUG: Добавление локальных треков в peer connection...');
    if (_localStream != null) {
      final tracks = _localStream!.getTracks();
      print('DEBUG: Количество локальных треков: ${tracks.length}');
      
      for (final track in tracks) {
        print('DEBUG: Добавление трека: kind=${track.kind}, enabled=${track.enabled}');
        pc.addTrack(track, _localStream!);
      }
    } else {
      print('DEBUG: ОШИБКА - локальный stream отсутствует!');
    }

      // Setup ICE candidate handler
      pc.onIceCandidate = (candidate) {
        print('DEBUG: onIceCandidate callback вызван');
        if (candidate != null) {
          print('DEBUG: Получен локальный ICE candidate: ${candidate.candidate}');
          print('DEBUG: Отправка ICE candidate участнику ${event.participantId}');

          // Отправляем через signaling (исправленная версия)
          _videoCallRepository
              .sendIceCandidate(event.participantId, candidate)
              .then((_) {
                print('DEBUG: ICE candidate успешно отправлен');
              })
              .catchError((error) {
                print('DEBUG: Ошибка отправки ICE candidate: $error');
              });
        } else {
          print('DEBUG: ICE gathering завершён (candidate == null)');
        }
      };

          // Setup remote stream handler
    final renderer = RTCVideoRenderer();
    await renderer.initialize();
    print('DEBUG: RTCVideoRenderer инициализирован для ${event.participantId}');

    pc.onTrack = (rtcEvent) {
      print('DEBUG: ===== onTrack callback вызван =====');
      print('DEBUG: Track kind: ${rtcEvent.track.kind}');
      print('DEBUG: Track id: ${rtcEvent.track.id}');
      print('DEBUG: Track enabled: ${rtcEvent.track.enabled}');
      print('DEBUG: Streams count: ${rtcEvent.streams.length}');
      
      if (rtcEvent.streams.isNotEmpty) {
        print('DEBUG: Stream id: ${rtcEvent.streams[0].id}');
        print('DEBUG: Установка stream в renderer');
        
        renderer.srcObject = rtcEvent.streams[0];
        
        final participantIndex = _participants.indexWhere((p) => p.id == event.participantId);
        if (participantIndex != -1) {
          _participants[participantIndex] = _participants[participantIndex].copyWith(
            stream: rtcEvent.streams[0],
            renderer: renderer,
          );
          print('DEBUG: Участник обновлён со stream');
        }
      } else {
        print('DEBUG: ОШИБКА - Streams пустой!');
      }
    };

    pc.onConnectionState = (state) {
      print('DEBUG: Peer connection state для ${event.participantId}: $state');
    };

    // Create and send offer
    print('DEBUG: Создание offer...');
    await _videoCallRepository.createOffer(pc, event.participantId);
    print('DEBUG: Offer создан и отправлен');

    _participants.add(
      ParticipantEntity(
        id: event.participantId,
        username: event.username,
        renderer: renderer,
      ),
    );

    print('DEBUG: Участник ${event.participantId} добавлен в список. Всего участников: ${_participants.length}');

    emit(
      VideoCallState.callInProgress(
        localStream: _localStream!,
        participants: List.from(_participants),
        isMicrophoneEnabled: _isMicrophoneEnabled,
        isCameraEnabled: _isCameraEnabled,
      ),
    );
  } catch (e, stackTrace) {
    print('DEBUG: Ошибка при добавлении участника: $e');
    print('DEBUG: StackTrace: $stackTrace');
    emit(VideoCallState.error(message: 'Ошибка добавления участника: $e'));
  }
}

  Future<void> _onOfferReceived(_OfferReceived event, Emitter<VideoCallState> emit) async {
    print('=== DEBUG: _onOfferReceived вызван от ${event.from} ===');

    try {
      print('DEBUG: Создание peer connection для входящего offer...');
      final pc = await _videoCallRepository.createPeerConnection();
      print('DEBUG: Peer connection создан');

      _peerConnections[event.from] = pc;

      // Добавляем локальные треки
      if (_localStream != null) {
        _localStream!.getTracks().forEach((track) {
          print('DEBUG: Добавлен локальный трек: ${track.kind}');
          pc.addTrack(track, _localStream!);
        });
      }

      // Setup renderer
      final renderer = RTCVideoRenderer();
      await renderer.initialize();
      print('DEBUG: Renderer инициализирован');

      // Setup onTrack
      pc.onTrack = (rtcEvent) {
        print('DEBUG: [Answerer] ===== onTrack callback вызван =====');
        print('DEBUG: [Answerer] Track kind: ${rtcEvent.track.kind}');

        if (rtcEvent.streams.isNotEmpty) {
          print('DEBUG: [Answerer] Установка stream в renderer');
          renderer.srcObject = rtcEvent.streams[0];

          final participantIndex = _participants.indexWhere((p) => p.id == event.from);
          if (participantIndex != -1) {
            _participants[participantIndex] = _participants[participantIndex].copyWith(
              stream: rtcEvent.streams[0],
              renderer: renderer,
            );
            print('DEBUG: [Answerer] Участник обновлён со stream');
            // ❌ НЕ вызываем emit здесь!
          }
        }
      };

      // Setup onIceCandidate
      pc.onIceCandidate = (candidate) {
        print('DEBUG: [Answerer] onIceCandidate callback вызван');
        if (candidate != null) {
          print('DEBUG: [Answerer] Получен локальный ICE candidate: ${candidate.candidate}');
          _videoCallRepository
              .sendIceCandidate(event.from, candidate)
              .then((_) {
                print('DEBUG: [Answerer] ICE candidate успешно отправлен');
              })
              .catchError((error) {
                print('DEBUG: [Answerer] Ошибка отправки ICE candidate: $error');
              });
        } else {
          print('DEBUG: [Answerer] ICE gathering завершён');
        }
      };

      pc.onConnectionState = (state) {
        print('DEBUG: [Answerer] Peer connection state для ${event.from}: $state');
      };

      // ✅ СНАЧАЛА устанавливаем remote description (offer)
      print('DEBUG: Установка remote description (offer)...');
      final offer = RTCSessionDescription(
        event.offerData['sdp'] as String,
        event.offerData['type'] as String,
      );
      await _videoCallRepository.handleRemoteDescription(pc, offer);
      print('DEBUG: Remote description установлен');

      // ✅ ТЕПЕРЬ обрабатываем буферизованные ICE candidates
      if (_pendingIceCandidates.containsKey(event.from)) {
        print(
          'DEBUG: Обработка ${_pendingIceCandidates[event.from]!.length} буферизованных ICE candidates',
        );
        for (final candidate in _pendingIceCandidates[event.from]!) {
          try {
            print('DEBUG: Добавление буферизованного ICE candidate');
            await _videoCallRepository.addIceCandidate(pc, candidate);
          } catch (e) {
            print('DEBUG: Ошибка добавления буферизованного ICE candidate: $e');
          }
        }
        _pendingIceCandidates.remove(event.from);
        print('DEBUG: Все буферизованные ICE candidates обработаны');
      }

      // ✅ ПОСЛЕ этого создаём answer
      print('DEBUG: Создание answer...');
      await _videoCallRepository.createAnswer(pc, event.from);
      print('DEBUG: Answer создан и отправлен');

      _participants.add(
        ParticipantEntity(id: event.from, username: event.username, renderer: renderer),
      );

      emit(
        VideoCallState.callInProgress(
          localStream: _localStream!,
          participants: List.from(_participants),
          isMicrophoneEnabled: _isMicrophoneEnabled,
          isCameraEnabled: _isCameraEnabled,
        ),
      );
    } catch (e, stackTrace) {
      print('DEBUG: Ошибка обработки offer: $e');
      print('DEBUG: StackTrace: $stackTrace');
      emit(VideoCallState.error(message: 'Ошибка обработки offer: $e'));
    }
  }

  Future<void> _onAnswerReceived(_AnswerReceived event, Emitter<VideoCallState> emit) async {
    try {
      final pc = _peerConnections[event.from];
      if (pc == null) return;

      final answer = RTCSessionDescription(
        event.answerData['sdp'] as String,
        event.answerData['type'] as String,
      );

      await _videoCallRepository.handleRemoteDescription(pc, answer);
    } catch (e) {
      emit(VideoCallState.error(message: 'Ошибка обработки answer: $e'));
    }
  }

  Future<void> _onIceCandidateReceived(
    _IceCandidateReceived event,
    Emitter<VideoCallState> emit,
  ) async {
    print('DEBUG: _onIceCandidateReceived вызван от ${event.from}');

    try {
      final pc = _peerConnections[event.from];

      final candidateString = event.candidateData['candidate'];
      final sdpMid = event.candidateData['sdpMid'];
      final sdpMLineIndex = event.candidateData['sdpMLineIndex'];

      final candidate = RTCIceCandidate(
        candidateString as String,
        sdpMid as String,
        sdpMLineIndex as int,
      );

      if (pc == null) {
        // Peer connection ещё не создан - буферизуем candidate
        print('DEBUG: Peer connection ещё не создан, буферизация ICE candidate');
        _pendingIceCandidates[event.from] ??= [];
        _pendingIceCandidates[event.from]!.add(candidate);
        return;
      }

      print('DEBUG: Добавление ICE candidate в peer connection...');
      await _videoCallRepository.addIceCandidate(pc, candidate);
      print('DEBUG: ICE candidate успешно добавлен');
    } catch (e, stackTrace) {
      print('DEBUG: Ошибка обработки ICE candidate: $e');
      print('DEBUG: StackTrace: $stackTrace');
    }
  }

  Future<void> _onParticipantLeft(_ParticipantLeft event, Emitter<VideoCallState> emit) async {
    final pc = _peerConnections[event.participantId];
    await pc?.close();
    _peerConnections.remove(event.participantId);

    _participants.removeWhere((p) => p.id == event.participantId);

    emit(
      VideoCallState.callInProgress(
        localStream: _localStream!,
        participants: List.from(_participants),
        isMicrophoneEnabled: _isMicrophoneEnabled,
        isCameraEnabled: _isCameraEnabled,
      ),
    );
  }

  Future<void> _onCallEnded(_CallEnded event, Emitter<VideoCallState> emit) async {
    await _cleanup();
    emit(const VideoCallState.disconnected());
  }

  Future<void> _onMicrophoneToggled(_MicrophoneToggled event, Emitter<VideoCallState> emit) async {
    _isMicrophoneEnabled = !_isMicrophoneEnabled;
    _localStream?.getAudioTracks().forEach((track) {
      track.enabled = _isMicrophoneEnabled;
    });

    if (state is CallInProgress) {
      final currentState = state as CallInProgress;
      emit(currentState.copyWith(isMicrophoneEnabled: _isMicrophoneEnabled));
    }
  }

  Future<void> _onCameraToggled(_CameraToggled event, Emitter<VideoCallState> emit) async {
    _isCameraEnabled = !_isCameraEnabled;
    _localStream?.getVideoTracks().forEach((track) {
      track.enabled = _isCameraEnabled;
    });

    if (state is CallInProgress) {
      final currentState = state as CallInProgress;
      emit(currentState.copyWith(isCameraEnabled: _isCameraEnabled));
    }
  }

  Future<void> _onCameraSwitched(_CameraSwitched event, Emitter<VideoCallState> emit) async {
    final videoTrack = _localStream?.getVideoTracks().firstOrNull;
    if (videoTrack != null) {
      await Helper.switchCamera(videoTrack);
    }
  }

  Future<void> _cleanup() async {
    await _signalingSubscription?.cancel();

    for (final pc in _peerConnections.values) {
      await pc.close();
    }
    _peerConnections.clear();

    for (final participant in _participants) {
      await participant.renderer?.dispose();
    }
    _participants.clear();

    await _localStream?.dispose();
    _localStream = null;

    _videoCallRepository.dispose();
  }

  @override
  Future<void> close() async {
    await _cleanup();
    return super.close();
  }
}
