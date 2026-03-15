import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  static final TTSService _instance = TTSService._internal();
  factory TTSService() => _instance;

  late FlutterTts _flutterTts;
  bool _isInit = false;
  bool _isPlaying = false;
  bool get isPlaying => _isPlaying;

  // Callbacks for UI updates
  Function()? onStart;
  Function()? onCompletion;
  Function()? onStop;
  Function(int, int, String)? onProgress;

  TTSService._internal() {
    _flutterTts = FlutterTts();
  }

  Future<void> init() async {
    if (_isInit) return;

    if (!kIsWeb) {
      if (Platform.isIOS) {
        await _flutterTts.setSharedInstance(true);
        await _flutterTts.setIosAudioCategory(
            IosTextToSpeechAudioCategory.playback,
            [
              IosTextToSpeechAudioCategoryOptions.allowBluetooth,
              IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
              IosTextToSpeechAudioCategoryOptions.mixWithOthers
            ],
            IosTextToSpeechAudioMode.defaultMode);
      }
    }

    _flutterTts.setStartHandler(() {
      _isPlaying = true;
      if (onStart != null) onStart!();
    });

    _flutterTts.setCompletionHandler(() {
      _isPlaying = false;
      if (onCompletion != null) onCompletion!();
    });

    _flutterTts.setCancelHandler(() {
      _isPlaying = false;
      if (onStop != null) onStop!();
    });

    _flutterTts.setProgressHandler(
        (String text, int startOffset, int endOffset, String word) {
      if (onProgress != null) {
        onProgress!(startOffset, endOffset, word);
      }
    });

    // Default settings
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setSpeechRate(_currentRate);
    await _flutterTts.setPitch(1.0);
    await _flutterTts.awaitSpeakCompletion(true);

    // Default to English, can be changed later based on locale
    await _flutterTts.setLanguage("en-US");

    _isInit = true;
  }

  Future<void> setLanguage(String languageCode) async {
    if (!_isInit) await init();

    // Map our locale codes to standard BCP-47 codes supported by TTS
    String ttsLanguageCode = "en-US";
    if (languageCode == 'ml') ttsLanguageCode = 'ml-IN';
    if (languageCode == 'hi') ttsLanguageCode = 'hi-IN';

    final isAvailable = await _flutterTts.isLanguageAvailable(ttsLanguageCode);
    if (isAvailable) {
      await _flutterTts.setLanguage(ttsLanguageCode);
    }
  }

  Future<void> speak(String text) async {
    if (!_isInit) await init();
    if (text.isNotEmpty) {
      await _flutterTts.speak(text);
    }
  }

  double _currentRate = 0.5;
  double get currentRate => _currentRate;

  Future<void> setSpeechRate(double rate) async {
    // Range is typically 0.0 to 1.0, where 0.5 is normal speed
    _currentRate = rate.clamp(0.1, 1.0);
    if (_isInit) {
      await _flutterTts.setSpeechRate(_currentRate);
    }
  }

  Future<void> stop() async {
    if (!_isInit) return;
    await _flutterTts.stop();
    _isPlaying = false;
  }
}
