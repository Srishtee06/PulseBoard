// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'client.dart';
import 'screens/post_mortem_screen.dart';
import 'screens/room_lobby_screen.dart';
import 'screens/war_room_screen.dart';
import 'state/pulseboard_controller.dart';
import 'theme/pulseboard_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const PulseBoardApp());
}

class PulseBoardApp extends StatefulWidget {
  const PulseBoardApp({super.key});

  @override
  State<PulseBoardApp> createState() => _PulseBoardAppState();
}

class _PulseBoardAppState extends State<PulseBoardApp> {
  late final PulseBoardController _controller = PulseBoardController(
    client: client,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PulseBoard',
      debugShowCheckedModeBanner: false,
      theme: buildPulseBoardTheme(),
      themeMode: ThemeMode.light,
      home: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final Widget activeScreen;
          if (!_controller.isInRoom) {
            activeScreen = RoomLobbyScreen(
              key: const ValueKey('lobby'),
              controller: _controller,
            );
          } else if (_controller.isResolved && _controller.postMortem != null) {
            activeScreen = PostMortemScreen(
              key: const ValueKey('post-mortem'),
              controller: _controller,
            );
          } else {
            activeScreen = WarRoomScreen(
              key: const ValueKey('war-room'),
              controller: _controller,
            );
          }

          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: activeScreen,
          );
        },
      ),
    );
  }
}
