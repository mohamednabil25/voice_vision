import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voice_vision/app_language.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider() {
    AppLanguage.locale.addListener(_syncLanguageFromLocale);
    _syncLanguageFromLocale();
  }

  String language = 'English';
  String textSize = 'Small (18)';
  double textScale = 1.125;
  bool voiceCommands = true;
  bool highContrast = false;
  bool largeButtons = true;
  bool liveLocation = false;
  bool liveSafetyAlerts = false;

  static const double minTextScale = 1.125;
  static const double maxTextScale = 2.0;
  static const double textScaleStep = 0.0625;

  SharedPreferences? _prefs;

  double get textScaleValue => textScale;
  bool get isArabic => AppLanguage.locale.value.languageCode == 'ar';

  String tr(String english, String arabic) => isArabic ? arabic : english;

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    _syncLanguageFromLocale();
    final savedScale = _prefs!.getDouble('textScale');
    textScale = (savedScale ?? 1.125)
        .clamp(minTextScale, maxTextScale)
        .toDouble();
    _updateTextSizeLabel();
    voiceCommands = _prefs!.getBool('voiceCommands') ?? true;
    highContrast = _prefs!.getBool('highContrast') ?? false;
    largeButtons = _prefs!.getBool('largeButtons') ?? true;
    liveLocation = _prefs!.getBool('liveLocation') ?? false;
    liveSafetyAlerts = _prefs!.getBool('liveSafetyAlerts') ?? false;
    notifyListeners();
  }

  void setTextSize(String value) {
    switch (value) {
      case 'Small (18)':
        setTextScale(1.125);
        break;
      case 'Default (16)':
        setTextScale(1.125);
        break;
      case 'Large (20)':
        setTextScale(1.25);
        break;
      case 'XL (24)':
        setTextScale(2.0);
        break;
      default:
        return;
    }
  }

  void setTextScale(double value) {
    final snapped =
        ((value - minTextScale) / textScaleStep).round() * textScaleStep +
        minTextScale;
    textScale = double.parse(
      snapped.clamp(minTextScale, maxTextScale).toStringAsFixed(2),
    );
    _updateTextSizeLabel();
    _prefs?.setDouble('textScale', textScale);
    _prefs?.setString('textSize', textSize);
    notifyListeners();
  }

  void increaseTextSize() {
    setTextScale(textScale + textScaleStep);
  }

  void decreaseTextSize() {
    setTextScale(textScale - textScaleStep);
  }

  void _updateTextSizeLabel() {
    if (textScale < 1.25) {
      textSize = 'Small (18)';
    } else if (textScale < 1.5) {
      textSize = 'Large (20)';
    } else {
      textSize = 'XL (24)';
    }
  }

  void setLanguage(String value) {
    if (value != 'English' && value != 'Arabic') return;
    language = value;
    AppLanguage.setLanguage(value == 'Arabic' ? 'ar' : 'en');
    notifyListeners();
  }

  void _syncLanguageFromLocale() {
    final nextLanguage = AppLanguage.locale.value.languageCode == 'ar'
        ? 'Arabic'
        : 'English';
    if (nextLanguage == language) return;
    language = nextLanguage;
    notifyListeners();
  }

  @override
  void dispose() {
    AppLanguage.locale.removeListener(_syncLanguageFromLocale);
    super.dispose();
  }

  void setVoiceCommands(bool value) {
    voiceCommands = value;
    _prefs?.setBool('voiceCommands', value);
    notifyListeners();
  }

  void setHighContrast(bool value) {
    highContrast = value;
    _prefs?.setBool('highContrast', value);
    notifyListeners();
  }

  void setLargeButtons(bool value) {
    largeButtons = value;
    _prefs?.setBool('largeButtons', value);
    notifyListeners();
  }

  void setLiveLocation(bool value) {
    liveLocation = value;
    _prefs?.setBool('liveLocation', value);
    notifyListeners();
  }

  void setLiveSafetyAlerts(bool value) {
    liveSafetyAlerts = value;
    _prefs?.setBool('liveSafetyAlerts', value);
    notifyListeners();
  }
}
