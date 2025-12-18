import 'package:flutter_beep/flutter_beep.dart';

class SoundService {
  // Play a short beep sound
  static Future<void> playBeep() async {
    try {
      await FlutterBeep.beep();
    } catch (e) {
      print('Could not play beep: $e');
    }
  }

  // Play system sound (success)
  static Future<void> playSuccess() async {
    try {
      await FlutterBeep.playSysSound(AndroidSoundIDs.TONE_PROP_BEEP);
    } catch (e) {
      print('Could not play sound: $e');
    }
  }
}
