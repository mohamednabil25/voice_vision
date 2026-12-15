import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../providers/settings_provider.dart';

class VoiceFloatingButton extends StatefulWidget {
  const VoiceFloatingButton({super.key});

  @override
  State<VoiceFloatingButton> createState() => _VoiceFloatingButtonState();
}

class _VoiceFloatingButtonState extends State<VoiceFloatingButton> {
  final SpeechToText _speech = SpeechToText();
  final FlutterTts _tts = FlutterTts();

  bool _listening = false;
  bool _initialized = false;
  bool _commandHandled = false;

  String _lastRecognizedWords = '';
  List<LocaleName> _availableLocales = [];

  Future<void> _toggleListening() async {
    final provider = context.read<SettingsProvider>();

    if (!provider.voiceCommands) {
      await _showMessage(
        provider.language == 'Arabic'
            ? 'الأوامر الصوتية مقفولة'
            : 'Voice commands are turned off',
      );
      return;
    }

    if (_listening) {
      _commandHandled = true;
      await _speech.stop();
      if (mounted) setState(() => _listening = false);
      return;
    }

    if (!_initialized) {
      _initialized = await _speech.initialize(
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            _finishListening();
          }
        },
        onError: (error) {
          if (mounted) setState(() => _listening = false);

          _showMessage(
            provider.language == 'Arabic'
                ? 'تعذر التعرف على الصوت: ${error.errorMsg}'
                : 'Speech recognition failed: ${error.errorMsg}',
          );
        },
      );

      if (_initialized) {
        _availableLocales = await _speech.locales();

        debugPrint(
          'AVAILABLE SPEECH LOCALES: ${_availableLocales.map((e) => e.localeId).join(', ')}',
        );
      }
    }

    if (!_initialized) {
      await _showMessage(
        provider.language == 'Arabic'
            ? 'تعذر تشغيل المايكروفون'
            : 'Could not start the microphone',
      );
      return;
    }

    if (!await _speech.hasPermission) {
      await _showMessage(
        provider.language == 'Arabic'
            ? 'لازم تسمح للتطبيق باستخدام المايكروفون'
            : 'Microphone permission is required',
      );
      return;
    }

    final isArabic = provider.language == 'Arabic';
    final selectedLocale = _localeFor(isArabic);

    debugPrint('APP LANGUAGE: ${provider.language}');
    debugPrint('SELECTED SPEECH LOCALE: $selectedLocale');

    _commandHandled = false;
    _lastRecognizedWords = '';

    setState(() => _listening = true);

    try {
      await _speech.listen(
        listenOptions: SpeechListenOptions(
          localeId: selectedLocale,
          listenFor: const Duration(seconds: 12),
          pauseFor: const Duration(seconds: 3),
          partialResults: true,
          cancelOnError: true,
          listenMode: ListenMode.confirmation,
        ),
        onResult: (result) {
          _lastRecognizedWords = result.recognizedWords;

          debugPrint('RECOGNIZED WORDS: ${result.recognizedWords}');
          debugPrint('FINAL RESULT: ${result.finalResult}');

          if (result.finalResult) {
            _finishListening();
          }
        },
      );
    } catch (error) {
      if (mounted) setState(() => _listening = false);

      await _showMessage(
        isArabic
            ? 'تعذر بدء المايكروفون'
            : 'Could not start microphone recognition',
      );
    }
  }

  String? _localeFor(bool isArabic) {
    if (_availableLocales.isEmpty) {
      return isArabic ? 'ar-EG' : 'en-US';
    }

    final prefix = isArabic ? 'ar' : 'en';

    final matches = _availableLocales
        .where((locale) => locale.localeId.toLowerCase().startsWith(prefix))
        .toList();

    if (matches.isEmpty) {
      return isArabic ? 'ar-EG' : 'en-US';
    }

    final preferred = isArabic ? 'eg' : 'us';

    for (final locale in matches) {
      if (locale.localeId.toLowerCase().contains(preferred)) {
        return locale.localeId;
      }
    }

    return matches.first.localeId;
  }

  void _finishListening() {
    if (!mounted) return;

    setState(() => _listening = false);

    if (_commandHandled) return;

    _commandHandled = true;

    if (_lastRecognizedWords.trim().isEmpty) {
      _showMessage(
        context.read<SettingsProvider>().language == 'Arabic'
            ? 'ما سمعتش الأمر، جرّب تاني'
            : 'I did not hear a command. Try again.',
      );
      return;
    }

    _handleCommand(_lastRecognizedWords);
  }

  String _normalize(String value) {
    return value
        .toLowerCase()
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '');
  }

  bool _contains(String text, List<String> words) {
    return words.any((word) => text.contains(word));
  }

  Future<void> _handleCommand(String recognized) async {
    final provider = context.read<SettingsProvider>();
    final text = _normalize(recognized);
    final isArabic = provider.language == 'Arabic';

    debugPrint('NORMALIZED COMMAND: $text');

    if (_contains(text, [
      'غير اللغه للعربي',
      'غير اللغه للعربيه',
      'حول للعربي',
      'حول للعربيه',
      'خلي اللغه عربي',
      'تكلم عربي',
      'عربي',
      'arabic',
      'arab',
      'change to arabic',
      'switch to arabic',
      'set language to arabic',
      'change to arab',
      'switch to arab',
      'set language to arab',
    ])) {
      provider.setLanguage('Arabic');
      await _showMessage('تم تغيير اللغة للعربية');
    } else if (_contains(text, [
      'غير اللغه للانجليزي',
      'غير اللغه للانجليزيه',
      'حول للانجليزي',
      'حول للانجليزيه',
      'خلي اللغه انجليزي',
      'تكلم انجليزي',
      'اتكلم انجليزي',
      'english',
      'change to english',
      'switch to english',
      'set language to english',
    ])) {
      provider.setLanguage('English');
      await _showMessage('Language changed to English');
    } else if (_contains(text, [
      'تكبير',
      'كبر',
      'زود',
      'bigger',
      'larger',
      'increase',
      'enlarge',
      'large',
      'big',
    ])) {
      provider.increaseTextSize();
      await _showMessage(isArabic ? 'تم تكبير الخط' : 'Text size increased');
    } else if (_contains(text, [
      'تصغير',
      'صغر',
      'قلل',
      'smaller',
      'decrease',
      'reduce',
      'shrink',
      'small',
    ])) {
      provider.decreaseTextSize();
      await _showMessage(isArabic ? 'تم تصغير الخط' : 'Text size decreased');
    } else if (_contains(text, [
      'الخط عادي',
      'الحجم العادي',
      'default',
      'normal',
      'reset',
    ])) {
      provider.setTextSize('Small (20)');
      await _showMessage(
        isArabic ? 'رجعنا الخط للحجم العادي' : 'Text size reset',
      );
    } else {
      await _showMessage(
        isArabic
            ? 'مش فاهم الأمر. جرب تقول غير اللغة للعربي أو للإنجليزي'
            : 'Command not recognized. Try changing the language to Arabic or English.',
      );
    }
  }

  Future<void> _showMessage(String message) async {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
      );

    await _tts.setLanguage(
      context.read<SettingsProvider>().language == 'Arabic' ? 'ar-EG' : 'en-US',
    );

    await _tts.speak(message);
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: _toggleListening,
      elevation: 5,
      backgroundColor: _listening ? Colors.red : AppColors.primary,
      shape: const CircleBorder(),
      child: Icon(
        _listening ? Icons.stop : Icons.mic,
        color: Colors.white,
        size: 22,
      ),
    );
  }
}
