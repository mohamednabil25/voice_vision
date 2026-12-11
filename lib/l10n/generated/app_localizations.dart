import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @message001.
  ///
  /// In en, this message translates to:
  /// **'No banknotes detected yet'**
  String get message001;

  /// No description provided for @message002.
  ///
  /// In en, this message translates to:
  /// **'{amount} EGP x {count}'**
  String message002(String amount, String count);

  /// No description provided for @message003.
  ///
  /// In en, this message translates to:
  /// **'{amount} EGP'**
  String message003(String amount);

  /// No description provided for @message004.
  ///
  /// In en, this message translates to:
  /// **'No arrangement detected'**
  String get message004;

  /// No description provided for @message005.
  ///
  /// In en, this message translates to:
  /// **'One banknote detected'**
  String get message005;

  /// No description provided for @message006.
  ///
  /// In en, this message translates to:
  /// **'Right to left'**
  String get message006;

  /// No description provided for @message007.
  ///
  /// In en, this message translates to:
  /// **'Top to bottom'**
  String get message007;

  /// No description provided for @message008.
  ///
  /// In en, this message translates to:
  /// **'center'**
  String get message008;

  /// No description provided for @message009.
  ///
  /// In en, this message translates to:
  /// **'right'**
  String get message009;

  /// No description provided for @message010.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get message010;

  /// No description provided for @message011.
  ///
  /// In en, this message translates to:
  /// **'rightmost'**
  String get message011;

  /// No description provided for @message012.
  ///
  /// In en, this message translates to:
  /// **'leftmost'**
  String get message012;

  /// No description provided for @message013.
  ///
  /// In en, this message translates to:
  /// **'second from right'**
  String get message013;

  /// No description provided for @message014.
  ///
  /// In en, this message translates to:
  /// **'second from left'**
  String get message014;

  /// No description provided for @message015.
  ///
  /// In en, this message translates to:
  /// **'{index}th from right'**
  String message015(String index);

  /// No description provided for @message016.
  ///
  /// In en, this message translates to:
  /// **'top'**
  String get message016;

  /// No description provided for @message017.
  ///
  /// In en, this message translates to:
  /// **'bottom'**
  String get message017;

  /// No description provided for @message018.
  ///
  /// In en, this message translates to:
  /// **'middle'**
  String get message018;

  /// No description provided for @message019.
  ///
  /// In en, this message translates to:
  /// **'topmost'**
  String get message019;

  /// No description provided for @message020.
  ///
  /// In en, this message translates to:
  /// **'bottommost'**
  String get message020;

  /// No description provided for @message021.
  ///
  /// In en, this message translates to:
  /// **'second from top'**
  String get message021;

  /// No description provided for @message022.
  ///
  /// In en, this message translates to:
  /// **'second from bottom'**
  String get message022;

  /// No description provided for @message023.
  ///
  /// In en, this message translates to:
  /// **'{index}th from top'**
  String message023(String index);

  /// No description provided for @message024.
  ///
  /// In en, this message translates to:
  /// **'No banknotes detected'**
  String get message024;

  /// No description provided for @message025.
  ///
  /// In en, this message translates to:
  /// **'{amount} EGP ({position})'**
  String message025(String amount, String position);

  /// No description provided for @message026.
  ///
  /// In en, this message translates to:
  /// **'{amount} Egyptian pounds at {position}'**
  String message026(String amount, String position);

  /// No description provided for @message027.
  ///
  /// In en, this message translates to:
  /// **'The total is {total} Egyptian pounds. '**
  String message027(String total);

  /// No description provided for @message028.
  ///
  /// In en, this message translates to:
  /// **'The banknotes are arranged {arrangement}. '**
  String message028(String arrangement);

  /// No description provided for @message029.
  ///
  /// In en, this message translates to:
  /// **'Currency Page'**
  String get message029;

  /// No description provided for @message030.
  ///
  /// In en, this message translates to:
  /// **'Currency Reader Active'**
  String get message030;

  /// No description provided for @message031.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get message031;

  /// No description provided for @message032.
  ///
  /// In en, this message translates to:
  /// **'Currency Vision - Recognition'**
  String get message032;

  /// No description provided for @message033.
  ///
  /// In en, this message translates to:
  /// **'Waiting for banknotes...'**
  String get message033;

  /// No description provided for @message034.
  ///
  /// In en, this message translates to:
  /// **'{count} banknotes detected'**
  String message034(String count);

  /// No description provided for @message035.
  ///
  /// In en, this message translates to:
  /// **'Waiting for Detection'**
  String get message035;

  /// No description provided for @message036.
  ///
  /// In en, this message translates to:
  /// **'{confidence}% Average Confidence'**
  String message036(String confidence);

  /// No description provided for @message037.
  ///
  /// In en, this message translates to:
  /// **'TOTAL DETECTED VALUE'**
  String get message037;

  /// No description provided for @message038.
  ///
  /// In en, this message translates to:
  /// **'-- EGP'**
  String get message038;

  /// No description provided for @message039.
  ///
  /// In en, this message translates to:
  /// **'{total} EGP'**
  String message039(String total);

  /// No description provided for @message040.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Pounds'**
  String get message040;

  /// No description provided for @message041.
  ///
  /// In en, this message translates to:
  /// **'DETECTED CURRENCIES'**
  String get message041;

  /// No description provided for @message042.
  ///
  /// In en, this message translates to:
  /// **'BANKNOTE ARRANGEMENT'**
  String get message042;

  /// No description provided for @message043.
  ///
  /// In en, this message translates to:
  /// **'Read Currency Aloud'**
  String get message043;

  /// No description provided for @message044.
  ///
  /// In en, this message translates to:
  /// **'Scan Another Banknote'**
  String get message044;

  /// No description provided for @message045.
  ///
  /// In en, this message translates to:
  /// **'Clear Detection Results'**
  String get message045;

  /// No description provided for @message046.
  ///
  /// In en, this message translates to:
  /// **'CURRENCY READER'**
  String get message046;

  /// No description provided for @message047.
  ///
  /// In en, this message translates to:
  /// **'Place banknotes clearly in front of the camera'**
  String get message047;

  /// No description provided for @message048.
  ///
  /// In en, this message translates to:
  /// **'Emergency Services'**
  String get message048;

  /// No description provided for @message049.
  ///
  /// In en, this message translates to:
  /// **'Face Recognition'**
  String get message049;

  /// No description provided for @message050.
  ///
  /// In en, this message translates to:
  /// **'Face Recognition'**
  String get message050;

  /// No description provided for @message051.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get message051;

  /// No description provided for @message052.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get message052;

  /// No description provided for @message053.
  ///
  /// In en, this message translates to:
  /// **'Switch to Arabic'**
  String get message053;

  /// No description provided for @message054.
  ///
  /// In en, this message translates to:
  /// **'Explore Features'**
  String get message054;

  /// No description provided for @message055.
  ///
  /// In en, this message translates to:
  /// **'Tap or speak mode'**
  String get message055;

  /// No description provided for @message056.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get message056;

  /// No description provided for @message057.
  ///
  /// In en, this message translates to:
  /// **'Identify banknotes instantly'**
  String get message057;

  /// No description provided for @message058.
  ///
  /// In en, this message translates to:
  /// **'Objects'**
  String get message058;

  /// No description provided for @message059.
  ///
  /// In en, this message translates to:
  /// **'Spatial real-world scan'**
  String get message059;

  /// No description provided for @message060.
  ///
  /// In en, this message translates to:
  /// **'Reading text'**
  String get message060;

  /// No description provided for @message061.
  ///
  /// In en, this message translates to:
  /// **'Reading text from images'**
  String get message061;

  /// No description provided for @message062.
  ///
  /// In en, this message translates to:
  /// **'Identify faces in images'**
  String get message062;

  /// No description provided for @message063.
  ///
  /// In en, this message translates to:
  /// **'Emergency & Safety'**
  String get message063;

  /// No description provided for @message064.
  ///
  /// In en, this message translates to:
  /// **'Contact caregiver\ncheck safe zone'**
  String get message064;

  /// No description provided for @message065.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get message065;

  /// No description provided for @message066.
  ///
  /// In en, this message translates to:
  /// **'Hello, Mohamed!'**
  String get message066;

  /// No description provided for @message067.
  ///
  /// In en, this message translates to:
  /// **'How can I help you today?'**
  String get message067;

  /// No description provided for @message068.
  ///
  /// In en, this message translates to:
  /// **'Listening ready • Say \"Hey Vision\"'**
  String get message068;

  /// No description provided for @message069.
  ///
  /// In en, this message translates to:
  /// **'No camera found'**
  String get message069;

  /// No description provided for @message070.
  ///
  /// In en, this message translates to:
  /// **'Object Detect'**
  String get message070;

  /// No description provided for @message071.
  ///
  /// In en, this message translates to:
  /// **'NEAREST OBJECTS'**
  String get message071;

  /// No description provided for @message072.
  ///
  /// In en, this message translates to:
  /// **'Coffee mug on table'**
  String get message072;

  /// No description provided for @message073.
  ///
  /// In en, this message translates to:
  /// **'Ceramic coffee mug standing upright on a wooden table, about 80 cm in front of you.'**
  String get message073;

  /// No description provided for @message074.
  ///
  /// In en, this message translates to:
  /// **'Other Items in Room'**
  String get message074;

  /// No description provided for @message075.
  ///
  /// In en, this message translates to:
  /// **'2 Detected'**
  String get message075;

  /// No description provided for @message076.
  ///
  /// In en, this message translates to:
  /// **'Ergonomic Swivel Chair'**
  String get message076;

  /// No description provided for @message077.
  ///
  /// In en, this message translates to:
  /// **'Left side'**
  String get message077;

  /// No description provided for @message078.
  ///
  /// In en, this message translates to:
  /// **'Open Hallway Doorway'**
  String get message078;

  /// No description provided for @message079.
  ///
  /// In en, this message translates to:
  /// **'Path clear'**
  String get message079;

  /// No description provided for @message080.
  ///
  /// In en, this message translates to:
  /// **'Read Full Scene'**
  String get message080;

  /// No description provided for @message081.
  ///
  /// In en, this message translates to:
  /// **'VOICE VISION HELPER'**
  String get message081;

  /// No description provided for @message082.
  ///
  /// In en, this message translates to:
  /// **'Ask anytime: \"What is in front of me?\"'**
  String get message082;

  /// No description provided for @message083.
  ///
  /// In en, this message translates to:
  /// **'Personal Details'**
  String get message083;

  /// No description provided for @message084.
  ///
  /// In en, this message translates to:
  /// **'FULL NAME'**
  String get message084;

  /// No description provided for @message085.
  ///
  /// In en, this message translates to:
  /// **'EMAIL ADDRESS'**
  String get message085;

  /// No description provided for @message086.
  ///
  /// In en, this message translates to:
  /// **'PHONE'**
  String get message086;

  /// No description provided for @message087.
  ///
  /// In en, this message translates to:
  /// **'Primary Caregiver Linked'**
  String get message087;

  /// No description provided for @message088.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get message088;

  /// No description provided for @message089.
  ///
  /// In en, this message translates to:
  /// **'Active & Connected - Receives SOS alerts'**
  String get message089;

  /// No description provided for @message090.
  ///
  /// In en, this message translates to:
  /// **'Call Sarah Now'**
  String get message090;

  /// No description provided for @message091.
  ///
  /// In en, this message translates to:
  /// **'Caregiver Permissions'**
  String get message091;

  /// No description provided for @message092.
  ///
  /// In en, this message translates to:
  /// **'Save Profile Changes'**
  String get message092;

  /// No description provided for @message093.
  ///
  /// In en, this message translates to:
  /// **'Log Out of Voice Vision'**
  String get message093;

  /// No description provided for @message094.
  ///
  /// In en, this message translates to:
  /// **'Tap card to voice edit'**
  String get message094;

  /// No description provided for @message095.
  ///
  /// In en, this message translates to:
  /// **'Reading Text'**
  String get message095;

  /// No description provided for @message096.
  ///
  /// In en, this message translates to:
  /// **'Reading text'**
  String get message096;

  /// No description provided for @message097.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get message097;

  /// No description provided for @message098.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Voice Vision'**
  String get message098;

  /// No description provided for @message099.
  ///
  /// In en, this message translates to:
  /// **'Choose how you want to use the app'**
  String get message099;

  /// No description provided for @message100.
  ///
  /// In en, this message translates to:
  /// **'Blind'**
  String get message100;

  /// No description provided for @message101.
  ///
  /// In en, this message translates to:
  /// **'Tools to help you navigate and request assistance'**
  String get message101;

  /// No description provided for @message102.
  ///
  /// In en, this message translates to:
  /// **'Follow the condition of someone you care about and stay in touch'**
  String get message102;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
