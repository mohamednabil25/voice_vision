// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get message001 => 'لم يتم اكتشاف أوراق نقدية بعد';

  @override
  String message002(String amount, String count) {
    return '$amount جنيه × $count';
  }

  @override
  String message003(String amount) {
    return '$amount جنيه';
  }

  @override
  String get message004 => 'لم يتم تحديد ترتيب الأوراق';

  @override
  String get message005 => 'تم اكتشاف ورقة نقدية واحدة';

  @override
  String get message006 => 'من اليمين إلى اليسار';

  @override
  String get message007 => 'من الأعلى إلى الأسفل';

  @override
  String get message008 => 'الوسط';

  @override
  String get message009 => 'اليمين';

  @override
  String get message010 => 'اليسار';

  @override
  String get message011 => 'الأقصى يمينًا';

  @override
  String get message012 => 'الأقصى يسارًا';

  @override
  String get message013 => 'الثاني من اليمين';

  @override
  String get message014 => 'الثاني من اليسار';

  @override
  String message015(String index) {
    return 'رقم $index من اليمين';
  }

  @override
  String get message016 => 'الأعلى';

  @override
  String get message017 => 'الأسفل';

  @override
  String get message018 => 'الوسط';

  @override
  String get message019 => 'الأعلى';

  @override
  String get message020 => 'الأسفل';

  @override
  String get message021 => 'الثاني من الأعلى';

  @override
  String get message022 => 'الثاني من الأسفل';

  @override
  String message023(String index) {
    return 'رقم $index من الأعلى';
  }

  @override
  String get message024 => 'لم يتم اكتشاف أوراق نقدية';

  @override
  String message025(String amount, String position) {
    return '$amount جنيه ($position)';
  }

  @override
  String message026(String amount, String position) {
    return '$amount جنيه مصري في جهة $position';
  }

  @override
  String message027(String total) {
    return 'الإجمالي $total جنيه مصري. ';
  }

  @override
  String message028(String arrangement) {
    return 'ترتيب الأوراق $arrangement. ';
  }

  @override
  String get message029 => 'العملات';

  @override
  String get message030 => 'قارئ العملات نشط';

  @override
  String get message031 => 'مباشر';

  @override
  String get message032 => 'فويس فيجن • التعرّف على العملات';

  @override
  String get message033 => 'بانتظار الأوراق النقدية...';

  @override
  String message034(String count) {
    return 'تم اكتشاف $count أوراق نقدية';
  }

  @override
  String get message035 => 'بانتظار الاكتشاف';

  @override
  String message036(String confidence) {
    return 'متوسط الدقة $confidence٪';
  }

  @override
  String get message037 => 'إجمالي القيمة المكتشفة';

  @override
  String get message038 => '-- جنيه';

  @override
  String message039(String total) {
    return '$total جنيه';
  }

  @override
  String get message040 => 'جنيه مصري';

  @override
  String get message041 => 'العملات المكتشفة';

  @override
  String get message042 => 'ترتيب الأوراق النقدية';

  @override
  String get message043 => 'اقرأ نتيجة العملات بصوت مرتفع';

  @override
  String get message044 => 'امسح ورقة نقدية أخرى';

  @override
  String get message045 => 'مسح نتائج الاكتشاف';

  @override
  String get message046 => 'قارئ العملات';

  @override
  String get message047 => 'ضع الأوراق النقدية بوضوح أمام الكاميرا';

  @override
  String get message048 => 'خدمات الطوارئ';

  @override
  String get message049 => 'التعرّف على الوجوه';

  @override
  String get message050 => 'صفحة التعرّف على الوجوه';

  @override
  String get message051 => 'الإعدادات';

  @override
  String get message052 => 'الملف الشخصي';

  @override
  String get message053 => 'التبديل إلى الإنجليزية';

  @override
  String get message054 => 'استكشف الميزات';

  @override
  String get message055 => 'اضغط أو استخدم الأوامر الصوتية';

  @override
  String get message056 => 'العملات';

  @override
  String get message057 => 'تعرّف على الأوراق النقدية فورًا';

  @override
  String get message058 => 'الأجسام';

  @override
  String get message059 => 'استكشف ما حولك في الواقع';

  @override
  String get message060 => 'قراءة النصوص';

  @override
  String get message061 => 'اقرأ النصوص من الصور';

  @override
  String get message062 => 'تعرّف على الوجوه في الصور';

  @override
  String get message063 => 'الطوارئ والسلامة';

  @override
  String get message064 => 'تواصل مع مقدّم الرعاية\nتحقق من منطقة الأمان';

  @override
  String get message065 => 'الرئيسية';

  @override
  String get message066 => 'مرحبًا، محمد!';

  @override
  String get message067 => 'كيف يمكنني مساعدتك اليوم؟';

  @override
  String get message068 => 'جاهز للاستماع • قل \"مرحبًا فيجن\"';

  @override
  String get message069 => 'لم يتم العثور على كاميرا';

  @override
  String get message070 => 'التعرّف على الأجسام';

  @override
  String get message071 => 'أقرب الأجسام';

  @override
  String get message072 => 'كوب قهوة على الطاولة';

  @override
  String get message073 =>
      'كوب قهوة من السيراميك قائم على طاولة خشبية، يبعد نحو ٨٠ سم أمامك.';

  @override
  String get message074 => 'أغراض أخرى في الغرفة';

  @override
  String get message075 => 'تم اكتشاف ٢';

  @override
  String get message076 => 'كرسي دوّار مريح';

  @override
  String get message077 => '• على اليسار';

  @override
  String get message078 => 'مدخل الممر مفتوح';

  @override
  String get message079 => '• الطريق خالٍ';

  @override
  String get message080 => 'اقرأ وصف المشهد كاملًا';

  @override
  String get message081 => 'مساعد فويس فيجن';

  @override
  String get message082 => 'اسأل في أي وقت: \"ما الذي أمامي؟\"';

  @override
  String get message083 => 'البيانات الشخصية';

  @override
  String get message084 => 'الاسم الكامل';

  @override
  String get message085 => 'البريد الإلكتروني';

  @override
  String get message086 => 'الهاتف';

  @override
  String get message087 => 'مقدّم الرعاية الأساسي';

  @override
  String get message088 => 'مقدّم الرعاية';

  @override
  String get message089 => 'متصل ونشط - يستقبل تنبيهات الطوارئ';

  @override
  String get message090 => 'اتصل بسارة الآن';

  @override
  String get message091 => 'صلاحيات مقدّم الرعاية';

  @override
  String get message092 => 'حفظ التغييرات';

  @override
  String get message093 => 'تسجيل الخروج من فويس فيجن';

  @override
  String get message094 => 'اضغط على البطاقة للتعديل صوتيًا';

  @override
  String get message095 => 'قراءة النصوص';

  @override
  String get message096 => 'صفحة قراءة النصوص';

  @override
  String get message097 => 'English';

  @override
  String get message098 => 'مرحبًا بك في فويس فيجن';

  @override
  String get message099 => 'اختر طريقة استخدامك للتطبيق';

  @override
  String get message100 => 'كفيف';

  @override
  String get message101 => 'أدوات تساعدك على التنقل وطلب المساعدة';

  @override
  String get message102 => 'تابع حالة من تهتم به وابقَ على تواصل معه';

  @override
  String get authWelcomeBack => 'مرحبًا بعودتك!';

  @override
  String get authSignInDescription => 'سجّل الدخول للوصول إلى حسابك.';

  @override
  String get authEmailAddress => 'البريد الإلكتروني';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authForgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get authContinueRoleTest => 'تسجيل دخول';

  @override
  String get authChooseTestRole => 'اختر دورًا للاختبار المؤقت';

  @override
  String get authNoAccount => 'ليس لديك حساب؟';

  @override
  String get authRegister => 'إنشاء حساب';

  @override
  String get authUserRole => 'مستخدم';

  @override
  String get authCaregiverRole => 'مقدّم رعاية';

  @override
  String get authAdminRole => 'مسؤول النظام';

  @override
  String get authCreateAccount => 'إنشاء حساب';

  @override
  String get authCreateAccountDescription => 'أنشئ حسابك للبدء.';

  @override
  String get authFullName => 'الاسم الكامل';

  @override
  String get authEmailHint => 'name@example.com';

  @override
  String get authCreatePasswordHint => 'أنشئ كلمة مرور آمنة';

  @override
  String get authConfirmPassword => 'تأكيد كلمة المرور';

  @override
  String get authReenterPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get authPreferredLanguage => 'اللغة المفضلة';

  @override
  String get authAccountRole => 'نوع الحساب';

  @override
  String get authEnglishUs => 'الإنجليزية (الولايات المتحدة)';

  @override
  String get authArabic => 'العربية';

  @override
  String get authPasswordMinLength => 'يجب ألا تقل كلمة المرور عن 8 أحرف.';

  @override
  String get authPasswordRequirements =>
      'يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل، وأحرف كبيرة وصغيرة، ورقمًا، ورمزًا خاصًا.';

  @override
  String get authPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get authEnterName => 'يرجى إدخال اسمك.';

  @override
  String get authInvalidEmail => 'أدخل بريدًا إلكترونيًا صالحًا.';

  @override
  String get authRegistrationPendingButton => 'التسجيل غير متاح حاليًا';

  @override
  String get authRegistrationPendingMessage =>
      'سيُتاح التسجيل بعد ربط التطبيق بالخادم الجديد.';

  @override
  String get authAlreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get authMin8Chars => '8 أحرف على الأقل';

  @override
  String get authLogin => 'تسجيل الدخول';

  @override
  String get authTagline => 'رعاية وأمان وراحة بال.';

  @override
  String get authAppName => 'فويس فيجن';

  @override
  String get authResetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get authResetPasswordDescription =>
      'أدخل بريدك الإلكتروني لإعادة تعيين كلمة المرور.';

  @override
  String get authSendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get authPasswordResetPendingMessage =>
      'ستتاح إعادة تعيين كلمة المرور بعد ربط الخلفية الجديدة.';
}
