import 'package:vibration/vibration.dart';

class VibrationService {
  static Future<void> vibrate({int duration = 50}) async {
    final hasVibrator = await Vibration.hasVibrator() ?? false;
    if (hasVibrator) {
      Vibration.vibrate(duration: duration);
    }
  }

  static Future<void> lightVibrate() async {
    final hasVibrator = await Vibration.hasVibrator() ?? false;
    if (hasVibrator) {
      final hasAmplitudeControl = await Vibration.hasAmplitudeControl() ?? false;
      if (hasAmplitudeControl) {
        Vibration.vibrate(duration: 30, amplitude: 64);
      } else {
        Vibration.vibrate(duration: 30);
      }
    }
  }

  static Future<void> mediumVibrate() async {
    final hasVibrator = await Vibration.hasVibrator() ?? false;
    if (hasVibrator) {
      final hasAmplitudeControl = await Vibration.hasAmplitudeControl() ?? false;
      if (hasAmplitudeControl) {
        Vibration.vibrate(duration: 50, amplitude: 128);
      } else {
        Vibration.vibrate(duration: 50);
      }
    }
  }

  static Future<void> heavyVibrate() async {
    final hasVibrator = await Vibration.hasVibrator() ?? false;
    if (hasVibrator) {
      final hasAmplitudeControl = await Vibration.hasAmplitudeControl() ?? false;
      if (hasAmplitudeControl) {
        Vibration.vibrate(duration: 100, amplitude: 255);
      } else {
        Vibration.vibrate(duration: 100);
      }
    }
  }
}
