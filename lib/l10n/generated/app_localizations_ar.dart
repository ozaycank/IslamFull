// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'IslamFull';

  @override
  String get splashLoading => 'جارٍ تحميل التطبيق...';

  @override
  String get generalError => 'حدث خطأ غير متوقع. يُرجى المحاولة مرة أخرى.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navPrayer => 'الصلاة';

  @override
  String get navQuran => 'القرآن الكريم';

  @override
  String get navActivity => 'عباداتي';

  @override
  String get prayerTitle => 'مواقيت الصلاة';

  @override
  String get quranTitle => 'القرآن الكريم';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get emptyStateDefaultTitle => 'لا يوجد محتوى';

  @override
  String get emptyStateDefaultDesc => 'هذا القسم قيد التطوير حاليًا.';

  @override
  String get errorStateDefaultTitle => 'حدث خطأ';

  @override
  String get retryButton => 'إعادة المحاولة';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get prayerNextPrayer => 'الصلاة القادمة';

  @override
  String get prayerRemainingTime => 'الوقت المتبقي';

  @override
  String get prayerRefreshButton => 'تحديث المواقيت';

  @override
  String get locationTitle => 'إعدادات الموقع';

  @override
  String get refreshLocation => 'تحديث الموقع';

  @override
  String get locationUnavailable => 'الموقع غير متاح';

  @override
  String get timezoneLabel => 'المنطقة الزمنية';

  @override
  String get coordinatesLabel => 'الإحداثيات';

  @override
  String get prayerCalculationTitle => 'طرق الحساب';

  @override
  String get calculationMethodLabel => 'طريقة الحساب';

  @override
  String get asrConventionLabel => 'قاعدة حساب العصر';

  @override
  String get highLatitudeStrategyLabel => 'قاعدة خطوط العرض المرتفعة';

  @override
  String get settingsSaveFailed => 'حدث خطأ أثناء حفظ الإعدادات.';

  @override
  String get angleBasedLabel => 'حسب الزاوية';

  @override
  String get oneSeventhLabel => 'سُبع الليل';

  @override
  String get nightMiddleLabel => 'منتصف الليل';

  @override
  String get noneLabel => 'لا شيء';

  @override
  String get qiblaTitle => 'اتجاه القبلة';

  @override
  String get qiblaDirection => 'الاتجاه';

  @override
  String get qiblaLocation => 'الموقع';

  @override
  String get qiblaUnavailable =>
      'تعذر حساب اتجاه القبلة. يُرجى التأكد من إعداد موقعك.';

  @override
  String get qiblaCalculationError => 'حدث خطأ أثناء حساب اتجاه القبلة.';

  @override
  String get dirNorth => 'شم';

  @override
  String get dirNorthEast => 'شم/شر';

  @override
  String get dirEast => 'شر';

  @override
  String get dirSouthEast => 'جن/شر';

  @override
  String get dirSouth => 'جن';

  @override
  String get dirSouthWest => 'جن/غر';

  @override
  String get dirWest => 'غر';

  @override
  String get dirNorthWest => 'شم/غر';

  @override
  String get qiblaDisclaimer =>
      'تُحسب هذه الزاوية من موقعك بالنسبة إلى الشمال الجغرافي. يمكنك الاستعانة بالبوصلة أدناه على الهواتف المدعومة.';

  @override
  String get qiblaCompassUsageTip =>
      'أمسك الهاتف أفقيًا ووجّه حافته العليا نحو السهم. قد تؤثر المجالات المغناطيسية ومعايرة البوصلة في النتيجة.';

  @override
  String get qiblaUndefinedAtKaaba =>
      'أنت عند الكعبة المشرفة؛ لا يمكن تحديد اتجاه القبلة من هذا الموضع.';

  @override
  String get qiblaCompass => 'بوصلة القبلة';

  @override
  String get qiblaHeading => 'اتجاه الجهاز';

  @override
  String get qiblaRelativeAngle => 'الزاوية النسبية';

  @override
  String turnLeft(String degrees) {
    return 'استدر $degrees° إلى اليسار';
  }

  @override
  String turnRight(String degrees) {
    return 'استدر $degrees° إلى اليمين';
  }

  @override
  String get qiblaAligned => 'أنت متجه نحو القبلة';

  @override
  String get compassSensorUnavailable => 'لا يحتوي جهازك على مستشعر بوصلة.';

  @override
  String get compassUnsupportedPlatform => 'البوصلة غير مدعومة على هذه المنصة.';

  @override
  String get compassError => 'تعذر قراءة مستشعر البوصلة.';

  @override
  String get languageLabel => 'لغة التطبيق';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageArabic => 'العربية';

  @override
  String get themeTitle => 'المظهر';

  @override
  String get themeSystem => 'حسب إعداد النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get methodMWL => 'رابطة العالم الإسلامي';

  @override
  String get methodISNA => 'الجمعية الإسلامية لأمريكا الشمالية';

  @override
  String get methodEgypt => 'الهيئة المصرية العامة للمساحة';

  @override
  String get methodMakkah => 'جامعة أم القرى، مكة المكرمة';

  @override
  String get methodKarachi => 'جامعة العلوم الإسلامية، كراتشي';

  @override
  String get methodTurkey => 'طريقة رئاسة الشؤون الدينية التركية';

  @override
  String get asrSingleShadowLabel => 'طول ظل واحد';

  @override
  String get asrDoubleShadowLabel => 'طولا ظل';

  @override
  String get hijriMuharram => 'محرّم';

  @override
  String get hijriSafar => 'صفر';

  @override
  String get hijriRabiAlAwwal => 'ربيع الأول';

  @override
  String get hijriRabiAlThani => 'ربيع الآخر';

  @override
  String get hijriJumadaAlAwwal => 'جمادى الأولى';

  @override
  String get hijriJumadaAlThani => 'جمادى الآخرة';

  @override
  String get hijriRajab => 'رجب';

  @override
  String get hijriShaaban => 'شعبان';

  @override
  String get hijriRamadan => 'رمضان';

  @override
  String get hijriShawwal => 'شوّال';

  @override
  String get hijriDhuAlQiDah => 'ذو القعدة';

  @override
  String get hijriDhuAlHijjah => 'ذو الحجة';

  @override
  String get quranSearchHint => 'ابحث عن سورة';

  @override
  String get quranNoSurahFound => 'لم يُعثر على سورة.';

  @override
  String get quranMeccan => 'مكية';

  @override
  String get quranMedinan => 'مدنية';

  @override
  String quranAyahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آية',
      many: '$count آية',
      few: '$count آيات',
      two: 'آيتان',
      one: 'آية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get quranContinueReading => 'متابعة القراءة';

  @override
  String get quranAyah => 'آية';

  @override
  String get quranBookmarks => 'العلامات المرجعية';

  @override
  String get quranBookmarkAdd => 'إضافة علامة مرجعية';

  @override
  String get quranBookmarkRemove => 'إزالة العلامة المرجعية';

  @override
  String get quranNoBookmarksYet => 'لا توجد علامات مرجعية بعد.';

  @override
  String get quranReaderSettings => 'إعدادات القارئ';

  @override
  String get quranTextSize => 'حجم النص';

  @override
  String get quranResetDefault => 'استعادة الإعدادات الافتراضية';

  @override
  String get quranShowTranslation => 'إظهار الترجمة';

  @override
  String get quranTranslationUnavailable => 'الترجمة غير متاحة.';

  @override
  String get homeDailyOverview => 'ملخص اليوم';

  @override
  String homeRemaining(String duration) {
    return 'تبقّى $duration';
  }

  @override
  String homeSavedAyahs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آية محفوظة',
      many: '$count آية محفوظة',
      few: '$count آيات محفوظة',
      two: 'آيتان محفوظتان',
      one: 'آية واحدة محفوظة',
      zero: 'لا توجد آيات محفوظة',
    );
    return '$_temp0';
  }

  @override
  String get homeQibla => 'القبلة';

  @override
  String get homeLocationUnavailable => 'الموقع غير متاح';

  @override
  String get descDiyarTurk =>
      'طريقة رئاسة الشؤون الدينية التركية لمواقيت الصلاة والاحتياط.';

  @override
  String get descMwl => 'الطريقة القياسية الشائعة في أوروبا وآسيا.';

  @override
  String get descIsna => 'الطريقة القياسية لأمريكا الشمالية.';

  @override
  String get descEgypt => 'الطريقة القياسية في أفريقيا والشرق الأوسط.';

  @override
  String get descMakkah => 'الطريقة القياسية في شبه الجزيرة العربية.';

  @override
  String get activityTitle => 'عباداتي';

  @override
  String get activityToday => 'عبادات اليوم';

  @override
  String get activityPrayers => 'الصلوات';

  @override
  String get activityCompleted => 'مكتمل';

  @override
  String get activityQuranReading => 'قراءة القرآن';

  @override
  String get activityNotRecorded => 'غير مسجل';

  @override
  String get activityHistory => 'السجل';

  @override
  String get activityStatistics => 'الإحصاءات';

  @override
  String statsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 يوم',
    );
    return '$_temp0';
  }

  @override
  String get dailyVerseTitle => 'آية اليوم';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsEnabled => 'السماح بالإشعارات';

  @override
  String get prayerReminders => 'تذكير الصلاة';

  @override
  String prayerNotificationApproaching(String prayerName, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'تبقّت $minutes دقيقة على صلاة $prayerName.',
      many: 'تبقّت $minutes دقيقة على صلاة $prayerName.',
      few: 'تبقّت $minutes دقائق على صلاة $prayerName.',
      two: 'تبقّت دقيقتان على صلاة $prayerName.',
      one: 'تبقّت دقيقة واحدة على صلاة $prayerName.',
    );
    return '$_temp0';
  }

  @override
  String get dailyVerseEnabled => 'آية قرآنية يومية';

  @override
  String get notificationPermissionDeniedMessage =>
      'رُفض إذن الإشعارات. يُرجى السماح به من إعدادات الجهاز.';

  @override
  String get activityMotivation => 'اليوم فرصة طيبة لطمأنينة قلبك.';

  @override
  String get activityHistoryEmptyDesc =>
      'ستتحول هذه الصفحة إلى خريطة لرحلتك الروحية كلما سجّلت عباداتك.';

  @override
  String get homeShahadaArabic =>
      'أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا ٱللَّٰهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ ٱللَّٰهِ';

  @override
  String get homeShahadaTransliteration =>
      'Ashhadu an lā ilāha illā Allāh wa-ashhadu anna Muḥammadan rasūlu Allāh.';

  @override
  String get navMenu => 'القائمة';

  @override
  String get menuSettingsGroup => 'إعدادات التطبيق';

  @override
  String get menuPersonalizationGroup => 'التخصيص';

  @override
  String get menuToolsGroup => 'الأدوات والمعلومات';

  @override
  String get menuAppGroup => 'التطبيق';

  @override
  String get menuAbout => 'حول التطبيق';

  @override
  String get menuPrivacy => 'الخصوصية والمعلومات القانونية';

  @override
  String get zakatTitle => 'حساب الزكاة';

  @override
  String get zakatGoldPriceLabel => 'السعر الحالي لغرام ذهب واحد (ليرة تركية)';

  @override
  String get zakatAssetsGroup => 'أموالك (الخاضعة للنصاب)';

  @override
  String get zakatCashLabel => 'النقد والأرصدة البنكية (ليرة تركية)';

  @override
  String get zakatGoldGramsLabel => 'الذهب المملوك (بالغرام)';

  @override
  String get zakatTradeGoodsLabel => 'عروض التجارة (ليرة تركية)';

  @override
  String get zakatReceivablesLabel =>
      'الديون المستحقة لك الخاضعة للزكاة (ليرة تركية)';

  @override
  String get zakatDebtsGroup => 'المبالغ المستقطعة';

  @override
  String get zakatDebtsLabel =>
      'الديون والحاجات الأساسية المستحقة خلال سنة الزكاة (ليرة تركية)';

  @override
  String get zakatCalculateButton => 'احسب الزكاة';

  @override
  String get zakatResultTitle => 'نتيجة الحساب';

  @override
  String get zakatTotalWealth => 'إجمالي المال الصافي:';

  @override
  String get zakatNisabAmount => 'حد النصاب (80.18 غرامًا):';

  @override
  String get zakatRequiredAmount => 'الزكاة التقديرية المستحقة:';

  @override
  String get zakatNotRequired =>
      'بحسب القيم المُدخلة، فإن صافي المال الخاضع للزكاة حاليًا أقل من النصاب.';

  @override
  String get zakatDiyanetNote =>
      'تستند هذه الحاسبة إلى معيار النصاب البالغ 80.18 غرامًا من الذهب وإلى الإرشادات العامة للزكاة لدى رئاسة الشؤون الدينية التركية. لا تُدرج ممتلكات الاستعمال الأساسي، مثل مسكنك وسيارتك الشخصية، ضمن الأموال الخاضعة للزكاة. وقد تختلف الأحكام التفصيلية بحسب الظروف الشخصية والمذاهب الفقهية.';

  @override
  String get zakatLunarYearTitle => 'شرط مرور الحول الهجري';

  @override
  String get zakatLunarYearConfirmed => 'اكتمل حول قمري للزكاة';

  @override
  String get zakatLunarYearDesc =>
      'اختر هذا الخيار فقط إذا مضى حول قمري منذ بلوغ أموالك الخاضعة للزكاة النصاب، وكانت ما تزال عند النصاب أو فوقه. ووفق التوجيه الحالي لرئاسة الشؤون الدينية التركية، يمكن ضم الدخل المكتسب خلال حول الزكاة إلى المدخرات الخاضعة للزكاة القائمة.';

  @override
  String get zakatLunarYearNotConfirmed =>
      'يبلغ صافي مالك الخاضع للزكاة النصاب التقديري، لكن لم يُتحقق من شرط مرور الحول القمري؛ لذا لن تحسب الأداة مبلغ زكاة تقديريًا مستحقًا.';

  @override
  String get zakatReceivablesHelp =>
      'أدخل المبالغ المستحقة لك التي يقر بها المدين أو تثبت بدليل قاطع، والتي ينبغي احتسابها في زكاتك. لا تُعامل الديون المشكوك في تحصيلها أو الميؤوس منها بالطريقة نفسها.';

  @override
  String get zakatDebtsHelp =>
      'أدخل احتياجاتك الأساسية الفعلية والديون الواجبة السداد خلال سنة الزكاة. لا تخصم كامل الرصيد المتبقي لدين طويل الأجل لمجرد وجوده.';

  @override
  String get zakatEstimateNote =>
      'هذه النتيجة وسيلة مساعدة للحساب وليست فتوى خاصة بحالتك. قد تستلزم المستحقات والديون والأموال المكتسبة خلال السنة وغيرها من الظروف الخاصة دراسة أكثر تفصيلًا.';

  @override
  String get zakatGoldPriceRequired => 'أدخل السعر الحالي لغرام الذهب.';

  @override
  String get zakatGoldPricePositive => 'أدخل سعرًا لغرام الذهب أكبر من الصفر.';

  @override
  String get hajjTitle => 'الحج والعمرة';

  @override
  String get hajjDiyanetInfo =>
      'للتسجيلات الرسمية للحج والعمرة في تركيا وإعلانات التنظيم والمعلومات الإدارية الحديثة، يمكنك زيارة الموقع الرسمي للمديرية العامة للحج والعمرة التابعة لرئاسة الشؤون الدينية التركية.';

  @override
  String get hajjOfficialLinkButton => 'افتح صفحة الحج والعمرة الرسمية';

  @override
  String get aboutAppDescription =>
      'IslamFull مساعد إسلامي للحياة اليومية يركز على الخصوصية والبيانات المحلية، صُمم لمتابعة عباداتك اليومية وقراءة القرآن وتحقيق أهدافك الروحية.';

  @override
  String get aboutVersion => 'الإصدار';

  @override
  String get aboutCopyright => '© 2026 IslamFull. جميع الحقوق محفوظة.';

  @override
  String get privacyIntroTitle => 'نظرة عامة على الخصوصية';

  @override
  String get privacyIntroDesc =>
      'صُمم IslamFull للعمل دون الحاجة إلى حساب مستخدم. توضّح هذه الصفحة البيانات التي يمكن للإصدار الحالي الوصول إليها، والمعلومات التي قد تبقى على جهازك، وخدمات نظام التشغيل أو الخدمات الخارجية التي قد تُستخدم.';

  @override
  String get privacyPublicPolicyTitle => 'سياسة الخصوصية العامة';

  @override
  String privacyPublicPolicyDesc(String email) {
    return 'تُنشر سياسة الخصوصية التفصيلية لتطبيق IslamFull على موقعه الإلكتروني وتتاح للجميع. للتواصل بشأن الخصوصية: $email';
  }

  @override
  String get privacyOpenPolicy => 'افتح سياسة الخصوصية';

  @override
  String get privacyEmailContact => 'أرسل بريدًا إلكترونيًا بشأن الخصوصية';

  @override
  String get privacyLinkOpenFailed => 'تعذر فتح الرابط.';

  @override
  String get privacyDataTitle => 'بيانات التطبيق';

  @override
  String get privacyDataDesc =>
      'قد تُخزَّن إعدادات الميزات وسجلات الاستخدام الشخصي محليًا على جهازك، بما يشمل إعدادات الصلاة والموقع المختار وتفضيلات الإشعارات والمظهر وتقدم رحلة المسلم الجديد وتقدم قراءة القرآن والعلامات المرجعية وتقدم تعلم ألف باء وإعدادات القارئ وسجلات العبادة. لا يبيع IslamFull البيانات الشخصية ولا يتطلب التطبيق الحالي حسابًا للمستخدم.';

  @override
  String get privacyLocationTitle => 'الموقع';

  @override
  String get privacyLocationDesc =>
      'عندما تطلب استخدام موقع الجهاز، يستخدم IslamFull الموقع أثناء تشغيل التطبيق في الواجهة لحساب مواقيت الصلاة واتجاه القبلة وتحديد المنطقة الزمنية. ويمكن حفظ خط العرض وخط الطول والمدينة والبلد والمنطقة الزمنية محليًا لتذكر موقع الصلاة المختار. وقد تُستخدم خدمة الترميز الجغرافي الخاصة بالجهاز أو نظام التشغيل لعرض اسم المكان. يمكنك بدلًا من ذلك إدخال الإحداثيات يدويًا. لا يطلب IslamFull الوصول الدائم إلى الموقع في الخلفية.';

  @override
  String get privacyNotificationsTitle => 'الإشعارات';

  @override
  String get privacyNotificationsDesc =>
      'إذا فعّلت التذكيرات، يجدول IslamFull إشعارات الصلاة وآية اليوم والتذكير اليومي الاختياري لسجل العبادة محليًا على جهازك. يدير نظام التشغيل إذن الإشعارات. وقد تتطلب الجدولة الدقيقة على بعض إصدارات Android السماح بالمنبهات الدقيقة أيضًا.';

  @override
  String get privacyStorageTitle => 'التخزين المحلي والأمان';

  @override
  String get privacyStorageDesc =>
      'تُحفظ بعض التفضيلات والسجلات باستخدام التخزين الآمن الذي توفره المنصة. وقد تبقى حالات الميزات الأخرى في التخزين المحلي للتطبيق. قد يؤثر أمان الجهاز وطريقة النسخ الاحتياطي أو الاستعادة في نظام التشغيل في البيانات المحلية.';

  @override
  String get privacyExternalTitle => 'الخدمات والروابط الخارجية';

  @override
  String get privacyExternalDesc =>
      'قد يستخدم IslamFull خدمات نظام التشغيل، مثل الترميز الجغرافي، للحصول على أسماء الأماكن المقروءة. وقد يعالج مزود المنصة هذا الطلب وفق سياسة الخصوصية الخاصة به. وتخضع الروابط الخارجية التي تختار فتحها، ومنها صفحات رئاسة الشؤون الدينية التركية وQuranEnc.com وTanzil.net وGitHub (IslamHouse-API)، لشروط الاستخدام وسياسات الخصوصية لدى الجهة المستهدفة.';

  @override
  String get privacyRetentionTitle => 'الاحتفاظ بالبيانات وحذفها';

  @override
  String get privacyRetentionDesc =>
      'تُحذف سجلات التقدم الديني الاختيارية من الجهاز عندما تسحب موافقتك، أو عندما لا تعود الموافقة القديمة شاملة للنطاق الجديد. وقد تبقى البيانات المحلية الأخرى حتى تُصفَّر الميزة المعنية أو تُمسح بيانات التطبيق حيثما كان ذلك مدعومًا أو يُزال التطبيق. وقد تؤثر طريقة النسخ الاحتياطي والاستعادة والتخزين الآمن وسلسلة المفاتيح في نظام التشغيل في بقاء بعض المعلومات أو استعادتها بسبب عوامل خارج التطبيق. لا يحتفظ IslamFull حاليًا بقاعدة بيانات لحسابات المستخدمين.';

  @override
  String get privacyRightsTitle => 'طلبات الخصوصية';

  @override
  String get privacyRightsDesc =>
      'يمكن إرسال الاستفسارات المتعلقة بخصوصية IslamFull والبيانات الشخصية إلى islamfull.app@gmail.com. ويمكنك أيضًا فتح سياسة الخصوصية العامة المفصلة من هذه الشاشة.';

  @override
  String get privacyReligiousInfoTitle => 'المعلومات والحسابات الدينية';

  @override
  String get privacyReligiousInfoDesc =>
      'يقدم IslamFull محتوى دينيًا تعليميًا وأدوات مساعدة للحساب. قد تختلف مواقيت الصلاة والقبلة والتواريخ الهجرية وتقديرات الزكاة ومحتويات الأدلة بحسب طريقة الحساب والموقع وبيانات الجهاز والسياق الفقهي. تحقّق من المعلومات لدى رئاسة الشؤون الدينية أو جهة مؤهلة أخرى عندما يتطلب الأمر حكمًا خاصًا أو إجراءً رسميًا.';

  @override
  String get privacyTermsTitle => 'استخدام التطبيق';

  @override
  String get privacyTermsDesc =>
      'IslamFull أداة مساعدة للمعلومات والاستخدام الشخصي. لا تُعد الحسابات والأدلة ضمانًا أو فتوى شخصية أو نصيحة طبية أو مالية أو قرارًا إداريًا رسميًا. يتحمل المستخدم مسؤولية القرارات التي يتخذها بناءً على استخدام التطبيق.';

  @override
  String get privacyUpdated => 'آخر تحديث: 29 ديسمبر 2026';

  @override
  String get preferencesTitle => 'التفضيلات';

  @override
  String get prefHapticFeedback => 'الاهتزاز عند اللمس';

  @override
  String get prefHapticDesc => 'اهتزاز اللمس في السبحة والأزرار';

  @override
  String get prefDailyVerse => 'آية اليوم';

  @override
  String get prefDailyVerseDesc => 'إظهار آية يومية في الصفحة الرئيسية';

  @override
  String get toolsTitle => 'أدوات إسلامية';

  @override
  String get tasbihTitle => 'السبحة الإلكترونية';

  @override
  String get tasbihReset => 'تصفير';

  @override
  String tasbihGoal(int goal) {
    return 'الهدف: $goal';
  }

  @override
  String get infoCenterTitle => 'مركز المعلومات';

  @override
  String get wuduGuideTitle => 'كيف أتوضأ؟';

  @override
  String get wuduStep1Title => '1. النية والبسملة';

  @override
  String get wuduStep1Desc =>
      'انوِ الوضوء وقل: «أعوذ بالله السميع العليم من الشيطان الرجيم. بسم الله الرحمن الرحيم».';

  @override
  String get wuduStep2Title => '2. غسل اليدين';

  @override
  String get wuduStep2Desc =>
      'اغسل اليدين إلى الرسغين ثلاث مرات، مع الاهتمام بغسل ما بين الأصابع.';

  @override
  String get wuduStep3Title => '3. المضمضة';

  @override
  String get wuduStep3Desc => 'تمضمض بالماء ثلاث مرات باستخدام اليد اليمنى.';

  @override
  String get wuduStep4Title => '4. الاستنشاق والاستنثار';

  @override
  String get wuduStep4Desc =>
      'استنشق الماء باليد اليمنى ثلاث مرات ثم استنثر باليد اليسرى.';

  @override
  String get wuduStep5Title => '5. غسل الوجه';

  @override
  String get wuduStep5Desc =>
      'اغسل الوجه ثلاث مرات من منبت شعر الرأس إلى أسفل الذقن.';

  @override
  String get wuduStep6Title => '6. غسل الذراعين';

  @override
  String get wuduStep6Desc =>
      'اغسل الذراع اليمنى ثم اليسرى ثلاث مرات مع المرفقين.';

  @override
  String get wuduStep7Title => '7. مسح الرأس';

  @override
  String get wuduStep7Desc =>
      'امسح الرأس مرة واحدة بيد مبللة. ووفق بيان رئاسة الشؤون الدينية التركية عن المذهب الحنفي، يكفي مسح ربع الرأس على الأقل؛ وقد يختلف المقدار بين المذاهب.';

  @override
  String get wuduStep8Title => '8. مسح الأذنين والعنق';

  @override
  String get wuduStep8Desc =>
      'امسح ظاهر الأذنين وباطنهما، ثم يُمسح العنق بظهر اليدين في الوصف الشائع لدى رئاسة الشؤون الدينية التركية. وقد تختلف بعض التفاصيل بين المذاهب.';

  @override
  String get wuduStep9Title => '9. غسل القدمين';

  @override
  String get wuduStep9Desc =>
      'اغسل القدم اليمنى ثم اليسرى ثلاث مرات حتى الكعبين مع البدء بأطراف الأصابع.';

  @override
  String notificationMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'قبل $minutes دقيقة',
      many: 'قبل $minutes دقيقة',
      few: 'قبل $minutes دقائق',
      two: 'قبل دقيقتين',
      one: 'قبل دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get dailyVerseTime => 'وقت إشعار آية اليوم';

  @override
  String get notificationsUnsupportedPlatform =>
      'الإشعارات المحلية غير مدعومة بعد على هذه المنصة.';

  @override
  String get infoCenterWelcomeTitle => 'تعلم بالوتيرة التي تناسبك';

  @override
  String get infoCenterWelcomeDesc =>
      'اكتشف أصول الإسلام والعبادات اليومية من خلال أدلة واضحة ومبسطة خطوة بخطوة.';

  @override
  String get infoCenterLearningGuides => 'أدلة التعلم';

  @override
  String get infoCenterWorshipGuides => 'أدلة العبادات';

  @override
  String get newMuslimJourneyTitle => 'دليل المسلم الجديد';

  @override
  String get newMuslimJourneyMenuDesc => 'بداية ميسرة لتعلم أساسيات الإسلام.';

  @override
  String get newMuslimJourneyWelcomeTitle => 'مرحبًا بك في رحلتك';

  @override
  String get newMuslimJourneySubtitle =>
      'ليس عليك تعلم كل شيء دفعة واحدة. ابدأ بالأساسيات وطوّر معرفتك وعباداتك خطوة بخطوة.';

  @override
  String get newMuslimJourneyStartHere => 'ابدأ من هنا';

  @override
  String get newMuslimJourneyFoundationsTitle => 'تعلم أساسيات الإسلام';

  @override
  String get newMuslimJourneyFoundationsDesc =>
      'تعرف إلى أركان الإسلام الخمسة وأركان الإيمان الستة.';

  @override
  String get newMuslimJourneyWuduTitle => 'تعلم الوضوء';

  @override
  String get newMuslimJourneyWuduDesc =>
      'تعرف إلى الخطوات الأساسية للطهارة قبل الصلاة.';

  @override
  String get newMuslimJourneyPrayerTitle => 'تعرف إلى الصلاة';

  @override
  String get newMuslimJourneyPrayerDesc =>
      'اطلع على المواقيت اليومية وتعرّف إلى نظام الصلوات الخمس.';

  @override
  String get newMuslimJourneyQuranTitle => 'اقرأ القرآن الكريم';

  @override
  String get newMuslimJourneyQuranDesc =>
      'اقرأ القرآن الكريم مع ترجمة معانيه باللغة التي تفهمها أفضل.';

  @override
  String get newMuslimJourneyNoteTitle => 'تقدم خطوة بخطوة';

  @override
  String get newMuslimJourneyNoteBody =>
      'يقدم IslamFull دليلًا تعليميًا أساسيًا. استشر عالمًا موثوقًا ومؤهلًا بشأن الأحكام الخاصة بظروفك أو المسائل الدينية التفصيلية.';

  @override
  String get islamFoundationsTitle => 'أساسيات الإسلام';

  @override
  String get islamFoundationsMenuDesc =>
      'تعرف إلى أركان الإسلام الخمسة وأصول الإيمان.';

  @override
  String get islamFoundationsIntro =>
      'تلخص أركان الإسلام العبادات الأساسية، بينما تلخص أركان الإيمان المعتقدات الرئيسية. يقدم هذا الدليل مدخلًا مبسطًا للموضوع.';

  @override
  String get fivePillarsTitle => 'أركان الإسلام الخمسة';

  @override
  String get fivePillarsIntro =>
      'تشكل أركان الإسلام الخمسة الإطار الأساسي لعبادة المسلم وممارساته.';

  @override
  String get pillarShahadaTitle => 'الشهادتان';

  @override
  String get pillarShahadaDesc =>
      'الشهادة بألا معبود بحق إلا الله وأن محمدًا رسول الله.';

  @override
  String get pillarPrayerTitle => 'الصلاة';

  @override
  String get pillarPrayerDesc => 'أداء الصلوات الخمس في أوقاتها.';

  @override
  String get pillarZakatTitle => 'الزكاة';

  @override
  String get pillarZakatDesc =>
      'إخراج الجزء المقرر شرعًا من المال عند استيفاء شروط الزكاة.';

  @override
  String get pillarFastingTitle => 'صوم رمضان';

  @override
  String get pillarFastingDesc =>
      'الإمساك عن المفطرات من طلوع الفجر الصادق إلى غروب الشمس في رمضان لمن وجب عليه الصيام وكان قادرًا عليه.';

  @override
  String get pillarHajjTitle => 'الحج';

  @override
  String get pillarHajjDesc =>
      'أداء فريضة الحج مرة في العمر لمن استطاع إليه سبيلًا.';

  @override
  String get articlesOfFaithTitle => 'أركان الإيمان الستة';

  @override
  String get articlesOfFaithIntro =>
      'تلخص هذه الأركان الستة أصول الإيمان كما تُدرّس تقليديًا في العقيدة الإسلامية.';

  @override
  String get faithAllahTitle => 'الإيمان بالله';

  @override
  String get faithAllahDesc =>
      'الإيمان بوجود الله ووحدانيته وأنه وحده المستحق للعبادة.';

  @override
  String get faithAngelsTitle => 'الإيمان بالملائكة';

  @override
  String get faithAngelsDesc =>
      'الإيمان بالملائكة الذين خلقهم الله وبالمهام التي كلفهم بها.';

  @override
  String get faithBooksTitle => 'الإيمان بالكتب';

  @override
  String get faithBooksDesc =>
      'الإيمان بالكتب السماوية التي أوحاها الله إلى أنبيائه.';

  @override
  String get faithMessengersTitle => 'الإيمان بالرسل';

  @override
  String get faithMessengersDesc =>
      'الإيمان بالأنبياء والرسل الذين أرسلهم الله هداية للناس.';

  @override
  String get faithLastDayTitle => 'الإيمان باليوم الآخر';

  @override
  String get faithLastDayDesc =>
      'الإيمان بالبعث بعد الموت والحساب والحياة الآخرة.';

  @override
  String get faithDivineDecreeTitle => 'الإيمان بالقضاء والقدر';

  @override
  String get faithDivineDecreeDesc =>
      'الإيمان بعلم الله المحيط وتقديره للأشياء، مع الإقرار بمسؤولية الإنسان عن اختياراته.';

  @override
  String get islamFoundationsDisclaimer =>
      'يقدم هذا القسم ملخصًا تعليميًا قصيرًا ولا يحل محل التعليم الديني المفصل أو الاستشارة الدينية الخاصة.';

  @override
  String get wuduGuideMenuDesc => 'اتبع الخطوات الأساسية للوضوء قبل الصلاة.';

  @override
  String get guidanceSourceNote =>
      'المصدر الأساسي للمحتوى: رئاسة الشؤون الدينية التركية. تُوضّح على حدة التفاصيل التي تختلف فيها المذاهب الفقهية.';

  @override
  String get wuduGuideIntro =>
      'الوضوء طهارة شرعية تُفعل قبل الصلاة وبعض العبادات. وتستند الخطوات الآتية إلى الترتيب الشائع الذي تعلّمه رئاسة الشؤون الدينية التركية.';

  @override
  String get wuduGuideSchoolNote =>
      'قد يختلف مقدار مسح الرأس وبعض تفاصيل السنن والآداب بين المذاهب الفقهية.';

  @override
  String get prayerGuideTitle => 'كيف أصلي؟';

  @override
  String get prayerGuideMenuDesc =>
      'تعلم الاستعداد للصلاة وخطواتها الأساسية بالتدرج.';

  @override
  String get prayerGuideShortcutDesc =>
      'تعرف إلى الحركات الأساسية للصلاة وترتيبها.';

  @override
  String get prayerGuideIntro =>
      'يستخدم هذا الدليل صلاة ركعتين نموذجًا أوليًا لتعلم البنية الأساسية للصلاة.';

  @override
  String get prayerGuidePreparationTitle => 'قبل الصلاة';

  @override
  String get prayerGuidePreparationDesc =>
      'انتبه قبل الصلاة إلى الطهارة من الحدث والنجاسة، وستر العورة، ودخول وقت الصلاة، واستقبال القبلة، والنية للصلاة التي تريد أداءها.';

  @override
  String get prayerGuideFarzRakahsTitle => 'ركعات الفرائض الخمس';

  @override
  String get prayerGuideFarzRakahsDesc =>
      'الفجر: 2 • الظهر: 4 • العصر: 4 • المغرب: 3 • العشاء: 4';

  @override
  String get prayerGuideTwoRakahTitle => 'الخطوات الأساسية لركعتين';

  @override
  String get prayerGuideStep1Title => '1. النية وتكبيرة الإحرام';

  @override
  String get prayerGuideStep1Desc =>
      'انوِ الصلاة المعينة بقلبك، ثم ابدأ بقول «الله أكبر».';

  @override
  String get prayerGuideStep2Title => '2. القيام والقراءة';

  @override
  String get prayerGuideStep2Desc =>
      'تُقرأ الآيات أثناء القيام. وفي الشرح الشائع لصلاة الركعتين لدى رئاسة الشؤون الدينية التركية، يُقرأ دعاء الاستفتاح ثم الاستعاذة والبسملة والفاتحة وما تيسر من القرآن.';

  @override
  String get prayerGuideStep3Title => '3. الركوع';

  @override
  String get prayerGuideStep3Desc =>
      'انحنِ للركوع بقول «الله أكبر»، ويُقال «سبحان ربي العظيم» ثلاث مرات بحسب الشرح العملي الشائع لدى رئاسة الشؤون الدينية التركية.';

  @override
  String get prayerGuideStep4Title => '4. الرفع من الركوع';

  @override
  String get prayerGuideStep4Desc =>
      'ارفع من الركوع قائلًا «سمع الله لمن حمده». وبعد الاعتدال قائمًا قل «ربنا لك الحمد»، واطمئن قليلًا قبل الانتقال إلى السجود.';

  @override
  String get prayerGuideStep5Title => '5. السجدتان';

  @override
  String get prayerGuideStep5Desc =>
      'اسجد قائلًا «الله أكبر»، ثم اجلس قليلًا بقول «الله أكبر»، واسجد ثانية بقول «الله أكبر». ومن الشائع قول «سبحان ربي الأعلى» ثلاث مرات في كل سجدة.';

  @override
  String get prayerGuideStep6Title => '6. الركعة الثانية';

  @override
  String get prayerGuideStep6Desc =>
      'قم للركعة الثانية بقول «الله أكبر». وبعد قراءة الفاتحة وما تيسر من القرآن، كرر الركوع والسجدتين.';

  @override
  String get prayerGuideStep7Title => '7. الجلوس الأخير';

  @override
  String get prayerGuideStep7Desc =>
      'بعد الركعة الثانية، اجلس للجلوس الأخير. وفي التعليم الشائع لدى رئاسة الشؤون الدينية التركية، يُقرأ هنا التشهد والصلاة الإبراهيمية.';

  @override
  String get prayerGuideStep8Title => '8. إتمام الصلاة بالتسليم';

  @override
  String get prayerGuideStep8Desc =>
      'التفت إلى اليمين ثم إلى اليسار وقل «السلام عليكم ورحمة الله» لإتمام الصلاة.';

  @override
  String get prayerGuideSchoolNote =>
      'الأركان الأساسية للصلاة مشتركة، لكن موضع وضع اليدين وبعض تفاصيل القراءة والتسبيح وهيئة الجلوس قد تختلف بين المذاهب. يستند هذا الدليل إلى التعليم الشائع لدى رئاسة الشؤون الدينية التركية ولا يعرض التفاصيل الخاصة بمذهب واحد على أنها أحكام عامة للجميع.';

  @override
  String get ghuslGuideTitle => 'كيف أغتسل؟';

  @override
  String get ghuslGuideMenuDesc =>
      'تعلم متى يجب الغسل وكيفية أدائه خطوة بخطوة.';

  @override
  String get ghuslGuideIntro =>
      'الغسل طهارة شرعية من الحدث الأكبر، وتتحقق بغسل البدن كله على الوجه المطلوب.';

  @override
  String get ghuslWhenRequiredTitle => 'متى يجب الغسل؟';

  @override
  String get ghuslWhenRequiredDesc =>
      'يجب الغسل في أحوال منها الجنابة، وانتهاء الحيض، وانتهاء النفاس.';

  @override
  String get ghuslStep1Title => '1. النية والبسملة';

  @override
  String get ghuslStep1Desc => 'انوِ التطهر بالغسل واذكر البسملة.';

  @override
  String get ghuslStep2Title => '2. غسل اليدين وإزالة النجاسة';

  @override
  String get ghuslStep2Desc =>
      'اغسل يديك، وأزل أي نجاسة محسوسة عن الجسم، واغسل موضع العورة.';

  @override
  String get ghuslStep3Title => '3. المضمضة والاستنشاق';

  @override
  String get ghuslStep3Desc =>
      'تمضمض جيدًا ونظف أنفك بالماء. وتذكر رئاسة الشؤون الدينية التركية أن هذين الفعلين، مع غسل البدن كله، من فرائض الغسل عند الحنفية.';

  @override
  String get ghuslStep4Title => '4. الوضوء للصلاة';

  @override
  String get ghuslStep4Desc =>
      'توضأ كوضوئك للصلاة. وإذا تجمع الماء في موضع الغسل، فيمكن تأخير غسل القدمين حتى نهايته.';

  @override
  String get ghuslStep5Title => '5. غسل الرأس وأصول الشعر';

  @override
  String get ghuslStep5Desc =>
      'صب الماء على الرأس واحرص على وصوله إلى جذور الشعر وجميع الرأس.';

  @override
  String get ghuslStep6Title => '6. غسل الجسم كله';

  @override
  String get ghuslStep6Desc =>
      'اغسل البدن كله جيدًا حتى لا يبقى موضع جاف، مع الاهتمام بالأماكن التي يصعب وصول الماء إليها.';

  @override
  String get ghuslSchoolNote =>
      'تختلف بعض تفاصيل فرائض الغسل بين المذاهب. يعتمد هذا الدليل الوصف الحنفي الشائع لدى رئاسة الشؤون الدينية التركية مع التركيز على الهدف المشترك المتمثل في الطهارة الشرعية الكاملة.';

  @override
  String get journeyLearningPathTitle => 'مسار تعلمك';

  @override
  String get journeyLearningPathDesc =>
      'استخدم هذه العلامات فقط لتذكر الموضوعات التي اطلعت عليها والموضع الذي تريد استئناف التعلم منه. ليست نقاطًا أو مكافآت أو مؤشرات إنجاز.';

  @override
  String get journeyReviewed => 'تم الاطلاع';

  @override
  String get journeyNotReviewed => 'غير محدد';

  @override
  String get journeyMarkReviewed => 'وضع علامة «تم الاطلاع»';

  @override
  String get journeyRemoveReviewed => 'إزالة العلامة';

  @override
  String get journeyContinueButton => 'متابعة من حيث توقفت';

  @override
  String get newMuslimJourneyDuasTitle => 'تعلم أدعية يومية';

  @override
  String get newMuslimJourneyDuasDesc =>
      'اقرأ أدعية أساسية موثقة المصادر لمواقف الحياة اليومية.';

  @override
  String get duasTitle => 'أدعية يومية';

  @override
  String get duasMenuDesc =>
      'تصفح أدعية قصيرة موثقة المصادر يمكن قراءتها في الحياة اليومية.';

  @override
  String get duasIntro =>
      'مساحة مرجعية مبسطة لتعلم الأدعية والأذكار الواردة في التراث الإسلامي. اقرأ بالوتيرة التي تناسبك وارجع إليها متى احتجت.';

  @override
  String get duasEverydaySection => 'أدعية يومية';

  @override
  String get duasAfterPrayerSection => 'بعد الصلاة';

  @override
  String get duasRecommendationNote =>
      'تُعرض هذه الأدعية والأذكار للتعلم والتطبيق التطوعي، وليست نظام نقاط أو مكافآت أو إنجازات.';

  @override
  String get duaArabicLabel => 'النص العربي';

  @override
  String get duaTransliterationLabel => 'النطق بالحروف اللاتينية';

  @override
  String get duaMeaningLabel => 'المعنى';

  @override
  String get duaSourceLabel => 'المصدر';

  @override
  String get duaWakeTitle => 'عند الاستيقاظ';

  @override
  String get duaWakeWhen => 'بعد الاستيقاظ من النوم.';

  @override
  String get duaWakeArabic =>
      'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ';

  @override
  String get duaWakeTransliteration =>
      'Al-ḥamdu lillāhi alladhī aḥyānā baʿda mā amātanā wa-ilayhi an-nushūr.';

  @override
  String get duaWakeMeaning =>
      'الحمد لله الذي أحيانا بعد أن أماتنا وإليه النشور.';

  @override
  String get duaWakeSource => 'البخاري، الدعوات، 7';

  @override
  String get duaSleepTitle => 'قبل النوم';

  @override
  String get duaSleepWhen => 'عند الذهاب إلى الفراش.';

  @override
  String get duaSleepArabic => 'بِاسْمِكَ أَمُوتُ وَأَحْيَا';

  @override
  String get duaSleepTransliteration => 'Bismika amūtu wa-aḥyā.';

  @override
  String get duaSleepMeaning => 'باسمك أموت وأحيا.';

  @override
  String get duaSleepSource => 'البخاري، الدعوات، 7';

  @override
  String get duaLeavingHomeTitle => 'عند الخروج من المنزل';

  @override
  String get duaLeavingHomeWhen => 'عند مغادرة المنزل.';

  @override
  String get duaLeavingHomeArabic =>
      'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ';

  @override
  String get duaLeavingHomeTransliteration =>
      'Bismillāh, tawakkaltu ʿalā Allāh, lā ḥawla wa-lā quwwata illā billāh.';

  @override
  String get duaLeavingHomeMeaning =>
      'باسم الله، توكلت على الله، ولا حول ولا قوة إلا بالله.';

  @override
  String get duaLeavingHomeSource => 'أبو داود، الأدب، 102–103';

  @override
  String get duaRestroomTitle => 'قبل دخول الخلاء';

  @override
  String get duaRestroomWhen => 'قبل دخول دورة المياه.';

  @override
  String get duaRestroomArabic =>
      'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ';

  @override
  String get duaRestroomTransliteration =>
      'Allāhumma innī aʿūdhu bika mina al-khubuthi wa-al-khabāʾith.';

  @override
  String get duaRestroomMeaning => 'اللهم إني أعوذ بك من الخبث والخبائث.';

  @override
  String get duaRestroomSource => 'البخاري، الوضوء، 9';

  @override
  String get duaAfterMealTitle => 'بعد الطعام';

  @override
  String get duaAfterMealWhen => 'بعد الأكل أو الشرب.';

  @override
  String get duaAfterMealArabic =>
      'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِينَ';

  @override
  String get duaAfterMealTransliteration =>
      'Al-ḥamdu lillāhi alladhī aṭʿamanā wa-saqānā wa-jaʿalanā mina al-muslimīn.';

  @override
  String get duaAfterMealMeaning =>
      'الحمد لله الذي أطعمنا وسقانا وجعلنا من المسلمين.';

  @override
  String get duaAfterMealSource => 'الترمذي، الدعوات، 56';

  @override
  String get duaTravelTitle => 'دعاء السفر';

  @override
  String get duaTravelWhen => 'عند بدء السفر.';

  @override
  String get duaTravelArabic =>
      'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُونَ اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى وَمِنَ الْعَمَلِ مَا تَرْضَى اللَّهُمَّ هَوِّنْ عَلَيْنَا سَفَرَنَا هَذَا وَاطْوِ عَنَّا بُعْدَهُ اللَّهُمَّ أَنْتَ الصَّاحِبُ فِي السَّفَرِ وَالْخَلِيفَةُ فِي الْأَهْلِ اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ وَعْثَاءِ السَّفَرِ وَكَآبَةِ الْمَنْظَرِ وَسُوءِ الْمُنْقَلَبِ فِي الْمَالِ وَالْأَهْلِ';

  @override
  String get duaTravelTransliteration =>
      'Subḥāna alladhī sakhkhara lanā hādhā wa-mā kunnā lahu muqrinīn, wa-innā ilā rabbinā la-munqalibūn. Allāhumma innā nasʾaluka fī safarinā hādhā al-birra wa-at-taqwā wa-mina al-ʿamali mā tarḍā. Allāhumma hawwin ʿalaynā safaranā hādhā wa-ṭwi ʿannā buʿdah. Allāhumma anta aṣ-ṣāḥibu fī as-safar wa-al-khalīfatu fī al-ahl. Allāhumma innī aʿūdhu bika min waʿthāʾi as-safar wa-kaʾābati al-manẓar wa-sūʾi al-munqalab fī al-māl wa-al-ahl.';

  @override
  String get duaTravelMeaning =>
      'سبحان الذي سخّر لنا هذا وما كنا له مطيقين، وإنا إلى ربنا راجعون. اللهم إنا نسألك في سفرنا هذا البر والتقوى والعمل الذي ترضاه. يسّر علينا سفرنا وقرّب مسافته. أنت صاحبنا في السفر والخليفة في أهلنا. أعوذ بك من مشقة السفر والمنظر المحزن وسوء الرجوع في المال والأهل.';

  @override
  String get duaTravelSource => 'مسلم، الحج، 425';

  @override
  String get duaAfterPrayerDhikrTitle => 'الأذكار بعد الصلاة';

  @override
  String get duaAfterPrayerDhikrWhen =>
      'يمكن ذكرها بعد الصلوات المفروضة؛ وهي أذكار مستحبة وليست جزءًا من الصلاة.';

  @override
  String get duaAfterPrayerDhikrArabic =>
      'سُبْحَانَ اللَّهِ ×٣٣\nالْحَمْدُ لِلَّهِ ×٣٣\nاللَّهُ أَكْبَرُ ×٣٣\nلَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ';

  @override
  String get duaAfterPrayerDhikrTransliteration =>
      'Subḥān Allāh ×33\nAl-ḥamdu lillāh ×33\nAllāhu akbar ×33\nLā ilāha illā Allāhu waḥdahu lā sharīka lah, lahu al-mulku wa-lahu al-ḥamd wa-huwa ʿalā kulli shayʾin qadīr.';

  @override
  String get duaAfterPrayerDhikrMeaning =>
      'يُستحب تسبيح الله ثلاثًا وثلاثين مرة، وحمده ثلاثًا وثلاثين مرة، وتكبيره ثلاثًا وثلاثين مرة، ثم يُختم الذكر بما يُتم المئة ويقرر وحدانية الله وملكه وقدرته.';

  @override
  String get duaAfterPrayerDhikrSource => 'مسلم، المساجد، 146';

  @override
  String get menuWorshipRecords => 'سجلات العبادات';

  @override
  String get ramadanTitle => 'رمضان';

  @override
  String get ramadanIntro =>
      'اعرض أوقات الإمساك والإفطار بسهولة بحسب موقع الصلاة وإعدادات الحساب المختارة.';

  @override
  String get ramadanTodayTimes => 'مواقيت الصيام اليوم';

  @override
  String get ramadanImsak => 'الإمساك';

  @override
  String get ramadanIftar => 'الإفطار';

  @override
  String get ramadanUntilImsak => 'المتبقي للإمساك';

  @override
  String get ramadanUntilIftar => 'المتبقي للإفطار';

  @override
  String get ramadanUntilTomorrowImsak => 'المتبقي لإمساك الغد';

  @override
  String get ramadanIftarEntered => 'حان وقت الإفطار';

  @override
  String get ramadanTodayIftar => 'إفطار اليوم';

  @override
  String get ramadanTomorrowImsak => 'إمساك الغد';

  @override
  String get ramadanTimesNote =>
      'تُعرض أوقات الإمساك والإفطار وفق موقع الصلاة وطريقة الحساب المحددين في IslamFull.';

  @override
  String get ramadanViewPrayerTimes => 'عرض مواقيت الصلاة';

  @override
  String get ramadanOutsideTitle => 'لسنا في شهر رمضان حاليًا';

  @override
  String get ramadanOutsideDesc =>
      'التاريخ الهجري الحالي في تقويم الصلاة خارج شهر رمضان. يمكنك العودة إلى هذه الصفحة متى احتجت.';

  @override
  String get ramadanUnavailableTitle => 'مواقيت الصيام غير متاحة حاليًا';

  @override
  String get ramadanUnavailableDesc =>
      'معلومات مواقيت الصلاة أو التاريخ الهجري غير جاهزة بعد. حدّث مواقيت الصلاة وحاول مرة أخرى.';

  @override
  String get homeDailyVerseLoadFailed => 'تعذر تحميل آية اليوم.';

  @override
  String get ramadanGuideTitle => 'دليل رمضان';

  @override
  String get ramadanGuideMenuDesc =>
      'تعرف إلى الصيام والسحور والإفطار والتراويح وزكاة الفطر وليلة القدر والعيد.';

  @override
  String get ramadanGuideIntro =>
      'دليل مرجعي مختصر لأهم المعلومات المطلوبة عن عبادات رمضان. افتح الموضوع الذي تحتاج إليه واقرأه؛ ليس هذا الدليل أداة لقياس العبادة أو تقييمها.';

  @override
  String get ramadanGuideFastingTitle => 'صيام رمضان';

  @override
  String get ramadanGuideFastingDesc =>
      'صيام رمضان فرض على المسلمين الذين تتوافر فيهم شروط التكليف الشرعي. يبدأ صوم اليوم بطلوع الفجر الصادق (الإمساك) وينتهي بغروب الشمس. وخلال هذه المدة يُمتنع بنية العبادة عن الطعام والشراب والجماع. والنية من شروط الصيام. وقد تختلف بعض تفاصيل وقت النية والأعذار المعتبرة بحسب الظروف والمذاهب الفقهية.';

  @override
  String get ramadanGuideFastingSource =>
      'المصدر: المجلس الأعلى للشؤون الدينية التركي — ماهية الصيام وفرائضه وسننه وآدابه.';

  @override
  String get ramadanGuideSahurIftarTitle => 'السحور والإفطار';

  @override
  String get ramadanGuideSahurIftarDesc =>
      'السحور هو الطعام الذي يُتناول قبل الإمساك. وقد حث النبي ﷺ على السحور، ويُعد تأخيره سنة ما لم يدخل وقت الشك. وبعد التحقق من غروب الشمس ودخول وقت الإفطار، يُستحب عدم تأخيره بلا حاجة. وليس من اللازم الإفطار على طعام محدد؛ والتمر أو الماء من الأمثلة المستحبة.';

  @override
  String get ramadanGuideSahurIftarSource =>
      'المصدر: المجلس الأعلى للشؤون الدينية التركي — أهمية السحور في الإسلام؛ دليل الصيام لرئاسة الشؤون الدينية.';

  @override
  String get ramadanGuideBreaksFastTitle => 'ما يُفسد الصوم وما لا يُفسده';

  @override
  String get ramadanGuideBreaksFastDesc =>
      'الأكل أو الشرب أو الجماع عمدًا خلال وقت الصيام يُفسد الصوم. أما من أكل أو شرب ناسيًا حقيقة أنه صائم فلا يفسد صومه، وعليه التوقف عند التذكر والمتابعة. وهناك أحكام تفصيلية للأدوية والحقن وعلاج الأسنان والإجراءات الطبية وابتلاع الأشياء دون قصد. لا تعتمد على قائمة عامة مختصرة وحدها في المسائل الصحية أو الفقهية الشخصية.';

  @override
  String get ramadanGuideBreaksFastSource =>
      'المصدر: المجلس الأعلى للشؤون الدينية التركي — أحوال إفساد الصوم وعدم إفساده.';

  @override
  String get ramadanGuideTarawihTitle => 'صلاة التراويح';

  @override
  String get ramadanGuideTarawihDesc =>
      'التراويح صلاة نافلة خاصة بليالي رمضان، وتؤدى بعد فرض العشاء حتى دخول وقت الفجر. ويُعد أداؤها سنة مؤكدة للرجال والنساء في التعليم الشائع لدى رئاسة الشؤون الدينية التركية. ويمكن صلاتها منفردًا أو في جماعة.';

  @override
  String get ramadanGuideTarawihSource =>
      'المصدر: المجلس الأعلى للشؤون الدينية التركي — حكم صلاة التراويح وماهيتها.';

  @override
  String get ramadanGuideFitraFidyaTitle => 'زكاة الفطر والفدية';

  @override
  String get ramadanGuideFitraFidyaDesc =>
      'زكاة الفطر صدقة مالية مرتبطة بإدراك عيد الفطر وتساعد المحتاجين على مشاركة فرحته. أما الفدية فمختلفة، وتتعلق في الصيام أساسًا بمن لا يستطيع الصوم أو القضاء بسبب الشيخوخة أو مرض لا يُرجى شفاؤه. وتتغير المقادير النقدية بحسب الظروف والزمن، لذلك ينبغي الرجوع إلى المبلغ الرسمي الحالي بدلًا من رقم قديم.';

  @override
  String get ramadanGuideFitraFidyaSource =>
      'المصدر: المجلس الأعلى للشؤون الدينية التركي — توضيحات زكاة الفطر وفدية الصيام.';

  @override
  String get ramadanGuideLaylatQadrTitle => 'ليلة القدر';

  @override
  String get ramadanGuideLaylatQadrDesc =>
      'ليلة القدر ليلة مباركة في رمضان أخبر القرآن أنها خير من ألف شهر. وقد حث النبي ﷺ على التماسها في العشر الأواخر، خاصة الليالي الوترية. ورغم شيوع إحياء ليلة السابع والعشرين، لا يعرضها الدليل على أنها التاريخ الوحيد المقطوع به. ومن وسائل إحياء تلك الليالي قراءة القرآن والصلاة والذكر والتوبة والدعاء.';

  @override
  String get ramadanGuideLaylatQadrSource =>
      'المصدر: سورة القدر 97:1–5؛ توضيحات رئاسة الشؤون الدينية التركية بشأن ليلة القدر والعشر الأواخر من رمضان.';

  @override
  String get ramadanGuideEidTitle => 'عيد الفطر';

  @override
  String get ramadanGuideEidDesc =>
      'يأتي عيد الفطر بعد تمام شهر رمضان. وتُصلى صلاة العيد في جماعة، وقد يختلف حكمها الفقهي وبعض تفاصيلها بين المذاهب. ويمكن إخراج زكاة الفطر قبل العيد، ويُستحب إخراجها قبل صلاة العيد لتمكين المحتاجين من مشاركة فرحة العيد.';

  @override
  String get ramadanGuideEidSource =>
      'المصدر: المجلس الأعلى للشؤون الدينية التركي — توضيحات زكاة الفطر وصلاة العيد.';

  @override
  String get ramadanGuideImportantNoteTitle => 'حالات تحتاج إلى تقييم شخصي';

  @override
  String get ramadanGuideImportantNote =>
      'قد تتطلب حالات المرض والحمل والرضاعة والسفر والأدوية والإجراءات الطبية تقييمًا فرديًا. استشر مختصًا صحيًا مؤهلًا للقرارات الطبية الشخصية ومرجعًا دينيًا موثوقًا للأحكام الفقهية التفصيلية. وقد تختلف بعض الجزئيات أيضًا بين المذاهب.';

  @override
  String get ramadanGuideSourceNote =>
      'المصادر الدينية الأساسية: رئاسة الشؤون الدينية التركية والمجلس الأعلى للشؤون الدينية. هذه الشاشة دليل مختصر للتعلم والرجوع إليه، ولا تحل محل الفتوى الخاصة.';

  @override
  String get qurbanTitle => 'الأضحية';

  @override
  String get qurbanIntro =>
      'تعلم أساسيات وجوب الأضحية وشروط الحيوانات والحصص ووقت الذبح والتوكيل والتوزيع خلال أيام عيد الأضحى.';

  @override
  String get qurbanScopeNote =>
      'يركز هذا القسم على أضحية العيد. وللهدي المرتبط بالحج والنذر وسائر أنواع الذبائح أحكام خاصة بها.';

  @override
  String get qurbanGuideTitle => 'دليل الأضحية';

  @override
  String get qurbanGuideMenuDesc =>
      'تعلم الشروط الأساسية للأضحية والحيوان والحصص ووقت الذبح والتوكيل.';

  @override
  String get qurbanGuideIntro =>
      'دليل مختصر يشرح ببساطة الأصول المشتركة لعبادة الأضحية في عيد الأضحى. وقد تختلف الأحكام التفصيلية بحسب المذهب والحالة الشخصية.';

  @override
  String get qurbanGuideTopicsTitle => 'موضوعات الأضحية';

  @override
  String get qurbanGuideMeaningTitle => 'معنى الأضحية ومقصدها';

  @override
  String get qurbanGuideMeaningDesc =>
      'الأضحية ذبح حيوان مستوفٍ لشروط معينة في الأيام المحددة من عيد الأضحى بنية العبادة والتقرب إلى الله وطلب رضاه. وليس المقصود مجرد الحصول على اللحم، بل العبادة والشكر والتكافل.';

  @override
  String get qurbanGuideResponsibilityTitle => 'على من تجب الأضحية؟';

  @override
  String get qurbanGuideResponsibilityDesc =>
      'يختلف الحكم الفقهي للأضحية بين المذاهب. فهي واجبة عند الحنفية على المسلم البالغ العاقل المقيم الذي يملك نصابًا زائدًا عن حاجاته الأصلية وديونه. ويرى جمهور الفقهاء أنها سنة مؤكدة للقادر عليها.';

  @override
  String get qurbanGuideAnimalsTitle => 'حيوانات الأضحية وأعمارها';

  @override
  String get qurbanGuideAnimalsDesc =>
      'تُجزئ الأضحية من الضأن والمعز والبقر والجاموس والإبل. وبحسب السنة القمرية، ينبغي عادةً أن تبلغ الإبل خمس سنوات، والبقر والجاموس سنتين، والضأن والمعز سنة. ويجوز الضأن الذي أتم ستة أشهر إذا بدا في نموه كابن سنة. ويشترط كذلك سلامة الحيوان من العيوب المانعة من الإجزاء.';

  @override
  String get qurbanGuideSharesTitle => 'الحصص والاشتراك في الأضحية';

  @override
  String get qurbanGuideSharesDesc =>
      'تكون الشاة أو المعز عن شخص واحد، أما البقر والجاموس والإبل فيمكن الاشتراك فيها من شخص إلى سبعة أشخاص، على ألا تقل حصة أي شريك عن السبع، وأن ينوي الجميع التقرب إلى الله بذبحها.';

  @override
  String get qurbanGuideTimeTitle => 'وقت ذبح الأضحية';

  @override
  String get qurbanGuideTimeDesc =>
      'وفق البيان الحنفي الشائع لدى رئاسة الشؤون الدينية التركية، يبدأ وقت الأضحية بعد صلاة العيد في اليوم الأول وينتهي عند غروب شمس اليوم الثالث. أما عند الشافعية فيجوز الذبح حتى غروب شمس اليوم الرابع.';

  @override
  String get qurbanGuideProxyTitle => 'التوكيل والتبرع';

  @override
  String get qurbanGuideProxyDesc =>
      'يجوز للشخص توكيل شخص أو مؤسسة لشراء أضحيته وذبحها وتوزيعها. أما التبرع بالمال فقط من دون ذبح حيوان مستوفٍ للشروط بالفعل فلا يحقق عبادة الأضحية.';

  @override
  String get qurbanGuideMeatTitle => 'الانتفاع بلحم الأضحية';

  @override
  String get qurbanGuideMeatDesc =>
      'يُستحب توزيع لحم الأضحية بين أهل البيت والأقارب والجيران والمحتاجين، مع اختلاف بعض التفاصيل بين المذاهب. ولا يجوز دفع اللحم أو الجلد أو جزء آخر من الأضحية أجرًا لخدمة الذبح.';

  @override
  String get qurbanGuideMisconceptionsTitle => 'مفاهيم خاطئة شائعة';

  @override
  String get qurbanGuideMisconceptionsDesc =>
      'عدم الزواج لا يمنع الأضحية عن الشخص المستوفي للشروط. ولا يشترط أن يكون عدد المشتركين في أضحية البقر عددًا فرديًا مثل ثلاثة أو خمسة أو سبعة. وإذا عُرف عمر الحيوان بصورة موثوقة فلا يلزم وجود علامة تبديل الأسنان بعينها.';

  @override
  String get qurbanGuideSchoolNote =>
      'يقدم هذا الدليل معلومات أساسية مشتركة وإرشادًا مختصرًا. وقد تختلف الأحكام التفصيلية باختلاف المذهب ونوع الذبيحة وظروف الشخص.';

  @override
  String get qurbanGuideSourceNote =>
      'أُعدّت المعلومات الدينية أساسًا بالاعتماد على ما نشرته رئاسة الشؤون الدينية التركية والمجلس الأعلى للشؤون الدينية.';

  @override
  String qurbanSeasonDhulHijjahDayTitle(int day) {
    return 'ذو الحجة · اليوم $day';
  }

  @override
  String get qurbanSeasonDhulHijjahDesc =>
      'يقع التاريخ الهجري الحالي ضمن الأيام الثمانية الأولى من ذي الحجة. ويوافق يوم عرفة التاسع منه، ويبدأ عيد الأضحى في العاشر.';

  @override
  String get qurbanSeasonArafahTitle => 'يوم عرفة';

  @override
  String get qurbanSeasonArafahDesc =>
      'اليوم هو التاسع من ذي الحجة. يبدأ عيد الأضحى في العاشر من ذي الحجة.';

  @override
  String qurbanSeasonEidDayTitle(int day) {
    return 'عيد الأضحى · اليوم $day';
  }

  @override
  String get qurbanSeasonEidDesc =>
      'يقع التاريخ الهجري الحالي ضمن أيام عيد الأضحى من العاشر إلى الثالث عشر من ذي الحجة.';

  @override
  String get qurbanGuidesTitle => 'أدلة الأضحية والعيد';

  @override
  String get qurbanEidGuideTitle => 'دليل ذي الحجة وعيد الأضحى';

  @override
  String get qurbanEidGuideMenuDesc =>
      'تعرف إلى الأيام الأولى من ذي الحجة ويوم عرفة وصلاة العيد وتكبيرات التشريق.';

  @override
  String get qurbanEidGuideIntro =>
      'دليل مختصر للأيام والعبادات المرتبطة بعيد الأضحى. لا يعرض الممارسات التي تختلف بين المذاهب على أنها طريقة واحدة ملزمة للجميع.';

  @override
  String get qurbanEidGuideTopicsTitle => 'ذو الحجة والعيد';

  @override
  String get qurbanEidFirstDaysTitle => 'الأيام الأولى من ذي الحجة';

  @override
  String get qurbanEidFirstDaysDesc =>
      'تُعد العشر الأولى من ذي الحجة أيامًا فاضلة للأعمال الصالحة. ويُستحب صيام الأيام التسعة الأولى لمن شاء صيامها كلها أو بعضها، أما اليوم العاشر فهو أول أيام عيد الأضحى ولا يُصام.';

  @override
  String get qurbanEidArafahTitle => 'يوم عرفة';

  @override
  String get qurbanEidArafahDesc =>
      'يوم عرفة هو التاسع من ذي الحجة، ويُحث غير الحجاج خاصةً على صيامه. أما من يقف بعرفة من الحجاج فيُستحب له الفطر ليكون أقدر على أداء المناسك.';

  @override
  String get qurbanEidDaysTitle => 'أيام عيد الأضحى';

  @override
  String get qurbanEidDaysDesc =>
      'يشمل عيد الأضحى الأيام من العاشر إلى الثالث عشر من ذي الحجة. وهي أيام عبادة وذكر لله وصلة للأقارب وتكافل، ولا يُصام فيها.';

  @override
  String get qurbanEidPrayerTitle => 'صلاة العيد';

  @override
  String get qurbanEidPrayerDesc =>
      'صلاة العيد ركعتان بلا أذان ولا إقامة، وتكون الخطبة بعدها. وهي واجبة عند الحنفية على من استوفى شروطها، وتؤدى جماعة. ومن العمل الحنفي الشائع ثلاث تكبيرات زوائد في كل ركعة. وقد يختلف الحكم وعدد التكبيرات ومواضعها في المذاهب الأخرى؛ وهي سنة مؤكدة عند الشافعية.';

  @override
  String get qurbanEidTashriqTitle => 'تكبيرات التشريق';

  @override
  String get qurbanEidTashriqDesc =>
      'على القول المختار عند الحنفية، يجب على المسلمين رجالًا ونساءً قول تكبيرة التشريق مرة بعد كل صلاة مفروضة، من فجر يوم عرفة حتى عصر اليوم الرابع من عيد الأضحى شاملًا، وذلك عقب 23 صلاة مفروضة. وتُعد تكبيرات التشريق سنة عند الشافعية.';

  @override
  String get qurbanEidTashriqTextTitle => 'صيغة تكبير التشريق';

  @override
  String get qurbanEidTashriqText =>
      'الله أكبر، الله أكبر، لا إله إلا الله والله أكبر، الله أكبر ولله الحمد.';

  @override
  String get qurbanEidSchoolNote =>
      'يقدم هذا الدليل إرشادات موجزة، وقد تختلف أحكام صلاة العيد والتكبيرات الزوائد وأحكامها بين المذاهب. يمكنك اتباع ممارسة جماعتك المحلية أو الرجوع إلى المصادر الدينية الموثوقة للتفاصيل.';

  @override
  String get hajjHubIntro =>
      'تعرف إلى المفاهيم المشتركة الأساسية للحج وخطوات العمرة. وقد تختلف الأحكام التفصيلية بحسب المذهب ونوع الحج والظروف الشخصية.';

  @override
  String get hajjLearnTitle => 'أدلة الحج والعمرة';

  @override
  String get hajjOfficialInfoTitle => 'المعلومات الرسمية';

  @override
  String get hajjOfficialLinkError => 'تعذر فتح صفحة الحج والعمرة الرسمية.';

  @override
  String get hajjFundamentalsTitle => 'أساسيات الحج';

  @override
  String get hajjFundamentalsMenuDesc =>
      'تعرف إلى الإحرام والمواقيت والطواف والسعي وعرفة ومزدلفة ومنى.';

  @override
  String get hajjFundamentalsIntro =>
      'يعرّف هذا الدليل بالمواقع والشعائر الأساسية للحج، ولا يشكل فتوى شخصية أو برنامجًا شاملًا يومًا بيوم.';

  @override
  String get hajjFundamentalsTopicsTitle => 'مفاهيم أساسية';

  @override
  String get hajjFundamentalsMeaningTitle => 'معنى الحج ووجوبه';

  @override
  String get hajjFundamentalsMeaningDesc =>
      'الحج أحد أركان الإسلام الخمسة، ويجب مرة في العمر على المسلم الذي يستوفي شروط الاستطاعة الشرعية. وتُؤدى مناسكه في الموسم المحدد بمكة المكرمة والمواقع المحيطة بها.';

  @override
  String get hajjFundamentalsIhramTitle => 'الإحرام والميقات';

  @override
  String get hajjFundamentalsIhramDesc =>
      'الإحرام حالة عبادة يدخل فيها الشخص بنية الحج أو العمرة. وعلى من يأتي من خارج المواقيت بقصد الحج أو العمرة الإحرام قبل تجاوز الميقات المحدد له. وعند الحنفية تُعد النية والتلبية معًا من أركان الإحرام، بينما يختلف الحكم الفقهي للتلبية في المذاهب الأخرى.';

  @override
  String get hajjFundamentalsTawafTitle => 'الطواف';

  @override
  String get hajjFundamentalsTawafDesc =>
      'الطواف سبعة أشواط حول الكعبة، تبدأ من محاذاة الحجر الأسود وتكون الكعبة خلالها على اليسار. وللحج أنواع مختلفة من الطواف، منها طواف الزيارة أو الإفاضة وهو من أركانه.';

  @override
  String get hajjFundamentalsSayTitle => 'السعي';

  @override
  String get hajjFundamentalsSayDesc =>
      'السعي سبعة أشواط بين الصفا والمروة، تبدأ من الصفا وتنتهي بالمروة. ويختلف تصنيفه الفقهي وبعض شروطه التفصيلية بين المذاهب.';

  @override
  String get hajjFundamentalsArafatTitle => 'عرفات';

  @override
  String get hajjFundamentalsArafatDesc =>
      'الوقوف بعرفة في وقته المعتبر من أركان الحج. وإذا فات الوقوف الصحيح بعرفة فلا يكتمل حج ذلك العام.';

  @override
  String get hajjFundamentalsMuzdalifahTitle => 'مزدلفة';

  @override
  String get hajjFundamentalsMuzdalifahDesc =>
      'يتوجه الحجاج بعد عرفات إلى مزدلفة ضمن المناسك. ويختلف الحكم الفقهي للوقوف بمزدلفة وتفاصيل وقته المعتبر، ولا سيما الحد الأدنى للمدة، بين المذاهب.';

  @override
  String get hajjFundamentalsMinaTitle => 'منى والجمرات';

  @override
  String get hajjFundamentalsMinaDesc =>
      'منى مركز كثير من مناسك أيام الحج، وفيها يُؤدى رمي الجمرات. وقد يختلف وقت هذه الأعمال وترتيبها وأحكامها التفصيلية حسب اليوم ونوع الحج والمذهب.';

  @override
  String get hajjFundamentalsReleaseTitle => 'الحلق أو التقصير والتحلل';

  @override
  String get hajjFundamentalsReleaseDesc =>
      'حلق الشعر أو تقصيره في المرحلة المناسبة من الحج جزء من التحلل من محظورات الإحرام. وتختلف التفاصيل الفقهية لترتيب النحر والرمي والحلق والطواف وآثار تغيير هذا الترتيب بين المذاهب.';

  @override
  String get hajjFundamentalsSchoolNote =>
      'تعرّف هذه الشاشة بالمفاهيم الأساسية المشتركة للحج. قد يختلف الترتيب المحدد والأحكام التفصيلية بحسب نوع الحج والمذهب والظروف الشخصية. وتتناول أدلة منفصلة أنواع الحج وخطواته اليومية.';

  @override
  String get hajjUmrahSourceNote =>
      'أُعدّت المعلومات الدينية أساسًا بالاعتماد على ما نشرته رئاسة الشؤون الدينية التركية والمجلس الأعلى للشؤون الدينية.';

  @override
  String get umrahGuideTitle => 'دليل العمرة';

  @override
  String get umrahGuideMenuDesc =>
      'تعلم خطوات العمرة الأساسية: الإحرام والطواف والسعي والتحلل.';

  @override
  String get umrahGuideIntro =>
      'تتكون العمرة من شعائر أساسية تشمل الإحرام والطواف والسعي والتحلل. يشرح هذا الدليل التسلسل المشترك دون عرض التفاصيل الخاصة بمذهب معين على أنها أحكام عامة.';

  @override
  String get umrahGuideStepsTitle => 'الخطوات الأساسية للعمرة';

  @override
  String get umrahGuideStep1Title => '1. الإحرام';

  @override
  String get umrahGuideStep1Desc =>
      'أحرم للعمرة قبل تجاوز الميقات المحدد لك. والإحرام ليس مجرد لبس لباسه، بل حالة عبادة تدخل فيها بالنية. وتختلف تفاصيل التلبية وبعض أحكام الإحرام بين المذاهب.';

  @override
  String get umrahGuideStep2Title => '2. الطواف';

  @override
  String get umrahGuideStep2Desc =>
      'طف بالكعبة سبعة أشواط طواف العمرة. ويعد الطواف من أركان العمرة الأساسية في جميع المذاهب.';

  @override
  String get umrahGuideStep3Title => '3. السعي';

  @override
  String get umrahGuideStep3Desc =>
      'اسعَ بين الصفا والمروة سبعة أشواط: أربع انتقالات من الصفا إلى المروة وثلاث من المروة إلى الصفا، لتنتهي بالمروة. ويختلف الحكم الفقهي التفصيلي للسعي بين المذاهب.';

  @override
  String get umrahGuideStep4Title => '4. الحلق أو التقصير والتحلل';

  @override
  String get umrahGuideStep4Desc =>
      'بعد إتمام مناسك العمرة، احلق شعرك أو قصّره حسب حالتك لتتحلل من الإحرام. وقد يختلف المقدار المطلوب والأحكام التفصيلية بحسب المذهب والظروف الشخصية.';

  @override
  String get umrahGuideSchoolNote =>
      'هذه الشاشة تسلسل تعليمي أساسي وليست فتوى خاصة. وتستدعي المناسك الناقصة أو المرض أو الحيض أو خطأ الميقات أو الأحوال الموجبة للفدية وغيرها من الحالات الخاصة تقييمًا فقهيًا مفصلًا.';

  @override
  String get hajjTypesTitle => 'أنواع الحج';

  @override
  String get hajjTypesMenuDesc =>
      'قارن بين حج الإفراد والتمتع والقران وتعرف إلى الفروق الأساسية.';

  @override
  String get hajjTypesIntro =>
      'يمكن أداء الحج على وجه الإفراد أو التمتع أو القران. وتتمحور الفروق حول الجمع بين العمرة والحج، والتحلل بينهما، ووجوب هدي الشكر.';

  @override
  String get hajjTypesThreeTitle => 'أنواع الحج الثلاثة';

  @override
  String get hajjTypeIfradTitle => 'حج الإفراد';

  @override
  String get hajjTypeIfradDesc =>
      'الإفراد هو أداء الحج وحده دون عمرة ضمن موسم الحج نفسه. يُحرم الحاج بنية الحج ويبقى على إحرامه خلال المناسك المعنية. ولا يلزمه هدي الشكر لمجرد أداء حج الإفراد.';

  @override
  String get hajjTypeTamattuTitle => 'حج التمتع';

  @override
  String get hajjTypeTamattuDesc =>
      'في التمتع يُحرم الحاج أولًا للعمرة خلال موسم الحج، ويتمها ثم يتحلل. وبعد ذلك يُحرم للحج من جديد قبل الوقوف بعرفة. ويلزم المتمتع هدي الشكر وفق الشروط المعتبرة.';

  @override
  String get hajjTypeQiranTitle => 'حج القران';

  @override
  String get hajjTypeQiranDesc =>
      'في القران ينوي الحاج العمرة والحج معًا في إحرام واحد. وبعد إتمام مناسك العمرة يستمر بالإحرام نفسه إلى الحج دون التحلل بينهما. ويلزم القارن هدي الشكر وفق الشروط المعتبرة.';

  @override
  String get hajjTypesNote =>
      'تتفق الأنواع الثلاثة في المناسك الأساسية للحج، لكنها تختلف في النية والإحرام وعلاقة العمرة بالحج. وتتضمن أحكام الانتقال بين الأنواع والحالات الخاصة تفاصيل مذهبية؛ لذا استعن بالإرشاد المؤهل عند أداء الحج فعليًا.';

  @override
  String get hajjDaysTitle => 'أيام الحج';

  @override
  String get hajjDaysMenuDesc =>
      'تعرف بإيجاز إلى المناسك الأساسية من 8 إلى 13 ذي الحجة.';

  @override
  String get hajjDaysIntro =>
      'هذه الشاشة نظرة تعليمية عامة إلى أيام الحج، وليست برنامج سفر مباشرًا. قد تختلف ساعات التنقل الدقيقة والرخص وترتيب بعض المناسك بحسب المذهب ونوع الحج والحالة الصحية والزحام وتعليمات التنظيم الرسمي.';

  @override
  String get hajjDaysFlowTitle => 'مسار الحج الأساسي';

  @override
  String get hajjDay8Title => '8 ذو الحجة · يوم التروية';

  @override
  String get hajjDay8Desc =>
      'إذا لم يكن المتمتعون قد أحرموا للحج بعد، فإنهم يحرمون في هذا اليوم أو قبله. ويستعد الحجاج للمناسك في المسار المعتاد ويتجهون نحو منى قبل يوم عرفة.';

  @override
  String get hajjDay9Title => '9 ذو الحجة · يوم عرفة';

  @override
  String get hajjDay9Desc =>
      'الوقوف بعرفة في وقته الصحيح ركن من أركان الحج. ثم يتوجه الحجاج إلى مزدلفة ويؤدون الوقوف بها ضمن المناسك، مع اختلاف التفاصيل الزمنية بين المذاهب.';

  @override
  String get hajjDay10Title => '10 ذو الحجة · أول أيام العيد';

  @override
  String get hajjDay10Desc =>
      'يشمل التسلسل الشائع رمي جمرة العقبة، وهدي الشكر للمتمتع والقارن، والحلق أو التقصير، وطواف الزيارة. ويختلف حكم ترتيب هذه الأعمال بين المذاهب، وتتبنى الفتاوى والتطبيقات الحديثة لرئاسة الشؤون الدينية التركية رأيًا لا يعد كل تغيير في الترتيب مخالفة تستوجب الفدية.';

  @override
  String get hajjDays11And12Title => '11–12 ذو الحجة · أيام التشريق';

  @override
  String get hajjDays11And12Desc =>
      'تستمر في هذه الأيام مناسك منى والجمرات، وتُرمى الجمرات الثلاث ضمن أعمال الحج. وقد تختلف تفاصيل الأوقات المعتبرة والرخص عند الازدحام أو المرض أو العجز.';

  @override
  String get hajjDay13Title => '13 ذو الحجة · آخر أيام التشريق';

  @override
  String get hajjDay13Desc =>
      'قد يكون بعض الحجاج أكملوا أعمال منى من قبل. ومن استمر في الإقامة بمنى فقد تتعلق به أعمال رمي الجمرات في اليوم الرابع من العيد أيضًا. ولأن وقت نشوء هذا الالتزام يختلف بين المذاهب، لا يُصدر التطبيق حكمًا آليًا خاصًا بكل شخص.';

  @override
  String get hajjDaysNote =>
      'استخدم هذه الشاشة خريطة تعليمية فقط؛ فهي لا تحل محل تعليمات مشرف الحملة والتوجيهات الرسمية الحديثة والإرشاد الديني المؤهل. وتتطلب الأوقات والرخص المرتبطة بالزحام والأحوال التي تستوجب الفدية تقييمًا شخصيًا.';

  @override
  String get ihramRulesTitle => 'أحكام الإحرام';

  @override
  String get ihramRulesMenuDesc =>
      'تعرف إلى معنى الإحرام وأبرز المحظورات أثناءه.';

  @override
  String get ihramRulesIntro =>
      'الإحرام ليس مجرد لباس، بل حالة عبادة يدخل فيها الشخص للحج أو العمرة. وتصير بعض الأعمال المباحة عادةً محظورة مؤقتًا خلال الإحرام. وقد يختلف أثر المخالفة بحسب الفعل والظروف والمذهب.';

  @override
  String get ihramRulesTopicsTitle => 'أثناء الإحرام';

  @override
  String get ihramRulesMeaningTitle => 'الإحرام حالة عبادة';

  @override
  String get ihramRulesMeaningDesc =>
      'يبدأ الإحرام بالنية الشرعية للحج أو العمرة. وعند الحنفية تعد النية والتلبية معًا من أركانه، بينما يختلف حكم التلبية في المذاهب الأخرى. ولا يكفي لبس ثياب الإحرام وحده للدلالة على تحقق هذه الحالة بكامل شروطها.';

  @override
  String get ihramRulesClothingTitle => 'الملابس';

  @override
  String get ihramRulesClothingDesc =>
      'تختلف أحكام اللباس للمحرم بين الرجال والنساء. يترك الرجال الملابس المفصلة على هيئة البدن ويستخدمون إزارًا ورداءً. أما المرأة فلا يلزمها لباس إحرام خاص من قطعتين، بل تواصل ارتداء ثيابها الموافقة للستر الشرعي. وتحتاج أحوال التغطية الخاصة والدعم الطبي والضرورة إلى تقييم مستقل.';

  @override
  String get ihramRulesHairNailsTitle => 'الشعر والأظافر';

  @override
  String get ihramRulesHairNailsDesc =>
      'إزالة الشعر أو شعر الجسم عمدًا وقص الأظافر من محظورات الإحرام. وقد يؤثر التساقط التلقائي والضرورة الطبية ومقدار ما أزيل في الحكم، لذلك لا يحسب التطبيق الفدية تلقائيًا.';

  @override
  String get ihramRulesFragranceTitle => 'العطور ومنتجات العناية';

  @override
  String get ihramRulesFragranceDesc =>
      'يُحظر على المحرم استخدام العطر أو الروائح بقصد التطيب. وقد تخضع بعض مستحضرات التجميل والزينة لأحكام الإحرام أيضًا، بينما تُقيَّم الأدوية والمراهم والكريمات المستخدمة للعلاج تقييمًا منفصلًا.';

  @override
  String get ihramRulesCleanlinessTitle => 'الاستحمام والنظافة';

  @override
  String get ihramRulesCleanlinessDesc =>
      'لا يمنع الإحرام الاستحمام أو الاغتسال. واختيار مواد تنظيف غير معطرة احتياط يسير. وتفرّق توضيحات رئاسة الشؤون الدينية التركية بين قصد التنظيف المعتاد وقصد التطيب.';

  @override
  String get ihramRulesIntimacyTitle => 'العلاقة الزوجية';

  @override
  String get ihramRulesIntimacyDesc =>
      'الجماع من المحظورات الجسيمة المتعلقة بالإحرام. وقد تستمر بعض المحظورات المرتبطة به في الحج حتى بعد التحلل الأول إلى حين أداء طواف الزيارة الواجب. ويتطلب حكم أي واقعة فعلية تقييمًا فقهيًا خاصًا.';

  @override
  String get ihramRulesPenaltyNote =>
      'لا تستخدم هذه الصفحة لتحديد فديتك بنفسك. فقد يختلف أثر مخالفة الإحرام بحسب نوع الفعل ومقداره ومدته والعمد أو النسيان والضرورة ونوع الحج والمذهب.';

  @override
  String get hajjSpecialCasesTitle => 'حالات شائعة في الحج والعمرة';

  @override
  String get hajjSpecialCasesMenuDesc =>
      'تعرف إلى الأخطاء الشائعة والحالات التي تحتاج إلى تقييم ديني خاص.';

  @override
  String get hajjSpecialCasesIntro =>
      'لا يمكن الإجابة بأمان عن بعض مسائل الحج والعمرة بقاعدة عامة واحدة. يوضح هذا الدليل حالات شائعة ويشير إلى مواضع عدم كفاية قائمة التحقق العامة.';

  @override
  String get hajjSpecialCasesTopicsTitle => 'حالات شائعة';

  @override
  String get hajjSpecialMiqatTitle => 'تجاوز الميقات دون إحرام';

  @override
  String get hajjSpecialMiqatDesc =>
      'يعتمد ما يلزم من تجاوز الميقات بنية الحج أو العمرة دون إحرام على الأعمال التي فعلها بعد ذلك. وقد يؤثر الرجوع إلى ميقات معتبر قبل بدء المناسك في الحكم. بدلًا من تقدير الفدية عبر التطبيق، استشر مرشدًا دينيًا مؤهلًا قبل المتابعة إن أمكن.';

  @override
  String get hajjSpecialMenstruationTitle => 'الحيض أو النفاس';

  @override
  String get hajjSpecialMenstruationDesc =>
      'لا يمنع الحيض أو النفاس المرأة من الدخول في الإحرام، لكن للطواف أحكام طهارة مستقلة قد تختلف نتائجها بحسب المذهب والظروف. لا تفترضي بطلان الحج أو العمرة كله، بل اطلبي إرشادًا مؤهلًا.';

  @override
  String get hajjSpecialForgottenViolationTitle =>
      'وقوع محظور نسيانًا أو جهلًا';

  @override
  String get hajjSpecialForgottenViolationDesc =>
      'لا يتفق جميع المذاهب على آثار النسيان أو الجهل بالحكم. فقد تختلف التقديرات الحنفية والمالكية والشافعية والحنبلية، وبعض المذاهب تميز أيضًا بين أنواع المحظورات. دوّن ما حدث ولا تجزم بنفسك بوجوب الفدية أو سقوطها.';

  @override
  String get hajjSpecialMedicalNeedTitle => 'المرض أو الضرورة الطبية';

  @override
  String get hajjSpecialMedicalNeedDesc =>
      'لا تترك العلاج الطبي الضروري بسبب الإحرام. تُقيَّم الأدوية والكريمات المستخدمة للعلاج بصورة مختلفة عن منتجات الزينة. وإذا استلزم العلاج فعلًا محظورًا عادةً، فاحصل أولًا على الرعاية الصحية اللازمة ثم قيّم الحكم الديني منفصلًا.';

  @override
  String get hajjSpecialCrowdingTitle =>
      'الازدحام أو كبر السن أو المشقة البدنية';

  @override
  String get hajjSpecialCrowdingDesc =>
      'قد توجد رخص شرعية للمشقات الحقيقية في الحج. وفي التوجيهات الحديثة لرئاسة الشؤون الدينية التركية لا يعد تأخير طواف الزيارة بسبب الازدحام الشديد أو الشيخوخة أو المرض موجبًا للفدية تلقائيًا. اتبع تعليمات التنظيم الرسمية والإرشاد الديني المؤهل أثناء الأداء الفعلي.';

  @override
  String get hajjSpecialEarlyHaircutTitle => 'حلق الشعر مبكرًا';

  @override
  String get hajjSpecialEarlyHaircutDesc =>
      'لا يعني قص الشعر في كل الأحوال اكتمال الحج أو العمرة أو تحقق التحلل بصورة صحيحة. ويعتمد الحكم على المناسك المنجزة حتى تلك اللحظة وعلى المذهب. اطلب توجيهًا خاصًا بالحالة بدلًا من افتراض انتهاء العبادة.';

  @override
  String get hajjSpecialCasesNote =>
      'يتجنب هذا الدليل عمدًا تحديد الفدية. إذا فات نسك أو تغير ترتيبه، أو وجدت حالات مرض أو حيض أو ازدحام أو مخالفة لمحظورات الإحرام، فارجع إلى المعلومات الرسمية الحالية وإلى إرشاد ديني مؤهل قادر على تقييم الواقعة كاملة.';

  @override
  String get manualLocationTitle => 'تحديد الموقع يدويًا';

  @override
  String get manualLocationDescription =>
      'إذا تعذر على جهازك تحديد موقع دقيق، فأدخل خط العرض وخط الطول من خريطة تثق بها.';

  @override
  String get manualLocationButton => 'إدخال الإحداثيات يدويًا';

  @override
  String get manualLatitudeLabel => 'خط العرض';

  @override
  String get manualLongitudeLabel => 'خط الطول';

  @override
  String get manualCoordinateRequired => 'أدخل رقمًا صالحًا.';

  @override
  String get manualLatitudeRange => 'يجب أن يقع خط العرض بين -90 و90.';

  @override
  String get manualLongitudeRange => 'يجب أن يقع خط الطول بين -180 و180.';

  @override
  String get manualLocationSave => 'استخدام هذا الموقع';

  @override
  String get manualLocationSaveFailed =>
      'تعذر حفظ هذا الموقع. تحقق من الإحداثيات وحاول مرة أخرى.';

  @override
  String get locationAccuracyInsufficientMessage =>
      'الموقع الذي قدمه الجهاز تقريبي جدًا ولا يكفي لحساب مواقيت صلاة موثوقة. حاول مرة أخرى أو أدخل الإحداثيات يدويًا.';

  @override
  String get locationServiceDisabledMessage =>
      'خدمات الموقع متوقفة على هذا الجهاز.';

  @override
  String get locationPermissionDeniedMessage =>
      'لم يُمنح إذن الموقع. يمكنك السماح بالوصول إلى الموقع أو إدخال الإحداثيات يدويًا.';

  @override
  String get locationPermissionDeniedForeverMessage =>
      'الوصول إلى الموقع محظور في إعدادات النظام أو المتصفح. يمكنك تغيير الإذن هناك أو إدخال الإحداثيات يدويًا.';

  @override
  String get locationTimeoutMessage =>
      'تعذر الحصول على موقع بالدقة الكافية في الوقت المحدد. حاول مرة أخرى أو أدخل الإحداثيات يدويًا.';

  @override
  String get locationInvalidCoordinatesMessage => 'إحداثيات الموقع غير صالحة.';

  @override
  String get locationTimezoneErrorMessage =>
      'تعذر تحديد المنطقة الزمنية لهذا الموقع.';

  @override
  String get locationSaveFailedMessage => 'تعذر حفظ الموقع المختار.';

  @override
  String get prayerLocationUnavailableMessage =>
      'يلزم تحديد موقع لحساب مواقيت الصلاة. حدّث موقع الجهاز أو أدخل الإحداثيات يدويًا.';

  @override
  String get privacyReligiousProgressTitle => 'سجلات التقدم الديني الاختيارية';

  @override
  String get privacyReligiousProgressDesc =>
      'يشمل التسجيل المحلي الاختياري للتقدم الديني علامات «عباداتي» (بما في ذلك الأهداف الشخصية والملاحظات اليومية)، وخطوات الزيارة أو الاطلاع في رحلة المسلم الجديد، وآخر آية قُرئت والعلامات المرجعية في القرآن، وتقدم تعلم ألف باء. يمكنك قراءة القرآن ودراسة ألف باء واستخدام الميزات الأخرى دون منح الموافقة. لا تُرسل هذه السجلات إلى حساب IslamFull أو إلى خدمة تحليلية. يمكنك سحب موافقتك في أي وقت وحذف السجلات من جهازك. وعند تغيير نطاق الموافقة لا تُعد الموافقة القديمة سارية تلقائيًا، وتُحذف سجلات التقدم الديني المحلية السابقة قبل الحصول على موافقة جديدة.';

  @override
  String get privacyReligiousProgressAllow => 'السماح بحفظ التقدم محليًا';

  @override
  String get privacyReligiousProgressWithdraw => 'سحب الموافقة وحذف التقدم';

  @override
  String get privacyReligiousProgressWithdrawConfirmTitle =>
      'هل تريد حذف سجلات التقدم الديني المحلية؟';

  @override
  String get privacyReligiousProgressWithdrawConfirmDesc =>
      'سيحذف هذا الإجراء تقدم «عباداتي» و«رحلة المسلم الجديد» وتقدم تعلم ألف باء وآخر آية قُرئت والعلامات المرجعية للقرآن من هذا الجهاز، ويوقف تسجيل تقدم محلي جديد ويعطّل تذكير سجل العبادة الاختياري. سيظل بإمكانك قراءة القرآن ودراسة دروس ألف باء والوصول إلى الأدلة التعليمية ومواقيت الصلاة.';

  @override
  String get privacyReligiousProgressActionFailed =>
      'تعذر تحديث إعداد الخصوصية. يُرجى المحاولة مرة أخرى.';

  @override
  String get activityReligiousProgressConsentDesc =>
      'لتسجيل الصلوات اليومية وتلاوة القرآن والذكر والصيام وأهداف العبادة الشخصية وملاحظاتك في هذا القسم، اسمح بحفظ التقدم محليًا بشكل اختياري. تبقى هذه السجلات على هذا الجهاز فقط وليست مطلوبة لاستخدام IslamFull.';

  @override
  String get journeyReligiousProgressConsentDesc =>
      'يمكن لتطبيق IslamFull تذكر خطوات التعلم التي زرتها أو حددتها «تم الاطلاع» على هذا الجهاز فقط. حفظ تقدم رحلة المسلم الجديد اختياري، ويمكن استخدام الأدلة التعليمية دون هذا الإذن.';

  @override
  String get quranLocalProgressConsentDesc =>
      'يمكنك السماح بحفظ تقدم القراءة المحلي اختياريًا لتذكر آخر آية قرأتها وعلاماتك المرجعية على جهازك. يمكنك قراءة القرآن دون السماح بذلك.';

  @override
  String get quranBookmarkConsentRequired =>
      'لحفظ علامة مرجعية، يُرجى السماح بحفظ التقدم المحلي الاختياري من قسم الخصوصية.';

  @override
  String get locationOpenDeviceSettings => 'فتح إعدادات الموقع';

  @override
  String get locationOpenAppSettings => 'فتح إعدادات التطبيق';

  @override
  String prayerNotificationAtTime(String prayerName) {
    return 'حان وقت صلاة $prayerName.';
  }

  @override
  String get homeLocationSetupTitle => 'حدّد موقعك';

  @override
  String get homeLocationSetupDescription =>
      'يستخدم IslamFull موقعك لحساب مواقيت الصلاة واتجاه القبلة. يمكنك أيضًا إدخال الإحداثيات يدويًا.';

  @override
  String get homeUseCurrentLocation => 'استخدام موقعي الحالي';

  @override
  String get homeNotificationSetupTitle => 'ابقَ على اطلاع بمواقيت الصلاة';

  @override
  String get homeNotificationSetupDescription =>
      'اسمح بالإشعارات لتلقي تذكير قبل الصلاة وتنبيه عند دخول وقتها. يمكنك تغيير هذا الخيار لاحقًا من الإعدادات.';

  @override
  String get homeEnableNotifications => 'تفعيل الإشعارات';

  @override
  String get homeNotificationLater => 'ليس الآن';

  @override
  String get tasbihDigitalTab => 'السبحة الرقمية';

  @override
  String get tasbihPhysicalTab => 'السبحة التقليدية';

  @override
  String get tasbihResetConfirmation => 'هل أنت متأكد من إعادة ضبط العدّاد؟';

  @override
  String get tasbihTapToCount => 'اضغط لزيادة العدّاد';

  @override
  String get tasbihPhysicalStart => 'بداية السبحة';

  @override
  String get tasbihPhysicalStartHint => 'اسحب الخرز إلى الأسفل للمتابعة';

  @override
  String get tasbihPhysicalSeparator => 'الفاصل (علامة)';

  @override
  String get tasbihPhysicalContinue => 'تابع';

  @override
  String get tasbihDhikrSubhanallah => 'سبحان الله';

  @override
  String get tasbihDhikrAlhamdulillah => 'الحمد لله';

  @override
  String get tasbihDhikrAllahuAkbar => 'الله أكبر';

  @override
  String tasbihTotalProgress(int current, int total) {
    return '$current من $total';
  }

  @override
  String tasbihSegmentProgress(String dhikr, int current) {
    return '$dhikr ($current/33)';
  }

  @override
  String get homeUpcomingReligiousDaysTitle => 'الأيام الدينية القادمة';

  @override
  String religiousDaysCalendarFootnote(int startYear, int endYear) {
    return 'تقويم تركيا — رئاسة الشؤون الدينية ($startYear–$endYear)';
  }

  @override
  String get religiousDaysCategoryKandil => 'الليلة المباركة القادمة';

  @override
  String get religiousDaysCategoryBayram => 'العيد القادم';

  @override
  String get religiousDaysCategoryReligiousDay => 'اليوم الديني القادم';

  @override
  String get religiousDaysCountdownToday => 'اليوم';

  @override
  String get religiousDaysCountdownTonight => 'هذا المساء';

  @override
  String get religiousDaysCountdownTomorrow => 'غدًا';

  @override
  String religiousDaysCountdownInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'بقي $days يوم',
      many: 'بقي $days يومًا',
      few: 'بقي $days أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String religiousDaysBayramOngoing(int day) {
    return 'العيد مستمر · اليوم $day';
  }

  @override
  String religiousDaysEveningStart(String weekday) {
    return 'مساء $weekday';
  }

  @override
  String religiousDaysCalendarOutdated(int year) {
    return 'لا يتوفر بعد تقويم محدّث للأيام الدينية لتركيا (رئاسة الشؤون الدينية) لما بعد عام $year.';
  }

  @override
  String religiousDaysCategoryNoUpcoming(int startYear, int endYear) {
    return 'لا توجد تواريخ أخرى ضمن تقويم $startYear–$endYear المرفق';
  }

  @override
  String get religiousDaysLoadFailed => 'تعذّر تحميل تقويم الأيام الدينية.';

  @override
  String get religiousDayMiracKandili => 'ليلة الإسراء والمعراج';

  @override
  String get religiousDayBeratKandili => 'ليلة النصف من شعبان (البراءة)';

  @override
  String get religiousDayRamazanBaslangici => 'بداية شهر رمضان';

  @override
  String get religiousDayKadirGecesi => 'ليلة القدر';

  @override
  String get religiousDayRamazanBayramiArefesi => 'وقفة عيد الفطر';

  @override
  String get religiousDayRamazanBayrami => 'عيد الفطر';

  @override
  String get religiousDayKurbanBayramiArefesi => 'يوم عرفة';

  @override
  String get religiousDayKurbanBayrami => 'عيد الأضحى';

  @override
  String get religiousDayHicriYilbasi => 'رأس السنة الهجرية';

  @override
  String get religiousDayAsureGunu => 'يوم عاشوراء';

  @override
  String get religiousDayMevlidKandili => 'المولد النبوي الشريف';

  @override
  String get religiousDayUcAylarinBaslangici => 'بداية الأشهر الثلاثة';

  @override
  String get religiousDayRegaibKandili => 'ليلة الرغائب';

  @override
  String get quranSourcesTooltip => 'المصادر والإسناد';

  @override
  String get quranSourcesTitle => 'مصادر القرآن والإسناد';

  @override
  String get quranSourcesIntro =>
      'فيما يلي معلومات المصدر والإسناد للنص القرآني والترجمات المرفقة بالتطبيق.';

  @override
  String get quranSourcesArabicTitle => 'النص العربي للقرآن';

  @override
  String get quranSourcesArabicDescription =>
      'المصدر: مشروع تنزيل. يجب عرض النص العربي دون تعديل مع الحفاظ على الإسناد إلى المصدر.';

  @override
  String get quranSourcesArabicLicense =>
      'الترخيص: Creative Commons Attribution 3.0 (CC BY 3.0).';

  @override
  String get quranSourcesTanzilLinkLabel => 'فتح موقع تنزيل';

  @override
  String get quranSourcesTanzilLicenseLinkLabel => 'عرض شروط ترخيص تنزيل';

  @override
  String get quranSourcesTurkishTitle => 'الترجمة التركية';

  @override
  String get quranSourcesTurkishDescription =>
      'المترجم / الناشر: فريق مركز رواد للترجمة (بالتعاون مع جمعية الدعوة بالربوة وجمعية خدمة المحتوى الإسلامي باللغات وموقع IslamHouse.com). المصدر: QuranEnc.com (موسوعة القرآن الكريم) — الإصدار V1.0.4 (2025-09-28). يُعرض النص كما هو دون تعديل أو إضافة أو حذف.';

  @override
  String get quranSourcesTurkishLicense =>
      'الترخيص وشروط إعادة النشر: تُعرض الترجمة دون اتصال وفق سياسة إعادة النشر لموقع QuranEnc.com وIslamHouse مع الحفاظ على النص والمصدر ورقم الإصدار (V1.0.4). يمكن إرسال الملاحظات إلى info@quranenc.com.';

  @override
  String get quranSourcesTurkishLinkLabel =>
      'فتح الترجمة التركية على QuranEnc.com';

  @override
  String get quranSourcesEnglishTitle => 'الترجمة الإنجليزية';

  @override
  String get quranSourcesEnglishDescription =>
      'المترجم / الناشر: فريق مركز رواد للترجمة (بالتعاون مع جمعية الدعوة بالربوة وجمعية خدمة المحتوى الإسلامي باللغات وموقع IslamHouse.com). المصدر: QuranEnc.com (موسوعة القرآن الكريم) — الإصدار V1.0.22 (2026-12-09). يُعرض النص كما هو دون تعديل أو إضافة أو حذف.';

  @override
  String get quranSourcesEnglishLicense =>
      'الترخيص وشروط إعادة النشر: تُعرض الترجمة دون اتصال وفق سياسة إعادة النشر لموقع QuranEnc.com وIslamHouse مع الحفاظ على النص والمصدر ورقم الإصدار (V1.0.22). يمكن إرسال الملاحظات إلى info@quranenc.com.';

  @override
  String get quranSourcesEnglishLinkLabel =>
      'فتح الترجمة الإنجليزية على QuranEnc.com';

  @override
  String get quranSourcesPolicyLinkLabel => 'عرض سياسة إعادة النشر';

  @override
  String appVersionLabel(String version) {
    return 'الإصدار: $version';
  }

  @override
  String quranSurahNumber(int number) {
    return 'سورة $number';
  }

  @override
  String get activityReminderEnabled => 'تذكير سجل العبادات اليومي';

  @override
  String get activityReminderTime => 'وقت تذكير العبادات';

  @override
  String get activityReminderNotificationTitle => 'سجل العبادات اليومي';

  @override
  String get activityReminderNotificationBody =>
      'خصّص لحظة هادئة لتحديث صلواتك وعباداتك لهذا اليوم.';

  @override
  String get activityTabDaily => 'اليومي';

  @override
  String get activityTabCalendar => 'التقويم';

  @override
  String get activityTabInsights => 'التقييم';

  @override
  String get activityPreviousDay => 'اليوم السابق';

  @override
  String get activityNextDay => 'اليوم التالي';

  @override
  String get activityBackToToday => 'العودة إلى اليوم';

  @override
  String get activityDailySummaryTitle => 'ملخص اليوم';

  @override
  String activityDailyRecordedProgress(int recorded, int total) {
    return 'تم تسجيل $recorded من أصل $total عبادات';
  }

  @override
  String get activityDailyUnrecordedHint =>
      'لم تُسجّل عبادات لهذا اليوم بعد. اضغط على أي بند أدناه لتسجيله.';

  @override
  String get activityMarkAllPrayers => 'تحديد الكل';

  @override
  String get activityClearDay => 'مسح اليوم';

  @override
  String get activityClearDayConfirmTitle => 'مسح سجلات هذا اليوم؟';

  @override
  String get activityClearDayConfirmDesc =>
      'سيؤدي ذلك إلى إزالة جميع سجلات العبادات والملاحظات للتاريخ المحدد. يمكنك التراجع فورًا.';

  @override
  String get activityDayClearedMessage => 'تم مسح سجلات اليوم.';

  @override
  String get activityUndo => 'تراجع';

  @override
  String get activityCancel => 'إلغاء';

  @override
  String get activityCoreWorshipSection => 'عبادات يومية';

  @override
  String get activityDhikr => 'الدعاء والذكر';

  @override
  String get activityFasting => 'الصيام';

  @override
  String get activityPersonalGoalsSection => 'أهداف العبادة الشخصية';

  @override
  String get activityManageGoals => 'إدارة الأهداف';

  @override
  String get activityAddGoal => 'إضافة هدف شخصي';

  @override
  String get activityEditGoal => 'تعديل الهدف';

  @override
  String get activityDeleteGoal => 'حذف الهدف';

  @override
  String get activityGoalNameLabel => 'اسم الهدف';

  @override
  String get activityGoalNameHint => 'مثال: صلاة الضحى أو صدقة يومية';

  @override
  String get activityGoalIconLabel => 'الأيقونة';

  @override
  String get activityGoalSuggestionsLabel => 'اقتراحات';

  @override
  String get activityGoalDuplicateError => 'يوجد هدف بهذا الاسم بالفعل.';

  @override
  String get activityPersonalGoalsEmptyDesc =>
      'يمكنك اختياريًا إضافة عباداتك الخاصة مثل صلاة الضحى أو التهجد أو الصلاة على النبي أو الصدقة لمتابعتها بوتيرتك الخاصة.';

  @override
  String get activityPresetDuha => 'صلاة الضحى';

  @override
  String get activityPresetTahajjud => 'صلاة التهجد';

  @override
  String get activityPresetCharity => 'الصدقة';

  @override
  String get activityPresetSalawat => 'الصلاة على النبي';

  @override
  String get activityPresetAdhkar => 'أذكار الصباح والمساء';

  @override
  String get activityIconSparkle => 'ذكر';

  @override
  String get activityIconSun => 'نهار';

  @override
  String get activityIconMoon => 'ليل';

  @override
  String get activityIconHeart => 'قلب';

  @override
  String get activityIconBook => 'قراءة';

  @override
  String get activityIconCharity => 'صدقة';

  @override
  String get activityNoteSection => 'ملاحظة شخصية';

  @override
  String get activityAddNoteHint => 'أضف ملاحظة خاصة أو تأملًا لهذا اليوم...';

  @override
  String get activityEditNote => 'ملاحظة اليوم';

  @override
  String get activityNotePlaceholder =>
      'اكتب ملاحظة شخصية قصيرة أو خاطرة شكر (تبقى على هذا الجهاز فقط).';

  @override
  String get activitySave => 'حفظ';

  @override
  String get activityRemoveNote => 'حذف الملاحظة';

  @override
  String get activityPreviousMonth => 'الشهر السابق';

  @override
  String get activityNextMonth => 'الشهر التالي';

  @override
  String get activityLegendRecorded => 'يوم مسجّل';

  @override
  String get activityLegendUnrecorded => 'غير مسجّل';

  @override
  String get activityCalendarHonestyNote =>
      'الأيام غير المحددة تعني فقط عدم وجود سجل محفوظ لها، ولا تُعدّ تقصيرًا في العبادة.';

  @override
  String get activityCalendarNoRecordForDay =>
      'لا يوجد سجل عبادات محفوظ لهذا التاريخ.';

  @override
  String get activityLogThisDay => 'سجّل هذا اليوم';

  @override
  String get activityEditThisDay => 'تعديل هذا اليوم';

  @override
  String activityRecordedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر مسجّل',
      many: '$count عنصرًا مسجّلًا',
      few: '$count عناصر مسجّلة',
      two: 'عنصران مسجّلان',
      one: 'عنصر واحد مسجّل',
      zero: 'لا توجد عناصر مسجّلة',
    );
    return '$_temp0';
  }

  @override
  String get activityMonthEmptyDesc =>
      'لا توجد سجلات محفوظة في هذا الشهر بعد. اختر اليوم أو أي تاريخ سابق أعلاه لإضافة سجل.';

  @override
  String get activityPeriodWeek => 'أسبوعي (7 أيام)';

  @override
  String get activityPeriodMonth => 'شهري (30 يومًا)';

  @override
  String get activityInsightsEmptyTitle => 'لا توجد أيام مسجّلة في هذه الفترة';

  @override
  String get activityInsightsEmptyDesc =>
      'تُحسب التقييمات فقط من الأيام التي تسجّلها. أضف سجلًا في تبويب اليومي لعرض اتجاهاتك الشخصية هنا.';

  @override
  String get activityInsightsGoToDaily => 'الانتقال إلى السجل اليومي';

  @override
  String activityInsightsRecordedScope(int recorded, int total) {
    return 'تم التسجيل في $recorded من أصل $total يومًا';
  }

  @override
  String get activityInsightsHonestNote =>
      'تُحسب جميع المتوسطات والتوزيعات فقط من الأيام التي سجّلتها؛ ولا تُحتسب الأيام غير المسجّلة كتقصير.';

  @override
  String get activityMetricRecordedDays => 'الأيام المسجّلة';

  @override
  String get activityMetricRecordedPrayers => 'الصلوات المسجّلة';

  @override
  String activityAvgPrayersPerRecordedDay(String average) {
    return 'المتوسط $average / 5 في الأيام المسجّلة';
  }

  @override
  String activityDeltaMore(int count) {
    return '+$count مقارنة بالفترة السابقة';
  }

  @override
  String activityDeltaLess(int count) {
    return '-$count مقارنة بالفترة السابقة';
  }

  @override
  String get activityDeltaSame => 'مماثل للفترة السابقة';

  @override
  String get activityTrendTitle => 'اتجاه التسجيل';

  @override
  String activityTrendWeekLabel(int weekNumber) {
    return 'أ$weekNumber';
  }

  @override
  String get activityPrayerDistributionTitle => 'توزيع الصلوات';

  @override
  String get activityGoalsDistributionTitle => 'توزيع الأهداف الشخصية';

  @override
  String get activityErrorInvalidDate => 'التاريخ المحدد غير صالح للتسجيل.';

  @override
  String get activityErrorLoadFailed =>
      'تعذّر تحميل سجلات العبادات حاليًا. يُرجى المحاولة مرة أخرى.';

  @override
  String get activityErrorSaveFailed =>
      'تعذّر حفظ تغييراتك حاليًا. يُرجى المحاولة مرة أخرى.';

  @override
  String get activityErrorHistoryFailed =>
      'تعذّر تحميل بعض السجلات السابقة حاليًا.';

  @override
  String get elifbaTitle => 'ألف باء';

  @override
  String get elifbaMenuDesc =>
      'تعلّم الحروف العربية والحركات وأساسيات قراءة القرآن خطوة بخطوة.';

  @override
  String get elifbaQuranEntryTitle =>
      'هل تبدأ بتعلّم الحروف؟ ابدأ بدروس ألف باء';

  @override
  String get elifbaQuranEntrySubtitle =>
      'دليل مبسّط للمبتدئين من التعرّف على الحروف إلى قراءة الكلمات القصيرة.';

  @override
  String get elifbaScopeBadge => 'للمبتدئين · التمهيد لقراءة القرآن';

  @override
  String get elifbaHubHeadline => 'تعلّم قراءة القرآن خطوة بخطوة';

  @override
  String get elifbaHubSubtitle =>
      'ابدأ بالحروف العربية الثمانية والعشرين، ثم انتقل بهدوء إلى أشكالها والحركات والسكون والشدّة والمدّ وتدريبات القراءة القصيرة.';

  @override
  String get elifbaOverallProgressTitle => 'تقدّمك في التعلّم';

  @override
  String elifbaLessonsProgressCount(int completed, int total) {
    return '$completed / $total درس';
  }

  @override
  String elifbaContinueFrom(String module, String lesson) {
    return 'واصل من: $module · $lesson';
  }

  @override
  String get elifbaStartFirstLessonHint =>
      'ابدأ بالدرس الأول للتعرّف على الحروف العربية بالوتيرة التي تناسبك.';

  @override
  String get elifbaStartButton => 'ابدأ التعلّم';

  @override
  String get elifbaContinueButton => 'متابعة التعلّم';

  @override
  String get elifbaModulesHeader => 'وحدات التعلّم';

  @override
  String elifbaModuleNumberedTitle(int number, String title) {
    return 'الوحدة $number: $title';
  }

  @override
  String get elifbaOpenLessonButton => 'الدروس';

  @override
  String get elifbaPracticeButton => 'تدريب';

  @override
  String get elifbaScopeNoteTitle => 'نطاق هذا القسم';

  @override
  String get elifbaScopeNoteBody =>
      'يركّز هذا القسم على أساسيات ألف باء والتمهيد لقراءة القرآن الكريم، ولا يغني عن دراسة أحكام التجويد المتقدمة أو التلقّي المباشر على يد معلّم متقن.';

  @override
  String get elifbaViewSourcesButton => 'المصادر والمنهج التعليمي';

  @override
  String get elifbaResetAction => 'إعادة ضبط التقدّم';

  @override
  String get elifbaResetConfirmTitle => 'إعادة ضبط تقدّم ألف باء؟';

  @override
  String get elifbaResetConfirmDesc =>
      'سيؤدي هذا إلى مسح الدروس والتدريبات المكتملة في قسم ألف باء على هذا الجهاز لتبدأ من جديد.';

  @override
  String get elifbaModuleLettersTitle => 'التعرّف على الحروف العربية';

  @override
  String get elifbaModuleLettersDesc =>
      'تعرّف على الحروف الثمانية والعشرين وأسمائها وفروق النقاط ومجموعات النطق الأساسية.';

  @override
  String get elifbaModuleFormsTitle => 'أشكال الحروف ومواضعها';

  @override
  String get elifbaModuleFormsDesc =>
      'تعرّف على شكل الحرف منفردًا وفي أول الكلمة ووسطها وآخرها، والحروف التي لا تتصل بما بعدها.';

  @override
  String get elifbaModuleHarakatTitle => 'الحركات القصيرة';

  @override
  String get elifbaModuleHarakatDesc =>
      'اقرأ الحروف مع الفتحة والكسرة والضمة ودرّب نفسك على المقاطع والكلمات القصيرة.';

  @override
  String get elifbaModuleTanwinTitle => 'التنوين';

  @override
  String get elifbaModuleTanwinDesc =>
      'تعرّف على تنوين الفتح وتنوين الكسر وتنوين الضم وقراءتها في أواخر الكلمات.';

  @override
  String get elifbaModuleSukunShaddahTitle => 'السكون والشدّة';

  @override
  String get elifbaModuleSukunShaddahDesc =>
      'اربط الحرف الساكن بما قبله بالسكون، واقرأ الحرف المشدّد بنطقه المزدوج بوضوح.';

  @override
  String get elifbaModuleMaddTitle => 'حروف المدّ';

  @override
  String get elifbaModuleMaddDesc =>
      'تعلّم المدّ الطبيعي بالألف والواو والياء وميّز بين الصوت القصير والصوت الممدود.';

  @override
  String get elifbaModuleReadingTitle => 'تدريبات الكلمات والقراءة القصيرة';

  @override
  String get elifbaModuleReadingDesc =>
      'اجمع الحروف والمقاطع لقراءة كلمات كاملة وعبارات قرآنية قصيرة تمهيدًا للتلاوة.';

  @override
  String elifbaLessonChipLabel(int number) {
    return 'الدرس $number';
  }

  @override
  String get elifbaTapLetterHint =>
      'اضغط على أي حرف لعرض إشارة نطقه وأشكاله الأربعة وقراءته بالحركات.';

  @override
  String get elifbaLamelifNoteTitle => 'ملاحظة حول لا';

  @override
  String get elifbaLamelifNoteBody =>
      'قد تظهر (لا) في بعض الجداول التعليمية، لكنها ليست حرفًا مستقلًا بل هي اجتماع حرف اللام (ل) مع الألف (ا).';

  @override
  String get elifbaLetterFormsHeader => 'أشكال الحرف حسب موضعه';

  @override
  String get elifbaLetterHarakatHeader => 'مع الحركات القصيرة';

  @override
  String get elifbaFormIsolated => 'منفرد';

  @override
  String get elifbaFormInitial => 'في الأول';

  @override
  String get elifbaFormMedial => 'في الوسط';

  @override
  String get elifbaFormFinal => 'في الآخر';

  @override
  String get elifbaTraitHeavy => 'مفخّم';

  @override
  String get elifbaTraitInterdental => 'لثوي';

  @override
  String get elifbaTraitThroat => 'حلقي';

  @override
  String get elifbaTraitNonConnector => 'لا يتصل بما بعده';

  @override
  String get elifbaAudioPlay => 'استمع';

  @override
  String get elifbaAudioUpcomingNote =>
      'لا يتضمن هذا الإصدار الأول تسجيلات صوتية؛ ويُستحسن التدرّب على النطق الصحيح بالاستماع لتلاوة موثوقة أو على يد معلّم متقن.';

  @override
  String get elifbaExamplesHeader => 'أمثلة للقراءة';

  @override
  String get elifbaShortSoundLabel => 'حركة قصيرة';

  @override
  String get elifbaLongSoundLabel => 'صوت ممدود';

  @override
  String get elifbaMarkLessonCompleted => 'تحديد الدرس كمكتمل';

  @override
  String get elifbaLessonCompletedBadge => 'تم إكمال الدرس';

  @override
  String get elifbaPreviousLesson => 'الدرس السابق';

  @override
  String get elifbaNextLesson => 'الدرس التالي';

  @override
  String get elifbaGoToPractice => 'انتقل إلى التدريب';

  @override
  String get elifbaReadyForQuranDesc =>
      'لقد تعرّفت على أساسيات ألف باء. يمكنك فتح سورة الفاتحة متى شعرت بالاستعداد للبدء بتلاوة هادئة ومتأنّية.';

  @override
  String get elifbaOpenQuranButton => 'افتح القرآن الكريم';

  @override
  String get elifbaMarkFatha => 'فتحة';

  @override
  String get elifbaMarkKasra => 'كسرة';

  @override
  String get elifbaMarkDamma => 'ضمة';

  @override
  String get elifbaMarkFathatan => 'تنوين فتح';

  @override
  String get elifbaMarkKasratan => 'تنوين كسر';

  @override
  String get elifbaMarkDammatan => 'تنوين ضم';

  @override
  String get elifbaMarkSukun => 'سكون';

  @override
  String get elifbaMarkShaddah => 'شدّة';

  @override
  String get elifbaMarkMaddAlif => 'ألف المدّ (ا)';

  @override
  String get elifbaMarkMaddWaw => 'واو المدّ (و)';

  @override
  String get elifbaMarkMaddYa => 'ياء المدّ (ي)';

  @override
  String get elifbaLessonAlphabetTitle => 'الحروف العربية الثمانية والعشرون';

  @override
  String get elifbaLessonAlphabetBody =>
      'تُقرأ العربية وتُكتب من اليمين إلى اليسار، وتتألف الأبجدية من ثمانية وعشرين حرفًا. التعرّف الهادئ على شكل كل حرف واسمه هو الأساس لكل ما يلي.';

  @override
  String get elifbaLessonAlphabetTip =>
      'ركّز على أربعة أو خمسة حروف في كل جلسة بدل الاستعجال. اضغط على أي حرف لمعاينة أشكاله وحركاته.';

  @override
  String get elifbaLessonSimilarTitle => 'التمييز بين الحروف المتشابهة';

  @override
  String get elifbaLessonSimilarBody =>
      'تشترك كثير من الحروف العربية في الرسم الأساسي، ويُميَّز بينها بعدد النقاط وموضعها فوق الحرف أو تحته أو داخله.';

  @override
  String get elifbaLessonSimilarTip =>
      'انظر أولًا إلى موضع النقطة: هل هي تحت الحرف أم داخله أم فوقه؟ مقارنة الحروف المتقاربة معًا تمنع الالتباس.';

  @override
  String get elifbaLessonArticulationTitle => 'مجموعات النطق الأساسية';

  @override
  String get elifbaLessonArticulationBody =>
      'معرفة ثلاث مجموعات أساسية منذ البداية — حروف التفخيم والحروف اللثوية وحروف الحلق — تساعدك على التمييز الصوتي الصحيح.';

  @override
  String get elifbaLessonArticulationTip =>
      'لا تُرهق نفسك بتفاصيل التجويد المتقدمة الآن؛ تعرّف أولًا على حروف كل مجموعة، ثم حسّن المخارج بالاستماع والمشافهة.';

  @override
  String get elifbaLessonPositionsTitle =>
      'أشكال الحروف في أول الكلمة ووسطها وآخرها';

  @override
  String get elifbaLessonPositionsBody =>
      'الكتابة العربية متصلة؛ فيتغيّر شكل الحرف قليلًا بحسب موقعه في أول الكلمة أو وسطها أو آخرها، لكن نقاطه المميِّزة تبقى كما هي.';

  @override
  String get elifbaLessonPositionsTip =>
      'اقرأ كل صف من اليمين إلى اليسار: منفرد، ثم في الأول، ثم في الوسط، ثم في الآخر، ولاحظ بقاء رأس الحرف ونقاطه.';

  @override
  String get elifbaLessonNonConnectorsTitle =>
      'الحروف الستة التي لا تتصل بما بعدها';

  @override
  String get elifbaLessonNonConnectorsBody =>
      'ستة حروف فقط — ا، د، ذ، ر، ز، و — تتصل بما قبلها من جهة اليمين، لكنها لا تتصل أبدًا بالحرف الذي يليها من جهة اليسار.';

  @override
  String get elifbaLessonNonConnectorsTip =>
      'وجود فراغ صغير داخل الكلمة لا يعني دائمًا بداية كلمة جديدة؛ تحقّق إن كان الحرف الذي قبله أحد هذه الحروف الستة.';

  @override
  String get elifbaLessonTrickyShapesTitle => 'حروف يتغيّر شكلها بوضوح';

  @override
  String get elifbaLessonTrickyShapesBody =>
      'تختلف أشكال بعض الحروف بوضوح داخل الكلمة مقارنة بشكلها المنفرد، خصوصًا (ه، ع، غ، ك، م، ي)، وكذلك التاء المربوطة (ة / ـة) في آخر الكلمة.';

  @override
  String get elifbaLessonTrickyShapesTip =>
      'انتبه بشكل خاص لشكل الهاء الوسطية (ـهـ) والعين الوسطية (ـعـ) لأنهما الأكثر التباسًا عند المبتدئين.';

  @override
  String get elifbaLessonFathaTitle => 'الفتحة (◌َ)';

  @override
  String get elifbaLessonFathaBody =>
      'الفتحة شرطة مائلة صغيرة تُكتب فوق الحرف، وتمنحه صوتًا مفتوحًا قصيرًا واضحًا دون إطالة، مع تفخيم الصوت في حروف التفخيم.';

  @override
  String get elifbaLessonFathaTip =>
      'احرص على قصر صوت الفتحة وعدم مدّها حتى لا تختلط بألف المدّ.';

  @override
  String get elifbaLessonKasraTitle => 'الكسرة (◌ِ)';

  @override
  String get elifbaLessonKasraBody =>
      'الكسرة شرطة مائلة صغيرة تُكتب تحت الحرف، وتمنحه صوتًا مكسورًا قصيرًا واضحًا دون إمالة أو مدّ.';

  @override
  String get elifbaLessonKasraTip =>
      'تُميَّز الكسرة بسهولة لأنها الحركة الوحيدة التي تُكتب تحت الحرف.';

  @override
  String get elifbaLessonDammaTitle => 'الضمة (◌ُ)';

  @override
  String get elifbaLessonDammaBody =>
      'الضمة علامة صغيرة تشبه الواو تُكتب فوق الحرف، وتُقرأ بضمّ الشفتين قليلًا لإخراج صوت مضموم قصير.';

  @override
  String get elifbaLessonDammaTip =>
      'ضمّ الشفتين بوضوح عند الضمة ثم انتقل مباشرة إلى الحرف التالي دون مدّ.';

  @override
  String get elifbaLessonHarakatSyllablesTitle =>
      'قراءة كلمات تجمع الحركات الثلاث';

  @override
  String get elifbaLessonHarakatSyllablesBody =>
      'الآن نجمع الفتحة والكسرة والضمة في كلمات ثلاثية. اقرأ كل حرف بحركته من اليمين إلى اليسار ثم صلها بسلاسة.';

  @override
  String get elifbaLessonHarakatSyllablesTip =>
      'أعطِ كل حركة قصيرة زمنًا متساويًا دون إطالة أي مقطع.';

  @override
  String get elifbaLessonFathatanTitle => 'تنوين الفتح (◌ً)';

  @override
  String get elifbaLessonFathatanBody =>
      'التنوين نون ساكنة تُلفظ في آخر الاسم ولا تُكتب، ويُرمز لها بتكرار الحركة. يُقرأ تنوين الفتح بفتحة تليها نون ساكنة، وغالبًا ما تُكتب بعده ألف مساعدة لا تُنطق.';

  @override
  String get elifbaLessonFathatanTip =>
      'لا تنطق الألف المساعدة بعد تنوين الفتح كحرف مستقل عند الوصل، وركّز على صوت التنوين.';

  @override
  String get elifbaLessonKasratanTitle => 'تنوين الكسر (◌ٍ)';

  @override
  String get elifbaLessonKasratanBody =>
      'تنوين الكسر شرطتان صغيرتان تحت الحرف الأخير من الكلمة، ويُقرأ بكسرة قصيرة تليها نون ساكنة.';

  @override
  String get elifbaLessonKasratanTip =>
      'لاحظ الفرق الواضح بين الكسرة المفردة (بِ) وتنوين الكسر (بٍ).';

  @override
  String get elifbaLessonDammatanTitle => 'تنوين الضم (◌ٌ)';

  @override
  String get elifbaLessonDammatanBody =>
      'تنوين الضم علامة فوق الحرف الأخير من الكلمة، ويُقرأ بضمة قصيرة تليها نون ساكنة.';

  @override
  String get elifbaLessonDammatanTip =>
      'قد يختلف رسم تنوين الضم قليلًا بين المصاحف، لكنه يدلّ دائمًا على الصوت نفسه.';

  @override
  String get elifbaLessonSukunTitle => 'السكون (◌ْ)';

  @override
  String get elifbaLessonSukunBody =>
      'السكون علامة صغيرة فوق الحرف تدلّ على خلوّه من الحركة؛ فلا يُنطق وحده بل يُربط مباشرة بالحرف المتحرك قبله في مقطع واحد.';

  @override
  String get elifbaLessonSukunTip =>
      'توقّف بوضوح على الحرف الساكن دون إضافة حركة زائدة بعده.';

  @override
  String get elifbaLessonShaddahTitle => 'الشدّة (◌ّ)';

  @override
  String get elifbaLessonShaddahBody =>
      'الشدّة علامة فوق الحرف تدلّ على أنه حرفان متماثلان أُدمجا معًا: يُنطق الأول ساكنًا متصلًا بما قبله، ثم يُنطق الثاني بحركته.';

  @override
  String get elifbaLessonShaddahTip =>
      'تخيّل (رَبَّ) كأنها (رَبْ + بَ)، ولاحظ أن الكسرة قد تُكتب مباشرة تحت الشدّة أو تحت الحرف.';

  @override
  String get elifbaLessonSukunShaddahComboTitle => 'الجمع بين السكون والشدّة';

  @override
  String get elifbaLessonSukunShaddahComboBody =>
      'تجمع كلمات قرآنية كثيرة بين السكون والشدّة معًا. قسّم الكلمة بهدوء إلى مقاطع ثم اقرأها متصلة.';

  @override
  String get elifbaLessonSukunShaddahComboTip =>
      'لاحظ أن (الْـ) في بداية الكلمة تكوّن مقطعًا ساكنًا واضحًا كما في (الْحَقُّ).';

  @override
  String get elifbaLessonMaddAlifTitle => 'المدّ بالألف (ا)';

  @override
  String get elifbaLessonMaddAlifBody =>
      'إذا جاءت الألف الساكنة بعد حرف مفتوح فإنها تمدّ صوت الفتحة مدًّا طبيعيًا بمقدار حركتين، وكذلك الألف الخنجرية الصغيرة (◌ٰ) كما في (رَحْمٰنِ).';

  @override
  String get elifbaLessonMaddAlifTip =>
      'تذكّر دائمًا: ألف المدّ خالية من الحركة ويسبقها حرف مفتوح.';

  @override
  String get elifbaLessonMaddWawYaTitle => 'المدّ بالواو والياء';

  @override
  String get elifbaLessonMaddWawYaBody =>
      'الواو الساكنة بعد ضمة تمدّ الصوت (نُورٌ)، والياء الساكنة بعد كسرة تمدّ الصوت (كَرِيمٌ) مدًّا طبيعيًا واضحًا.';

  @override
  String get elifbaLessonMaddWawYaTip =>
      'اربط كل حركة بحرف مدّها: الفتحة مع الألف، والضمة مع الواو، والكسرة مع الياء.';

  @override
  String get elifbaLessonMaddContrastTitle => 'الفرق بين الصوت القصير والممدود';

  @override
  String get elifbaLessonMaddContrastBody =>
      'في العربية قد يغيّر المدّ أو القصر معنى الكلمة. قارن بين الأزواج التالية لتعتاد التمييز الدقيق بين الحركة القصيرة والمدّ.';

  @override
  String get elifbaLessonMaddContrastTip =>
      'يتناول هذا الدرس المدّ الطبيعي الأساسي فقط؛ أما أنواع المدود الفرعية فمكانها دروس التجويد بعد إتقان ألف باء.';

  @override
  String get elifbaLessonWordBuildingTitle => 'تركيب المقاطع وقراءة الكلمات';

  @override
  String get elifbaLessonWordBuildingBody =>
      'أصبحت تعرف الآن جميع العلامات الأساسية لقراءة الكلمات العربية. اقرأ المقاطع المفكّكة أولًا ثم انطق الكلمة كاملة بوضوح.';

  @override
  String get elifbaLessonWordBuildingTip =>
      'اقرأ ببطء وبصوت مسموع؛ فالإتقان يسبق السرعة دائمًا.';

  @override
  String get elifbaLessonShortPhrasesTitle =>
      'عبارات قرآنية قصيرة والتمهيد للتلاوة';

  @override
  String get elifbaLessonShortPhrasesBody =>
      'طبّق كل ما تعلّمته على عبارات وآيات قصيرة مألوفة، ولاحظ كيف تجتمع القواعد الأساسية بسلاسة في صفحة المصحف.';

  @override
  String get elifbaLessonShortPhrasesTip =>
      'عند الانتقال إلى المصحف ابدأ بالسور القصيرة كالفاتحة والإخلاص، وواصل تحسين التلاوة مع معلّم متقن.';

  @override
  String get elifbaLetterAlif => 'أَلِف';

  @override
  String get elifbaLetterBa => 'بَاء';

  @override
  String get elifbaLetterTa => 'تَاء';

  @override
  String get elifbaLetterTha => 'ثَاء';

  @override
  String get elifbaLetterJim => 'جِيم';

  @override
  String get elifbaLetterHa => 'حَاء';

  @override
  String get elifbaLetterKha => 'خَاء';

  @override
  String get elifbaLetterDal => 'دَال';

  @override
  String get elifbaLetterDhal => 'ذَال';

  @override
  String get elifbaLetterRa => 'رَاء';

  @override
  String get elifbaLetterZay => 'زَاي';

  @override
  String get elifbaLetterSin => 'سِين';

  @override
  String get elifbaLetterShin => 'شِين';

  @override
  String get elifbaLetterSad => 'صَاد';

  @override
  String get elifbaLetterDad => 'ضَاد';

  @override
  String get elifbaLetterTta => 'طَاء';

  @override
  String get elifbaLetterZza => 'ظَاء';

  @override
  String get elifbaLetterAyn => 'عَيْن';

  @override
  String get elifbaLetterGhayn => 'غَيْن';

  @override
  String get elifbaLetterFa => 'فَاء';

  @override
  String get elifbaLetterQaf => 'قَاف';

  @override
  String get elifbaLetterKaf => 'كَاف';

  @override
  String get elifbaLetterLam => 'لَام';

  @override
  String get elifbaLetterMim => 'مِيم';

  @override
  String get elifbaLetterNun => 'نُون';

  @override
  String get elifbaLetterHah => 'هَاء';

  @override
  String get elifbaLetterWaw => 'وَاو';

  @override
  String get elifbaLetterYa => 'يَاء';

  @override
  String get elifbaSoundAlif =>
      'حرف مدّ، ويحمل الهمزة والحركات في أول الكلمات.';

  @override
  String get elifbaSoundBa => 'صوت الباء الواضح من انطباق الشفتين.';

  @override
  String get elifbaSoundTa =>
      'تاء مرقّقة واضحة من طرف اللسان وأصول الثنايا العليا.';

  @override
  String get elifbaSoundTha =>
      'حرف لثوي رقيق يخرج من طرف اللسان مع أطراف الثنايا العليا.';

  @override
  String get elifbaSoundJim =>
      'جيم واضحة تخرج من وسط اللسان مع ما يحاذيه من الحنك الأعلى.';

  @override
  String get elifbaSoundHa => 'حاء مَهموسة صافية تخرج من وسط الحلق دون خشونة.';

  @override
  String get elifbaSoundKha => 'خاء مفخّمة تخرج من أدنى الحلق.';

  @override
  String get elifbaSoundDal =>
      'دال مرقّقة تخرج من طرف اللسان مع أصول الثنايا العليا.';

  @override
  String get elifbaSoundDhal =>
      'ذال لثوية مرقّقة تخرج من طرف اللسان مع أطراف الثنايا العليا.';

  @override
  String get elifbaSoundRa =>
      'راء واضحة من طرف اللسان؛ تُفخّم غالبًا مع الفتح والضمّ وتُرقّق مع الكسر.';

  @override
  String get elifbaSoundZay => 'زاي واضحة ذات صفير خفيف من طرف اللسان.';

  @override
  String get elifbaSoundSin => 'سين مرقّقة واضحة من طرف اللسان.';

  @override
  String get elifbaSoundShin => 'شين واضحة ذات تفشٍّ تخرج من وسط اللسان.';

  @override
  String get elifbaSoundSad => 'صاد مفخّمة تخرج مع ارتفاع أقصى اللسان.';

  @override
  String get elifbaSoundDad =>
      'ضاد مفخّمة تخرج من حافة اللسان مع الأضراس العليا.';

  @override
  String get elifbaSoundTta =>
      'طاء مفخّمة قوية من طرف اللسان مع أصول الثنايا العليا.';

  @override
  String get elifbaSoundZza =>
      'ظاء لثوية مفخّمة تخرج من طرف اللسان مع أطراف الثنايا العليا.';

  @override
  String get elifbaSoundAyn => 'عين عميقة واضحة تخرج من وسط الحلق.';

  @override
  String get elifbaSoundGhayn => 'غين مفخّمة تخرج من أدنى الحلق.';

  @override
  String get elifbaSoundFa =>
      'فاء واضحة من باطن الشفة السفلى مع أطراف الثنايا العليا.';

  @override
  String get elifbaSoundQaf =>
      'قاف مفخّمة عميقة تخرج من أقصى اللسان مع الحنك اللحمي.';

  @override
  String get elifbaSoundKaf =>
      'كاف مرقّقة تخرج من أقصى اللسان أسفل مخرج القاف قليلًا.';

  @override
  String get elifbaSoundLam =>
      'لام واضحة تخرج من أدنى حافتي اللسان إلى منتهى طرفه.';

  @override
  String get elifbaSoundMim => 'ميم واضحة تخرج من انطباق الشفتين مع غنة خفيفة.';

  @override
  String get elifbaSoundNun =>
      'نون واضحة تخرج من طرف اللسان مع ما يحاذيه من اللثة العليا.';

  @override
  String get elifbaSoundHah => 'هاء مرقّقة لطيفة تخرج من أقصى الحلق.';

  @override
  String get elifbaSoundWaw => 'واو تخرج بانضمام الشفتين إلى الأمام.';

  @override
  String get elifbaSoundYa => 'ياء واضحة تخرج من وسط اللسان.';

  @override
  String get elifbaGroupBaTaTha => 'الباء والتاء والثاء (ب ت ث)';

  @override
  String get elifbaGroupBaTaThaDesc =>
      'رسم متشابه يفرّقه النقط: نقطة أسفل (ب)، نقطتان فوق (ت)، ثلاث نقاط فوق (ث).';

  @override
  String get elifbaGroupJimHaKha => 'الجيم والحاء والخاء (ج ح خ)';

  @override
  String get elifbaGroupJimHaKhaDesc =>
      'شكل واحد تميّزه النقطة: نقطة بالداخل (ج)، بلا نقطة (ح)، نقطة فوق (خ).';

  @override
  String get elifbaGroupDalDhal => 'الدال والذال (د ذ)';

  @override
  String get elifbaGroupDalDhalDesc =>
      'بلا نقطة دال (د)، وبنقطة فوقها ذال لثوية (ذ).';

  @override
  String get elifbaGroupRaZay => 'الراء والزاي (ر ز)';

  @override
  String get elifbaGroupRaZayDesc =>
      'انحناء ممتد إلى الأسفل: بلا نقطة راء (ر)، وبنقطة فوقها زاي (ز).';

  @override
  String get elifbaGroupSinShin => 'السين والشين (س ش)';

  @override
  String get elifbaGroupSinShinDesc =>
      'ثلاث أسنان متشابهة: بلا نقاط سين (س)، وبثلاث نقاط فوقها شين (ش).';

  @override
  String get elifbaGroupSadDad => 'الصاد والضاد (ص ض)';

  @override
  String get elifbaGroupSadDadDesc =>
      'رأس بيضاوي متشابه: بلا نقطة صاد (ص)، وبنقطة فوقها ضاد (ض).';

  @override
  String get elifbaGroupTtaZza => 'الطاء والظاء (ط ظ)';

  @override
  String get elifbaGroupTtaZzaDesc =>
      'شكل قائم متشابه: بلا نقطة طاء (ط)، وبنقطة واحدة ظاء (ظ).';

  @override
  String get elifbaGroupAynGhayn => 'العين والغين (ع غ)';

  @override
  String get elifbaGroupAynGhaynDesc =>
      'قوس مفتوح متشابه: بلا نقطة عين (ع)، وبنقطة فوقها غين (غ).';

  @override
  String get elifbaGroupFaQaf => 'الفاء والقاف (ف ق)';

  @override
  String get elifbaGroupFaQafDesc =>
      'نقطة واحدة فوق جسم مبسوط فاء (ف)، ونقطتان فوق قوس أعمق قاف (ق).';

  @override
  String get elifbaArticulationHeavyTitle => 'حروف التفخيم (الاستعلاء)';

  @override
  String get elifbaArticulationHeavyDesc =>
      'هذه الحروف السبعة (خ ص ض غ ط ق ظ) تُفخّم دائمًا عند النطق بارتفاع أقصى اللسان.';

  @override
  String get elifbaArticulationInterdentalTitle => 'الحروف اللثوية';

  @override
  String get elifbaArticulationInterdentalDesc =>
      'في حروف (ث، ذ، ظ) يلامس طرف اللسان أطراف الثنايا العليا برفق، تمييزًا لها عن (س، ز، ص).';

  @override
  String get elifbaArticulationThroatTitle => 'حروف الحلق';

  @override
  String get elifbaArticulationThroatDesc =>
      'تخرج حروف (ح، ع، ه، خ، غ) من مواضع مختلفة في الحلق، ويساعد الاستماع الدقيق على التفريق بين الهاء والحاء والخاء.';

  @override
  String elifbaPracticeScreenTitle(String module) {
    return '$module · تدريب';
  }

  @override
  String elifbaPracticeStepCount(int current, int total) {
    return 'السؤال $current من $total';
  }

  @override
  String elifbaPracticePromptByName(String letter) {
    return 'أيّ حرف من الحروف التالية هو حرف ($letter)؟';
  }

  @override
  String elifbaPracticePromptBySound(String sound) {
    return 'أيّ حرف يطابق وصف النطق التالي: $sound';
  }

  @override
  String elifbaPracticePromptFromForm(String position) {
    return 'لأيّ حرف يعود هذا الشكل المكتوب $position؟';
  }

  @override
  String get elifbaPracticePromptNonConnector =>
      'أيّ حرف من الحروف التالية لا يتصل بالحرف الذي بعده؟';

  @override
  String get elifbaPracticePromptReadArabic =>
      'اختر القراءة أو التحليل الصحيح لهذا المقطع:';

  @override
  String get elifbaPracticePromptIdentifyMark =>
      'ما العلامة أو حرف المدّ الظاهر في هذه الكلمة؟';

  @override
  String get elifbaPracticePromptBuildWord =>
      'أيّ كلمة تتكوّن عند جمع هذه المقاطع؟';

  @override
  String get elifbaPracticeCorrectFeedback => 'أحسنت! إجابة صحيحة.';

  @override
  String get elifbaPracticeTryAgainFeedback =>
      'ليس تمامًا بعد — تأمّل النقاط أو الحركات بهدوء وجرّب خيارًا آخر.';

  @override
  String get elifbaPracticeNextQuestion => 'التالي';

  @override
  String get elifbaPracticeFinishButton => 'إنهاء التدريب';

  @override
  String get elifbaPracticeCompleteTitle => 'اكتمل التدريب';

  @override
  String elifbaPracticeCompleteDesc(int correct, int total) {
    return 'أجبت إجابة صحيحة من المحاولة الأولى على $correct من أصل $total. كل تكرار يزيدك إتقانًا، ويمكنك الإعادة في أي وقت.';
  }

  @override
  String get elifbaPracticeRetryButton => 'أعِد التدريب';

  @override
  String get elifbaNextModuleButton => 'الوحدة التالية';

  @override
  String get elifbaSourcesTitle => 'مصادر ومنهج ألف باء';

  @override
  String get elifbaSourcesIntro =>
      'صُمِّم قسم ألف باء في IslamFull ليكون دليلًا تمهيديًا هادئًا ومتدرّجًا من التعرّف على الحروف العربية إلى قراءة الكلمات القرآنية القصيرة.';

  @override
  String get elifbaSourcesOriginalTitle => 'المحتوى الأصلي والنطاق التعليمي';

  @override
  String get elifbaSourcesOriginalDesc =>
      'جُمعت وشُرحت جميع الدروس والتدريبات والرسوم التوضيحية في هذا القسم بشكل أصلي لـ IslamFull دون نسخ من أي منشورات خارجية. ولا يشمل هذا القسم التمهيدي أحكام التجويد المتقدمة.';

  @override
  String get elifbaSourcesReferenceTitle => 'المراجع التعليمية المستأنس بها';

  @override
  String get elifbaSourcesReferenceDesc =>
      'تم التحقق من التدرّج التعليمي (28 حرفًا، وملاحظة لا، وأشكال الحروف، والحركات، والتنوين، والسكون، والشدّة، والمدّ الطبيعي، وقراءة الكلمات) بالاستئناس بالمناهج التعليمية المفتوحة لرئاسة الشؤون الدينية التركية (ديانت).';

  @override
  String get elifbaSourcesDiyanetPortalLink => 'منصّة ديانت لتعليم ألف باء';

  @override
  String get elifbaSourcesDiyanetPdfLink =>
      'ديانت — كتيّب ألف باء لتعلّم القرآن (PDF)';

  @override
  String get elifbaSourcesDiyanetDigitalLink =>
      'ديانت الرقمية — ألف باء القرآن الكريم';

  @override
  String get elifbaSourcesAudioTitle => 'سياسة الصوت (بنية جاهزة للصوت)';

  @override
  String get elifbaSourcesAudioDesc =>
      'حرصًا على دقة النطق واحترام حقوق النشر، لا يضم هذا الإصدار الأول أصواتًا آلية أو تسجيلات غير موثّقة. وقد صُمّم نموذج البيانات ليكون جاهزًا لإضافة تسجيلات صوتية موثّقة ومرخّصة في تحديث لاحق.';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get onboardingNext => 'متابعة';

  @override
  String get onboardingBack => 'رجوع';

  @override
  String get onboardingStart => 'ابدأ استخدام IslamFull';

  @override
  String onboardingStepProgress(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get onboardingWelcomeTitle => 'مرحباً بك في IslamFull';

  @override
  String get onboardingWelcomeSubtitle =>
      'مواقيت الصلاة والقرآن الكريم والقبلة وتتبع العبادات وألف باء — بتجربة هادئة وخالية من الإعلانات وتعمل دون إنترنت.';

  @override
  String get onboardingLanguagePrompt => 'اختر لغتك المفضلة';

  @override
  String get onboardingLocationTitle => 'حدد موقع الصلاة';

  @override
  String get onboardingLocationDesc =>
      'يُستخدم محلياً على جهازك لحساب مواقيت الصلاة واتجاه القبلة بدقة. يمكنك استخدام موقع الجهاز أو اختيار مدينة دون إنترنت أو إدخال الإحداثيات يدوياً.';

  @override
  String get onboardingUseDeviceLocation => 'استخدام موقع الجهاز';

  @override
  String get onboardingQuickCitiesLabel => 'أو اختر مدينة دون إنترنت';

  @override
  String onboardingLocationSelected(String location) {
    return 'الموقع المحدد: $location';
  }

  @override
  String get onboardingCityIstanbul => 'إسطنبول';

  @override
  String get onboardingCityAnkara => 'أنقرة';

  @override
  String get onboardingCityIzmir => 'إزمير';

  @override
  String get onboardingCityMakkah => 'مكة المكرمة';

  @override
  String get onboardingCityMadinah => 'المدينة المنورة';

  @override
  String get onboardingCityLondon => 'لندن';

  @override
  String get onboardingPrivacyTitle => 'خصوصيتك أولاً';

  @override
  String get onboardingPrivacyDesc =>
      'لا يتطلب IslamFull إنشاء حساب ولا يحتوي على إعلانات أو أدوات تتبع ويحفظ سجلاتك على جهازك فقط. يمكنك اختيارياً السماح بالحفظ المحلي لسجل العبادات وإشارات القرآن وآخر موضع قراءة وتقدم ألف باء.';

  @override
  String get onboardingPrivacyAllow => 'السماح بالحفظ المحلي الاختياري';

  @override
  String get onboardingPrivacyAllowed => 'تم تفعيل حفظ التقدم المحلي';

  @override
  String get onboardingPrivacySkipNote =>
      'يمكنك تخطي هذا الخيار والاستمرار في قراءة القرآن وتعلم ألف باء واستخدام القبلة ومواقيت الصلاة.';

  @override
  String get onboardingNotificationsTitle => 'تذكيرات محلية هادئة';

  @override
  String get onboardingNotificationsDesc =>
      'يمكنك اختيارياً تفعيل الإشعارات المحلية على جهازك لمواقيت الصلاة وآية اليوم، وتعديلها أو إيقافها في أي وقت من الإعدادات.';

  @override
  String get onboardingEnableNotifications => 'تفعيل الإشعارات المحلية';

  @override
  String get onboardingNotificationsEnabled => 'تم تفعيل الإشعارات المحلية';

  @override
  String get quranSearchTabSurahs => 'السور';

  @override
  String get quranSearchTabVerses => 'الآيات';

  @override
  String get quranSearchVersesMinChars =>
      'اكتب حرفين على الأقل للبحث في جميع الآيات البالغ عددها 6236 آية، أو أدخل مرجعاً مثل 2:255.';

  @override
  String get quranSearchNoVersesFound => 'لم يتم العثور على آيات مطابقة.';

  @override
  String quranSearchJumpToReference(
      String surahName, int surahNumber, int ayahNumber) {
    return 'الانتقال إلى $surahName ($surahNumber:$ayahNumber)';
  }

  @override
  String quranSearchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آية مطابقة',
      few: '$count آيات مطابقة',
      two: 'آيتان مطابقتان',
      one: 'آية واحدة مطابقة',
      zero: 'لا توجد آيات مطابقة',
    );
    return '$_temp0';
  }

  @override
  String quranSearchShowingTop(int shown, int total) {
    return 'عرض أول $shown من أصل $total نتيجة';
  }

  @override
  String get quranClearSearch => 'مسح البحث';

  @override
  String get quranCopyAyah => 'نسخ الآية';

  @override
  String get quranAyahCopied => 'تم نسخ الآية إلى الحافظة';

  @override
  String get quranJumpToAyah => 'الانتقال إلى آية';

  @override
  String quranJumpToAyahHint(int maxAyah) {
    return 'أدخل رقم الآية (1–$maxAyah)';
  }

  @override
  String quranJumpToAyahInvalid(int maxAyah) {
    return 'يرجى إدخال رقم بين 1 و$maxAyah.';
  }

  @override
  String get quranJumpGo => 'انتقال';

  @override
  String get quranPreviousSurah => 'السورة السابقة';

  @override
  String get quranNextSurah => 'السورة التالية';

  @override
  String get quranTranslationTextSize => 'حجم نص الترجمة';

  @override
  String get duasSearchHint => 'ابحث في الأدعية بالعنوان أو المعنى...';

  @override
  String get duasCategoryAll => 'الكل';

  @override
  String get duasQuranicSection => 'أدعية قرآنية (ربنا)';

  @override
  String get duasNoResults => 'لم يتم العثور على أدعية مطابقة.';

  @override
  String get duaCopyAction => 'نسخ الدعاء';

  @override
  String get duaCopied => 'تم نسخ الدعاء إلى الحافظة';

  @override
  String get duaRabbanaGoodnessTitle => 'خير الدنيا والآخرة';

  @override
  String get duaRabbanaGoodnessWhen =>
      'دعاء قرآني جامع لخير الدنيا والآخرة والوقاية من النار.';

  @override
  String get duaRabbanaGoodnessArabic =>
      'رَبَّنَآ ءَاتِنَا فِى ٱلدُّنْيَا حَسَنَةًۭ وَفِى ٱلْءَاخِرَةِ حَسَنَةًۭ وَقِنَا عَذَابَ ٱلنَّارِ';

  @override
  String get duaRabbanaGoodnessTransliteration =>
      'Rabbanā ātinā fī ad-dunyā ḥasanatan wa-fī al-ākhirati ḥasanatan wa-qinā ʿadhāba an-nār.';

  @override
  String get duaRabbanaGoodnessMeaning =>
      'ربنا آتنا في الدنيا حسنة وفي الآخرة حسنة وقنا عذاب النار.';

  @override
  String get duaRabbanaGoodnessSource => 'القرآن الكريم، سورة البقرة 2:201';

  @override
  String get duaRabbanaSteadfastTitle => 'ثبات القلب على الهداية';

  @override
  String get duaRabbanaSteadfastWhen =>
      'دعاء لثبات القلب على الحق بعد الهداية وطلب الرحمة من الله.';

  @override
  String get duaRabbanaSteadfastArabic =>
      'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً ۚ إِنَّكَ أَنتَ ٱلْوَهَّابُ';

  @override
  String get duaRabbanaSteadfastTransliteration =>
      'Rabbanā lā tuzigh qulūbanā baʿda idh hadaytanā wa-hab lanā min ladunka raḥmah, innaka anta al-Wahhāb.';

  @override
  String get duaRabbanaSteadfastMeaning =>
      'ربنا لا تزغ قلوبنا بعد إذ هديتنا وهب لنا من لدنك رحمة إنك أنت الوهاب.';

  @override
  String get duaRabbanaSteadfastSource => 'القرآن الكريم، سورة آل عمران 3:8';

  @override
  String get duaRabbanaPrayerTitle => 'دعاء إقامة الصلاة';

  @override
  String get duaRabbanaPrayerWhen =>
      'دعاء نبي الله إبراهيم عليه السلام بالمداومة على إقامة الصلاة له ولذريته.';

  @override
  String get duaRabbanaPrayerArabic =>
      'رَبِّ ٱجْعَلْنِى مُقِيمَ ٱلصَّلَوٰةِ وَمِن ذُرِّيَّتِى ۚ رَبَّنَا وَتَقَبَّلْ دُعَآءِ';

  @override
  String get duaRabbanaPrayerTransliteration =>
      'Rabbi ijʿalnī muqīma aṣ-ṣalāti wa-min dhurriyyatī, rabbanā wa-taqabbal duʿāʾ.';

  @override
  String get duaRabbanaPrayerMeaning =>
      'رب اجعلني مقيم الصلاة ومن ذريتي ربنا وتقبل دعاء.';

  @override
  String get duaRabbanaPrayerSource => 'القرآن الكريم، سورة إبراهيم 14:40';

  @override
  String get duaRabbanaKnowledgeTitle => 'دعاء طلب العلم النافع';

  @override
  String get duaRabbanaKnowledgeWhen =>
      'قبل المذاكرة أو قراءة القرآن أو طلب العلم النافع.';

  @override
  String get duaRabbanaKnowledgeArabic => 'رَّبِّ زِدْنِى عِلْمًۭا';

  @override
  String get duaRabbanaKnowledgeTransliteration => 'Rabbi zidnī ʿilmā.';

  @override
  String get duaRabbanaKnowledgeMeaning => 'رب زدني علماً.';

  @override
  String get duaRabbanaKnowledgeSource => 'القرآن الكريم، سورة طه 20:114';

  @override
  String get duaRabbanaFamilyTitle => 'دعاء للأسرة والذرية';

  @override
  String get duaRabbanaFamilyWhen =>
      'دعاء بالصلاح وقرة العين في الزوج والذرية والقدوة الحسنة.';

  @override
  String get duaRabbanaFamilyArabic =>
      'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَٰجِنَا وَذُرِّيَّٰتِنَا قُرَّةَ أَعْيُنٍۢ وَٱجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا';

  @override
  String get duaRabbanaFamilyTransliteration =>
      'Rabbanā hab lanā min azwājinā wa-dhurriyyātinā qurrata aʿyunin wa-ijʿalnā lil-muttaqīna imāmā.';

  @override
  String get duaRabbanaFamilyMeaning =>
      'ربنا هب لنا من أزواجنا وذرياتنا قرة أعين واجعلنا للمتقين إماماً.';

  @override
  String get duaRabbanaFamilySource => 'القرآن الكريم، سورة الفرقان 25:74';

  @override
  String get religiousDaysCalendarTitle => 'تقويم الأيام الدينية';

  @override
  String get religiousDaysViewFullCalendar => 'التقويم الكامل';

  @override
  String get religiousDaysMenuDesc =>
      'تقويم الليالي المباركة والأعياد والأيام الدينية (ديانت تركيا 2027–2028)';

  @override
  String get religiousDaysFilterAll => 'الكل';

  @override
  String get religiousDaysStatusPassed => 'مضى';

  @override
  String get religiousDaysNoMatchingEvents =>
      'لا توجد أيام دينية مطابقة للتصفية المحددة.';

  @override
  String get prayerWeeklyScheduleTitle => 'جدول أوقات الصلاة لـ 7 أيام';

  @override
  String get prayerWeeklyScheduleDesc =>
      'مواقيت الأيام السبعة القادمة المحسوبة دون إنترنت لموقعك وطريقة الحساب المختارة.';

  @override
  String get prayerTodayLabel => 'اليوم';

  @override
  String get tasbihPresetFree => 'ذكر حر';

  @override
  String get tasbihPresetSubhanallah => 'سبحان الله';

  @override
  String get tasbihPresetAlhamdulillah => 'الحمد لله';

  @override
  String get tasbihPresetAllahuAkbar => 'الله أكبر';

  @override
  String get tasbihPresetTahlil => 'لا إله إلا الله';

  @override
  String get tasbihPresetIstighfar => 'أستغفر الله';

  @override
  String get tasbihTargetLabel => 'الهدف';

  @override
  String tasbihRoundsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دورة مكتملة',
      few: '$count دورات مكتملة',
      two: 'دورتان مكتملتان',
      one: 'دورة واحدة مكتملة',
      zero: '0 دورات',
    );
    return '$_temp0';
  }

  @override
  String tasbihTotalCount(int count) {
    return 'الإجمالي: $count';
  }

  @override
  String get tasbihDecrementTooltip => 'إنقاص 1';

  @override
  String get privacyBackupTitle => 'النسخ الاحتياطي المحلي والاستعادة';

  @override
  String get privacyBackupDesc =>
      'يمكنك نسخ سجلات العبادة المحفوظة محليًا وإشارات القرآن وموضع القراءة وتقدم ألف باء والدليل بصيغة JSON دون إنترنت، أو استعادة نسخة احتياطية سابقة. لا تُرسل أي بيانات إلى أي خادم.';

  @override
  String get privacyBackupExportButton => 'تصدير النسخة الاحتياطية';

  @override
  String get privacyBackupImportButton => 'استعادة من نسخة';

  @override
  String get privacyBackupExportDialogTitle => 'نسخة احتياطية محلية بصيغة JSON';

  @override
  String get privacyBackupSensitiveNotice =>
      'يحتوي هذا النص على سجلات عبادتك وقراءتك الشخصية. احتفظ به في مكان موثوق فقط.';

  @override
  String get privacyBackupCopyJson => 'نسخ JSON';

  @override
  String get privacyBackupCopied => 'تم نسخ النسخة الاحتياطية إلى الحافظة.';

  @override
  String get privacyBackupExportEmpty =>
      'لا توجد بيانات تقدم محفوظة محليًا للتصدير بعد.';

  @override
  String get privacyBackupImportDialogTitle => 'الاستعادة من نسخة احتياطية';

  @override
  String get privacyBackupImportHint =>
      'الصق هنا نص النسخة الاحتياطية بصيغة JSON المصدّر سابقًا من IslamFull.';

  @override
  String get privacyBackupImportConfirm => 'استعادة';

  @override
  String privacyBackupImportSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت استعادة $count فئة بيانات بنجاح.',
      few: 'تمت استعادة $count فئات بيانات بنجاح.',
      two: 'تمت استعادة فئتي بيانات بنجاح.',
      one: 'تمت استعادة فئة بيانات واحدة بنجاح.',
    );
    return '$_temp0';
  }

  @override
  String get privacyBackupImportInvalid =>
      'تعذّر التحقق من صحة نسخة IslamFull الاحتياطية. يُرجى مراجعة النص.';

  @override
  String get privacyBackupRequiresConsent =>
      'يجب تفعيل إذن حفظ التقدم محليًا أولًا لتصدير نسخة احتياطية أو استعادتها.';

  @override
  String get prefReplayOnboarding => 'فتح دليل الإعداد الأولي';

  @override
  String get prefReplayOnboardingDesc =>
      'راجع خطوات اللغة والموقع والخصوصية والإشعارات مجددًا';

  @override
  String get cityPickerButton => 'اختر المدينة / المنطقة';

  @override
  String get cityPickerTitle => 'اختر المدينة أو المنطقة';

  @override
  String get cityPickerSearchHint =>
      'ابحث عن مدينة أو منطقة أو دولة (مثل إسطنبول، مكة، لندن)...';

  @override
  String get cityPickerNoResults => 'لم يتم العثور على مدينة أو منطقة مطابقة.';

  @override
  String get cityPickerTurkeySection => 'تركيا (الولايات والمناطق)';

  @override
  String get cityPickerWorldSection => 'مدن العالم';

  @override
  String get locationWebBrowserNote =>
      'يعتمد موقع متصفح الحاسوب على شبكات Wi-Fi وعنوان IP بدلًا من GPS وقد يعرض موقعًا بعيدًا. إذا بدت الإحداثيات غير دقيقة، استخدم اختيار المدينة أو إدخال الإحداثيات يدويًا.';

  @override
  String locationSavedCityFeedback(String location) {
    return 'تم تحديث الموقع: $location';
  }

  @override
  String get quranBookmarksSearchHint => 'تصفية الإشارات حسب السورة...';

  @override
  String get quranBookmarksNoResults => 'لا توجد إشارات مطابقة لبحثك.';

  @override
  String get quranBookmarkRemoved => 'تمت إزالة الإشارة المرجعية.';

  @override
  String get quranBookmarkUndo => 'تراجع';

  @override
  String prayerCurrentLabel(String prayer) {
    return 'الوقت الحالي: $prayer';
  }

  @override
  String get cityPickerProvinceCenter => 'مركز الولاية';

  @override
  String get cityPickerDistrictsSection => 'المناطق';

  @override
  String cityPickerDistrictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منطقة',
      few: '$count مناطق',
      two: 'منطقتان',
      one: 'منطقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String cityPickerDistrictSearchHint(String province) {
    return 'ابحث عن منطقة في $province...';
  }

  @override
  String get cityPickerBackToProvinces => 'العودة إلى الولايات';

  @override
  String get zakatGrossAssets => 'إجمالي الأصول الخاضعة للزكاة:';

  @override
  String get zakatGoldValueRow => 'قيمة الذهب';

  @override
  String get zakatDeductedDebts => 'الديون المستقطعة:';

  @override
  String get zakatAppliedRate => 'النسبة المطبّقة (2.5% / ربع العشر)';

  @override
  String zakatNisabShortfall(String amount) {
    return 'أقل من النصاب بمقدار $amount';
  }

  @override
  String get zakatResetButton => 'مسح';

  @override
  String get zakatBreakdownTitle => 'تفاصيل الحساب';

  @override
  String zakatNisabLiveHint(String amount) {
    return 'النصاب المحسوب (80.18 غرامًا): $amount';
  }

  @override
  String get tasbihModeDhikr => 'عدّاد الذكر';

  @override
  String get tasbihModeSalavat => 'عدّاد الصلوات';

  @override
  String get salavatSessionLabel => 'الجلسة الحالية';

  @override
  String get salavatLifetimeLabel => 'إجمالي الصلوات الدائم';

  @override
  String get salavatLifetimeProtectedNote =>
      'محفوظ دائماً ولا يُمسح عند تصفير الجلسة';

  @override
  String get salavatTapToCount => 'اضغط للصلاة على النبي ﷺ';

  @override
  String get salavatTargetReached => 'تم بلوغ هدف الجلسة';

  @override
  String get salavatResetSessionButton => 'تصفير الجلسة';

  @override
  String get salavatResetSessionConfirm =>
      'سيتم تصفير عدّاد الجلسة الحالية فقط إلى 0، بينما سيبقى إجمالي الصلوات الدائم محفوظاً دون تغيير.';

  @override
  String get salavatSettingsTitle => 'إعدادات الصلوات';

  @override
  String get salavatCustomTargetLabel => 'هدف مخصّص';

  @override
  String get salavatCustomTargetHint => 'أدخل رقماً (1 - 1,000,000)';

  @override
  String get salavatCustomTargetError =>
      'أدخل رقماً موجباً صحيحاً بين 1 و 1,000,000.';

  @override
  String get salavatTargetHapticLabel => 'اهتزاز عند بلوغ هدف الجلسة';

  @override
  String get salavatTargetHapticDesc =>
      'ينبّهك عند بلوغ الهدف دون تصفير الجلسة أو الإجمالي الدائم.';

  @override
  String get salavatApplyTarget => 'تطبيق';

  @override
  String get tasbihPhysicalTapHint => 'اسحب أو اضغط على الحبات للمتابعة';

  @override
  String get tasbihShortcutDesc =>
      'افتح السبحة الإلكترونية وعدّاد الصلوات والسبحة التقليدية';
}
