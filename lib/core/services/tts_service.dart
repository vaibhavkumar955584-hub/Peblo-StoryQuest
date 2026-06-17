import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

enum TtsState { initial, loading, playing, completed, error }

class TtsService {
  final FlutterTts _flutterTts = FlutterTts();
  
  // Callback notifications
  VoidCallback? onStart;
  VoidCallback? onComplete;
  Function(String)? onError;

  TtsService() {
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      // Configure for kid-friendly voice parameters
      // Pitch: 1.0 is default, 1.25 makes it slightly higher and cartoonish
      // Speech Rate: 0.4 - 0.45 is slower and perfect for children reading along
      await _flutterTts.setSpeechRate(0.42);
      await _flutterTts.setPitch(1.25);
      await _flutterTts.setVolume(1.0);
      await _flutterTts.setLanguage("en-US");

      _flutterTts.setStartHandler(() {
        if (onStart != null) onStart!();
      });

      _flutterTts.setCompletionHandler(() {
        if (onComplete != null) onComplete!();
      });

      _flutterTts.setCancelHandler(() {
        if (onComplete != null) onComplete!();
      });

      _flutterTts.setErrorHandler((msg) {
        if (onError != null) onError!(msg.toString());
      });
    } catch (e) {
      debugPrint("Error initializing TTS: $e");
    }
  }

  Future<bool> speak(String text) async {
    if (text.isEmpty) return false;
    try {
      final result = await _flutterTts.speak(text);
      return result == 1;
    } catch (e) {
      debugPrint("TTS speak failed: $e");
      if (onError != null) onError!(e.toString());
      return false;
    }
  }

  Future<void> stop() async {
    try {
      await _flutterTts.stop();
    } catch (e) {
      debugPrint("TTS stop failed: $e");
    }
  }

  Future<void> dispose() async {
    await stop();
  }
}
