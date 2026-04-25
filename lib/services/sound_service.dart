import 'package:audioplayers/audioplayers.dart';
import 'package:vibration/vibration.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SoundService {
  final AudioPlayer _player = AudioPlayer();

  Future<bool> _isSoundEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('sound') ?? true;
  }

  Future<bool> _isVibrationEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('vibration') ?? true;
  }

  // ── Son + vibration succès (scan réussi) ──────────────────────────────
  Future<void> playSuccess() async {
    if (await _isSoundEnabled()) {
      await _player.play(AssetSource('sounds/success.mp3'));
    }
    if (await _isVibrationEnabled()) {
      if (await Vibration.hasVibrator() ?? false) {
        Vibration.vibrate(duration: 400);
      }
    }
  }

  // ── Son + vibration sauvegarde ────────────────────────────────────────
  Future<void> playSave() async {
    if (await _isSoundEnabled()) {
      await _player.play(AssetSource('sounds/save.mp3'));
    }
    if (await _isVibrationEnabled()) {
      if (await Vibration.hasVibrator() ?? false) {
        Vibration.vibrate(duration: 200);
      }
    }
  }

  void dispose() => _player.dispose();
}