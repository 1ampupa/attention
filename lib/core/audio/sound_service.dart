import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';

enum Sound { uiClick, uiAlert, activityCountdown }

class SoundService {
  static final AudioPlayer _player = AudioPlayer();

  static final Map<Sound, AssetSource> soundEffectMap = {
    Sound.uiClick: AssetSource("sounds/ui_click.mp3"),
    Sound.uiAlert: AssetSource("sounds/ui_alert.wav"),
    Sound.activityCountdown: AssetSource("sounds/activity_countdown.mp3")
  };

  static Future<void> initialise() async {
    await _player.setVolume(0.5);
    await _player.setReleaseMode(ReleaseMode.stop);
  }

  static Future<void> playSoundEffect(Sound sound) async {
    final source = soundEffectMap[sound];

    if (source == null) {
      log("Sound not registered: $sound");
      return;
    }

    try {
      await _player.stop();
      await _player.play(source);
    } on Exception catch (e) {
      log("Can't play sound $sound: $e");
    }
  }

  static Future<void> dispose() async => await _player.dispose();
}
