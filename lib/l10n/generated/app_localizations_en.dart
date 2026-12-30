// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'IslamFull';

  @override
  String get splashLoading => 'Loading application...';

  @override
  String get generalError => 'An unexpected error occurred. Please try again.';

  @override
  String get navHome => 'Home';

  @override
  String get navPrayer => 'Prayer';

  @override
  String get navQuran => 'Quran';

  @override
  String get navActivity => 'Activity';

  @override
  String get prayerTitle => 'Prayer Times';

  @override
  String get quranTitle => 'Al-Quran';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get emptyStateDefaultTitle => 'No Content Available';

  @override
  String get emptyStateDefaultDesc =>
      'This section is currently under development.';

  @override
  String get errorStateDefaultTitle => 'Something Went Wrong';

  @override
  String get retryButton => 'Retry';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerNextPrayer => 'Next Prayer';

  @override
  String get prayerRemainingTime => 'Remaining Time';

  @override
  String get prayerRefreshButton => 'Refresh Times';

  @override
  String get locationTitle => 'Location Settings';

  @override
  String get refreshLocation => 'Refresh Location';

  @override
  String get locationUnavailable => 'Location Unavailable';

  @override
  String get timezoneLabel => 'Timezone';

  @override
  String get coordinatesLabel => 'Coordinates';

  @override
  String get prayerCalculationTitle => 'Prayer Calculation';

  @override
  String get calculationMethodLabel => 'Calculation Method';

  @override
  String get asrConventionLabel => 'Asr Calculation Rule';

  @override
  String get highLatitudeStrategyLabel => 'High Latitude Strategy';

  @override
  String get settingsSaveFailed => 'Failed to save settings.';

  @override
  String get angleBasedLabel => 'Angle Based';

  @override
  String get oneSeventhLabel => 'One Seventh';

  @override
  String get nightMiddleLabel => 'Middle of the Night';

  @override
  String get noneLabel => 'None';

  @override
  String get qiblaTitle => 'Qibla Direction';

  @override
  String get qiblaDirection => 'Direction';

  @override
  String get qiblaLocation => 'Location';

  @override
  String get qiblaUnavailable =>
      'Qibla calculation unavailable. Please ensure your location is set.';

  @override
  String get qiblaCalculationError => 'Failed to calculate Qibla direction.';

  @override
  String get dirNorth => 'N';

  @override
  String get dirNorthEast => 'NE';

  @override
  String get dirEast => 'E';

  @override
  String get dirSouthEast => 'SE';

  @override
  String get dirSouth => 'S';

  @override
  String get dirSouthWest => 'SW';

  @override
  String get dirWest => 'W';

  @override
  String get dirNorthWest => 'NW';

  @override
  String get qiblaDisclaimer =>
      'This bearing is calculated from your location using geographic north. On supported phones, use the compass below to face the Qibla.';

  @override
  String get qiblaCompassUsageTip =>
      'Hold the phone flat and turn its top edge toward the arrow. Magnetic interference and compass calibration can affect accuracy.';

  @override
  String get qiblaUndefinedAtKaaba =>
      'You are at the Kaaba. Qibla direction is undefined.';

  @override
  String get qiblaCompass => 'Qibla Compass';

  @override
  String get qiblaHeading => 'Device Heading';

  @override
  String get qiblaRelativeAngle => 'Relative Angle';

  @override
  String turnLeft(String degrees) {
    return 'Turn left $degrees°';
  }

  @override
  String turnRight(String degrees) {
    return 'Turn right $degrees°';
  }

  @override
  String get qiblaAligned => 'Aligned with Qibla';

  @override
  String get compassSensorUnavailable =>
      'Your device does not have a compass sensor.';

  @override
  String get compassUnsupportedPlatform =>
      'Compass is not supported on this platform.';

  @override
  String get compassError => 'Failed to read compass sensor.';

  @override
  String get languageLabel => 'App Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get themeTitle => 'Theme';

  @override
  String get themeSystem => 'System Default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get methodMWL => 'Muslim World League';

  @override
  String get methodISNA => 'Islamic Society of North America';

  @override
  String get methodEgypt => 'Egyptian General Authority';

  @override
  String get methodMakkah => 'Umm Al-Qura';

  @override
  String get methodKarachi => 'University of Islamic Sciences, Karachi';

  @override
  String get methodTurkey => 'Diyanet Approximation Profile';

  @override
  String get asrSingleShadowLabel => 'One-shadow length';

  @override
  String get asrDoubleShadowLabel => 'Two-shadow length';

  @override
  String get hijriMuharram => 'Muharram';

  @override
  String get hijriSafar => 'Safar';

  @override
  String get hijriRabiAlAwwal => 'Rabi\' al-Awwal';

  @override
  String get hijriRabiAlThani => 'Rabi\' al-Thani';

  @override
  String get hijriJumadaAlAwwal => 'Jumada al-Awwal';

  @override
  String get hijriJumadaAlThani => 'Jumada al-Thani';

  @override
  String get hijriRajab => 'Rajab';

  @override
  String get hijriShaaban => 'Sha\'ban';

  @override
  String get hijriRamadan => 'Ramadan';

  @override
  String get hijriShawwal => 'Shawwal';

  @override
  String get hijriDhuAlQiDah => 'Dhu al-Qi\'dah';

  @override
  String get hijriDhuAlHijjah => 'Dhu al-Hijjah';

  @override
  String get quranSearchHint => 'Search Surah';

  @override
  String get quranNoSurahFound => 'No Surah found.';

  @override
  String get quranMeccan => 'Meccan';

  @override
  String get quranMedinan => 'Medinan';

  @override
  String quranAyahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ayahs',
      one: '1 Ayah',
    );
    return '$_temp0';
  }

  @override
  String get quranContinueReading => 'Continue Reading';

  @override
  String get quranAyah => 'Ayah';

  @override
  String get quranBookmarks => 'Bookmarks';

  @override
  String get quranBookmarkAdd => 'Add Bookmark';

  @override
  String get quranBookmarkRemove => 'Remove Bookmark';

  @override
  String get quranNoBookmarksYet => 'No bookmarks yet.';

  @override
  String get quranReaderSettings => 'Reader Settings';

  @override
  String get quranTextSize => 'Text Size';

  @override
  String get quranResetDefault => 'Reset to Default';

  @override
  String get quranShowTranslation => 'Show Translation';

  @override
  String get quranTranslationUnavailable => 'Translation unavailable.';

  @override
  String get homeDailyOverview => 'Daily Overview';

  @override
  String homeRemaining(String duration) {
    return '$duration remaining';
  }

  @override
  String homeSavedAyahs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved ayahs',
      one: '1 saved ayah',
    );
    return '$_temp0';
  }

  @override
  String get homeQibla => 'Qibla';

  @override
  String get homeLocationUnavailable => 'Location unavailable';

  @override
  String get descDiyarTurk => 'Diyanet Approximation using 18°/17° angles.';

  @override
  String get descMwl => 'Standard method widely used across Europe and Asia.';

  @override
  String get descIsna => 'Standard method for North America.';

  @override
  String get descEgypt => 'Standard method in Africa and the Middle East.';

  @override
  String get descMakkah => 'Standard method in the Arabian Peninsula.';

  @override
  String get activityTitle => 'Activity';

  @override
  String get activityToday => 'Today\'s Activity';

  @override
  String get activityPrayers => 'Prayers';

  @override
  String get activityCompleted => 'Completed';

  @override
  String get activityQuranReading => 'Quran Reading';

  @override
  String get activityNotRecorded => 'Not Recorded';

  @override
  String get activityHistory => 'History';

  @override
  String get activityStatistics => 'Statistics';

  @override
  String statsDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Days',
      one: '1 Day',
    );
    return '$_temp0';
  }

  @override
  String get dailyVerseTitle => 'Verse of the Day';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEnabled => 'Enable Notifications';

  @override
  String get prayerReminders => 'Prayer Reminders';

  @override
  String prayerNotificationApproaching(String prayerName, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes until $prayerName prayer.',
      one: '1 minute until $prayerName prayer.',
    );
    return '$_temp0';
  }

  @override
  String get dailyVerseEnabled => 'Daily Quran Verse';

  @override
  String get notificationPermissionDeniedMessage =>
      'Notification permission denied. Please enable it in your device settings.';

  @override
  String get activityMotivation => 'Today is a great day to purify your heart.';

  @override
  String get activityHistoryEmptyDesc =>
      'As you record your worship, this space will become the map of your spiritual journey.';

  @override
  String get homeShahadaArabic =>
      'أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا ٱللَّٰهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ ٱللَّٰهِ';

  @override
  String get homeShahadaTransliteration =>
      'Ash-hadu an la ilaha illallah, wa ash-hadu anna Muhammadan rasulullah.';

  @override
  String get navMenu => 'Menu';

  @override
  String get menuSettingsGroup => 'App Settings';

  @override
  String get menuPersonalizationGroup => 'Personalization';

  @override
  String get menuToolsGroup => 'Tools & Information';

  @override
  String get menuAppGroup => 'Application';

  @override
  String get menuAbout => 'About';

  @override
  String get menuPrivacy => 'Privacy & Legal';

  @override
  String get zakatTitle => 'Zakat Calculator';

  @override
  String get zakatGoldPriceLabel => 'Current Gold Price per Gram';

  @override
  String get zakatAssetsGroup => 'Your Assets (Subject to Zakat)';

  @override
  String get zakatCashLabel => 'Cash & Bank Accounts';

  @override
  String get zakatGoldGramsLabel => 'Owned Gold (Grams)';

  @override
  String get zakatTradeGoodsLabel => 'Trade Goods Value';

  @override
  String get zakatReceivablesLabel => 'Eligible Receivables';

  @override
  String get zakatDebtsGroup => 'Deductions';

  @override
  String get zakatDebtsLabel => 'Current-Year Debts & Essential Needs';

  @override
  String get zakatCalculateButton => 'Calculate Zakat';

  @override
  String get zakatResultTitle => 'Calculation Result';

  @override
  String get zakatTotalWealth => 'Total Net Wealth:';

  @override
  String get zakatNisabAmount => 'Nisab Threshold (80.18 g):';

  @override
  String get zakatRequiredAmount => 'Estimated Zakat Amount:';

  @override
  String get zakatNotRequired =>
      'Based on the values entered, your current net zakatable wealth is below the nisab threshold.';

  @override
  String get zakatDiyanetNote =>
      'This calculator uses the 80.18 grams of gold nisab reference and general guidance published by the Presidency of Religious Affairs. Basic-use assets such as your primary residence and personal-use vehicle are not entered as zakatable assets. Individual rulings can vary by circumstances and school of law.';

  @override
  String get zakatLunarYearTitle => 'Lunar-Year Condition';

  @override
  String get zakatLunarYearConfirmed => 'A lunar zakat year has been completed';

  @override
  String get zakatLunarYearDesc =>
      'Confirm this only if one lunar year has passed since your zakatable wealth reached nisab and it is still at or above nisab now. Income acquired during that zakat year may be included with the existing zakatable wealth under current Presidency of Religious Affairs guidance.';

  @override
  String get zakatLunarYearNotConfirmed =>
      'Your current net zakatable wealth reaches the nisab estimate, but the lunar-year condition has not been confirmed. This calculator therefore cannot determine an estimated payable zakat amount.';

  @override
  String get zakatReceivablesHelp =>
      'Include receivables that are acknowledged by the debtor or supported by clear evidence and are relevant to your zakat calculation. Doubtful or unrecoverable receivables are treated differently.';

  @override
  String get zakatDebtsHelp =>
      'Enter genuine essential needs and debts that are due within the current zakat year. Do not deduct the entire balance of long-term debts solely because they exist.';

  @override
  String get zakatEstimateNote =>
      'This result is a calculation aid, not an individual fatwa. Receivables, debts, newly acquired wealth and other personal circumstances can require a more detailed assessment.';

  @override
  String get zakatGoldPriceRequired => 'Enter the current gold price per gram.';

  @override
  String get zakatGoldPricePositive => 'Enter a gold price greater than zero.';

  @override
  String get hajjTitle => 'Hajj & Umrah';

  @override
  String get hajjDiyanetInfo =>
      'For official Hajj and Umrah registration, organization announcements and current administrative information in Türkiye, use the Presidency of Religious Affairs Hajj and Umrah website.';

  @override
  String get hajjOfficialLinkButton => 'Open Official Diyanet Hajj & Umrah';

  @override
  String get aboutAppDescription =>
      'IslamFull is a local, privacy-focused Islamic lifestyle assistant designed to help you track daily prayers, read the Quran, and reach your spiritual goals.';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutCopyright => '© 2026 IslamFull. All rights reserved.';

  @override
  String get privacyIntroTitle => 'Privacy at a glance';

  @override
  String get privacyIntroDesc =>
      'IslamFull is designed to work without requiring a user account. This page explains what the current app build accesses, what can remain on your device, and which operating-system or external services may be involved.';

  @override
  String get privacyPublicPolicyTitle => 'Public privacy policy';

  @override
  String privacyPublicPolicyDesc(String email) {
    return 'The detailed IslamFull Privacy Policy is published publicly on the IslamFull website. Privacy contact: $email';
  }

  @override
  String get privacyOpenPolicy => 'Open Privacy Policy';

  @override
  String get privacyEmailContact => 'Email privacy contact';

  @override
  String get privacyLinkOpenFailed => 'The link could not be opened.';

  @override
  String get privacyDataTitle => 'App data';

  @override
  String get privacyDataDesc =>
      'Feature settings and personal-use records may be stored locally on your device. This can include prayer settings and selected location, notification and appearance preferences, New Muslim Journey progress, Quran reading progress and bookmarks, ElifBa learning progress, reader settings, and worship activity records. IslamFull does not sell personal data, and the current app does not require an IslamFull account.';

  @override
  String get privacyLocationTitle => 'Location';

  @override
  String get privacyLocationDesc =>
      'When you request device location, IslamFull uses foreground location for prayer-time calculation, Qibla direction and timezone selection. Your selected latitude, longitude, city, country and timezone may be stored locally so the app can remember the selected prayer location. The device or operating-system geocoding service may be used to obtain a readable place name. You can use manual coordinates instead. IslamFull does not request continuous background location.';

  @override
  String get privacyNotificationsTitle => 'Notifications';

  @override
  String get privacyNotificationsDesc =>
      'If you enable reminders, IslamFull schedules prayer, Daily Verse, and optional daily worship log reminder notifications locally on your device. Notification permission is controlled by the operating system. On supported Android versions, precise scheduling may also depend on the system\'s exact-alarm access.';

  @override
  String get privacyStorageTitle => 'Local storage and security';

  @override
  String get privacyStorageDesc =>
      'Some preferences and records are stored using platform-protected secure storage. Other feature state may also remain in local application storage. Device security and operating-system backup or restore behavior can affect locally stored information.';

  @override
  String get privacyExternalTitle => 'External services and links';

  @override
  String get privacyExternalDesc =>
      'IslamFull may use operating-system services such as geocoding to obtain a readable place name. The relevant platform provider may process that request according to its own privacy practices. External links you choose to open, including Diyanet, QuranEnc.com, Tanzil.net, and GitHub (IslamHouse-API) source pages, are governed by the destination service\'s own terms and privacy practices.';

  @override
  String get privacyRetentionTitle => 'Retention and deletion';

  @override
  String get privacyRetentionDesc =>
      'Optional religious progress is deleted locally when you withdraw consent or when an older consent no longer covers the current scope. Other locally stored app data may remain until its feature is reset, application storage is cleared where supported, or the application is removed. Operating-system backup, restore, secure-storage or keychain behavior may cause information to persist or reappear outside the app\'s immediate control. IslamFull currently does not maintain an IslamFull user account database.';

  @override
  String get privacyRightsTitle => 'Privacy requests';

  @override
  String get privacyRightsDesc =>
      'Privacy and personal-data questions concerning IslamFull can be sent to islamfull.app@gmail.com. The detailed public Privacy Policy is also available from this screen.';

  @override
  String get privacyReligiousInfoTitle =>
      'Religious and calculation information';

  @override
  String get privacyReligiousInfoDesc =>
      'IslamFull provides educational religious content and calculation aids. Prayer times, Qibla, Hijri dates, zakat estimates and guidance can vary according to calculation method, location, device data and jurisprudential context. For matters requiring an individual ruling or official procedure, verify the information with Diyanet or another qualified authority.';

  @override
  String get privacyTermsTitle => 'Use of the application';

  @override
  String get privacyTermsDesc =>
      'IslamFull is an informational and personal-use assistant. Calculations and guidance should not be treated as a guarantee, an individual fatwa, medical advice, financial advice or an official administrative decision. You remain responsible for decisions made using the application.';

  @override
  String get privacyUpdated => 'Last updated: December 29, 2026';

  @override
  String get preferencesTitle => 'Preferences';

  @override
  String get prefHapticFeedback => 'Haptic Feedback';

  @override
  String get prefHapticDesc => 'Vibration on Tasbih and buttons';

  @override
  String get prefDailyVerse => 'Daily Verse';

  @override
  String get prefDailyVerseDesc => 'Show daily verse on home screen';

  @override
  String get toolsTitle => 'Islamic Tools';

  @override
  String get tasbihTitle => 'Tasbih (Dhikr)';

  @override
  String get tasbihReset => 'Reset';

  @override
  String tasbihGoal(int goal) {
    return 'Goal: $goal';
  }

  @override
  String get infoCenterTitle => 'Information Center';

  @override
  String get wuduGuideTitle => 'How to perform Wudu?';

  @override
  String get wuduStep1Title => '1. Intention and Bismillah';

  @override
  String get wuduStep1Desc => 'Make intention for Wudu and say Bismillah.';

  @override
  String get wuduStep2Title => '2. Wash Hands';

  @override
  String get wuduStep2Desc =>
      'Wash hands up to the wrists three times, ensuring water reaches between fingers.';

  @override
  String get wuduStep3Title => '3. Rinse Mouth';

  @override
  String get wuduStep3Desc =>
      'Take water into the mouth with the right hand and rinse it three times.';

  @override
  String get wuduStep4Title => '4. Rinse Nose';

  @override
  String get wuduStep4Desc =>
      'Inhale water into the nose with the right hand and blow it out using the left hand, three times.';

  @override
  String get wuduStep5Title => '5. Wash Face';

  @override
  String get wuduStep5Desc =>
      'Wash the whole face (from hairline to chin) three times.';

  @override
  String get wuduStep6Title => '6. Wash Arms';

  @override
  String get wuduStep6Desc =>
      'Wash the right arm up to the elbow three times, then do the same for the left arm.';

  @override
  String get wuduStep7Title => '7. Wipe Head (Masah)';

  @override
  String get wuduStep7Desc =>
      'Wipe the head once with wet hands. In Diyanet\'s Hanafi guidance, wiping at least one quarter of the head fulfills this requirement; details differ between schools of Islamic law.';

  @override
  String get wuduStep8Title => '8. Wipe Ears and Neck';

  @override
  String get wuduStep8Desc =>
      'Wipe the ears. Diyanet\'s commonly taught sequence also includes wiping the neck with the backs of the hands. Some details of this step vary between schools of Islamic law.';

  @override
  String get wuduStep9Title => '9. Wash Feet';

  @override
  String get wuduStep9Desc =>
      'Wash the right foot up to the ankles three times, starting from the toes. Repeat for the left foot.';

  @override
  String notificationMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes before',
      one: '1 minute before',
    );
    return '$_temp0';
  }

  @override
  String get dailyVerseTime => 'Daily verse time';

  @override
  String get notificationsUnsupportedPlatform =>
      'Local notifications are not supported on this platform yet.';

  @override
  String get infoCenterWelcomeTitle => 'Learn at Your Own Pace';

  @override
  String get infoCenterWelcomeDesc =>
      'Explore clear, practical guides about the foundations of Islam and everyday worship.';

  @override
  String get infoCenterLearningGuides => 'Learning Guides';

  @override
  String get infoCenterWorshipGuides => 'Worship Guides';

  @override
  String get newMuslimJourneyTitle => 'New Muslim Journey';

  @override
  String get newMuslimJourneyMenuDesc =>
      'A simple starting path for learning the essentials of Islam.';

  @override
  String get newMuslimJourneyWelcomeTitle => 'Welcome to Your Journey';

  @override
  String get newMuslimJourneySubtitle =>
      'You do not need to learn everything at once. Begin with the foundations, then build your knowledge and worship step by step.';

  @override
  String get newMuslimJourneyStartHere => 'Start Here';

  @override
  String get newMuslimJourneyFoundationsTitle => 'Learn the Foundations';

  @override
  String get newMuslimJourneyFoundationsDesc =>
      'Understand the five pillars of Islam and the six articles of faith.';

  @override
  String get newMuslimJourneyWuduTitle => 'Learn Wudu';

  @override
  String get newMuslimJourneyWuduDesc =>
      'Learn the basic steps of purification before prayer.';

  @override
  String get newMuslimJourneyPrayerTitle => 'Become Familiar with Prayer';

  @override
  String get newMuslimJourneyPrayerDesc =>
      'Explore daily prayer times and begin becoming familiar with the rhythm of the five prayers.';

  @override
  String get newMuslimJourneyQuranTitle => 'Read the Quran';

  @override
  String get newMuslimJourneyQuranDesc =>
      'Read the Quran together with a translation in the language you understand best.';

  @override
  String get newMuslimJourneyNoteTitle => 'Learn Gradually';

  @override
  String get newMuslimJourneyNoteBody =>
      'IslamFull provides introductory guidance. For personal religious rulings or circumstances that require detailed guidance, consult a qualified and trusted scholar.';

  @override
  String get islamFoundationsTitle => 'Foundations of Islam';

  @override
  String get islamFoundationsMenuDesc =>
      'Learn the five pillars of Islam and the core articles of faith.';

  @override
  String get islamFoundationsIntro =>
      'The pillars of Islam describe core acts of worship, while the articles of faith summarize fundamental beliefs. This guide offers a concise introduction.';

  @override
  String get fivePillarsTitle => 'The Five Pillars of Islam';

  @override
  String get fivePillarsIntro =>
      'The five pillars form the central framework of Muslim worship and practice.';

  @override
  String get pillarShahadaTitle => 'Shahada';

  @override
  String get pillarShahadaDesc =>
      'Bearing witness that there is no deity worthy of worship except Allah and that Muhammad is His Messenger.';

  @override
  String get pillarPrayerTitle => 'Salah';

  @override
  String get pillarPrayerDesc =>
      'Performing the five daily prayers at their prescribed times.';

  @override
  String get pillarZakatTitle => 'Zakat';

  @override
  String get pillarZakatDesc =>
      'Giving obligatory charity when its religious conditions are met.';

  @override
  String get pillarFastingTitle => 'Fasting in Ramadan';

  @override
  String get pillarFastingDesc =>
      'Fasting during the month of Ramadan from dawn until sunset for those required and able to fast.';

  @override
  String get pillarHajjTitle => 'Hajj';

  @override
  String get pillarHajjDesc =>
      'Making the pilgrimage to Makkah once in a lifetime for Muslims who are able to undertake it.';

  @override
  String get articlesOfFaithTitle => 'The Six Articles of Faith';

  @override
  String get articlesOfFaithIntro =>
      'These six principles summarize the foundational beliefs traditionally taught in Islamic creed.';

  @override
  String get faithAllahTitle => 'Belief in Allah';

  @override
  String get faithAllahDesc =>
      'Believing in Allah, His oneness, and that He alone is worthy of worship.';

  @override
  String get faithAngelsTitle => 'Belief in the Angels';

  @override
  String get faithAngelsDesc =>
      'Believing in the angels created by Allah and in the duties assigned to them.';

  @override
  String get faithBooksTitle => 'Belief in the Revealed Books';

  @override
  String get faithBooksDesc =>
      'Believing in the scriptures revealed by Allah to His messengers.';

  @override
  String get faithMessengersTitle => 'Belief in the Messengers';

  @override
  String get faithMessengersDesc =>
      'Believing in the prophets and messengers sent by Allah to guide humanity.';

  @override
  String get faithLastDayTitle => 'Belief in the Last Day';

  @override
  String get faithLastDayDesc =>
      'Believing in resurrection, judgment, and the life of the Hereafter.';

  @override
  String get faithDivineDecreeTitle => 'Belief in Divine Decree';

  @override
  String get faithDivineDecreeDesc =>
      'Believing in Allah\'s complete knowledge and decree while recognizing human responsibility for choices.';

  @override
  String get islamFoundationsDisclaimer =>
      'This section provides a concise educational overview and is not intended to replace detailed religious instruction.';

  @override
  String get wuduGuideMenuDesc =>
      'Follow the basic steps of ablution before prayer.';

  @override
  String get guidanceSourceNote =>
      'Content basis: Presidency of Religious Affairs (Diyanet), with differences between Islamic legal schools noted where relevant.';

  @override
  String get wuduGuideIntro =>
      'Wudu is the ritual purification performed before prayer and certain other acts of worship. The steps below follow the commonly taught Diyanet sequence.';

  @override
  String get wuduGuideSchoolNote =>
      'Some details of wudu, including how much of the head is wiped and certain recommended actions, differ between schools of Islamic law.';

  @override
  String get prayerGuideTitle => 'How to Perform Prayer';

  @override
  String get prayerGuideMenuDesc =>
      'Learn the preparation and basic sequence of Salah step by step.';

  @override
  String get prayerGuideShortcutDesc =>
      'Learn the basic movements and sequence of prayer.';

  @override
  String get prayerGuideIntro =>
      'This guide introduces the essential structure of Salah using a two-rak\'ah prayer as the learning model.';

  @override
  String get prayerGuidePreparationTitle => 'Before Prayer';

  @override
  String get prayerGuidePreparationDesc =>
      'Before prayer, ensure ritual purity, cleanliness of the body, clothing and place, appropriate covering, the correct prayer time, facing the Qibla, and intention for the prayer.';

  @override
  String get prayerGuideFarzRakahsTitle => 'Obligatory Rak\'ahs';

  @override
  String get prayerGuideFarzRakahsDesc =>
      'Fajr: 2 • Dhuhr: 4 • Asr: 4 • Maghrib: 3 • Isha: 4';

  @override
  String get prayerGuideTwoRakahTitle => 'Basic Two-Rak\'ah Sequence';

  @override
  String get prayerGuideStep1Title => '1. Intention and Opening Takbir';

  @override
  String get prayerGuideStep1Desc =>
      'Make the intention in your heart for the prayer you are about to perform. Begin the prayer by saying \'Allahu Akbar\'.';

  @override
  String get prayerGuideStep2Title => '2. Standing and Recitation';

  @override
  String get prayerGuideStep2Desc =>
      'Remain standing for the recitation. In Diyanet\'s common two-rak\'ah example, the opening supplication is followed by seeking refuge, Bismillah, Al-Fatihah and a passage from the Quran.';

  @override
  String get prayerGuideStep3Title => '3. Bowing (Ruku)';

  @override
  String get prayerGuideStep3Desc =>
      'Say \'Allahu Akbar\' and bow. In the commonly taught Diyanet practice, \'Subhana Rabbiyal Azim\' is recited three times.';

  @override
  String get prayerGuideStep4Title => '4. Rise from Ruku';

  @override
  String get prayerGuideStep4Desc =>
      'Rise from bowing while saying \'Sami\'Allahu liman hamidah\'. Once fully upright, say \'Rabbana laka\'l-hamd\'. Remain briefly in the upright position before proceeding to prostration.';

  @override
  String get prayerGuideStep5Title => '5. Two Prostrations';

  @override
  String get prayerGuideStep5Desc =>
      'Say \'Allahu Akbar\' to enter prostration, rise briefly to a sitting position, and then perform the second prostration. In the commonly taught practice, \'Subhana Rabbiyal A\'la\' is recited three times in each prostration.';

  @override
  String get prayerGuideStep6Title => '6. Second Rak\'ah';

  @override
  String get prayerGuideStep6Desc =>
      'Stand for the second rak\'ah. Recite Al-Fatihah and a passage from the Quran, then repeat the bowing and two prostrations.';

  @override
  String get prayerGuideStep7Title => '7. Final Sitting';

  @override
  String get prayerGuideStep7Desc =>
      'After the second rak\'ah, remain seated for the final sitting. In Diyanet\'s common teaching, the Tashahhud and the Salawat prayers are recited here.';

  @override
  String get prayerGuideStep8Title => '8. Complete with Salam';

  @override
  String get prayerGuideStep8Desc =>
      'Complete the prayer by turning first to the right and then to the left, saying \'Assalamu alaykum wa rahmatullah\'.';

  @override
  String get prayerGuideSchoolNote =>
      'The essential pillars of prayer are shared, while details such as hand placement, some recitations and sitting positions may differ between schools of Islamic law. This guide follows the commonly taught Diyanet sequence without presenting school-specific details as universal.';

  @override
  String get ghuslGuideTitle => 'How to Perform Ghusl';

  @override
  String get ghuslGuideMenuDesc =>
      'Learn when full ritual purification is required and how it is performed.';

  @override
  String get ghuslGuideIntro =>
      'Ghusl is full ritual purification in which the body is washed thoroughly so that water reaches every required area.';

  @override
  String get ghuslWhenRequiredTitle => 'When is Ghusl Required?';

  @override
  String get ghuslWhenRequiredDesc =>
      'Ghusl is required after major ritual impurity such as janabah, and after menstruation or postnatal bleeding has ended.';

  @override
  String get ghuslStep1Title => '1. Intention and Bismillah';

  @override
  String get ghuslStep1Desc =>
      'Form the intention for purification and begin with Bismillah.';

  @override
  String get ghuslStep2Title => '2. Wash the Hands and Remove Impurity';

  @override
  String get ghuslStep2Desc =>
      'Wash the hands and clean any physical impurity from the body and private area.';

  @override
  String get ghuslStep3Title => '3. Rinse the Mouth and Nose';

  @override
  String get ghuslStep3Desc =>
      'Rinse the mouth thoroughly and clean the nose with water. Diyanet identifies these, together with washing the whole body, as obligatory elements of ghusl in the Hanafi school.';

  @override
  String get ghuslStep4Title => '4. Perform Wudu';

  @override
  String get ghuslStep4Desc =>
      'Perform wudu as you would for prayer. If water is collecting around the feet, they may be washed at the end.';

  @override
  String get ghuslStep5Title => '5. Wash the Head and Hair';

  @override
  String get ghuslStep5Desc =>
      'Pour water over the head and make sure it reaches the scalp and roots of the hair.';

  @override
  String get ghuslStep6Title => '6. Wash the Entire Body';

  @override
  String get ghuslStep6Desc =>
      'Wash the entire body thoroughly, leaving no dry area. Pay attention to places that water may not easily reach.';

  @override
  String get ghuslSchoolNote =>
      'Details concerning the obligatory elements of ghusl differ between Islamic legal schools. The sequence above follows Diyanet\'s commonly taught Hanafi-oriented explanation while identifying the shared goal of complete ritual purification.';

  @override
  String get journeyLearningPathTitle => 'Your Learning Path';

  @override
  String get journeyLearningPathDesc =>
      'Use these simple markers only to remember what you have reviewed and where you would like to continue. They are not scores, rewards, or achievements.';

  @override
  String get journeyReviewed => 'Reviewed';

  @override
  String get journeyNotReviewed => 'Not marked';

  @override
  String get journeyMarkReviewed => 'Mark as reviewed';

  @override
  String get journeyRemoveReviewed => 'Remove review mark';

  @override
  String get journeyContinueButton => 'Continue Learning';

  @override
  String get newMuslimJourneyDuasTitle => 'Learn Daily Duas';

  @override
  String get newMuslimJourneyDuasDesc =>
      'Read a small collection of sourced supplications for common moments in daily life.';

  @override
  String get duasTitle => 'Daily Duas';

  @override
  String get duasMenuDesc =>
      'Read short, sourced supplications for everyday moments.';

  @override
  String get duasIntro =>
      'A calm reference for learning supplications and remembrance from the Islamic tradition. Read them at your own pace and return whenever you need them.';

  @override
  String get duasEverydaySection => 'Everyday Duas';

  @override
  String get duasAfterPrayerSection => 'After Prayer';

  @override
  String get duasRecommendationNote =>
      'These supplications and remembrances are presented for learning and voluntary practice. They are not a score, reward, or achievement system.';

  @override
  String get duaArabicLabel => 'Arabic';

  @override
  String get duaTransliterationLabel => 'Transliteration';

  @override
  String get duaMeaningLabel => 'Meaning';

  @override
  String get duaSourceLabel => 'Source';

  @override
  String get duaWakeTitle => 'Upon Waking';

  @override
  String get duaWakeWhen => 'After waking from sleep.';

  @override
  String get duaWakeArabic =>
      'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ';

  @override
  String get duaWakeTransliteration =>
      'Al-hamdu lillahil-ladhi ahyana ba\'da ma amatana wa ilayhin-nushur.';

  @override
  String get duaWakeMeaning =>
      'All praise is for Allah who gave us life after causing us to die, and to Him is the resurrection.';

  @override
  String get duaWakeSource => 'Bukhari, Da\'awat, 7';

  @override
  String get duaSleepTitle => 'Before Sleep';

  @override
  String get duaSleepWhen => 'When going to bed.';

  @override
  String get duaSleepArabic => 'بِاسْمِكَ أَمُوتُ وَأَحْيَا';

  @override
  String get duaSleepTransliteration => 'Bismika amutu wa ahya.';

  @override
  String get duaSleepMeaning => 'In Your name I die and I live.';

  @override
  String get duaSleepSource => 'Bukhari, Da\'awat, 7';

  @override
  String get duaLeavingHomeTitle => 'Leaving Home';

  @override
  String get duaLeavingHomeWhen => 'When leaving your home.';

  @override
  String get duaLeavingHomeArabic =>
      'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ';

  @override
  String get duaLeavingHomeTransliteration =>
      'Bismillah, tawakkaltu \'alallah, la hawla wa la quwwata illa billah.';

  @override
  String get duaLeavingHomeMeaning =>
      'In the name of Allah; I place my trust in Allah. There is no power and no strength except through Allah.';

  @override
  String get duaLeavingHomeSource => 'Abu Dawud, Adab, 102-103';

  @override
  String get duaRestroomTitle => 'Before Entering the Restroom';

  @override
  String get duaRestroomWhen => 'Before entering the restroom.';

  @override
  String get duaRestroomArabic =>
      'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ';

  @override
  String get duaRestroomTransliteration =>
      'Allahumma inni a\'udhu bika minal-khubthi wal-khaba\'ith.';

  @override
  String get duaRestroomMeaning =>
      'O Allah, I seek refuge in You from evil and impure things.';

  @override
  String get duaRestroomSource => 'Bukhari, Wudu, 9';

  @override
  String get duaAfterMealTitle => 'After Eating';

  @override
  String get duaAfterMealWhen => 'After eating or drinking.';

  @override
  String get duaAfterMealArabic =>
      'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِينَ';

  @override
  String get duaAfterMealTransliteration =>
      'Al-hamdu lillahil-ladhi at\'amana wa saqana wa ja\'alana minal-muslimin.';

  @override
  String get duaAfterMealMeaning =>
      'All praise is for Allah who fed us, gave us drink, and made us among the Muslims.';

  @override
  String get duaAfterMealSource => 'Tirmidhi, Da\'awat, 56';

  @override
  String get duaTravelTitle => 'Travel';

  @override
  String get duaTravelWhen => 'When setting out on a journey.';

  @override
  String get duaTravelArabic =>
      'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُونَ اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى وَمِنَ الْعَمَلِ مَا تَرْضَى اللَّهُمَّ هَوِّنْ عَلَيْنَا سَفَرَنَا هَذَا وَاطْوِ عَنَّا بُعْدَهُ اللَّهُمَّ أَنْتَ الصَّاحِبُ فِي السَّفَرِ وَالْخَلِيفَةُ فِي الْأَهْلِ اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ وَعْثَاءِ السَّفَرِ وَكَآبَةِ الْمَنْظَرِ وَسُوءِ الْمُنْقَلَبِ فِي الْمَالِ وَالْأَهْلِ';

  @override
  String get duaTravelTransliteration =>
      'Subhanalladhi sakhkhara lana hadha wa ma kunna lahu muqrinin, wa inna ila rabbina lamunqalibun. Allahumma inna nas\'aluka fi safarina hadhal-birra wat-taqwa wa minal-\'amali ma tarda. Allahumma hawwin \'alayna safarana hadha watwi \'anna bu\'dahu. Allahumma antas-sahibu fis-safari wal-khalifatu fil-ahli. Allahumma inni a\'udhu bika min wa\'tha\'is-safari wa ka\'abatil-manzari wa su\'il-munqalabi fil-mali wal-ahli.';

  @override
  String get duaTravelMeaning =>
      'Glory is to the One who placed this at our service, though we could not have controlled it ourselves, and surely to our Lord we will return. O Allah, we ask You on this journey for righteousness, mindfulness of You, and deeds that please You. Make this journey easy for us and shorten its distance. You are our Companion on the journey and the Guardian of our family. I seek refuge in You from the hardship of travel, distressing sights, and an unhappy return to family and property.';

  @override
  String get duaTravelSource => 'Muslim, Hajj, 425';

  @override
  String get duaAfterPrayerDhikrTitle => 'Remembrance After Prayer';

  @override
  String get duaAfterPrayerDhikrWhen =>
      'After the obligatory prayer. This remembrance is recommended and is not part of the prayer itself.';

  @override
  String get duaAfterPrayerDhikrArabic =>
      'سُبْحَانَ اللَّهِ ×٣٣\nالْحَمْدُ لِلَّهِ ×٣٣\nاللَّهُ أَكْبَرُ ×٣٣\nلَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ';

  @override
  String get duaAfterPrayerDhikrTransliteration =>
      'Subhanallah ×33\nAlhamdulillah ×33\nAllahu Akbar ×33\nLa ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa \'ala kulli shay\'in qadir.';

  @override
  String get duaAfterPrayerDhikrMeaning =>
      'Glory is to Allah ×33. All praise is for Allah ×33. Allah is the Greatest ×33. Then complete one hundred with: There is no deity except Allah alone, without partner. His is the dominion and His is all praise, and He has power over all things.';

  @override
  String get duaAfterPrayerDhikrSource => 'Muslim, Masajid, 146';

  @override
  String get menuWorshipRecords => 'Worship Records';

  @override
  String get ramadanTitle => 'Ramadan';

  @override
  String get ramadanIntro =>
      'A simple view of fasting times based on your current prayer location and calculation settings.';

  @override
  String get ramadanTodayTimes => 'Today\'s Fasting Times';

  @override
  String get ramadanImsak => 'Imsak';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanUntilImsak => 'Until Imsak';

  @override
  String get ramadanUntilIftar => 'Until Iftar';

  @override
  String get ramadanUntilTomorrowImsak => 'Until Tomorrow\'s Imsak';

  @override
  String get ramadanIftarEntered => 'Iftar time has begun';

  @override
  String get ramadanTodayIftar => 'Today\'s Iftar';

  @override
  String get ramadanTomorrowImsak => 'Tomorrow\'s Imsak';

  @override
  String get ramadanTimesNote =>
      'Imsak and iftar times follow the prayer location and calculation method currently selected in IslamFull.';

  @override
  String get ramadanViewPrayerTimes => 'View Prayer Times';

  @override
  String get ramadanOutsideTitle => 'Ramadan is not currently in progress';

  @override
  String get ramadanOutsideDesc =>
      'The current Hijri date in your prayer schedule is outside Ramadan. You can still return to this page whenever you need it.';

  @override
  String get ramadanUnavailableTitle => 'Fasting times are not available yet';

  @override
  String get ramadanUnavailableDesc =>
      'Prayer or Hijri date information is not available yet. Refresh the prayer times and try again.';

  @override
  String get homeDailyVerseLoadFailed => 'The daily verse could not be loaded.';

  @override
  String get ramadanGuideTitle => 'Ramadan Guide';

  @override
  String get ramadanGuideMenuDesc =>
      'Learn the essentials of fasting, sahur, iftar, Tarawih, fitra, Laylat al-Qadr and Eid.';

  @override
  String get ramadanGuideIntro =>
      'A concise reference for common Ramadan practices. Open a topic when you need it; the guide is for learning and reference, not for measuring worship.';

  @override
  String get ramadanGuideFastingTitle => 'Fasting in Ramadan';

  @override
  String get ramadanGuideFastingDesc =>
      'Fasting in Ramadan is obligatory for Muslims who meet the conditions of religious responsibility. The daily fast begins at imsak (true dawn) and continues until sunset. During this period, the fasting person abstains from eating, drinking and sexual relations with the intention of worship. Intention is a condition of the fast. Details concerning the timing of intention and valid exemptions can differ according to circumstances and schools of law.';

  @override
  String get ramadanGuideFastingSource =>
      'Source: Din İşleri Yüksek Kurulu — Orucun Mahiyeti, Farzları, Sünnetleri ve Adabı.';

  @override
  String get ramadanGuideSahurIftarTitle => 'Sahur and Iftar';

  @override
  String get ramadanGuideSahurIftarDesc =>
      'Sahur is the meal eaten before imsak. The Prophet encouraged Muslims to eat sahur, and delaying it without entering a doubtful time is regarded as recommended practice. Once sunset and the iftar time have certainly begun, unnecessarily delaying the breaking of the fast is not recommended. Iftar does not require a particular food; commonly mentioned foods such as dates or water are recommendations rather than conditions.';

  @override
  String get ramadanGuideSahurIftarSource =>
      'Source: Din İşleri Yüksek Kurulu — Sahur Yemeğinin Dindeki Önemi; Diyanet Oruç İlmihali.';

  @override
  String get ramadanGuideBreaksFastTitle => 'What Breaks the Fast?';

  @override
  String get ramadanGuideBreaksFastDesc =>
      'Intentionally eating, drinking or having sexual relations during the fasting period breaks the fast. Eating or drinking because one genuinely forgot that one was fasting does not break it; once remembered, the person stops and continues the fast. Medical treatments, medicines, injections, dental procedures and accidental swallowing can involve more detailed rulings. Do not rely on a short general list for an individual medical or legal case.';

  @override
  String get ramadanGuideBreaksFastSource =>
      'Source: Din İşleri Yüksek Kurulu — Orucu Bozan ve Bozmayan Haller.';

  @override
  String get ramadanGuideTarawihTitle => 'Tarawih Prayer';

  @override
  String get ramadanGuideTarawihDesc =>
      'Tarawih is a voluntary prayer associated with the nights of Ramadan. It is performed after the obligatory Isha prayer and may be prayed until the beginning of Fajr time. In the commonly taught Diyanet framework it is regarded as a strongly emphasized Sunnah for both women and men. It may be prayed individually or in congregation.';

  @override
  String get ramadanGuideTarawihSource =>
      'Source: Din İşleri Yüksek Kurulu — Teravih Namazının Hükmü ve Mahiyeti.';

  @override
  String get ramadanGuideFitraFidyaTitle => 'Fitra and Fidya';

  @override
  String get ramadanGuideFitraFidyaDesc =>
      'Fitra (sadaqat al-fitr) is a financial act of worship connected with reaching Eid al-Fitr and helping those in need. Fidya is different: in the fasting context it applies principally when a person cannot fast and also has no realistic ability to make up the missed fasts, such as permanent illness or advanced age. The monetary amount is determined according to current conditions and can change over time, so the current official amount should be checked rather than relying on an old figure.';

  @override
  String get ramadanGuideFitraFidyaSource =>
      'Source: Din İşleri Yüksek Kurulu — Fıtır Sadakası and Oruç Fidyesi guidance.';

  @override
  String get ramadanGuideLaylatQadrTitle => 'Laylat al-Qadr';

  @override
  String get ramadanGuideLaylatQadrDesc =>
      'Laylat al-Qadr is a night within Ramadan described in the Quran as better than a thousand months. The Prophet encouraged Muslims to seek it during the last ten nights of Ramadan, especially the odd-numbered nights. The 27th night is widely observed, but the guide does not present it as a date known with absolute certainty. Quran recitation, prayer, remembrance, repentance and supplication are appropriate ways to spend these nights.';

  @override
  String get ramadanGuideLaylatQadrSource =>
      'Source: Quran 97:1–5; Diyanet guidance on Laylat al-Qadr and the last ten nights of Ramadan.';

  @override
  String get ramadanGuideEidTitle => 'Eid al-Fitr';

  @override
  String get ramadanGuideEidDesc =>
      'Eid al-Fitr follows the completion of Ramadan. Eid prayer is performed in congregation; detailed legal classifications and some practices differ between schools of law. Fitra may be given before Eid and giving it before the Eid prayer is recommended so that those in need can share in the occasion.';

  @override
  String get ramadanGuideEidSource =>
      'Source: Din İşleri Yüksek Kurulu — Fıtır Sadakası and guidance on congregational Eid prayer.';

  @override
  String get ramadanGuideImportantNoteTitle =>
      'When personal guidance is needed';

  @override
  String get ramadanGuideImportantNote =>
      'Health conditions, pregnancy, breastfeeding, travel, medicines and medical procedures can require individual assessment. For a personal health decision, consult a qualified healthcare professional; for a detailed religious ruling, consult a reliable religious authority. Differences between schools of law may also affect some details.';

  @override
  String get ramadanGuideSourceNote =>
      'Primary religious reference: Presidency of Religious Affairs (Diyanet) and the High Board of Religious Affairs. This screen is a concise learning guide and does not replace an individual fatwa.';

  @override
  String get qurbanTitle => 'Qurban';

  @override
  String get qurbanIntro =>
      'Learn the essential guidance for the udhiyah offered during Eid al-Adha, including eligibility, animals, shares, timing, proxy arrangements and distribution.';

  @override
  String get qurbanScopeNote =>
      'This section focuses on udhiyah offered during Eid al-Adha. Hajj-related hady, vows and other types of sacrifice have separate rulings.';

  @override
  String get qurbanGuideTitle => 'Qurban Guide';

  @override
  String get qurbanGuideMenuDesc =>
      'Learn the essentials of udhiyah, eligible animals, shares, timing and proxy sacrifice.';

  @override
  String get qurbanGuideIntro =>
      'A concise guide to the shared fundamentals of udhiyah during Eid al-Adha. Detailed rulings can differ between schools of law and personal circumstances.';

  @override
  String get qurbanGuideTopicsTitle => 'Qurban Topics';

  @override
  String get qurbanGuideMeaningTitle => 'Meaning and Purpose';

  @override
  String get qurbanGuideMeaningDesc =>
      'Udhiyah is the sacrifice of an eligible animal during the specified days of Eid al-Adha as an act of worship seeking closeness to Allah. Its purpose is worship, gratitude and sharing rather than merely obtaining meat.';

  @override
  String get qurbanGuideResponsibilityTitle => 'Who Is Responsible?';

  @override
  String get qurbanGuideResponsibilityDesc =>
      'The legal ruling differs among schools of law. In the Hanafi school, an adult, sane and resident Muslim who owns nisab beyond basic needs and debts is responsible for udhiyah. Most other jurists regard it as an emphasized Sunnah for those who are able to offer it.';

  @override
  String get qurbanGuideAnimalsTitle => 'Eligible Animals and Ages';

  @override
  String get qurbanGuideAnimalsDesc =>
      'Udhiyah may be offered from sheep, goats, cattle, buffalo and camels. Based on lunar years, camels must normally be at least five years old, cattle and buffalo two, and sheep and goats one. A sheep that has completed six months may be eligible if it is as developed as a one-year-old sheep. The animal must also be healthy and free from defects that prevent its use for udhiyah.';

  @override
  String get qurbanGuideSharesTitle => 'Shares and Joint Qurban';

  @override
  String get qurbanGuideSharesDesc =>
      'A sheep or goat is offered for one person. Cattle, buffalo and camels may be shared by up to seven people, provided that each person\'s share is at least one seventh. The participants must join with an intention of worship.';

  @override
  String get qurbanGuideTimeTitle => 'Time of Sacrifice';

  @override
  String get qurbanGuideTimeDesc =>
      'In the common Hanafi guidance used by the Presidency of Religious Affairs, the time for udhiyah begins after the Eid prayer on the first day and continues until sunset on the third day. In the Shafii school it may continue until sunset on the fourth day.';

  @override
  String get qurbanGuideProxyTitle => 'Proxy and Donations';

  @override
  String get qurbanGuideProxyDesc =>
      'A person may appoint another person or an organization to purchase, sacrifice and distribute the animal on their behalf when the required proxy is given. Donating money without an eligible animal actually being sacrificed does not itself fulfill the udhiyah.';

  @override
  String get qurbanGuideMeatTitle => 'Meat and Distribution';

  @override
  String get qurbanGuideMeatDesc =>
      'Sharing the meat between one\'s household, relatives or neighbors and people in need is recommended. Detailed distribution rules differ between schools of law. Meat, skin or other parts of the animal should not be used as payment for the slaughtering service.';

  @override
  String get qurbanGuideMisconceptionsTitle => 'Common Misconceptions';

  @override
  String get qurbanGuideMisconceptionsDesc =>
      'Being unmarried does not prevent an eligible person from offering udhiyah. Shares in a large animal do not have to total an odd number such as three, five or seven. When an animal\'s age is reliably known, changing its front teeth is not an additional requirement.';

  @override
  String get qurbanGuideSchoolNote =>
      'This guide provides shared fundamentals and brief orientation. Detailed rulings can vary by school of law, type of sacrifice and individual circumstances.';

  @override
  String get qurbanGuideSourceNote =>
      'Religious guidance is based primarily on information published by the Presidency of Religious Affairs and the High Board of Religious Affairs.';

  @override
  String qurbanSeasonDhulHijjahDayTitle(int day) {
    return 'Dhul Hijjah · Day $day';
  }

  @override
  String get qurbanSeasonDhulHijjahDesc =>
      'The current religious date is within the first eight days of Dhul Hijjah. Arafah is the 9th of Dhul Hijjah and Eid al-Adha begins on the 10th.';

  @override
  String get qurbanSeasonArafahTitle => 'Day of Arafah';

  @override
  String get qurbanSeasonArafahDesc =>
      'Today is 9 Dhul Hijjah. Eid al-Adha begins on 10 Dhul Hijjah.';

  @override
  String qurbanSeasonEidDayTitle(int day) {
    return 'Eid al-Adha · Day $day';
  }

  @override
  String get qurbanSeasonEidDesc =>
      'The current religious date is within 10–13 Dhul Hijjah, the days of Eid al-Adha.';

  @override
  String get qurbanGuidesTitle => 'Qurban & Eid Guidance';

  @override
  String get qurbanEidGuideTitle => 'Dhul Hijjah & Eid al-Adha Guide';

  @override
  String get qurbanEidGuideMenuDesc =>
      'Learn about the first days of Dhul Hijjah, Arafah, Eid prayer and the Takbirs of Tashriq.';

  @override
  String get qurbanEidGuideIntro =>
      'A concise guide to the days surrounding Eid al-Adha. Worship details that differ between schools of law are identified rather than presented as a single universal practice.';

  @override
  String get qurbanEidGuideTopicsTitle => 'Dhul Hijjah & Eid';

  @override
  String get qurbanEidFirstDaysTitle => 'The First Days of Dhul Hijjah';

  @override
  String get qurbanEidFirstDaysDesc =>
      'The first ten days of Dhul Hijjah are regarded as especially virtuous for righteous deeds. Fasting during the first nine days is considered recommended; a person may fast all of them or some of them. The 10th of Dhul Hijjah is the first day of Eid al-Adha and is not a fasting day.';

  @override
  String get qurbanEidArafahTitle => 'Day of Arafah';

  @override
  String get qurbanEidArafahDesc =>
      'Arafah is the 9th of Dhul Hijjah. Fasting on this day is especially encouraged for those who are not performing Hajj. For pilgrims standing at Arafat, not fasting is regarded as more appropriate so that the rites of Hajj can be performed with strength.';

  @override
  String get qurbanEidDaysTitle => 'Days of Eid al-Adha';

  @override
  String get qurbanEidDaysDesc =>
      'Eid al-Adha covers 10–13 Dhul Hijjah. These are days of worship, remembrance, family ties and sharing. Fasting is not observed during the days of Eid al-Adha.';

  @override
  String get qurbanEidPrayerTitle => 'Eid Prayer';

  @override
  String get qurbanEidPrayerDesc =>
      'Eid prayer consists of two rakahs and is performed without adhan or iqamah; the Eid sermon follows the prayer. In the Hanafi school it is wajib for those who meet its conditions and is performed in congregation. The common Hanafi method includes three additional takbirs in each rakah. Other schools differ in the ruling, number and placement of the additional takbirs; for example, the Shafii school regards the prayer as an emphasized Sunnah.';

  @override
  String get qurbanEidTashriqTitle => 'Takbirs of Tashriq';

  @override
  String get qurbanEidTashriqDesc =>
      'According to the preferred Hanafi view, the Takbir of Tashriq is recited once after each obligatory prayer from Fajr on the Day of Arafah through Asr on the fourth day of Eid, inclusive: 23 obligatory prayer times. This applies to men and women. In the Shafii school the practice is regarded as Sunnah.';

  @override
  String get qurbanEidTashriqTextTitle => 'Takbir of Tashriq';

  @override
  String get qurbanEidTashriqText =>
      'Allahu akbar, Allahu akbar. La ilaha illallahu wallahu akbar. Allahu akbar wa lillahil hamd.';

  @override
  String get qurbanEidSchoolNote =>
      'This guide gives a concise orientation. Eid prayer, additional takbirs and related rulings have differences between schools of law. Follow the practice of your congregation or seek qualified religious guidance when detailed application matters.';

  @override
  String get hajjHubIntro =>
      'Learn the shared foundations of Hajj and the basic sequence of Umrah. Detailed rulings can differ by school of law, type of Hajj and individual circumstances.';

  @override
  String get hajjLearnTitle => 'Hajj & Umrah Guidance';

  @override
  String get hajjOfficialInfoTitle => 'Official Information';

  @override
  String get hajjOfficialLinkError =>
      'The official Hajj and Umrah page could not be opened.';

  @override
  String get hajjFundamentalsTitle => 'Hajj Fundamentals';

  @override
  String get hajjFundamentalsMenuDesc =>
      'Learn the essential concepts of ihram, miqat, tawaf, sa\'y, Arafat, Muzdalifah and Mina.';

  @override
  String get hajjFundamentalsIntro =>
      'This guide introduces the main places and acts encountered during Hajj. It is an orientation guide rather than a personalized ruling or a complete day-by-day Hajj program.';

  @override
  String get hajjFundamentalsTopicsTitle => 'Essential Concepts';

  @override
  String get hajjFundamentalsMeaningTitle => 'Meaning and Obligation of Hajj';

  @override
  String get hajjFundamentalsMeaningDesc =>
      'Hajj is one of the five pillars of Islam and is required once in a lifetime from a Muslim who meets the religious conditions of ability. Its rites are performed in and around Makkah during the prescribed Hajj period.';

  @override
  String get hajjFundamentalsIhramTitle => 'Ihram and Miqat';

  @override
  String get hajjFundamentalsIhramDesc =>
      'Ihram is the state in which a person enters Hajj or Umrah by intention. Those travelling for Hajj or Umrah from outside the miqat boundaries enter ihram before crossing the relevant miqat. In Hanafi teaching, intention and talbiyah together form ihram; other schools differ in the legal status of the talbiyah.';

  @override
  String get hajjFundamentalsTawafTitle => 'Tawaf';

  @override
  String get hajjFundamentalsTawafDesc =>
      'Tawaf consists of seven circuits around the Ka\'bah, beginning from the line of the Black Stone with the Ka\'bah kept to the left. Hajj contains different types of tawaf; the visitation or ifadah tawaf is a pillar of Hajj.';

  @override
  String get hajjFundamentalsSayTitle => 'Sa\'y';

  @override
  String get hajjFundamentalsSayDesc =>
      'Sa\'y is performed between Safa and Marwah in seven traversals, beginning at Safa and ending at Marwah. Its detailed legal classification and some conditions differ between schools of law.';

  @override
  String get hajjFundamentalsArafatTitle => 'Arafat';

  @override
  String get hajjFundamentalsArafatDesc =>
      'Standing at Arafat within its valid time is a pillar of Hajj. Missing the valid Arafat standing means that the Hajj cannot be completed for that year.';

  @override
  String get hajjFundamentalsMuzdalifahTitle => 'Muzdalifah';

  @override
  String get hajjFundamentalsMuzdalifahDesc =>
      'After Arafat, pilgrims proceed to Muzdalifah as part of the Hajj rites. The legal ruling and precise valid period for the Muzdalifah standing contain differences between schools of law, especially regarding the minimum time required.';

  @override
  String get hajjFundamentalsMinaTitle => 'Mina and the Jamarat';

  @override
  String get hajjFundamentalsMinaDesc =>
      'Mina is central to several rites of the Hajj days, including the stoning of the Jamarat. The timing, order and detailed rulings of these rites depend on the day, type of Hajj and school of law.';

  @override
  String get hajjFundamentalsReleaseTitle => 'Haircut and Leaving Ihram';

  @override
  String get hajjFundamentalsReleaseDesc =>
      'At the appropriate stage of Hajj, shaving or shortening the hair forms part of leaving the restrictions of ihram. The exact sequence with sacrifice, stoning and tawaf, and the legal consequences of changing that sequence, differ in detail between schools of law.';

  @override
  String get hajjFundamentalsSchoolNote =>
      'This screen introduces shared Hajj concepts. The exact sequence and legal details vary according to the type of Hajj, school of law and personal circumstances. A day-by-day guide and the types of Hajj are handled separately.';

  @override
  String get hajjUmrahSourceNote =>
      'Religious guidance is based primarily on information published by the Presidency of Religious Affairs and the High Board of Religious Affairs.';

  @override
  String get umrahGuideTitle => 'Umrah Guide';

  @override
  String get umrahGuideMenuDesc =>
      'Learn the basic sequence of ihram, tawaf, sa\'y and leaving ihram.';

  @override
  String get umrahGuideIntro =>
      'Umrah is performed through a concise sequence centered on ihram, tawaf, sa\'y and leaving ihram. This guide explains that shared basic flow without treating school-specific details as universal.';

  @override
  String get umrahGuideStepsTitle => 'Basic Umrah Sequence';

  @override
  String get umrahGuideStep1Title => '1. Enter Ihram';

  @override
  String get umrahGuideStep1Desc =>
      'Enter ihram for Umrah before crossing the relevant miqat. Ihram is a state of worship entered by intention, not merely the wearing of ihram clothing. Details concerning talbiyah and some ihram rules differ between schools of law.';

  @override
  String get umrahGuideStep2Title => '2. Perform Tawaf';

  @override
  String get umrahGuideStep2Desc =>
      'Perform the Umrah tawaf around the Ka\'bah in seven circuits. Tawaf is an essential part of Umrah according to all schools of law.';

  @override
  String get umrahGuideStep3Title => '3. Perform Sa\'y';

  @override
  String get umrahGuideStep3Desc =>
      'Perform seven traversals between Safa and Marwah: four journeys from Safa to Marwah and three from Marwah to Safa, finishing at Marwah. The detailed legal classification of sa\'y differs between schools of law.';

  @override
  String get umrahGuideStep4Title => '4. Cut the Hair and Leave Ihram';

  @override
  String get umrahGuideStep4Desc =>
      'After completing the Umrah rites, the hair is shaved or shortened as applicable and the person leaves the state of ihram. The amount and detailed rules differ according to circumstances and school of law.';

  @override
  String get umrahGuideSchoolNote =>
      'This is a basic learning sequence, not an individual fatwa. Questions involving missed rites, illness, menstruation, miqat mistakes, penalties or other exceptional circumstances require more specific guidance.';

  @override
  String get hajjTypesTitle => 'Types of Hajj';

  @override
  String get hajjTypesMenuDesc =>
      'Compare Ifrad, Tamattu and Qiran and understand their basic differences.';

  @override
  String get hajjTypesIntro =>
      'Hajj can be performed as Ifrad, Tamattu or Qiran. The main differences concern whether Umrah is combined with Hajj, whether ihram is exited between them, and whether a thanksgiving sacrifice is required.';

  @override
  String get hajjTypesThreeTitle => 'The Three Types';

  @override
  String get hajjTypeIfradTitle => 'Ifrad';

  @override
  String get hajjTypeIfradDesc =>
      'Ifrad is Hajj performed without performing Umrah as part of the same Hajj season. The pilgrim enters ihram with the intention of Hajj and remains in ihram through the relevant Hajj rites. A thanksgiving sacrifice is not required merely because the Hajj is Ifrad.';

  @override
  String get hajjTypeTamattuTitle => 'Tamattu';

  @override
  String get hajjTypeTamattuDesc =>
      'In Tamattu, the pilgrim first enters ihram for Umrah during the Hajj season, completes Umrah and leaves ihram. Before Arafat, the pilgrim enters ihram again for Hajj. A thanksgiving sacrifice is required for Tamattu according to the applicable rules.';

  @override
  String get hajjTypeQiranTitle => 'Qiran';

  @override
  String get hajjTypeQiranDesc =>
      'In Qiran, Hajj and Umrah are intended together and performed within one continuous state of ihram. After completing the Umrah rites, the pilgrim does not leave ihram before continuing with Hajj. A thanksgiving sacrifice is required for Qiran according to the applicable rules.';

  @override
  String get hajjTypesNote =>
      'The three types share the central rites of Hajj but differ in intention, ihram and the relationship between Hajj and Umrah. Changing from one type to another and exceptional situations have detailed school-specific rulings; follow qualified guidance for your actual Hajj.';

  @override
  String get hajjDaysTitle => 'Hajj Days';

  @override
  String get hajjDaysMenuDesc =>
      'Follow a concise overview of the main rites from 8 through 13 Dhul Hijjah.';

  @override
  String get hajjDaysIntro =>
      'This screen gives a learning overview of the main Hajj days. It is not a live itinerary: exact movement times, concessions and the order of some rites can differ by school of law, Hajj type, health, crowd conditions and official organization instructions.';

  @override
  String get hajjDaysFlowTitle => 'Main Hajj Flow';

  @override
  String get hajjDay8Title => '8 Dhul Hijjah · Tarwiyah';

  @override
  String get hajjDay8Desc =>
      'Those performing Tamattu enter ihram again for Hajj on this day or earlier if they have not already done so. In the established Hajj sequence, pilgrims prepare for the days of Hajj and proceed toward Mina before Arafat.';

  @override
  String get hajjDay9Title => '9 Dhul Hijjah · Arafah';

  @override
  String get hajjDay9Desc =>
      'The standing at Arafat is a pillar of Hajj and must occur within its valid period. After Arafat, pilgrims proceed to Muzdalifah, where the Muzdalifah standing forms part of the Hajj rites. Detailed timing rules differ between schools of law.';

  @override
  String get hajjDay10Title => '10 Dhul Hijjah · First Day of Eid';

  @override
  String get hajjDay10Desc =>
      'The common sequence includes stoning the Aqabah Jamarah, the thanksgiving sacrifice for those performing Tamattu or Qiran, shaving or shortening the hair and the visitation tawaf. The legal status of this order differs between schools of law; the current Presidency of Religious Affairs fatwa and practice allow flexibility in the sequence without treating every change of order as requiring a penalty.';

  @override
  String get hajjDays11And12Title => '11–12 Dhul Hijjah · Days of Tashriq';

  @override
  String get hajjDays11And12Desc =>
      'These are Mina and Jamarat days. The three Jamarat are stoned as part of the Hajj rites. Detailed valid times and concessions can differ, especially in cases involving crowding, illness or inability.';

  @override
  String get hajjDay13Title => '13 Dhul Hijjah · Final Tashriq Day';

  @override
  String get hajjDay13Desc =>
      'Some pilgrims will have completed their Mina duties earlier, while those remaining in Mina can have further Jamarat duties on the fourth day of Eid. The point at which this duty applies differs between schools of law, so this screen does not make an automatic personal ruling.';

  @override
  String get hajjDaysNote =>
      'Treat this as an educational map, not as a substitute for your group leader, current official Hajj instructions or qualified religious guidance. In particular, timing, crowd-management concessions and penalties require situation-specific assessment.';

  @override
  String get ihramRulesTitle => 'Ihram Rules';

  @override
  String get ihramRulesMenuDesc =>
      'Learn what Ihram means and the main restrictions observed during Ihram.';

  @override
  String get ihramRulesIntro =>
      'Ihram is a state of worship entered for Hajj or Umrah, not simply a set of clothes. While in Ihram, some actions that are normally permitted become restricted. The consequences of a violation can differ according to the action, circumstances and school of law.';

  @override
  String get ihramRulesTopicsTitle => 'While in Ihram';

  @override
  String get ihramRulesMeaningTitle => 'Ihram Is a State of Worship';

  @override
  String get ihramRulesMeaningDesc =>
      'Ihram begins through the religious intention for Hajj or Umrah. In Hanafi teaching, intention and talbiyah together are integral to entering Ihram; other schools differ regarding the legal status of the talbiyah. Wearing Ihram clothing alone does not by itself explain the whole religious state.';

  @override
  String get ihramRulesClothingTitle => 'Clothing';

  @override
  String get ihramRulesClothingDesc =>
      'Clothing restrictions differ between men and women. Men in Ihram leave ordinary fitted clothing and use the customary izar and rida coverings. Women do not have a special two-piece Ihram garment and continue to observe their normal modest clothing requirements. Detailed cases involving coverings, medical supports or exceptional needs should be assessed separately.';

  @override
  String get ihramRulesHairNailsTitle => 'Hair and Nails';

  @override
  String get ihramRulesHairNailsDesc =>
      'Deliberately cutting or removing hair and cutting the nails are among the actions restricted during Ihram. Accidental breakage, medical necessity and the amount involved can affect the ruling, so this app does not calculate a penalty automatically.';

  @override
  String get ihramRulesFragranceTitle => 'Fragrance and Grooming';

  @override
  String get ihramRulesFragranceDesc =>
      'Using fragrance for the purpose of perfuming oneself is restricted during Ihram. Grooming products applied for adornment can also involve Ihram rulings. Medicines, ointments and treatments used for genuine medical purposes are assessed differently.';

  @override
  String get ihramRulesCleanlinessTitle => 'Bathing and Cleanliness';

  @override
  String get ihramRulesCleanlinessDesc =>
      'Being in Ihram does not prevent bathing or performing ghusl. Unscented cleaning products are a simple precaution. The Presidency of Religious Affairs also distinguishes ordinary cleaning from deliberately applying fragrance.';

  @override
  String get ihramRulesIntimacyTitle => 'Marital Intimacy';

  @override
  String get ihramRulesIntimacyDesc =>
      'Sexual intercourse is among the serious restrictions associated with Ihram. During Hajj, some related restrictions can continue beyond the first release from Ihram until the required visitation tawaf is performed. Questions involving an actual incident require individual religious guidance.';

  @override
  String get ihramRulesPenaltyNote =>
      'Do not use this screen to determine your own penalty. The result of an Ihram violation can depend on the act, amount, duration, intention or forgetfulness, necessity, type of Hajj and school of law.';

  @override
  String get hajjSpecialCasesTitle => 'Common Hajj & Umrah Situations';

  @override
  String get hajjSpecialCasesMenuDesc =>
      'Review common mistakes and situations that require more specific guidance.';

  @override
  String get hajjSpecialCasesIntro =>
      'Some Hajj and Umrah questions cannot be answered safely with a single rule. This guide highlights common situations and explains when a person should stop relying on a general checklist and seek situation-specific guidance.';

  @override
  String get hajjSpecialCasesTopicsTitle => 'Common Situations';

  @override
  String get hajjSpecialMiqatTitle => 'Crossing the Miqat Without Ihram';

  @override
  String get hajjSpecialMiqatDesc =>
      'If a person intending Hajj or Umrah crosses the relevant miqat without entering Ihram, the next step depends on what has happened since then. Returning to a valid miqat before beginning the rites can affect the ruling. Do not guess a penalty from the app; seek guidance before continuing where possible.';

  @override
  String get hajjSpecialMenstruationTitle =>
      'Menstruation or Postpartum Bleeding';

  @override
  String get hajjSpecialMenstruationDesc =>
      'Menstruation or postpartum bleeding does not prevent a woman from entering Ihram. Tawaf, however, has separate purity rulings, and the legal consequences differ between schools of law and according to the circumstances. Follow qualified guidance rather than treating the entire Hajj or Umrah as cancelled.';

  @override
  String get hajjSpecialForgottenViolationTitle =>
      'A Restriction Was Broken by Mistake';

  @override
  String get hajjSpecialForgottenViolationDesc =>
      'Forgetfulness or not knowing the rule does not have one universal consequence. Hanafi, Maliki, Shafii and Hanbali rulings differ, and some schools distinguish between types of restrictions. Record what happened and seek qualified guidance rather than assuming either that nothing is required or that a penalty is definitely due.';

  @override
  String get hajjSpecialMedicalNeedTitle => 'Illness or Medical Need';

  @override
  String get hajjSpecialMedicalNeedDesc =>
      'Medical treatment should not be abandoned merely because a person is in Ihram. Medicines and treatment creams are treated differently from products used for adornment. If treatment requires an action that is normally restricted, the person should receive the needed care and then ask about any religious consequence separately.';

  @override
  String get hajjSpecialCrowdingTitle => 'Crowding, Age or Physical Difficulty';

  @override
  String get hajjSpecialCrowdingDesc =>
      'Hajj rulings include concessions for genuine difficulty. For example, current Presidency of Religious Affairs guidance allows the visitation tawaf to be delayed because of severe crowding, old age or illness without automatically requiring a penalty. Follow official organization instructions and qualified religious guidance for the actual situation.';

  @override
  String get hajjSpecialEarlyHaircutTitle => 'Hair Was Cut Too Early';

  @override
  String get hajjSpecialEarlyHaircutDesc =>
      'Cutting the hair does not always mean that a person has validly completed Hajj or Umrah or left Ihram. The result depends on which rites had already been completed and on the school of law. Do not simply continue as though the rites are finished; ask for situation-specific guidance.';

  @override
  String get hajjSpecialCasesNote =>
      'This guide intentionally avoids assigning penalties. When a rite was missed, performed in the wrong order or affected by illness, menstruation, crowding or an Ihram violation, use current official guidance and a qualified religious advisor who can evaluate the complete situation.';

  @override
  String get manualLocationTitle => 'Set location manually';

  @override
  String get manualLocationDescription =>
      'Enter latitude and longitude from a trusted map when your device cannot provide a precise location.';

  @override
  String get manualLocationButton => 'Enter coordinates manually';

  @override
  String get manualLatitudeLabel => 'Latitude';

  @override
  String get manualLongitudeLabel => 'Longitude';

  @override
  String get manualCoordinateRequired => 'Enter a valid number.';

  @override
  String get manualLatitudeRange => 'Latitude must be between -90 and 90.';

  @override
  String get manualLongitudeRange => 'Longitude must be between -180 and 180.';

  @override
  String get manualLocationSave => 'Use this location';

  @override
  String get manualLocationSaveFailed =>
      'This location could not be saved. Check the coordinates and try again.';

  @override
  String get locationAccuracyInsufficientMessage =>
      'Your device location is too approximate for reliable prayer times. Try again or enter coordinates manually.';

  @override
  String get locationServiceDisabledMessage =>
      'Location services are disabled on this device.';

  @override
  String get locationPermissionDeniedMessage =>
      'Location permission was denied. You can allow location access or enter coordinates manually.';

  @override
  String get locationPermissionDeniedForeverMessage =>
      'Location access is blocked in system or browser settings. Change the permission there or enter coordinates manually.';

  @override
  String get locationTimeoutMessage =>
      'A precise location could not be obtained in time. Try again or enter coordinates manually.';

  @override
  String get locationInvalidCoordinatesMessage =>
      'The location coordinates are invalid.';

  @override
  String get locationTimezoneErrorMessage =>
      'The timezone for this location could not be determined.';

  @override
  String get locationSaveFailedMessage =>
      'The selected location could not be saved.';

  @override
  String get prayerLocationUnavailableMessage =>
      'A location is required before prayer times can be calculated. Refresh the device location or enter coordinates manually.';

  @override
  String get privacyReligiousProgressTitle =>
      'Optional Local Religious Progress';

  @override
  String get privacyReligiousProgressDesc =>
      'Optional local religious progress saving covers worship activity (including custom goals and reflection notes), New Muslim Journey reviewed/visited steps, the last-read Quran verse, Quran bookmarks, and ElifBa learning progress on this device. You can decline and continue reading the Quran, studying ElifBa, and using the rest of IslamFull. These records are not sent to an IslamFull account or analytics service. You can withdraw permission and delete these records at any time. When this consent scope changes, an earlier permission is not reused; previously saved local religious progress is deleted before a new opt-in.';

  @override
  String get privacyReligiousProgressAllow => 'Allow Local Progress Saving';

  @override
  String get privacyReligiousProgressWithdraw => 'Stop & Delete Local Progress';

  @override
  String get privacyReligiousProgressWithdrawConfirmTitle =>
      'Delete local religious progress?';

  @override
  String get privacyReligiousProgressWithdrawConfirmDesc =>
      'This will stop optional local progress saving, disable the optional worship log reminder, and delete worship activity, New Muslim Journey progress, your last-read Quran verse, Quran bookmarks, and ElifBa learning progress from this device. Quran reading, ElifBa lessons, learning guides, and prayer calculations remain available.';

  @override
  String get privacyReligiousProgressActionFailed =>
      'The privacy preference could not be updated. Please try again.';

  @override
  String get activityReligiousProgressConsentDesc =>
      'To record daily prayers, Quran reading, dhikr, fasting, personal worship goals, and notes in this section, allow optional local progress saving. These records stay strictly on this device and are not required to use IslamFull.';

  @override
  String get journeyReligiousProgressConsentDesc =>
      'You can use every learning guide without saving progress. If you choose to allow optional local progress saving, IslamFull can remember reviewed steps and where you last stopped on this device.';

  @override
  String get quranLocalProgressConsentDesc =>
      'Allow optional local progress saving to remember your last-read Quran verse and bookmarks on this device. You can still read the Quran without allowing it.';

  @override
  String get quranBookmarkConsentRequired =>
      'To save bookmarks, allow optional local progress saving in Privacy settings.';

  @override
  String get locationOpenDeviceSettings => 'Open location settings';

  @override
  String get locationOpenAppSettings => 'Open app settings';

  @override
  String prayerNotificationAtTime(String prayerName) {
    return 'It is time for $prayerName prayer.';
  }

  @override
  String get homeLocationSetupTitle => 'Set your location';

  @override
  String get homeLocationSetupDescription =>
      'IslamFull uses your location to calculate prayer times and Qibla direction. You can also enter coordinates manually.';

  @override
  String get homeUseCurrentLocation => 'Use my current location';

  @override
  String get homeNotificationSetupTitle => 'Stay informed about prayer times';

  @override
  String get homeNotificationSetupDescription =>
      'Allow notifications to receive reminders before prayer and alerts when each prayer time begins. You can change this anytime in Settings.';

  @override
  String get homeEnableNotifications => 'Enable notifications';

  @override
  String get homeNotificationLater => 'Not now';

  @override
  String get tasbihDigitalTab => 'Digital';

  @override
  String get tasbihPhysicalTab => 'Physical Tasbih';

  @override
  String get tasbihResetConfirmation =>
      'Are you sure you want to reset the count?';

  @override
  String get tasbihTapToCount => 'Tap to increment the counter';

  @override
  String get tasbihPhysicalStart => 'Start / Imamah';

  @override
  String get tasbihPhysicalStartHint => 'Scroll down to move the beads';

  @override
  String get tasbihPhysicalSeparator => 'Separator';

  @override
  String get tasbihPhysicalContinue => 'Continue';

  @override
  String get tasbihDhikrSubhanallah => 'SubhanAllah';

  @override
  String get tasbihDhikrAlhamdulillah => 'Alhamdulillah';

  @override
  String get tasbihDhikrAllahuAkbar => 'Allahu Akbar';

  @override
  String tasbihTotalProgress(int current, int total) {
    return '$current / $total';
  }

  @override
  String tasbihSegmentProgress(String dhikr, int current) {
    return '$dhikr ($current/33)';
  }

  @override
  String get homeUpcomingReligiousDaysTitle => 'Upcoming Special Days';

  @override
  String religiousDaysCalendarFootnote(int startYear, int endYear) {
    return 'Türkiye (Diyanet) calendar ($startYear–$endYear)';
  }

  @override
  String get religiousDaysCategoryKandil => 'Upcoming Kandil / Blessed Night';

  @override
  String get religiousDaysCategoryBayram => 'Upcoming Eid';

  @override
  String get religiousDaysCategoryReligiousDay => 'Upcoming Religious Day';

  @override
  String get religiousDaysCountdownToday => 'Today';

  @override
  String get religiousDaysCountdownTonight => 'Tonight';

  @override
  String get religiousDaysCountdownTomorrow => 'Tomorrow';

  @override
  String religiousDaysCountdownInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String religiousDaysBayramOngoing(int day) {
    return 'Eid ongoing · Day $day';
  }

  @override
  String religiousDaysEveningStart(String weekday) {
    return '$weekday evening';
  }

  @override
  String religiousDaysCalendarOutdated(int year) {
    return 'An updated Türkiye (Diyanet) religious days calendar is not yet available after $year.';
  }

  @override
  String religiousDaysCategoryNoUpcoming(int startYear, int endYear) {
    return 'No further dates in the bundled $startYear–$endYear calendar';
  }

  @override
  String get religiousDaysLoadFailed =>
      'Religious days calendar could not be loaded.';

  @override
  String get religiousDayMiracKandili => 'Miraj Night';

  @override
  String get religiousDayBeratKandili => 'Bara\'ah Night';

  @override
  String get religiousDayRamazanBaslangici => 'Start of Ramadan';

  @override
  String get religiousDayKadirGecesi => 'Laylat al-Qadr';

  @override
  String get religiousDayRamazanBayramiArefesi => 'Eve of Eid al-Fitr';

  @override
  String get religiousDayRamazanBayrami => 'Eid al-Fitr';

  @override
  String get religiousDayKurbanBayramiArefesi => 'Eve of Eid al-Adha (Arafah)';

  @override
  String get religiousDayKurbanBayrami => 'Eid al-Adha';

  @override
  String get religiousDayHicriYilbasi => 'Islamic New Year';

  @override
  String get religiousDayAsureGunu => 'Day of Ashura';

  @override
  String get religiousDayMevlidKandili => 'Mawlid Night';

  @override
  String get religiousDayUcAylarinBaslangici => 'Start of the Three Months';

  @override
  String get religiousDayRegaibKandili => 'Raghaib Night';

  @override
  String get quranSourcesTooltip => 'Sources and attributions';

  @override
  String get quranSourcesTitle => 'Quran sources and attributions';

  @override
  String get quranSourcesIntro =>
      'Source and attribution details for the Quran text and bundled translations are provided below.';

  @override
  String get quranSourcesArabicTitle => 'Arabic Quran text';

  @override
  String get quranSourcesArabicDescription =>
      'Source: Tanzil Project. The Arabic text must remain unmodified, and its source attribution must be retained.';

  @override
  String get quranSourcesArabicLicense =>
      'License: Creative Commons Attribution 3.0 (CC BY 3.0).';

  @override
  String get quranSourcesTanzilLinkLabel => 'Open Tanzil website';

  @override
  String get quranSourcesTanzilLicenseLinkLabel => 'View Tanzil license terms';

  @override
  String get quranSourcesTurkishTitle => 'Turkish translation';

  @override
  String get quranSourcesTurkishDescription =>
      'Translator / publisher: Rowwad Translation Center team (in cooperation with Rabwah Dawah Association, Islamic Content Service Association in Languages, and IslamHouse.com). Source: QuranEnc.com (Encyclopedia of the Noble Quran) — Version V1.0.4 (2025-09-28). Presented unmodified, without additions or deletions.';

  @override
  String get quranSourcesTurkishLicense =>
      'License / republishing: Distributed offline under the QuranEnc.com / IslamHouse republishing policy, preserving the original text, source attribution, and version number (V1.0.4). Notes on the translation may be sent to info@quranenc.com.';

  @override
  String get quranSourcesTurkishLinkLabel =>
      'Open Turkish translation on QuranEnc.com';

  @override
  String get quranSourcesEnglishTitle => 'English translation';

  @override
  String get quranSourcesEnglishDescription =>
      'Translator / publisher: Rowwad Translation Center team (in cooperation with Rabwah Dawah Association, Islamic Content Service Association in Languages, and IslamHouse.com). Source: QuranEnc.com (Encyclopedia of the Noble Quran) — Version V1.0.22 (2026-12-09). Presented unmodified, without additions or deletions.';

  @override
  String get quranSourcesEnglishLicense =>
      'License / republishing: Distributed offline under the QuranEnc.com / IslamHouse republishing policy, preserving the original text, source attribution, and version number (V1.0.22). Notes on the translation may be sent to info@quranenc.com.';

  @override
  String get quranSourcesEnglishLinkLabel =>
      'Open English translation on QuranEnc.com';

  @override
  String get quranSourcesPolicyLinkLabel => 'View republishing policy';

  @override
  String appVersionLabel(String version) {
    return 'Version: $version';
  }

  @override
  String quranSurahNumber(int number) {
    return 'Surah $number';
  }

  @override
  String get activityReminderEnabled => 'Daily Worship Reminder';

  @override
  String get activityReminderTime => 'Worship Reminder Time';

  @override
  String get activityReminderNotificationTitle => 'Daily Worship Log';

  @override
  String get activityReminderNotificationBody =>
      'Take a quiet moment to update today\'s prayers and worship.';

  @override
  String get activityTabDaily => 'Daily';

  @override
  String get activityTabCalendar => 'Calendar';

  @override
  String get activityTabInsights => 'Insights';

  @override
  String get activityPreviousDay => 'Previous day';

  @override
  String get activityNextDay => 'Next day';

  @override
  String get activityBackToToday => 'Jump to Today';

  @override
  String get activityDailySummaryTitle => 'Day Overview';

  @override
  String activityDailyRecordedProgress(int recorded, int total) {
    return '$recorded of $total worship items recorded';
  }

  @override
  String get activityDailyUnrecordedHint =>
      'No entries recorded for this day yet. Tap any item below to log it.';

  @override
  String get activityMarkAllPrayers => 'Mark all';

  @override
  String get activityClearDay => 'Clear day';

  @override
  String get activityClearDayConfirmTitle => 'Clear this day\'s entries?';

  @override
  String get activityClearDayConfirmDesc =>
      'This removes all saved worship entries and notes for the selected date. You can undo right away.';

  @override
  String get activityDayClearedMessage => 'Day\'s entries cleared.';

  @override
  String get activityUndo => 'Undo';

  @override
  String get activityCancel => 'Cancel';

  @override
  String get activityCoreWorshipSection => 'Daily Worship';

  @override
  String get activityDhikr => 'Dua & Dhikr';

  @override
  String get activityFasting => 'Fasting';

  @override
  String get activityPersonalGoalsSection => 'Personal Worship Goals';

  @override
  String get activityManageGoals => 'Manage goals';

  @override
  String get activityAddGoal => 'Add personal goal';

  @override
  String get activityEditGoal => 'Edit goal';

  @override
  String get activityDeleteGoal => 'Delete goal';

  @override
  String get activityGoalNameLabel => 'Goal name';

  @override
  String get activityGoalNameHint => 'e.g. Duha prayer or daily charity';

  @override
  String get activityGoalIconLabel => 'Icon';

  @override
  String get activityGoalSuggestionsLabel => 'Suggestions';

  @override
  String get activityGoalDuplicateError =>
      'A goal with this name already exists.';

  @override
  String get activityPersonalGoalsEmptyDesc =>
      'Optionally add your own worship practices such as Duha, Tahajjud, Salawat, or charity to track at your own pace.';

  @override
  String get activityPresetDuha => 'Duha Prayer';

  @override
  String get activityPresetTahajjud => 'Tahajjud';

  @override
  String get activityPresetCharity => 'Charity (Sadaqah)';

  @override
  String get activityPresetSalawat => 'Salawat';

  @override
  String get activityPresetAdhkar => 'Morning & Evening Adhkar';

  @override
  String get activityIconSparkle => 'Remembrance';

  @override
  String get activityIconSun => 'Daytime';

  @override
  String get activityIconMoon => 'Night';

  @override
  String get activityIconHeart => 'Devotion';

  @override
  String get activityIconBook => 'Reading';

  @override
  String get activityIconCharity => 'Charity';

  @override
  String get activityNoteSection => 'Personal Note';

  @override
  String get activityAddNoteHint =>
      'Add a private reflection or note for this day...';

  @override
  String get activityEditNote => 'Daily Reflection Note';

  @override
  String get activityNotePlaceholder =>
      'Write a short personal reminder or gratitude note (stays only on this device).';

  @override
  String get activitySave => 'Save';

  @override
  String get activityRemoveNote => 'Remove note';

  @override
  String get activityPreviousMonth => 'Previous month';

  @override
  String get activityNextMonth => 'Next month';

  @override
  String get activityLegendRecorded => 'Recorded';

  @override
  String get activityLegendUnrecorded => 'Not recorded';

  @override
  String get activityCalendarHonestyNote =>
      'Days without a dot simply have no saved log entry and are never treated as missed worship.';

  @override
  String get activityCalendarNoRecordForDay =>
      'No worship log entry has been saved for this date.';

  @override
  String get activityLogThisDay => 'Log this day';

  @override
  String get activityEditThisDay => 'Edit this day';

  @override
  String activityRecordedItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recorded items',
      one: '1 recorded item',
    );
    return '$_temp0';
  }

  @override
  String get activityMonthEmptyDesc =>
      'No entries have been recorded in this month yet. Select any past or current date above to add one.';

  @override
  String get activityPeriodWeek => '7 Days';

  @override
  String get activityPeriodMonth => '30 Days';

  @override
  String get activityInsightsEmptyTitle => 'No recorded days in this period';

  @override
  String get activityInsightsEmptyDesc =>
      'Insights are calculated strictly from days you record. Add an entry in the Daily view to see your personal trends here.';

  @override
  String get activityInsightsGoToDaily => 'Go to Daily Log';

  @override
  String activityInsightsRecordedScope(int recorded, int total) {
    return 'Recorded on $recorded of $total days';
  }

  @override
  String get activityInsightsHonestNote =>
      'All averages and breakdowns are calculated strictly from your recorded days. Unrecorded days are never counted as missed.';

  @override
  String get activityMetricRecordedDays => 'Recorded Days';

  @override
  String get activityMetricRecordedPrayers => 'Recorded Prayers';

  @override
  String activityAvgPrayersPerRecordedDay(String average) {
    return 'Avg $average / 5 on recorded days';
  }

  @override
  String activityDeltaMore(int count) {
    return '+$count vs previous period';
  }

  @override
  String activityDeltaLess(int count) {
    return '-$count vs previous period';
  }

  @override
  String get activityDeltaSame => 'Same as previous period';

  @override
  String get activityTrendTitle => 'Recording Trend';

  @override
  String activityTrendWeekLabel(int weekNumber) {
    return 'W$weekNumber';
  }

  @override
  String get activityPrayerDistributionTitle => 'Prayer Distribution';

  @override
  String get activityGoalsDistributionTitle => 'Personal Goals Distribution';

  @override
  String get activityErrorInvalidDate =>
      'The selected date is not valid for recording.';

  @override
  String get activityErrorLoadFailed =>
      'Your worship records could not be loaded right now. Please try again.';

  @override
  String get activityErrorSaveFailed =>
      'Your changes could not be saved right now. Please try again.';

  @override
  String get activityErrorHistoryFailed =>
      'Some past records could not be loaded right now.';

  @override
  String get elifbaTitle => 'ElifBa';

  @override
  String get elifbaMenuDesc =>
      'Learn Arabic letters, vowels, and foundational Qur\'an reading step by step.';

  @override
  String get elifbaQuranEntryTitle => 'New to Arabic letters? Learn ElifBa';

  @override
  String get elifbaQuranEntrySubtitle =>
      'Step-by-step beginner guide from letters to short Qur\'anic words.';

  @override
  String get elifbaScopeBadge => 'Beginner · Qur\'an Reading Readiness';

  @override
  String get elifbaHubHeadline => 'Learn to Read the Qur\'an Step by Step';

  @override
  String get elifbaHubSubtitle =>
      'Start from the 28 Arabic letters and move calmly through shapes, vowels, sukun, shaddah, madd, and short reading practice.';

  @override
  String get elifbaOverallProgressTitle => 'Your Learning Progress';

  @override
  String elifbaLessonsProgressCount(int completed, int total) {
    return '$completed / $total lessons';
  }

  @override
  String elifbaContinueFrom(String module, String lesson) {
    return 'Continue: $module · $lesson';
  }

  @override
  String get elifbaStartFirstLessonHint =>
      'Begin with Lesson 1 to meet the Arabic letters at your own pace.';

  @override
  String get elifbaStartButton => 'Start Learning';

  @override
  String get elifbaContinueButton => 'Continue';

  @override
  String get elifbaModulesHeader => 'Learning Modules';

  @override
  String elifbaModuleNumberedTitle(int number, String title) {
    return '$number. $title';
  }

  @override
  String get elifbaOpenLessonButton => 'Lessons';

  @override
  String get elifbaPracticeButton => 'Practice';

  @override
  String get elifbaScopeNoteTitle => 'Foundational Scope';

  @override
  String get elifbaScopeNoteBody =>
      'This module focuses on foundational ElifBa and readiness for reading the Qur\'an. It does not replace full tajwid study or reading directly with a qualified teacher.';

  @override
  String get elifbaViewSourcesButton => 'Pedagogical sources & scope';

  @override
  String get elifbaResetAction => 'Reset progress';

  @override
  String get elifbaResetConfirmTitle => 'Reset ElifBa progress?';

  @override
  String get elifbaResetConfirmDesc =>
      'This clears your completed ElifBa lessons and practice records on this device so you can start fresh.';

  @override
  String get elifbaModuleLettersTitle => 'Arabic Letters';

  @override
  String get elifbaModuleLettersDesc =>
      'Meet all 28 letters, their names, dot patterns, and core sound groups.';

  @override
  String get elifbaModuleFormsTitle => 'Letter Shapes & Connections';

  @override
  String get elifbaModuleFormsDesc =>
      'See how letters look alone and at the start, middle, and end of words.';

  @override
  String get elifbaModuleHarakatTitle => 'Short Vowels (Harakat)';

  @override
  String get elifbaModuleHarakatDesc =>
      'Read consonants smoothly with Fatha, Kasra, and Damma in simple words.';

  @override
  String get elifbaModuleTanwinTitle => 'Tanwin (Double Vowels)';

  @override
  String get elifbaModuleTanwinDesc =>
      'Recognize double Fatha, double Kasra, and double Damma endings.';

  @override
  String get elifbaModuleSukunShaddahTitle => 'Sukun (Cezm) & Shaddah';

  @override
  String get elifbaModuleSukunShaddahDesc =>
      'Join silent letters cleanly with Sukun and read doubled letters with Shaddah.';

  @override
  String get elifbaModuleMaddTitle => 'Madd (Lengthening) Letters';

  @override
  String get elifbaModuleMaddDesc =>
      'Distinguish short vowels from natural lengthening with Alif, Waw, and Ya.';

  @override
  String get elifbaModuleReadingTitle => 'Word & Short Reading Practice';

  @override
  String get elifbaModuleReadingDesc =>
      'Combine letters and syllables into whole words and short Qur\'anic expressions.';

  @override
  String elifbaLessonChipLabel(int number) {
    return 'Lesson $number';
  }

  @override
  String get elifbaTapLetterHint =>
      'Tap any letter to inspect its sound clue, four written shapes, and vowels.';

  @override
  String get elifbaLamelifNoteTitle => 'About Lamelif (لا)';

  @override
  String get elifbaLamelifNoteBody =>
      'Although shown in some traditional charts, لا is not an independent 29th letter; it is the standard written combination of Lam (ل) followed by Alif (ا).';

  @override
  String get elifbaLetterFormsHeader => 'Written Shapes by Position';

  @override
  String get elifbaLetterHarakatHeader => 'With Short Vowels';

  @override
  String get elifbaFormIsolated => 'Isolated';

  @override
  String get elifbaFormInitial => 'Initial';

  @override
  String get elifbaFormMedial => 'Medial';

  @override
  String get elifbaFormFinal => 'Final';

  @override
  String get elifbaTraitHeavy => 'Heavy';

  @override
  String get elifbaTraitInterdental => 'Interdental';

  @override
  String get elifbaTraitThroat => 'Throat';

  @override
  String get elifbaTraitNonConnector => 'No left join';

  @override
  String get elifbaAudioPlay => 'Listen';

  @override
  String get elifbaAudioUpcomingNote =>
      'Verified studio audio recitations are not bundled in this initial version. Practice accurate pronunciation alongside a qualified teacher or trusted recitation.';

  @override
  String get elifbaExamplesHeader => 'Reading Examples';

  @override
  String get elifbaShortSoundLabel => 'Short vowel';

  @override
  String get elifbaLongSoundLabel => 'Lengthened (Madd)';

  @override
  String get elifbaMarkLessonCompleted => 'Mark lesson as completed';

  @override
  String get elifbaLessonCompletedBadge => 'Lesson completed';

  @override
  String get elifbaPreviousLesson => 'Previous';

  @override
  String get elifbaNextLesson => 'Next Lesson';

  @override
  String get elifbaGoToPractice => 'Module Practice';

  @override
  String get elifbaReadyForQuranDesc =>
      'You have reviewed the core ElifBa building blocks. Open Surah Al-Fatihah whenever you feel ready to practice slow, attentive reading.';

  @override
  String get elifbaOpenQuranButton => 'Open Qur\'an';

  @override
  String get elifbaMarkFatha => 'Fatha';

  @override
  String get elifbaMarkKasra => 'Kasra';

  @override
  String get elifbaMarkDamma => 'Damma';

  @override
  String get elifbaMarkFathatan => 'Fathatan (Double Fatha)';

  @override
  String get elifbaMarkKasratan => 'Kasratan (Double Kasra)';

  @override
  String get elifbaMarkDammatan => 'Dammatan (Double Damma)';

  @override
  String get elifbaMarkSukun => 'Sukun (Cezm)';

  @override
  String get elifbaMarkShaddah => 'Shaddah';

  @override
  String get elifbaMarkMaddAlif => 'Madd Alif (ا)';

  @override
  String get elifbaMarkMaddWaw => 'Madd Waw (و)';

  @override
  String get elifbaMarkMaddYa => 'Madd Ya (ي)';

  @override
  String get elifbaLessonAlphabetTitle => 'The 28 Arabic Letters';

  @override
  String get elifbaLessonAlphabetBody =>
      'Arabic is written and read from right to left. The Qur\'anic alphabet consists of 28 consonant letters. Learning each letter\'s shape and name calmly is the foundation for every next step.';

  @override
  String get elifbaLessonAlphabetTip =>
      'Focus on 4 to 5 letters at a time rather than rushing all 28 in one sitting. Tap any tile to see its shapes and vowel syllables.';

  @override
  String get elifbaLessonSimilarTitle => 'Distinguishing Similar Letters';

  @override
  String get elifbaLessonSimilarBody =>
      'Many Arabic letters share an identical base outline and are distinguished only by the number and placement of their dots (above, below, or inside).';

  @override
  String get elifbaLessonSimilarTip =>
      'Check the dot position first: below, inside, or above. Comparing sibling letters side by side prevents common reading mix-ups.';

  @override
  String get elifbaLessonArticulationTitle => 'Core Pronunciation Groups';

  @override
  String get elifbaLessonArticulationBody =>
      'Recognizing three broad families early—heavy letters, gentle interdental letters, and throat letters—helps you notice sound differences that do not exist in every language.';

  @override
  String get elifbaLessonArticulationTip =>
      'Do not stress over advanced tajwid yet. First learn which letters belong to each group, then refine exact articulation by listening to a teacher.';

  @override
  String get elifbaLessonPositionsTitle => 'Shapes in Start, Middle & End';

  @override
  String get elifbaLessonPositionsBody =>
      'Arabic is a connected script: letters adapt slightly depending on whether they appear alone, at the beginning, in the middle, or at the end of a word. Their defining dots never disappear.';

  @override
  String get elifbaLessonPositionsTip =>
      'Read every row from right to left: Isolated -> Initial -> Medial -> Final. Notice how the main head and dots of each letter stay recognizable.';

  @override
  String get elifbaLessonNonConnectorsTitle =>
      'Letters That Do Not Connect Forward';

  @override
  String get elifbaLessonNonConnectorsBody =>
      'Six letters — ا، د، ذ، ر، ز، و — connect to the letter before them on the right, but always leave a small break before the next letter on the left.';

  @override
  String get elifbaLessonNonConnectorsTip =>
      'A visual gap inside an Arabic word does not always mean a new word started; check whether the letter before the gap is one of these six.';

  @override
  String get elifbaLessonTrickyShapesTitle => 'Shapes That Change Most';

  @override
  String get elifbaLessonTrickyShapesBody =>
      'A few letters — especially ه، ع، غ، ك، م، ي — look noticeably different inside a word compared to their isolated form. Also watch for Tâ Marbûtah (ة / ـة) at the end of words.';

  @override
  String get elifbaLessonTrickyShapesTip =>
      'Pay special attention to medial ه (ـهـ) and medial ع (ـعـ), as beginners most frequently pause on these two shapes.';

  @override
  String get elifbaLessonFathaTitle => 'Fatha (Üstün · ◌َ)';

  @override
  String get elifbaLessonFathaBody =>
      'Fatha is a small slanted stroke written above a letter. It gives a crisp, short open vowel: light letters sound like a clear \'e/a\', while heavy letters (خ ص ض غ ط ق ظ) take a fuller \'a\' sound.';

  @override
  String get elifbaLessonFathaTip =>
      'Keep every Fatha short and crisp — avoid stretching it into a long vowel.';

  @override
  String get elifbaLessonKasraTitle => 'Kasra (Esre · ◌ِ)';

  @override
  String get elifbaLessonKasraBody =>
      'Kasra is a small slanted stroke placed beneath a letter. It produces a clean, short \'i\' sound (with a slightly deeper resonance on heavy letters).';

  @override
  String get elifbaLessonKasraTip =>
      'Notice that Kasra is the only primary vowel written below the letter, making it quick to spot.';

  @override
  String get elifbaLessonDammaTitle => 'Damma (Ötre · ◌ُ)';

  @override
  String get elifbaLessonDammaBody =>
      'Damma looks like a tiny Waw placed above a letter. It rounds the lips briefly to give a short \'u\' sound.';

  @override
  String get elifbaLessonDammaTip =>
      'Round your lips briefly for Damma, then release cleanly before moving to the next letter.';

  @override
  String get elifbaLessonHarakatSyllablesTitle => 'Mixing All Three Harakat';

  @override
  String get elifbaLessonHarakatSyllablesBody =>
      'Now combine Fatha, Kasra, and Damma inside real three-letter words. Read one letter and its vowel at a time from right to left, then join them smoothly.';

  @override
  String get elifbaLessonHarakatSyllablesTip =>
      'Give each of the three short vowels equal, unhurried rhythm: none of them should be stretched.';

  @override
  String get elifbaLessonFathatanTitle => 'Double Fatha (İki Üstün · ◌ً)';

  @override
  String get elifbaLessonFathatanBody =>
      'Tanwin means doubling a short vowel at the end of a noun to add a light \'-n\' sound. Double Fatha adds \'-an / -en\' and is usually accompanied by a silent supporting Alif (ا) or Alif Maqsurah (ى).';

  @override
  String get elifbaLessonFathatanTip =>
      'Do not read the trailing supporting Alif as a separate letter; focus on the \'-an / -en\' ending on the letter carrying the two strokes.';

  @override
  String get elifbaLessonKasratanTitle => 'Double Kasra (İki Esre · ◌ٍ)';

  @override
  String get elifbaLessonKasratanBody =>
      'Double Kasra consists of two small strokes beneath the final letter of a word, adding a clear \'-in\' ending sound.';

  @override
  String get elifbaLessonKasratanTip =>
      'Hear the clear difference between single Kasra (بِ = bi) and double Kasra (بٍ = bin).';

  @override
  String get elifbaLessonDammatanTitle => 'Double Damma (İki Ötre · ◌ٌ)';

  @override
  String get elifbaLessonDammatanBody =>
      'Double Damma appears above the final letter of a word and adds a clean \'-un / -ün\' ending sound.';

  @override
  String get elifbaLessonDammatanTip =>
      'In different Qur\'an print styles, double Damma can look like two tiny Waws or one Waw with a curved tail — both represent the exact same sound.';

  @override
  String get elifbaLessonSukunTitle => 'Sukun / Cezm (◌ْ)';

  @override
  String get elifbaLessonSukunBody =>
      'Sukun (cezm) is a small circle or open semicircle above a letter showing it has no vowel of its own. You join it directly to the preceding voweled letter to form one closed syllable.';

  @override
  String get elifbaLessonSukunTip =>
      'Stop cleanly on the sakin letter without adding an accidental \'e\' or \'ı\' vowel after it (for example: \'min\', not \'mine\').';

  @override
  String get elifbaLessonShaddahTitle => 'Shaddah (Şedde · ◌ّ)';

  @override
  String get elifbaLessonShaddahBody =>
      'Shaddah looks like a small \'w\' above a letter and means the letter is read twice in a row: first silently joined to the previous vowel, then immediately released with its own vowel.';

  @override
  String get elifbaLessonShaddahTip =>
      'Think of رَبَّ as رَبْ + بَ (rab-be). Watch whether the vowel sits above the Shaddah (Fatha/Damma) or below the Shaddah/letter (Kasra).';

  @override
  String get elifbaLessonSukunShaddahComboTitle => 'Combining Cezm & Shaddah';

  @override
  String get elifbaLessonSukunShaddahComboBody =>
      'Many frequent Qur\'anic words combine Sukun and Shaddah in the same word. Break each word calmly into closed syllables, then connect them smoothly.';

  @override
  String get elifbaLessonSukunShaddahComboTip =>
      'Notice how the definite prefix الْـ (el-) forms a neat closed syllable right at the start of words like الْحَقُّ.';

  @override
  String get elifbaLessonMaddAlifTitle => 'Madd with Alif (ا)';

  @override
  String get elifbaLessonMaddAlifBody =>
      'When an unvoweled Alif (ا) follows a letter with Fatha, it lengthens the Fatha sound smoothly by one natural count (two beats). A tiny vertical stroke (◌ٰ, dagger alif) works the same way in words like رَحْمٰنِ.';

  @override
  String get elifbaLessonMaddAlifTip =>
      'Remember the rule: Madd Alif itself has no haraka and always follows Fatha.';

  @override
  String get elifbaLessonMaddWawYaTitle => 'Madd with Waw (و) & Ya (ي)';

  @override
  String get elifbaLessonMaddWawYaBody =>
      'Unvoweled Waw (و) after Damma smoothly lengthens the \'u\' sound (as in نُورٌ). Unvoweled Ya (ي) after Kasra smoothly lengthens the \'i\' sound (as in كَرِيمٌ).';

  @override
  String get elifbaLessonMaddWawYaTip =>
      'Match each vowel to its lengthening partner: Fatha -> ا, Damma -> و, Kasra -> ي.';

  @override
  String get elifbaLessonMaddContrastTitle => 'Short vs Lengthened Sounds';

  @override
  String get elifbaLessonMaddContrastBody =>
      'In Arabic, stretching or shortening a vowel can change a word\'s meaning. Compare these word pairs side by side to train your eye and ear for natural Madd.';

  @override
  String get elifbaLessonMaddContrastTip =>
      'This lesson teaches natural Madd (two counts). Longer tajwid madd rules (such as Muttasil or Lazim) belong to intermediate tajwid study after ElifBa.';

  @override
  String get elifbaLessonWordBuildingTitle => 'Building Complete Words';

  @override
  String get elifbaLessonWordBuildingBody =>
      'You now know every core symbol needed to decode Arabic words: letters, shapes, harakat, tanwin, sukun, shaddah, and madd. Practice reading each syllable, then the whole word.';

  @override
  String get elifbaLessonWordBuildingTip =>
      'Read slowly and aloud. Accuracy always comes before speed when building Qur\'an reading confidence.';

  @override
  String get elifbaLessonShortPhrasesTitle => 'Short Qur\'anic Expressions';

  @override
  String get elifbaLessonShortPhrasesBody =>
      'Apply everything you learned to familiar short phrases and brief verses. Notice how the pieces you practiced fit together naturally on the Qur\'an page.';

  @override
  String get elifbaLessonShortPhrasesTip =>
      'When reading the Qur\'an next, start with short surahs such as Al-Fatihah and Al-Ikhlas, and continue improving pronunciation with a qualified teacher.';

  @override
  String get elifbaLetterAlif => 'Alif';

  @override
  String get elifbaLetterBa => 'Ba';

  @override
  String get elifbaLetterTa => 'Ta';

  @override
  String get elifbaLetterTha => 'Tha';

  @override
  String get elifbaLetterJim => 'Jim';

  @override
  String get elifbaLetterHa => 'Ha';

  @override
  String get elifbaLetterKha => 'Kha';

  @override
  String get elifbaLetterDal => 'Dal';

  @override
  String get elifbaLetterDhal => 'Dhal';

  @override
  String get elifbaLetterRa => 'Ra';

  @override
  String get elifbaLetterZay => 'Zay';

  @override
  String get elifbaLetterSin => 'Sin';

  @override
  String get elifbaLetterShin => 'Shin';

  @override
  String get elifbaLetterSad => 'Sad';

  @override
  String get elifbaLetterDad => 'Dad';

  @override
  String get elifbaLetterTta => 'Ta (Heavy)';

  @override
  String get elifbaLetterZza => 'Za (Heavy)';

  @override
  String get elifbaLetterAyn => 'Ayn';

  @override
  String get elifbaLetterGhayn => 'Ghayn';

  @override
  String get elifbaLetterFa => 'Fa';

  @override
  String get elifbaLetterQaf => 'Qaf';

  @override
  String get elifbaLetterKaf => 'Kaf';

  @override
  String get elifbaLetterLam => 'Lam';

  @override
  String get elifbaLetterMim => 'Mim';

  @override
  String get elifbaLetterNun => 'Nun';

  @override
  String get elifbaLetterHah => 'Ha (Soft)';

  @override
  String get elifbaLetterWaw => 'Waw';

  @override
  String get elifbaLetterYa => 'Ya';

  @override
  String get elifbaSoundAlif =>
      'Long \'a\' carrier; with Hamza/haraka starts a crisp vowel.';

  @override
  String get elifbaSoundBa => 'Clear \'b\' sound formed by closing both lips.';

  @override
  String get elifbaSoundTa =>
      'Light, crisp \'t\' from the tip of the tongue behind upper teeth.';

  @override
  String get elifbaSoundTha =>
      'Soft \'th\' as in \'think\', tongue tip gently at upper teeth.';

  @override
  String get elifbaSoundJim =>
      'Clear \'j\' sound as in \'jam\' from the middle of the tongue.';

  @override
  String get elifbaSoundHa =>
      'Clean, breathy \'h\' from the middle of the throat (no rasp).';

  @override
  String get elifbaSoundKha =>
      'Heavy, slightly raspy \'kh\' from the upper throat.';

  @override
  String get elifbaSoundDal =>
      'Light, clear \'d\' from the tongue tip behind upper teeth.';

  @override
  String get elifbaSoundDhal =>
      'Soft \'th\' as in \'this\', tongue tip gently between the front teeth.';

  @override
  String get elifbaSoundRa =>
      'Clear rolled \'r\'; sounds fuller with Fatha/Damma and lighter with Kasra.';

  @override
  String get elifbaSoundZay => 'Sharp, buzzing \'z\' as in \'zoo\'.';

  @override
  String get elifbaSoundSin => 'Light, crisp \'s\' as in \'sun\'.';

  @override
  String get elifbaSoundShin => 'Soft \'sh\' sound as in \'shine\'.';

  @override
  String get elifbaSoundSad =>
      'Heavy, full-mouthed \'s\' with the back of the tongue raised.';

  @override
  String get elifbaSoundDad =>
      'Deep, heavy \'d\' articulated from the side edge of the tongue.';

  @override
  String get elifbaSoundTta =>
      'Heavy, emphatic \'t\' with a full-mouth resonance.';

  @override
  String get elifbaSoundZza =>
      'Heavy, interdental \'z\' with the tongue tip at the upper teeth.';

  @override
  String get elifbaSoundAyn =>
      'Deep voiced throat sound from the middle of the throat.';

  @override
  String get elifbaSoundGhayn =>
      'Heavy voiced throat sound similar to a gentle French \'r\'.';

  @override
  String get elifbaSoundFa =>
      'Clear \'f\' from upper front teeth touching the lower lip.';

  @override
  String get elifbaSoundQaf =>
      'Deep, heavy \'q\' from the very back of the tongue.';

  @override
  String get elifbaSoundKaf =>
      'Light, crisp \'k\' as in \'key\', forward of Qaf.';

  @override
  String get elifbaSoundLam =>
      'Clear \'l\' sound from the front edge of the tongue.';

  @override
  String get elifbaSoundMim =>
      'Clear \'m\' formed by gently closing both lips.';

  @override
  String get elifbaSoundNun =>
      'Clear \'n\' from the tongue tip against the upper gum ridge.';

  @override
  String get elifbaSoundHah =>
      'Gentle, airy \'h\' as in \'hello\', from the lower throat.';

  @override
  String get elifbaSoundWaw =>
      'Rounded \'w\' formed by rounding the lips forward.';

  @override
  String get elifbaSoundYa =>
      'Clear \'y\' as in \'yes\' from the middle of the tongue.';

  @override
  String get elifbaGroupBaTaTha => 'Ba · Ta · Tha (ب ت ث)';

  @override
  String get elifbaGroupBaTaThaDesc =>
      'Same shallow bowl shape: 1 dot below (ب), 2 dots above (ت), 3 dots above (ث).';

  @override
  String get elifbaGroupJimHaKha => 'Jim · Ha · Kha (ج ح خ)';

  @override
  String get elifbaGroupJimHaKhaDesc =>
      'Same curved hook: 1 dot inside (ج), no dot (ح), 1 dot above (خ).';

  @override
  String get elifbaGroupDalDhal => 'Dal · Dhal (د ذ)';

  @override
  String get elifbaGroupDalDhalDesc =>
      'No dot is Dal (د); 1 dot above is soft interdental Dhal (ذ).';

  @override
  String get elifbaGroupRaZay => 'Ra · Zay (ر ز)';

  @override
  String get elifbaGroupRaZayDesc =>
      'Longer descending curve: no dot is Ra (ر), 1 dot above is Zay (ز).';

  @override
  String get elifbaGroupSinShin => 'Sin · Shin (س ش)';

  @override
  String get elifbaGroupSinShinDesc =>
      'Three teeth: plain is Sin (س); 3 dots above is Shin (ش).';

  @override
  String get elifbaGroupSadDad => 'Sad · Dad (ص ض)';

  @override
  String get elifbaGroupSadDadDesc =>
      'Rounded loop with tail: plain is Sad (ص); 1 dot above is Dad (ض).';

  @override
  String get elifbaGroupTtaZza => 'Ta · Za (ط ظ)';

  @override
  String get elifbaGroupTtaZzaDesc =>
      'Loop with tall vertical stem: plain is heavy Ta (ط); 1 dot is heavy Za (ظ).';

  @override
  String get elifbaGroupAynGhayn => 'Ayn · Ghayn (ع غ)';

  @override
  String get elifbaGroupAynGhaynDesc =>
      'Open upper curve: plain is Ayn (ع); 1 dot above is Ghayn (غ).';

  @override
  String get elifbaGroupFaQaf => 'Fa · Qaf (ف ق)';

  @override
  String get elifbaGroupFaQafDesc =>
      '1 dot on a wide shallow line is Fa (ف); 2 dots on a deeper bowl is heavy Qaf (ق).';

  @override
  String get elifbaArticulationHeavyTitle => 'Heavy (Full-Mouth) Letters';

  @override
  String get elifbaArticulationHeavyDesc =>
      'These 7 letters (خ ص ض غ ط ق ظ) are pronounced with a fuller, resonant mouth posture even when carrying short vowels.';

  @override
  String get elifbaArticulationInterdentalTitle =>
      'Interdental (Soft Tongue-Tip) Letters';

  @override
  String get elifbaArticulationInterdentalDesc =>
      'For ث، ذ، ظ, the tip of the tongue gently touches the edge of the upper front teeth — distinct from sharp س، ز، ص.';

  @override
  String get elifbaArticulationThroatTitle => 'Throat Letters';

  @override
  String get elifbaArticulationThroatDesc =>
      'ح، ع، ه، خ، غ originate from different depths of the throat. Listening closely helps distinguish soft ه from clean ح and raspy خ.';

  @override
  String elifbaPracticeScreenTitle(String module) {
    return '$module · Practice';
  }

  @override
  String elifbaPracticeStepCount(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String elifbaPracticePromptByName(String letter) {
    return 'Which Arabic letter is \'$letter\'?';
  }

  @override
  String elifbaPracticePromptBySound(String sound) {
    return 'Which letter matches this pronunciation clue: $sound';
  }

  @override
  String elifbaPracticePromptFromForm(String position) {
    return 'Which letter is written in this $position shape?';
  }

  @override
  String get elifbaPracticePromptNonConnector =>
      'Which of these letters does NOT connect to the letter after it?';

  @override
  String get elifbaPracticePromptReadArabic =>
      'How is this Arabic syllable or word read?';

  @override
  String get elifbaPracticePromptIdentifyMark =>
      'Which mark or lengthening letter appears in this word?';

  @override
  String get elifbaPracticePromptBuildWord =>
      'Which word is formed when you combine these parts?';

  @override
  String get elifbaPracticeCorrectFeedback =>
      'Well done! That is the right match.';

  @override
  String get elifbaPracticeTryAgainFeedback =>
      'Not quite yet — take a calm look at the dots or vowel marks and try another option.';

  @override
  String get elifbaPracticeNextQuestion => 'Next';

  @override
  String get elifbaPracticeFinishButton => 'Complete Practice';

  @override
  String get elifbaPracticeCompleteTitle => 'Practice Completed';

  @override
  String elifbaPracticeCompleteDesc(int correct, int total) {
    return 'You answered $correct of $total items on the first try. Every repetition builds calm fluency — feel free to repeat anytime.';
  }

  @override
  String get elifbaPracticeRetryButton => 'Practice Again';

  @override
  String get elifbaNextModuleButton => 'Next Module';

  @override
  String get elifbaSourcesTitle => 'ElifBa Scope & Sources';

  @override
  String get elifbaSourcesIntro =>
      'IslamFull\'s ElifBa module is designed as a calm, step-by-step introductory guide from recognizing Arabic letters to reading short Qur\'anic words.';

  @override
  String get elifbaSourcesOriginalTitle => 'Original Authoring & Scope';

  @override
  String get elifbaSourcesOriginalDesc =>
      'All lesson explanations, interactive practice items, layouts, and illustrations in this module were authored originally for IslamFull. No text, graphics, or recordings were copied from external publications. Advanced tajwid rules are intentionally outside this beginner module.';

  @override
  String get elifbaSourcesReferenceTitle => 'Pedagogical References Consulted';

  @override
  String get elifbaSourcesReferenceDesc =>
      'The gradual lesson sequence (28 letters, Lam-Alif note, positional shapes, harakat, tanwin, sukun, shaddah, natural madd, and short word reading) was verified against publicly accessible Qur\'an education curricula of the Presidency of Religious Affairs of Türkiye (Diyanet İşleri Başkanlığı).';

  @override
  String get elifbaSourcesDiyanetPortalLink =>
      'Diyanet Elif-Ba Learning Portal';

  @override
  String get elifbaSourcesDiyanetPdfLink =>
      'Diyanet — Elif-Bâ Kur\'an Öğreniyorum (PDF)';

  @override
  String get elifbaSourcesDiyanetDigitalLink =>
      'Diyanet Dijital — Tecvidli Kur\'an-ı Kerim Elif-Bâ\'sı';

  @override
  String get elifbaSourcesAudioTitle =>
      'Audio Policy (Audio-Ready Architecture)';

  @override
  String get elifbaSourcesAudioDesc =>
      'To uphold recitation accuracy and copyright compliance, this first version does not include synthetic TTS or unverified third-party recordings. The data model includes dedicated audio slots so licensed, verified studio recitations can be added cleanly in a future update.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Continue';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingStart => 'Start Using IslamFull';

  @override
  String onboardingStepProgress(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get onboardingWelcomeTitle => 'Welcome to IslamFull';

  @override
  String get onboardingWelcomeSubtitle =>
      'Prayer times, the Quran, Qibla, worship tracking, and ElifBa — calm, ad-free, and offline-first.';

  @override
  String get onboardingLanguagePrompt => 'Choose your preferred language';

  @override
  String get onboardingLocationTitle => 'Set Your Prayer Location';

  @override
  String get onboardingLocationDesc =>
      'Used locally on your device to calculate accurate prayer times and Qibla direction. Use GPS, choose a city offline, or enter coordinates manually.';

  @override
  String get onboardingUseDeviceLocation => 'Use Device Location';

  @override
  String get onboardingQuickCitiesLabel => 'Or pick a city offline';

  @override
  String onboardingLocationSelected(String location) {
    return 'Selected: $location';
  }

  @override
  String get onboardingCityIstanbul => 'Istanbul';

  @override
  String get onboardingCityAnkara => 'Ankara';

  @override
  String get onboardingCityIzmir => 'Izmir';

  @override
  String get onboardingCityMakkah => 'Makkah';

  @override
  String get onboardingCityMadinah => 'Madinah';

  @override
  String get onboardingCityLondon => 'London';

  @override
  String get onboardingPrivacyTitle => 'Your Privacy Comes First';

  @override
  String get onboardingPrivacyDesc =>
      'IslamFull requires no account, contains no ads or trackers, and keeps your records on your device. You may optionally allow local saving for worship tracking, Quran bookmarks, last-read position, and ElifBa progress.';

  @override
  String get onboardingPrivacyAllow => 'Allow Optional Local Saving';

  @override
  String get onboardingPrivacyAllowed => 'Local progress saving enabled';

  @override
  String get onboardingPrivacySkipNote =>
      'You can skip this and still read the Quran, study ElifBa, use Qibla, and view prayer times.';

  @override
  String get onboardingNotificationsTitle => 'Gentle Local Reminders';

  @override
  String get onboardingNotificationsDesc =>
      'Optionally enable local notifications on your device for prayer times and the Verse of the Day. You can customize or turn them off anytime in Settings.';

  @override
  String get onboardingEnableNotifications => 'Enable Local Notifications';

  @override
  String get onboardingNotificationsEnabled => 'Local notifications enabled';

  @override
  String get quranSearchTabSurahs => 'Surahs';

  @override
  String get quranSearchTabVerses => 'Verses';

  @override
  String get quranSearchVersesMinChars =>
      'Type at least 2 characters to search across all 6,236 verses, or enter a reference like 2:255.';

  @override
  String get quranSearchNoVersesFound => 'No matching verses found.';

  @override
  String quranSearchJumpToReference(
      String surahName, int surahNumber, int ayahNumber) {
    return 'Go to $surahName ($surahNumber:$ayahNumber)';
  }

  @override
  String quranSearchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matching verses',
      one: '1 matching verse',
    );
    return '$_temp0';
  }

  @override
  String quranSearchShowingTop(int shown, int total) {
    return 'Showing top $shown of $total matches';
  }

  @override
  String get quranClearSearch => 'Clear search';

  @override
  String get quranCopyAyah => 'Copy verse';

  @override
  String get quranAyahCopied => 'Verse copied to clipboard';

  @override
  String get quranJumpToAyah => 'Go to Ayah';

  @override
  String quranJumpToAyahHint(int maxAyah) {
    return 'Enter ayah number (1–$maxAyah)';
  }

  @override
  String quranJumpToAyahInvalid(int maxAyah) {
    return 'Please enter a number between 1 and $maxAyah.';
  }

  @override
  String get quranJumpGo => 'Go';

  @override
  String get quranPreviousSurah => 'Previous Surah';

  @override
  String get quranNextSurah => 'Next Surah';

  @override
  String get quranTranslationTextSize => 'Translation Size';

  @override
  String get duasSearchHint => 'Search duas by title or meaning...';

  @override
  String get duasCategoryAll => 'All';

  @override
  String get duasQuranicSection => 'Quranic Duas (Rabbana)';

  @override
  String get duasNoResults => 'No matching duas found.';

  @override
  String get duaCopyAction => 'Copy dua';

  @override
  String get duaCopied => 'Dua copied to clipboard';

  @override
  String get duaRabbanaGoodnessTitle => 'Goodness in Both Worlds';

  @override
  String get duaRabbanaGoodnessWhen =>
      'A comprehensive Quranic supplication for well-being in this world and the Hereafter.';

  @override
  String get duaRabbanaGoodnessArabic =>
      'رَبَّنَآ ءَاتِنَا فِى ٱلدُّنْيَا حَسَنَةًۭ وَفِى ٱلْءَاخِرَةِ حَسَنَةًۭ وَقِنَا عَذَابَ ٱلنَّارِ';

  @override
  String get duaRabbanaGoodnessTransliteration =>
      'Rabbana atina fid-dunya hasanatan wa fil-akhirati hasanatan wa qina \'adhaban-nar.';

  @override
  String get duaRabbanaGoodnessMeaning =>
      'Our Lord, give us good in this world and good in the Hereafter, and protect us from the punishment of the Fire.';

  @override
  String get duaRabbanaGoodnessSource => 'Quran, Al-Baqarah 2:201';

  @override
  String get duaRabbanaSteadfastTitle => 'Steadfastness of the Heart';

  @override
  String get duaRabbanaSteadfastWhen =>
      'Asking Allah to keep the heart firm upon guidance and grant mercy.';

  @override
  String get duaRabbanaSteadfastArabic =>
      'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً ۚ إِنَّكَ أَنتَ ٱلْوَهَّابُ';

  @override
  String get duaRabbanaSteadfastTransliteration =>
      'Rabbana la tuzigh qulubana ba\'da idh hadaytana wa hab lana min ladunka rahmah, innaka antal-Wahhab.';

  @override
  String get duaRabbanaSteadfastMeaning =>
      'Our Lord, do not let our hearts deviate after You have guided us, and grant us Your mercy; for You are the Munificent Bestower.';

  @override
  String get duaRabbanaSteadfastSource => 'Quran, Ali \'Imran 3:8';

  @override
  String get duaRabbanaPrayerTitle => 'Steadfastness in Prayer';

  @override
  String get duaRabbanaPrayerWhen =>
      'Prophet Ibrahim\'s supplication for steadfastness in prayer for oneself and one\'s family.';

  @override
  String get duaRabbanaPrayerArabic =>
      'رَبِّ ٱجْعَلْنِى مُقِيمَ ٱلصَّلَوٰةِ وَمِن ذُرِّيَّتِى ۚ رَبَّنَا وَتَقَبَّلْ دُعَآءِ';

  @override
  String get duaRabbanaPrayerTransliteration =>
      'Rabbij-\'alni muqimas-salati wa min dhurriyyati, rabbana wa taqabbal du\'a.';

  @override
  String get duaRabbanaPrayerMeaning =>
      'My Lord, make me steadfast in prayer and likewise some of my offspring. Our Lord, accept my supplication.';

  @override
  String get duaRabbanaPrayerSource => 'Quran, Ibrahim 14:40';

  @override
  String get duaRabbanaKnowledgeTitle => 'Seeking Beneficial Knowledge';

  @override
  String get duaRabbanaKnowledgeWhen =>
      'Before studying, reading the Quran, or seeking beneficial knowledge.';

  @override
  String get duaRabbanaKnowledgeArabic => 'رَّبِّ زِدْنِى عِلْمًۭا';

  @override
  String get duaRabbanaKnowledgeTransliteration => 'Rabbi zidni \'ilma.';

  @override
  String get duaRabbanaKnowledgeMeaning => 'My Lord, increase me in knowledge.';

  @override
  String get duaRabbanaKnowledgeSource => 'Quran, Ta-Ha 20:114';

  @override
  String get duaRabbanaFamilyTitle => 'Blessing for Family & Loved Ones';

  @override
  String get duaRabbanaFamilyWhen =>
      'Praying for peace, joy, and righteousness in one\'s family.';

  @override
  String get duaRabbanaFamilyArabic =>
      'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَٰجِنَا وَذُرِّيَّٰتِنَا قُرَّةَ أَعْيُنٍۢ وَٱجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا';

  @override
  String get duaRabbanaFamilyTransliteration =>
      'Rabbana hab lana min azwajina wa dhurriyyatina qurrata a\'yunin waj-\'alna lil-muttaqina imama.';

  @override
  String get duaRabbanaFamilyMeaning =>
      'Our Lord, let our spouses and children be a source of joy for us, and make us good examples for the righteous.';

  @override
  String get duaRabbanaFamilySource => 'Quran, Al-Furqan 25:74';

  @override
  String get religiousDaysCalendarTitle => 'Religious Days Calendar';

  @override
  String get religiousDaysViewFullCalendar => 'Full calendar';

  @override
  String get religiousDaysMenuDesc =>
      '2027–2028 Türkiye Diyanet kandil, Eid, and religious days calendar';

  @override
  String get religiousDaysFilterAll => 'All';

  @override
  String get religiousDaysStatusPassed => 'Passed';

  @override
  String get religiousDaysNoMatchingEvents =>
      'No religious days match the selected filter.';

  @override
  String get prayerWeeklyScheduleTitle => '7-Day Prayer Schedule';

  @override
  String get prayerWeeklyScheduleDesc =>
      'Upcoming 7 days calculated offline for your selected location and calculation method.';

  @override
  String get prayerTodayLabel => 'Today';

  @override
  String get tasbihPresetFree => 'Free Dhikr';

  @override
  String get tasbihPresetSubhanallah => 'SubhanAllah';

  @override
  String get tasbihPresetAlhamdulillah => 'Alhamdulillah';

  @override
  String get tasbihPresetAllahuAkbar => 'Allahu Akbar';

  @override
  String get tasbihPresetTahlil => 'La ilaha illallah';

  @override
  String get tasbihPresetIstighfar => 'Astaghfirullah';

  @override
  String get tasbihTargetLabel => 'Target';

  @override
  String tasbihRoundsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rounds completed',
      one: '1 round completed',
      zero: '0 rounds',
    );
    return '$_temp0';
  }

  @override
  String tasbihTotalCount(int count) {
    return 'Total: $count';
  }

  @override
  String get tasbihDecrementTooltip => 'Decrease by 1';

  @override
  String get privacyBackupTitle => 'Local Backup & Restore';

  @override
  String get privacyBackupDesc =>
      'Copy your locally saved worship logs, Quran bookmarks, reading progress, ElifBa, and guide progress as offline JSON, or restore a previous backup. No data is ever sent to any server.';

  @override
  String get privacyBackupExportButton => 'Export Backup';

  @override
  String get privacyBackupImportButton => 'Restore Backup';

  @override
  String get privacyBackupExportDialogTitle => 'Local JSON Backup';

  @override
  String get privacyBackupSensitiveNotice =>
      'This text contains your personal worship and reading records. Keep it in a place you trust.';

  @override
  String get privacyBackupCopyJson => 'Copy JSON';

  @override
  String get privacyBackupCopied => 'Backup JSON copied to clipboard.';

  @override
  String get privacyBackupExportEmpty =>
      'There is no saved local progress to export yet.';

  @override
  String get privacyBackupImportDialogTitle => 'Restore from Backup';

  @override
  String get privacyBackupImportHint =>
      'Paste a previously exported IslamFull JSON backup here.';

  @override
  String get privacyBackupImportConfirm => 'Restore';

  @override
  String privacyBackupImportSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count data categories restored successfully.',
      one: '1 data category restored successfully.',
    );
    return '$_temp0';
  }

  @override
  String get privacyBackupImportInvalid =>
      'Could not validate this IslamFull JSON backup. Please check the text.';

  @override
  String get privacyBackupRequiresConsent =>
      'Enable local progress storage permission first to export or restore a backup.';

  @override
  String get prefReplayOnboarding => 'Open Setup Guide';

  @override
  String get prefReplayOnboardingDesc =>
      'Review language, location, privacy, and notification steps again';

  @override
  String get cityPickerButton => 'Choose City / District';

  @override
  String get cityPickerTitle => 'Select City or District';

  @override
  String get cityPickerSearchHint =>
      'Search city, district, or country (e.g. Istanbul, Muş, London)...';

  @override
  String get cityPickerNoResults => 'No matching city or district found.';

  @override
  String get cityPickerTurkeySection => 'Türkiye (Provinces & Districts)';

  @override
  String get cityPickerWorldSection => 'World Cities';

  @override
  String get locationWebBrowserNote =>
      'Desktop browser location relies on Wi-Fi/IP instead of GPS and may report a distant location. If coordinates look wrong, use Choose City / District or Enter Manual Coordinates.';

  @override
  String locationSavedCityFeedback(String location) {
    return 'Location updated: $location';
  }

  @override
  String get quranBookmarksSearchHint => 'Filter bookmarks by surah...';

  @override
  String get quranBookmarksNoResults => 'No bookmarks match your search.';

  @override
  String get quranBookmarkRemoved => 'Bookmark removed.';

  @override
  String get quranBookmarkUndo => 'Undo';

  @override
  String prayerCurrentLabel(String prayer) {
    return 'Current: $prayer';
  }

  @override
  String get cityPickerProvinceCenter => 'Province Center';

  @override
  String get cityPickerDistrictsSection => 'Districts';

  @override
  String cityPickerDistrictCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count districts',
      one: '1 district',
    );
    return '$_temp0';
  }

  @override
  String cityPickerDistrictSearchHint(String province) {
    return 'Search district in $province...';
  }

  @override
  String get cityPickerBackToProvinces => 'Back to provinces';

  @override
  String get zakatGrossAssets => 'Total Zakatable Assets:';

  @override
  String get zakatGoldValueRow => 'Gold Value';

  @override
  String get zakatDeductedDebts => 'Deducted Debts:';

  @override
  String get zakatAppliedRate => 'Applied Rate (2.5% / 1/40)';

  @override
  String zakatNisabShortfall(String amount) {
    return 'Below nisab by $amount';
  }

  @override
  String get zakatResetButton => 'Clear';

  @override
  String get zakatBreakdownTitle => 'Calculation Breakdown';

  @override
  String zakatNisabLiveHint(String amount) {
    return 'Calculated nisab (80.18 g): $amount';
  }

  @override
  String get tasbihModeDhikr => 'Dhikr Counter';

  @override
  String get tasbihModeSalavat => 'Salavat Counter';

  @override
  String get salavatSessionLabel => 'Current Session';

  @override
  String get salavatLifetimeLabel => 'Permanent Total Salavat';

  @override
  String get salavatLifetimeProtectedNote =>
      'Always preserved — never cleared by session resets';

  @override
  String get salavatTapToCount => 'Tap to send salavat';

  @override
  String get salavatTargetReached => 'Session target reached';

  @override
  String get salavatResetSessionButton => 'Reset Session';

  @override
  String get salavatResetSessionConfirm =>
      'Only the current Salavat session count will be reset to 0. Your permanent total Salavat count will remain preserved.';

  @override
  String get salavatSettingsTitle => 'Salavat Settings';

  @override
  String get salavatCustomTargetLabel => 'Custom Target';

  @override
  String get salavatCustomTargetHint => 'Enter a number (1 - 1,000,000)';

  @override
  String get salavatCustomTargetError =>
      'Enter a valid positive number between 1 and 1,000,000.';

  @override
  String get salavatTargetHapticLabel =>
      'Vibrate when session target is reached';

  @override
  String get salavatTargetHapticDesc =>
      'Alerts you at the target without resetting your session or total.';

  @override
  String get salavatApplyTarget => 'Apply';

  @override
  String get tasbihPhysicalTapHint => 'Swipe or tap beads to advance';

  @override
  String get tasbihShortcutDesc =>
      'Open digital dhikr, Salavat counter, and physical tasbih';
}
