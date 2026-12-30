import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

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
    Locale('tr')
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'IslamFull'**
  String get appTitle;

  /// Splash loading text
  ///
  /// In en, this message translates to:
  /// **'Loading application...'**
  String get splashLoading;

  /// General error message
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get generalError;

  /// Bottom navigation Home label
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation Prayer label
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get navPrayer;

  /// Bottom navigation Quran label
  ///
  /// In en, this message translates to:
  /// **'Quran'**
  String get navQuran;

  /// Bottom navigation Activity label
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get navActivity;

  /// Prayer placeholder page title
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayerTitle;

  /// Quran placeholder page title
  ///
  /// In en, this message translates to:
  /// **'Al-Quran'**
  String get quranTitle;

  /// Settings placeholder page title
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Default empty state title
  ///
  /// In en, this message translates to:
  /// **'No Content Available'**
  String get emptyStateDefaultTitle;

  /// Default empty state description
  ///
  /// In en, this message translates to:
  /// **'This section is currently under development.'**
  String get emptyStateDefaultDesc;

  /// Default error state title
  ///
  /// In en, this message translates to:
  /// **'Something Went Wrong'**
  String get errorStateDefaultTitle;

  /// Retry button label
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButton;

  /// Fajr prayer name
  ///
  /// In en, this message translates to:
  /// **'Fajr'**
  String get prayerFajr;

  /// Sunrise time
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get prayerSunrise;

  /// Dhuhr prayer name
  ///
  /// In en, this message translates to:
  /// **'Dhuhr'**
  String get prayerDhuhr;

  /// Asr prayer name
  ///
  /// In en, this message translates to:
  /// **'Asr'**
  String get prayerAsr;

  /// Maghrib prayer name
  ///
  /// In en, this message translates to:
  /// **'Maghrib'**
  String get prayerMaghrib;

  /// Isha prayer name
  ///
  /// In en, this message translates to:
  /// **'Isha'**
  String get prayerIsha;

  /// Next prayer label
  ///
  /// In en, this message translates to:
  /// **'Next Prayer'**
  String get prayerNextPrayer;

  /// Remaining time label
  ///
  /// In en, this message translates to:
  /// **'Remaining Time'**
  String get prayerRemainingTime;

  /// Refresh times button
  ///
  /// In en, this message translates to:
  /// **'Refresh Times'**
  String get prayerRefreshButton;

  /// Location settings section title
  ///
  /// In en, this message translates to:
  /// **'Location Settings'**
  String get locationTitle;

  /// Refresh location button text
  ///
  /// In en, this message translates to:
  /// **'Refresh Location'**
  String get refreshLocation;

  /// Location missing fallback
  ///
  /// In en, this message translates to:
  /// **'Location Unavailable'**
  String get locationUnavailable;

  /// Timezone display label
  ///
  /// In en, this message translates to:
  /// **'Timezone'**
  String get timezoneLabel;

  /// Coordinates display label
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get coordinatesLabel;

  /// Prayer calculation title
  ///
  /// In en, this message translates to:
  /// **'Prayer Calculation'**
  String get prayerCalculationTitle;

  /// Calculation method label
  ///
  /// In en, this message translates to:
  /// **'Calculation Method'**
  String get calculationMethodLabel;

  /// Label for the Asr shadow-length calculation rule
  ///
  /// In en, this message translates to:
  /// **'Asr Calculation Rule'**
  String get asrConventionLabel;

  /// High latitude strategy label
  ///
  /// In en, this message translates to:
  /// **'High Latitude Strategy'**
  String get highLatitudeStrategyLabel;

  /// Settings save failed message
  ///
  /// In en, this message translates to:
  /// **'Failed to save settings.'**
  String get settingsSaveFailed;

  /// Angle based label
  ///
  /// In en, this message translates to:
  /// **'Angle Based'**
  String get angleBasedLabel;

  /// One seventh label
  ///
  /// In en, this message translates to:
  /// **'One Seventh'**
  String get oneSeventhLabel;

  /// Middle of the night label
  ///
  /// In en, this message translates to:
  /// **'Middle of the Night'**
  String get nightMiddleLabel;

  /// None label
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneLabel;

  /// Qibla direction title
  ///
  /// In en, this message translates to:
  /// **'Qibla Direction'**
  String get qiblaTitle;

  /// Qibla direction label
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get qiblaDirection;

  /// Qibla location label
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get qiblaLocation;

  /// Qibla unavailable message
  ///
  /// In en, this message translates to:
  /// **'Qibla calculation unavailable. Please ensure your location is set.'**
  String get qiblaUnavailable;

  /// Qibla calculation error message
  ///
  /// In en, this message translates to:
  /// **'Failed to calculate Qibla direction.'**
  String get qiblaCalculationError;

  /// North direction
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get dirNorth;

  /// North east direction
  ///
  /// In en, this message translates to:
  /// **'NE'**
  String get dirNorthEast;

  /// East direction
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get dirEast;

  /// South east direction
  ///
  /// In en, this message translates to:
  /// **'SE'**
  String get dirSouthEast;

  /// South direction
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get dirSouth;

  /// South west direction
  ///
  /// In en, this message translates to:
  /// **'SW'**
  String get dirSouthWest;

  /// West direction
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get dirWest;

  /// North west direction
  ///
  /// In en, this message translates to:
  /// **'NW'**
  String get dirNorthWest;

  /// Qibla disclaimer text
  ///
  /// In en, this message translates to:
  /// **'This bearing is calculated from your location using geographic north. On supported phones, use the compass below to face the Qibla.'**
  String get qiblaDisclaimer;

  /// Guidance for using the device compass when it is available
  ///
  /// In en, this message translates to:
  /// **'Hold the phone flat and turn its top edge toward the arrow. Magnetic interference and compass calibration can affect accuracy.'**
  String get qiblaCompassUsageTip;

  /// Qibla undefined at Kaaba message
  ///
  /// In en, this message translates to:
  /// **'You are at the Kaaba. Qibla direction is undefined.'**
  String get qiblaUndefinedAtKaaba;

  /// Qibla compass title
  ///
  /// In en, this message translates to:
  /// **'Qibla Compass'**
  String get qiblaCompass;

  /// Qibla heading label
  ///
  /// In en, this message translates to:
  /// **'Device Heading'**
  String get qiblaHeading;

  /// Qibla relative angle label
  ///
  /// In en, this message translates to:
  /// **'Relative Angle'**
  String get qiblaRelativeAngle;

  /// Turn left degrees
  ///
  /// In en, this message translates to:
  /// **'Turn left {degrees}°'**
  String turnLeft(String degrees);

  /// Turn right degrees
  ///
  /// In en, this message translates to:
  /// **'Turn right {degrees}°'**
  String turnRight(String degrees);

  /// Qibla aligned message
  ///
  /// In en, this message translates to:
  /// **'Aligned with Qibla'**
  String get qiblaAligned;

  /// Compass sensor unavailable message
  ///
  /// In en, this message translates to:
  /// **'Your device does not have a compass sensor.'**
  String get compassSensorUnavailable;

  /// Compass unsupported platform message
  ///
  /// In en, this message translates to:
  /// **'Compass is not supported on this platform.'**
  String get compassUnsupportedPlatform;

  /// Compass error message
  ///
  /// In en, this message translates to:
  /// **'Failed to read compass sensor.'**
  String get compassError;

  /// App language label
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get languageLabel;

  /// English language option
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Turkish language option
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get languageTurkish;

  /// Arabic language name shown in the language selector
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabic;

  /// Theme preference section title
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeTitle;

  /// Follow the device theme setting
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get themeSystem;

  /// Light theme option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark theme option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// MWL calculation method
  ///
  /// In en, this message translates to:
  /// **'Muslim World League'**
  String get methodMWL;

  /// ISNA calculation method
  ///
  /// In en, this message translates to:
  /// **'Islamic Society of North America'**
  String get methodISNA;

  /// Egypt calculation method
  ///
  /// In en, this message translates to:
  /// **'Egyptian General Authority'**
  String get methodEgypt;

  /// Makkah calculation method
  ///
  /// In en, this message translates to:
  /// **'Umm Al-Qura'**
  String get methodMakkah;

  /// Karachi calculation method
  ///
  /// In en, this message translates to:
  /// **'University of Islamic Sciences, Karachi'**
  String get methodKarachi;

  /// Turkey calculation method
  ///
  /// In en, this message translates to:
  /// **'Diyanet Approximation Profile'**
  String get methodTurkey;

  /// Asr calculation option using one shadow length
  ///
  /// In en, this message translates to:
  /// **'One-shadow length'**
  String get asrSingleShadowLabel;

  /// Asr calculation option using two shadow lengths
  ///
  /// In en, this message translates to:
  /// **'Two-shadow length'**
  String get asrDoubleShadowLabel;

  /// Muharram hijri month
  ///
  /// In en, this message translates to:
  /// **'Muharram'**
  String get hijriMuharram;

  /// Safar hijri month
  ///
  /// In en, this message translates to:
  /// **'Safar'**
  String get hijriSafar;

  /// Rabi al-Awwal hijri month
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Awwal'**
  String get hijriRabiAlAwwal;

  /// Rabi al-Thani hijri month
  ///
  /// In en, this message translates to:
  /// **'Rabi\' al-Thani'**
  String get hijriRabiAlThani;

  /// Jumada al-Awwal hijri month
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Awwal'**
  String get hijriJumadaAlAwwal;

  /// Jumada al-Thani hijri month
  ///
  /// In en, this message translates to:
  /// **'Jumada al-Thani'**
  String get hijriJumadaAlThani;

  /// Rajab hijri month
  ///
  /// In en, this message translates to:
  /// **'Rajab'**
  String get hijriRajab;

  /// Shaaban hijri month
  ///
  /// In en, this message translates to:
  /// **'Sha\'ban'**
  String get hijriShaaban;

  /// Ramadan hijri month
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get hijriRamadan;

  /// Shawwal hijri month
  ///
  /// In en, this message translates to:
  /// **'Shawwal'**
  String get hijriShawwal;

  /// Dhu al-Qi'dah hijri month
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Qi\'dah'**
  String get hijriDhuAlQiDah;

  /// Dhu al-Hijjah hijri month
  ///
  /// In en, this message translates to:
  /// **'Dhu al-Hijjah'**
  String get hijriDhuAlHijjah;

  /// Quran search input hint
  ///
  /// In en, this message translates to:
  /// **'Search Surah'**
  String get quranSearchHint;

  /// Quran empty search result
  ///
  /// In en, this message translates to:
  /// **'No Surah found.'**
  String get quranNoSurahFound;

  /// Quran meccan revelation type
  ///
  /// In en, this message translates to:
  /// **'Meccan'**
  String get quranMeccan;

  /// Quran medinan revelation type
  ///
  /// In en, this message translates to:
  /// **'Medinan'**
  String get quranMedinan;

  /// Quran ayah count formatting
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Ayah} other{{count} Ayahs}}'**
  String quranAyahCount(int count);

  /// Quran continue reading button
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get quranContinueReading;

  /// Quran ayah label
  ///
  /// In en, this message translates to:
  /// **'Ayah'**
  String get quranAyah;

  /// Bookmarks screen title
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get quranBookmarks;

  /// Add bookmark tooltip
  ///
  /// In en, this message translates to:
  /// **'Add Bookmark'**
  String get quranBookmarkAdd;

  /// Remove bookmark tooltip
  ///
  /// In en, this message translates to:
  /// **'Remove Bookmark'**
  String get quranBookmarkRemove;

  /// Empty state for bookmarks
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet.'**
  String get quranNoBookmarksYet;

  /// Reader settings sheet title
  ///
  /// In en, this message translates to:
  /// **'Reader Settings'**
  String get quranReaderSettings;

  /// Text size label
  ///
  /// In en, this message translates to:
  /// **'Text Size'**
  String get quranTextSize;

  /// Reset to default button
  ///
  /// In en, this message translates to:
  /// **'Reset to Default'**
  String get quranResetDefault;

  /// Toggle to show translation
  ///
  /// In en, this message translates to:
  /// **'Show Translation'**
  String get quranShowTranslation;

  /// Fallback when translation is missing
  ///
  /// In en, this message translates to:
  /// **'Translation unavailable.'**
  String get quranTranslationUnavailable;

  /// Home greeting header
  ///
  /// In en, this message translates to:
  /// **'Daily Overview'**
  String get homeDailyOverview;

  /// Remaining time until the next prayer on the home screen
  ///
  /// In en, this message translates to:
  /// **'{duration} remaining'**
  String homeRemaining(String duration);

  /// Number of saved ayahs
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved ayah} other{{count} saved ayahs}}'**
  String homeSavedAyahs(int count);

  /// Home qibla shortcut label
  ///
  /// In en, this message translates to:
  /// **'Qibla'**
  String get homeQibla;

  /// Home location unavailable fallback
  ///
  /// In en, this message translates to:
  /// **'Location unavailable'**
  String get homeLocationUnavailable;

  /// Diyanet method description
  ///
  /// In en, this message translates to:
  /// **'Diyanet Approximation using 18°/17° angles.'**
  String get descDiyarTurk;

  /// MWL method description
  ///
  /// In en, this message translates to:
  /// **'Standard method widely used across Europe and Asia.'**
  String get descMwl;

  /// ISNA method description
  ///
  /// In en, this message translates to:
  /// **'Standard method for North America.'**
  String get descIsna;

  /// Egypt method description
  ///
  /// In en, this message translates to:
  /// **'Standard method in Africa and the Middle East.'**
  String get descEgypt;

  /// Makkah method description
  ///
  /// In en, this message translates to:
  /// **'Standard method in the Arabian Peninsula.'**
  String get descMakkah;

  /// Activity tab title
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activityTitle;

  /// Activity today section header
  ///
  /// In en, this message translates to:
  /// **'Today\'s Activity'**
  String get activityToday;

  /// Activity prayers section
  ///
  /// In en, this message translates to:
  /// **'Prayers'**
  String get activityPrayers;

  /// Activity completed status
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get activityCompleted;

  /// Activity Quran reading section
  ///
  /// In en, this message translates to:
  /// **'Quran Reading'**
  String get activityQuranReading;

  /// Activity not recorded status
  ///
  /// In en, this message translates to:
  /// **'Not Recorded'**
  String get activityNotRecorded;

  /// Activity history section
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get activityHistory;

  /// Activity statistics section
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get activityStatistics;

  /// Days count
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Day} other{{count} Days}}'**
  String statsDays(int count);

  /// Title for daily verse card
  ///
  /// In en, this message translates to:
  /// **'Verse of the Day'**
  String get dailyVerseTitle;

  /// Settings notifications title
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// Toggle for master notifications
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get notificationsEnabled;

  /// Prayer reminder setting label
  ///
  /// In en, this message translates to:
  /// **'Prayer Reminders'**
  String get prayerReminders;

  /// Prayer reminder body
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute until {prayerName} prayer.} other{{minutes} minutes until {prayerName} prayer.}}'**
  String prayerNotificationApproaching(String prayerName, int minutes);

  /// Toggle for daily verse
  ///
  /// In en, this message translates to:
  /// **'Daily Quran Verse'**
  String get dailyVerseEnabled;

  /// Notification permission denied message shown when notifications are blocked
  ///
  /// In en, this message translates to:
  /// **'Notification permission denied. Please enable it in your device settings.'**
  String get notificationPermissionDeniedMessage;

  /// Motivational message on activity screen
  ///
  /// In en, this message translates to:
  /// **'Today is a great day to purify your heart.'**
  String get activityMotivation;

  /// Empty state description for history
  ///
  /// In en, this message translates to:
  /// **'As you record your worship, this space will become the map of your spiritual journey.'**
  String get activityHistoryEmptyDesc;

  /// Arabic text for the Shahada
  ///
  /// In en, this message translates to:
  /// **'أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا ٱللَّٰهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ ٱللَّٰهِ'**
  String get homeShahadaArabic;

  /// Transliteration of the Shahada
  ///
  /// In en, this message translates to:
  /// **'Ash-hadu an la ilaha illallah, wa ash-hadu anna Muhammadan rasulullah.'**
  String get homeShahadaTransliteration;

  /// Bottom navigation Menu label replacing Profile
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get navMenu;

  /// Settings group header in menu
  ///
  /// In en, this message translates to:
  /// **'App Settings'**
  String get menuSettingsGroup;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'Personalization'**
  String get menuPersonalizationGroup;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'Tools & Information'**
  String get menuToolsGroup;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get menuAppGroup;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get menuAbout;

  /// Menu item
  ///
  /// In en, this message translates to:
  /// **'Privacy & Legal'**
  String get menuPrivacy;

  /// Zakat screen title
  ///
  /// In en, this message translates to:
  /// **'Zakat Calculator'**
  String get zakatTitle;

  /// Input label
  ///
  /// In en, this message translates to:
  /// **'Current Gold Price per Gram'**
  String get zakatGoldPriceLabel;

  /// Input group
  ///
  /// In en, this message translates to:
  /// **'Your Assets (Subject to Zakat)'**
  String get zakatAssetsGroup;

  /// Input label
  ///
  /// In en, this message translates to:
  /// **'Cash & Bank Accounts'**
  String get zakatCashLabel;

  /// Input label
  ///
  /// In en, this message translates to:
  /// **'Owned Gold (Grams)'**
  String get zakatGoldGramsLabel;

  /// Input label
  ///
  /// In en, this message translates to:
  /// **'Trade Goods Value'**
  String get zakatTradeGoodsLabel;

  /// Input label for receivables relevant to the zakat estimate
  ///
  /// In en, this message translates to:
  /// **'Eligible Receivables'**
  String get zakatReceivablesLabel;

  /// Input group
  ///
  /// In en, this message translates to:
  /// **'Deductions'**
  String get zakatDebtsGroup;

  /// Input label for deductible current-year obligations and essential needs
  ///
  /// In en, this message translates to:
  /// **'Current-Year Debts & Essential Needs'**
  String get zakatDebtsLabel;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Calculate Zakat'**
  String get zakatCalculateButton;

  /// Result header
  ///
  /// In en, this message translates to:
  /// **'Calculation Result'**
  String get zakatResultTitle;

  /// Result row
  ///
  /// In en, this message translates to:
  /// **'Total Net Wealth:'**
  String get zakatTotalWealth;

  /// Result row
  ///
  /// In en, this message translates to:
  /// **'Nisab Threshold (80.18 g):'**
  String get zakatNisabAmount;

  /// Estimated zakat calculation result
  ///
  /// In en, this message translates to:
  /// **'Estimated Zakat Amount:'**
  String get zakatRequiredAmount;

  /// Result shown when current net zakatable wealth is below nisab
  ///
  /// In en, this message translates to:
  /// **'Based on the values entered, your current net zakatable wealth is below the nisab threshold.'**
  String get zakatNotRequired;

  /// General methodology and religious guidance disclaimer
  ///
  /// In en, this message translates to:
  /// **'This calculator uses the 80.18 grams of gold nisab reference and general guidance published by the Presidency of Religious Affairs. Basic-use assets such as your primary residence and personal-use vehicle are not entered as zakatable assets. Individual rulings can vary by circumstances and school of law.'**
  String get zakatDiyanetNote;

  /// Section title for confirming the zakat lunar-year condition
  ///
  /// In en, this message translates to:
  /// **'Lunar-Year Condition'**
  String get zakatLunarYearTitle;

  /// Checkbox label confirming completion of the zakat year
  ///
  /// In en, this message translates to:
  /// **'A lunar zakat year has been completed'**
  String get zakatLunarYearConfirmed;

  /// Explanation of the lunar-year condition used by the calculator
  ///
  /// In en, this message translates to:
  /// **'Confirm this only if one lunar year has passed since your zakatable wealth reached nisab and it is still at or above nisab now. Income acquired during that zakat year may be included with the existing zakatable wealth under current Presidency of Religious Affairs guidance.'**
  String get zakatLunarYearDesc;

  /// Result shown when nisab is reached but the lunar-year condition is not confirmed
  ///
  /// In en, this message translates to:
  /// **'Your current net zakatable wealth reaches the nisab estimate, but the lunar-year condition has not been confirmed. This calculator therefore cannot determine an estimated payable zakat amount.'**
  String get zakatLunarYearNotConfirmed;

  /// Guidance for the receivables input
  ///
  /// In en, this message translates to:
  /// **'Include receivables that are acknowledged by the debtor or supported by clear evidence and are relevant to your zakat calculation. Doubtful or unrecoverable receivables are treated differently.'**
  String get zakatReceivablesHelp;

  /// Guidance for current-year debt and essential-needs deductions
  ///
  /// In en, this message translates to:
  /// **'Enter genuine essential needs and debts that are due within the current zakat year. Do not deduct the entire balance of long-term debts solely because they exist.'**
  String get zakatDebtsHelp;

  /// Disclaimer shown below the zakat estimate
  ///
  /// In en, this message translates to:
  /// **'This result is a calculation aid, not an individual fatwa. Receivables, debts, newly acquired wealth and other personal circumstances can require a more detailed assessment.'**
  String get zakatEstimateNote;

  /// Validation error when the gold price field is empty
  ///
  /// In en, this message translates to:
  /// **'Enter the current gold price per gram.'**
  String get zakatGoldPriceRequired;

  /// Validation error when the gold price is zero or invalid
  ///
  /// In en, this message translates to:
  /// **'Enter a gold price greater than zero.'**
  String get zakatGoldPricePositive;

  /// Hajj and Umrah hub title
  ///
  /// In en, this message translates to:
  /// **'Hajj & Umrah'**
  String get hajjTitle;

  /// Official Diyanet Hajj and Umrah information
  ///
  /// In en, this message translates to:
  /// **'For official Hajj and Umrah registration, organization announcements and current administrative information in Türkiye, use the Presidency of Religious Affairs Hajj and Umrah website.'**
  String get hajjDiyanetInfo;

  /// Button opening the official Diyanet Hajj and Umrah website
  ///
  /// In en, this message translates to:
  /// **'Open Official Diyanet Hajj & Umrah'**
  String get hajjOfficialLinkButton;

  /// About app description
  ///
  /// In en, this message translates to:
  /// **'IslamFull is a local, privacy-focused Islamic lifestyle assistant designed to help you track daily prayers, read the Quran, and reach your spiritual goals.'**
  String get aboutAppDescription;

  /// App version
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// Copyright notice
  ///
  /// In en, this message translates to:
  /// **'© 2026 IslamFull. All rights reserved.'**
  String get aboutCopyright;

  /// Privacy at a glance title
  ///
  /// In en, this message translates to:
  /// **'Privacy at a glance'**
  String get privacyIntroTitle;

  /// Privacy at a glance description
  ///
  /// In en, this message translates to:
  /// **'IslamFull is designed to work without requiring a user account. This page explains what the current app build accesses, what can remain on your device, and which operating-system or external services may be involved.'**
  String get privacyIntroDesc;

  /// Public privacy policy title
  ///
  /// In en, this message translates to:
  /// **'Public privacy policy'**
  String get privacyPublicPolicyTitle;

  /// No description provided for @privacyPublicPolicyDesc.
  ///
  /// In en, this message translates to:
  /// **'The detailed IslamFull Privacy Policy is published publicly on the IslamFull website. Privacy contact: {email}'**
  String privacyPublicPolicyDesc(String email);

  /// Open privacy policy button
  ///
  /// In en, this message translates to:
  /// **'Open Privacy Policy'**
  String get privacyOpenPolicy;

  /// Email privacy contact button
  ///
  /// In en, this message translates to:
  /// **'Email privacy contact'**
  String get privacyEmailContact;

  /// Error message when a privacy link fails to open
  ///
  /// In en, this message translates to:
  /// **'The link could not be opened.'**
  String get privacyLinkOpenFailed;

  /// App data section title
  ///
  /// In en, this message translates to:
  /// **'App data'**
  String get privacyDataTitle;

  /// App data section description
  ///
  /// In en, this message translates to:
  /// **'Feature settings and personal-use records may be stored locally on your device. This can include prayer settings and selected location, notification and appearance preferences, New Muslim Journey progress, Quran reading progress and bookmarks, ElifBa learning progress, reader settings, and worship activity records. IslamFull does not sell personal data, and the current app does not require an IslamFull account.'**
  String get privacyDataDesc;

  /// Location section title
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get privacyLocationTitle;

  /// Location section description
  ///
  /// In en, this message translates to:
  /// **'When you request device location, IslamFull uses foreground location for prayer-time calculation, Qibla direction and timezone selection. Your selected latitude, longitude, city, country and timezone may be stored locally so the app can remember the selected prayer location. The device or operating-system geocoding service may be used to obtain a readable place name. You can use manual coordinates instead. IslamFull does not request continuous background location.'**
  String get privacyLocationDesc;

  /// Notifications section title
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get privacyNotificationsTitle;

  /// Notifications section description
  ///
  /// In en, this message translates to:
  /// **'If you enable reminders, IslamFull schedules prayer, Daily Verse, and optional daily worship log reminder notifications locally on your device. Notification permission is controlled by the operating system. On supported Android versions, precise scheduling may also depend on the system\'s exact-alarm access.'**
  String get privacyNotificationsDesc;

  /// Local storage and security section title
  ///
  /// In en, this message translates to:
  /// **'Local storage and security'**
  String get privacyStorageTitle;

  /// Local storage and security section description
  ///
  /// In en, this message translates to:
  /// **'Some preferences and records are stored using platform-protected secure storage. Other feature state may also remain in local application storage. Device security and operating-system backup or restore behavior can affect locally stored information.'**
  String get privacyStorageDesc;

  /// External services and links section title
  ///
  /// In en, this message translates to:
  /// **'External services and links'**
  String get privacyExternalTitle;

  /// External services and links section description
  ///
  /// In en, this message translates to:
  /// **'IslamFull may use operating-system services such as geocoding to obtain a readable place name. The relevant platform provider may process that request according to its own privacy practices. External links you choose to open, including Diyanet, QuranEnc.com, Tanzil.net, and GitHub (IslamHouse-API) source pages, are governed by the destination service\'s own terms and privacy practices.'**
  String get privacyExternalDesc;

  /// Retention and deletion section title
  ///
  /// In en, this message translates to:
  /// **'Retention and deletion'**
  String get privacyRetentionTitle;

  /// Retention and deletion section description
  ///
  /// In en, this message translates to:
  /// **'Optional religious progress is deleted locally when you withdraw consent or when an older consent no longer covers the current scope. Other locally stored app data may remain until its feature is reset, application storage is cleared where supported, or the application is removed. Operating-system backup, restore, secure-storage or keychain behavior may cause information to persist or reappear outside the app\'s immediate control. IslamFull currently does not maintain an IslamFull user account database.'**
  String get privacyRetentionDesc;

  /// Privacy requests section title
  ///
  /// In en, this message translates to:
  /// **'Privacy requests'**
  String get privacyRightsTitle;

  /// Privacy requests section description
  ///
  /// In en, this message translates to:
  /// **'Privacy and personal-data questions concerning IslamFull can be sent to islamfull.app@gmail.com. The detailed public Privacy Policy is also available from this screen.'**
  String get privacyRightsDesc;

  /// Religious and calculation information section title
  ///
  /// In en, this message translates to:
  /// **'Religious and calculation information'**
  String get privacyReligiousInfoTitle;

  /// Religious and calculation information section description
  ///
  /// In en, this message translates to:
  /// **'IslamFull provides educational religious content and calculation aids. Prayer times, Qibla, Hijri dates, zakat estimates and guidance can vary according to calculation method, location, device data and jurisprudential context. For matters requiring an individual ruling or official procedure, verify the information with Diyanet or another qualified authority.'**
  String get privacyReligiousInfoDesc;

  /// Terms of use section title
  ///
  /// In en, this message translates to:
  /// **'Use of the application'**
  String get privacyTermsTitle;

  /// Terms of use section description
  ///
  /// In en, this message translates to:
  /// **'IslamFull is an informational and personal-use assistant. Calculations and guidance should not be treated as a guarantee, an individual fatwa, medical advice, financial advice or an official administrative decision. You remain responsible for decisions made using the application.'**
  String get privacyTermsDesc;

  /// Privacy policy last updated date
  ///
  /// In en, this message translates to:
  /// **'Last updated: December 29, 2026'**
  String get privacyUpdated;

  /// Title
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesTitle;

  /// Setting
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get prefHapticFeedback;

  /// Setting desc
  ///
  /// In en, this message translates to:
  /// **'Vibration on Tasbih and buttons'**
  String get prefHapticDesc;

  /// Setting
  ///
  /// In en, this message translates to:
  /// **'Daily Verse'**
  String get prefDailyVerse;

  /// Setting desc
  ///
  /// In en, this message translates to:
  /// **'Show daily verse on home screen'**
  String get prefDailyVerseDesc;

  /// Title
  ///
  /// In en, this message translates to:
  /// **'Islamic Tools'**
  String get toolsTitle;

  /// Title
  ///
  /// In en, this message translates to:
  /// **'Tasbih (Dhikr)'**
  String get tasbihTitle;

  /// Button
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get tasbihReset;

  /// Label
  ///
  /// In en, this message translates to:
  /// **'Goal: {goal}'**
  String tasbihGoal(int goal);

  /// Title
  ///
  /// In en, this message translates to:
  /// **'Information Center'**
  String get infoCenterTitle;

  /// Title
  ///
  /// In en, this message translates to:
  /// **'How to perform Wudu?'**
  String get wuduGuideTitle;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'1. Intention and Bismillah'**
  String get wuduStep1Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Make intention for Wudu and say Bismillah.'**
  String get wuduStep1Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'2. Wash Hands'**
  String get wuduStep2Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Wash hands up to the wrists three times, ensuring water reaches between fingers.'**
  String get wuduStep2Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'3. Rinse Mouth'**
  String get wuduStep3Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Take water into the mouth with the right hand and rinse it three times.'**
  String get wuduStep3Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'4. Rinse Nose'**
  String get wuduStep4Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Inhale water into the nose with the right hand and blow it out using the left hand, three times.'**
  String get wuduStep4Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'5. Wash Face'**
  String get wuduStep5Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Wash the whole face (from hairline to chin) three times.'**
  String get wuduStep5Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'6. Wash Arms'**
  String get wuduStep6Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Wash the right arm up to the elbow three times, then do the same for the left arm.'**
  String get wuduStep6Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'7. Wipe Head (Masah)'**
  String get wuduStep7Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Wipe the head once with wet hands. In Diyanet\'s Hanafi guidance, wiping at least one quarter of the head fulfills this requirement; details differ between schools of Islamic law.'**
  String get wuduStep7Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'8. Wipe Ears and Neck'**
  String get wuduStep8Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Wipe the ears. Diyanet\'s commonly taught sequence also includes wiping the neck with the backs of the hands. Some details of this step vary between schools of Islamic law.'**
  String get wuduStep8Desc;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'9. Wash Feet'**
  String get wuduStep9Title;

  /// Step
  ///
  /// In en, this message translates to:
  /// **'Wash the right foot up to the ankles three times, starting from the toes. Repeat for the left foot.'**
  String get wuduStep9Desc;

  /// Prayer reminder offset in minutes
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{1 minute before} other{{minutes} minutes before}}'**
  String notificationMinutesBefore(int minutes);

  /// Time of day for the daily Quran verse notification
  ///
  /// In en, this message translates to:
  /// **'Daily verse time'**
  String get dailyVerseTime;

  /// Displayed when local notifications are unavailable on the current platform
  ///
  /// In en, this message translates to:
  /// **'Local notifications are not supported on this platform yet.'**
  String get notificationsUnsupportedPlatform;

  /// Information center introduction title
  ///
  /// In en, this message translates to:
  /// **'Learn at Your Own Pace'**
  String get infoCenterWelcomeTitle;

  /// Information center introduction
  ///
  /// In en, this message translates to:
  /// **'Explore clear, practical guides about the foundations of Islam and everyday worship.'**
  String get infoCenterWelcomeDesc;

  /// Information center learning guides section
  ///
  /// In en, this message translates to:
  /// **'Learning Guides'**
  String get infoCenterLearningGuides;

  /// Information center worship guides section
  ///
  /// In en, this message translates to:
  /// **'Worship Guides'**
  String get infoCenterWorshipGuides;

  /// New Muslim journey screen title
  ///
  /// In en, this message translates to:
  /// **'New Muslim Journey'**
  String get newMuslimJourneyTitle;

  /// New Muslim journey menu description
  ///
  /// In en, this message translates to:
  /// **'A simple starting path for learning the essentials of Islam.'**
  String get newMuslimJourneyMenuDesc;

  /// New Muslim journey welcome title
  ///
  /// In en, this message translates to:
  /// **'Welcome to Your Journey'**
  String get newMuslimJourneyWelcomeTitle;

  /// New Muslim journey introduction
  ///
  /// In en, this message translates to:
  /// **'You do not need to learn everything at once. Begin with the foundations, then build your knowledge and worship step by step.'**
  String get newMuslimJourneySubtitle;

  /// New Muslim journey first steps header
  ///
  /// In en, this message translates to:
  /// **'Start Here'**
  String get newMuslimJourneyStartHere;

  /// Journey foundations step title
  ///
  /// In en, this message translates to:
  /// **'Learn the Foundations'**
  String get newMuslimJourneyFoundationsTitle;

  /// Journey foundations step description
  ///
  /// In en, this message translates to:
  /// **'Understand the five pillars of Islam and the six articles of faith.'**
  String get newMuslimJourneyFoundationsDesc;

  /// Journey wudu step title
  ///
  /// In en, this message translates to:
  /// **'Learn Wudu'**
  String get newMuslimJourneyWuduTitle;

  /// Journey wudu step description
  ///
  /// In en, this message translates to:
  /// **'Learn the basic steps of purification before prayer.'**
  String get newMuslimJourneyWuduDesc;

  /// Journey prayer step title
  ///
  /// In en, this message translates to:
  /// **'Become Familiar with Prayer'**
  String get newMuslimJourneyPrayerTitle;

  /// Journey prayer step description
  ///
  /// In en, this message translates to:
  /// **'Explore daily prayer times and begin becoming familiar with the rhythm of the five prayers.'**
  String get newMuslimJourneyPrayerDesc;

  /// Journey Quran step title
  ///
  /// In en, this message translates to:
  /// **'Read the Quran'**
  String get newMuslimJourneyQuranTitle;

  /// Journey Quran step description
  ///
  /// In en, this message translates to:
  /// **'Read the Quran together with a translation in the language you understand best.'**
  String get newMuslimJourneyQuranDesc;

  /// Journey guidance note title
  ///
  /// In en, this message translates to:
  /// **'Learn Gradually'**
  String get newMuslimJourneyNoteTitle;

  /// Journey guidance disclaimer
  ///
  /// In en, this message translates to:
  /// **'IslamFull provides introductory guidance. For personal religious rulings or circumstances that require detailed guidance, consult a qualified and trusted scholar.'**
  String get newMuslimJourneyNoteBody;

  /// Islam foundations screen title
  ///
  /// In en, this message translates to:
  /// **'Foundations of Islam'**
  String get islamFoundationsTitle;

  /// Foundations menu description
  ///
  /// In en, this message translates to:
  /// **'Learn the five pillars of Islam and the core articles of faith.'**
  String get islamFoundationsMenuDesc;

  /// Islam foundations introduction
  ///
  /// In en, this message translates to:
  /// **'The pillars of Islam describe core acts of worship, while the articles of faith summarize fundamental beliefs. This guide offers a concise introduction.'**
  String get islamFoundationsIntro;

  /// Five pillars section title
  ///
  /// In en, this message translates to:
  /// **'The Five Pillars of Islam'**
  String get fivePillarsTitle;

  /// Five pillars section introduction
  ///
  /// In en, this message translates to:
  /// **'The five pillars form the central framework of Muslim worship and practice.'**
  String get fivePillarsIntro;

  /// Shahada pillar title
  ///
  /// In en, this message translates to:
  /// **'Shahada'**
  String get pillarShahadaTitle;

  /// Shahada pillar description
  ///
  /// In en, this message translates to:
  /// **'Bearing witness that there is no deity worthy of worship except Allah and that Muhammad is His Messenger.'**
  String get pillarShahadaDesc;

  /// Prayer pillar title
  ///
  /// In en, this message translates to:
  /// **'Salah'**
  String get pillarPrayerTitle;

  /// Prayer pillar description
  ///
  /// In en, this message translates to:
  /// **'Performing the five daily prayers at their prescribed times.'**
  String get pillarPrayerDesc;

  /// Zakat pillar title
  ///
  /// In en, this message translates to:
  /// **'Zakat'**
  String get pillarZakatTitle;

  /// Zakat pillar description
  ///
  /// In en, this message translates to:
  /// **'Giving obligatory charity when its religious conditions are met.'**
  String get pillarZakatDesc;

  /// Fasting pillar title
  ///
  /// In en, this message translates to:
  /// **'Fasting in Ramadan'**
  String get pillarFastingTitle;

  /// Fasting pillar description
  ///
  /// In en, this message translates to:
  /// **'Fasting during the month of Ramadan from dawn until sunset for those required and able to fast.'**
  String get pillarFastingDesc;

  /// Hajj pillar title
  ///
  /// In en, this message translates to:
  /// **'Hajj'**
  String get pillarHajjTitle;

  /// Hajj pillar description
  ///
  /// In en, this message translates to:
  /// **'Making the pilgrimage to Makkah once in a lifetime for Muslims who are able to undertake it.'**
  String get pillarHajjDesc;

  /// Articles of faith section title
  ///
  /// In en, this message translates to:
  /// **'The Six Articles of Faith'**
  String get articlesOfFaithTitle;

  /// Articles of faith introduction
  ///
  /// In en, this message translates to:
  /// **'These six principles summarize the foundational beliefs traditionally taught in Islamic creed.'**
  String get articlesOfFaithIntro;

  /// Belief in Allah title
  ///
  /// In en, this message translates to:
  /// **'Belief in Allah'**
  String get faithAllahTitle;

  /// Belief in Allah description
  ///
  /// In en, this message translates to:
  /// **'Believing in Allah, His oneness, and that He alone is worthy of worship.'**
  String get faithAllahDesc;

  /// Belief in angels title
  ///
  /// In en, this message translates to:
  /// **'Belief in the Angels'**
  String get faithAngelsTitle;

  /// Belief in angels description
  ///
  /// In en, this message translates to:
  /// **'Believing in the angels created by Allah and in the duties assigned to them.'**
  String get faithAngelsDesc;

  /// Belief in revealed books title
  ///
  /// In en, this message translates to:
  /// **'Belief in the Revealed Books'**
  String get faithBooksTitle;

  /// Belief in revealed books description
  ///
  /// In en, this message translates to:
  /// **'Believing in the scriptures revealed by Allah to His messengers.'**
  String get faithBooksDesc;

  /// Belief in messengers title
  ///
  /// In en, this message translates to:
  /// **'Belief in the Messengers'**
  String get faithMessengersTitle;

  /// Belief in messengers description
  ///
  /// In en, this message translates to:
  /// **'Believing in the prophets and messengers sent by Allah to guide humanity.'**
  String get faithMessengersDesc;

  /// Belief in the Last Day title
  ///
  /// In en, this message translates to:
  /// **'Belief in the Last Day'**
  String get faithLastDayTitle;

  /// Belief in the Last Day description
  ///
  /// In en, this message translates to:
  /// **'Believing in resurrection, judgment, and the life of the Hereafter.'**
  String get faithLastDayDesc;

  /// Belief in divine decree title
  ///
  /// In en, this message translates to:
  /// **'Belief in Divine Decree'**
  String get faithDivineDecreeTitle;

  /// Belief in divine decree description
  ///
  /// In en, this message translates to:
  /// **'Believing in Allah\'s complete knowledge and decree while recognizing human responsibility for choices.'**
  String get faithDivineDecreeDesc;

  /// Foundations educational disclaimer
  ///
  /// In en, this message translates to:
  /// **'This section provides a concise educational overview and is not intended to replace detailed religious instruction.'**
  String get islamFoundationsDisclaimer;

  /// Wudu guide menu description
  ///
  /// In en, this message translates to:
  /// **'Follow the basic steps of ablution before prayer.'**
  String get wuduGuideMenuDesc;

  /// Source note for religious guidance content
  ///
  /// In en, this message translates to:
  /// **'Content basis: Presidency of Religious Affairs (Diyanet), with differences between Islamic legal schools noted where relevant.'**
  String get guidanceSourceNote;

  /// Introduction shown at the top of the wudu guide
  ///
  /// In en, this message translates to:
  /// **'Wudu is the ritual purification performed before prayer and certain other acts of worship. The steps below follow the commonly taught Diyanet sequence.'**
  String get wuduGuideIntro;

  /// Note explaining school-specific differences in wudu
  ///
  /// In en, this message translates to:
  /// **'Some details of wudu, including how much of the head is wiped and certain recommended actions, differ between schools of Islamic law.'**
  String get wuduGuideSchoolNote;

  /// Prayer guide screen title
  ///
  /// In en, this message translates to:
  /// **'How to Perform Prayer'**
  String get prayerGuideTitle;

  /// Prayer guide description shown in the information center
  ///
  /// In en, this message translates to:
  /// **'Learn the preparation and basic sequence of Salah step by step.'**
  String get prayerGuideMenuDesc;

  /// Short prayer guide description shown on the prayer screen
  ///
  /// In en, this message translates to:
  /// **'Learn the basic movements and sequence of prayer.'**
  String get prayerGuideShortcutDesc;

  /// Introduction shown at the top of the prayer guide
  ///
  /// In en, this message translates to:
  /// **'This guide introduces the essential structure of Salah using a two-rak\'ah prayer as the learning model.'**
  String get prayerGuideIntro;

  /// Prayer preparation section title
  ///
  /// In en, this message translates to:
  /// **'Before Prayer'**
  String get prayerGuidePreparationTitle;

  /// Prayer preparation requirements summary
  ///
  /// In en, this message translates to:
  /// **'Before prayer, ensure ritual purity, cleanliness of the body, clothing and place, appropriate covering, the correct prayer time, facing the Qibla, and intention for the prayer.'**
  String get prayerGuidePreparationDesc;

  /// Title for obligatory rakah count summary
  ///
  /// In en, this message translates to:
  /// **'Obligatory Rak\'ahs'**
  String get prayerGuideFarzRakahsTitle;

  /// Obligatory rakah counts for the five daily prayers
  ///
  /// In en, this message translates to:
  /// **'Fajr: 2 • Dhuhr: 4 • Asr: 4 • Maghrib: 3 • Isha: 4'**
  String get prayerGuideFarzRakahsDesc;

  /// Title for the basic two-rakah prayer sequence
  ///
  /// In en, this message translates to:
  /// **'Basic Two-Rak\'ah Sequence'**
  String get prayerGuideTwoRakahTitle;

  /// Prayer guide step 1 title
  ///
  /// In en, this message translates to:
  /// **'1. Intention and Opening Takbir'**
  String get prayerGuideStep1Title;

  /// Prayer guide step 1 description
  ///
  /// In en, this message translates to:
  /// **'Make the intention in your heart for the prayer you are about to perform. Begin the prayer by saying \'Allahu Akbar\'.'**
  String get prayerGuideStep1Desc;

  /// Prayer guide step 2 title
  ///
  /// In en, this message translates to:
  /// **'2. Standing and Recitation'**
  String get prayerGuideStep2Title;

  /// Prayer guide step 2 description
  ///
  /// In en, this message translates to:
  /// **'Remain standing for the recitation. In Diyanet\'s common two-rak\'ah example, the opening supplication is followed by seeking refuge, Bismillah, Al-Fatihah and a passage from the Quran.'**
  String get prayerGuideStep2Desc;

  /// Prayer guide step 3 title
  ///
  /// In en, this message translates to:
  /// **'3. Bowing (Ruku)'**
  String get prayerGuideStep3Title;

  /// Prayer guide step 3 description
  ///
  /// In en, this message translates to:
  /// **'Say \'Allahu Akbar\' and bow. In the commonly taught Diyanet practice, \'Subhana Rabbiyal Azim\' is recited three times.'**
  String get prayerGuideStep3Desc;

  /// Prayer guide step 4 title
  ///
  /// In en, this message translates to:
  /// **'4. Rise from Ruku'**
  String get prayerGuideStep4Title;

  /// Prayer guide step 4 description
  ///
  /// In en, this message translates to:
  /// **'Rise from bowing while saying \'Sami\'Allahu liman hamidah\'. Once fully upright, say \'Rabbana laka\'l-hamd\'. Remain briefly in the upright position before proceeding to prostration.'**
  String get prayerGuideStep4Desc;

  /// Prayer guide step 5 title
  ///
  /// In en, this message translates to:
  /// **'5. Two Prostrations'**
  String get prayerGuideStep5Title;

  /// Prayer guide step 5 description
  ///
  /// In en, this message translates to:
  /// **'Say \'Allahu Akbar\' to enter prostration, rise briefly to a sitting position, and then perform the second prostration. In the commonly taught practice, \'Subhana Rabbiyal A\'la\' is recited three times in each prostration.'**
  String get prayerGuideStep5Desc;

  /// Prayer guide step 6 title
  ///
  /// In en, this message translates to:
  /// **'6. Second Rak\'ah'**
  String get prayerGuideStep6Title;

  /// Prayer guide step 6 description
  ///
  /// In en, this message translates to:
  /// **'Stand for the second rak\'ah. Recite Al-Fatihah and a passage from the Quran, then repeat the bowing and two prostrations.'**
  String get prayerGuideStep6Desc;

  /// Prayer guide step 7 title
  ///
  /// In en, this message translates to:
  /// **'7. Final Sitting'**
  String get prayerGuideStep7Title;

  /// Prayer guide step 7 description
  ///
  /// In en, this message translates to:
  /// **'After the second rak\'ah, remain seated for the final sitting. In Diyanet\'s common teaching, the Tashahhud and the Salawat prayers are recited here.'**
  String get prayerGuideStep7Desc;

  /// Prayer guide step 8 title
  ///
  /// In en, this message translates to:
  /// **'8. Complete with Salam'**
  String get prayerGuideStep8Title;

  /// Prayer guide step 8 description
  ///
  /// In en, this message translates to:
  /// **'Complete the prayer by turning first to the right and then to the left, saying \'Assalamu alaykum wa rahmatullah\'.'**
  String get prayerGuideStep8Desc;

  /// Note explaining school-specific differences in prayer
  ///
  /// In en, this message translates to:
  /// **'The essential pillars of prayer are shared, while details such as hand placement, some recitations and sitting positions may differ between schools of Islamic law. This guide follows the commonly taught Diyanet sequence without presenting school-specific details as universal.'**
  String get prayerGuideSchoolNote;

  /// Ghusl guide screen title
  ///
  /// In en, this message translates to:
  /// **'How to Perform Ghusl'**
  String get ghuslGuideTitle;

  /// Ghusl guide description shown in the information center
  ///
  /// In en, this message translates to:
  /// **'Learn when full ritual purification is required and how it is performed.'**
  String get ghuslGuideMenuDesc;

  /// Introduction shown at the top of the ghusl guide
  ///
  /// In en, this message translates to:
  /// **'Ghusl is full ritual purification in which the body is washed thoroughly so that water reaches every required area.'**
  String get ghuslGuideIntro;

  /// Title for situations requiring ghusl
  ///
  /// In en, this message translates to:
  /// **'When is Ghusl Required?'**
  String get ghuslWhenRequiredTitle;

  /// Summary of situations requiring ghusl
  ///
  /// In en, this message translates to:
  /// **'Ghusl is required after major ritual impurity such as janabah, and after menstruation or postnatal bleeding has ended.'**
  String get ghuslWhenRequiredDesc;

  /// Ghusl guide step 1 title
  ///
  /// In en, this message translates to:
  /// **'1. Intention and Bismillah'**
  String get ghuslStep1Title;

  /// Ghusl guide step 1 description
  ///
  /// In en, this message translates to:
  /// **'Form the intention for purification and begin with Bismillah.'**
  String get ghuslStep1Desc;

  /// Ghusl guide step 2 title
  ///
  /// In en, this message translates to:
  /// **'2. Wash the Hands and Remove Impurity'**
  String get ghuslStep2Title;

  /// Ghusl guide step 2 description
  ///
  /// In en, this message translates to:
  /// **'Wash the hands and clean any physical impurity from the body and private area.'**
  String get ghuslStep2Desc;

  /// Ghusl guide step 3 title
  ///
  /// In en, this message translates to:
  /// **'3. Rinse the Mouth and Nose'**
  String get ghuslStep3Title;

  /// Ghusl guide step 3 description
  ///
  /// In en, this message translates to:
  /// **'Rinse the mouth thoroughly and clean the nose with water. Diyanet identifies these, together with washing the whole body, as obligatory elements of ghusl in the Hanafi school.'**
  String get ghuslStep3Desc;

  /// Ghusl guide step 4 title
  ///
  /// In en, this message translates to:
  /// **'4. Perform Wudu'**
  String get ghuslStep4Title;

  /// Ghusl guide step 4 description
  ///
  /// In en, this message translates to:
  /// **'Perform wudu as you would for prayer. If water is collecting around the feet, they may be washed at the end.'**
  String get ghuslStep4Desc;

  /// Ghusl guide step 5 title
  ///
  /// In en, this message translates to:
  /// **'5. Wash the Head and Hair'**
  String get ghuslStep5Title;

  /// Ghusl guide step 5 description
  ///
  /// In en, this message translates to:
  /// **'Pour water over the head and make sure it reaches the scalp and roots of the hair.'**
  String get ghuslStep5Desc;

  /// Ghusl guide step 6 title
  ///
  /// In en, this message translates to:
  /// **'6. Wash the Entire Body'**
  String get ghuslStep6Title;

  /// Ghusl guide step 6 description
  ///
  /// In en, this message translates to:
  /// **'Wash the entire body thoroughly, leaving no dry area. Pay attention to places that water may not easily reach.'**
  String get ghuslStep6Desc;

  /// Note explaining school-specific differences in ghusl
  ///
  /// In en, this message translates to:
  /// **'Details concerning the obligatory elements of ghusl differ between Islamic legal schools. The sequence above follows Diyanet\'s commonly taught Hanafi-oriented explanation while identifying the shared goal of complete ritual purification.'**
  String get ghuslSchoolNote;

  /// Title for the New Muslim journey learning path
  ///
  /// In en, this message translates to:
  /// **'Your Learning Path'**
  String get journeyLearningPathTitle;

  /// Explains the neutral purpose of journey progress markers
  ///
  /// In en, this message translates to:
  /// **'Use these simple markers only to remember what you have reviewed and where you would like to continue. They are not scores, rewards, or achievements.'**
  String get journeyLearningPathDesc;

  /// Journey step status indicating the topic was reviewed
  ///
  /// In en, this message translates to:
  /// **'Reviewed'**
  String get journeyReviewed;

  /// Journey step status indicating no review marker has been set
  ///
  /// In en, this message translates to:
  /// **'Not marked'**
  String get journeyNotReviewed;

  /// Action for marking a journey topic as reviewed
  ///
  /// In en, this message translates to:
  /// **'Mark as reviewed'**
  String get journeyMarkReviewed;

  /// Action for removing the reviewed marker from a journey topic
  ///
  /// In en, this message translates to:
  /// **'Remove review mark'**
  String get journeyRemoveReviewed;

  /// Button for continuing from the relevant journey topic
  ///
  /// In en, this message translates to:
  /// **'Continue Learning'**
  String get journeyContinueButton;

  /// Daily duas step title in the New Muslim journey
  ///
  /// In en, this message translates to:
  /// **'Learn Daily Duas'**
  String get newMuslimJourneyDuasTitle;

  /// Daily duas step description in the New Muslim journey
  ///
  /// In en, this message translates to:
  /// **'Read a small collection of sourced supplications for common moments in daily life.'**
  String get newMuslimJourneyDuasDesc;

  /// Daily duas screen title
  ///
  /// In en, this message translates to:
  /// **'Daily Duas'**
  String get duasTitle;

  /// Daily duas description shown in the information center
  ///
  /// In en, this message translates to:
  /// **'Read short, sourced supplications for everyday moments.'**
  String get duasMenuDesc;

  /// Introduction shown on the daily duas screen
  ///
  /// In en, this message translates to:
  /// **'A calm reference for learning supplications and remembrance from the Islamic tradition. Read them at your own pace and return whenever you need them.'**
  String get duasIntro;

  /// Section title for everyday supplications
  ///
  /// In en, this message translates to:
  /// **'Everyday Duas'**
  String get duasEverydaySection;

  /// Section title for remembrance after prayer
  ///
  /// In en, this message translates to:
  /// **'After Prayer'**
  String get duasAfterPrayerSection;

  /// Neutral educational note shown on the daily duas screen
  ///
  /// In en, this message translates to:
  /// **'These supplications and remembrances are presented for learning and voluntary practice. They are not a score, reward, or achievement system.'**
  String get duasRecommendationNote;

  /// Arabic text label on a dua card
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get duaArabicLabel;

  /// Transliteration label on a dua card
  ///
  /// In en, this message translates to:
  /// **'Transliteration'**
  String get duaTransliterationLabel;

  /// Meaning label on a dua card
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get duaMeaningLabel;

  /// Hadith or religious source label on a dua card
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get duaSourceLabel;

  /// Title for the supplication upon waking
  ///
  /// In en, this message translates to:
  /// **'Upon Waking'**
  String get duaWakeTitle;

  /// Usage context for the waking supplication
  ///
  /// In en, this message translates to:
  /// **'After waking from sleep.'**
  String get duaWakeWhen;

  /// Arabic text of the supplication upon waking
  ///
  /// In en, this message translates to:
  /// **'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ'**
  String get duaWakeArabic;

  /// Transliteration of the supplication upon waking
  ///
  /// In en, this message translates to:
  /// **'Al-hamdu lillahil-ladhi ahyana ba\'da ma amatana wa ilayhin-nushur.'**
  String get duaWakeTransliteration;

  /// Meaning of the supplication upon waking
  ///
  /// In en, this message translates to:
  /// **'All praise is for Allah who gave us life after causing us to die, and to Him is the resurrection.'**
  String get duaWakeMeaning;

  /// Hadith source for the supplication upon waking
  ///
  /// In en, this message translates to:
  /// **'Bukhari, Da\'awat, 7'**
  String get duaWakeSource;

  /// Title for the supplication before sleep
  ///
  /// In en, this message translates to:
  /// **'Before Sleep'**
  String get duaSleepTitle;

  /// Usage context for the sleep supplication
  ///
  /// In en, this message translates to:
  /// **'When going to bed.'**
  String get duaSleepWhen;

  /// Arabic text of the supplication before sleep
  ///
  /// In en, this message translates to:
  /// **'بِاسْمِكَ أَمُوتُ وَأَحْيَا'**
  String get duaSleepArabic;

  /// Transliteration of the supplication before sleep
  ///
  /// In en, this message translates to:
  /// **'Bismika amutu wa ahya.'**
  String get duaSleepTransliteration;

  /// Meaning of the supplication before sleep
  ///
  /// In en, this message translates to:
  /// **'In Your name I die and I live.'**
  String get duaSleepMeaning;

  /// Hadith source for the supplication before sleep
  ///
  /// In en, this message translates to:
  /// **'Bukhari, Da\'awat, 7'**
  String get duaSleepSource;

  /// Title for the supplication when leaving home
  ///
  /// In en, this message translates to:
  /// **'Leaving Home'**
  String get duaLeavingHomeTitle;

  /// Usage context for the leaving home supplication
  ///
  /// In en, this message translates to:
  /// **'When leaving your home.'**
  String get duaLeavingHomeWhen;

  /// Arabic text of the supplication when leaving home
  ///
  /// In en, this message translates to:
  /// **'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ'**
  String get duaLeavingHomeArabic;

  /// Transliteration of the supplication when leaving home
  ///
  /// In en, this message translates to:
  /// **'Bismillah, tawakkaltu \'alallah, la hawla wa la quwwata illa billah.'**
  String get duaLeavingHomeTransliteration;

  /// Meaning of the supplication when leaving home
  ///
  /// In en, this message translates to:
  /// **'In the name of Allah; I place my trust in Allah. There is no power and no strength except through Allah.'**
  String get duaLeavingHomeMeaning;

  /// Hadith source for the supplication when leaving home
  ///
  /// In en, this message translates to:
  /// **'Abu Dawud, Adab, 102-103'**
  String get duaLeavingHomeSource;

  /// Title for the supplication before entering the restroom
  ///
  /// In en, this message translates to:
  /// **'Before Entering the Restroom'**
  String get duaRestroomTitle;

  /// Usage context for the restroom supplication
  ///
  /// In en, this message translates to:
  /// **'Before entering the restroom.'**
  String get duaRestroomWhen;

  /// Arabic text of the supplication before entering the restroom
  ///
  /// In en, this message translates to:
  /// **'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ'**
  String get duaRestroomArabic;

  /// Transliteration of the supplication before entering the restroom
  ///
  /// In en, this message translates to:
  /// **'Allahumma inni a\'udhu bika minal-khubthi wal-khaba\'ith.'**
  String get duaRestroomTransliteration;

  /// Meaning of the supplication before entering the restroom
  ///
  /// In en, this message translates to:
  /// **'O Allah, I seek refuge in You from evil and impure things.'**
  String get duaRestroomMeaning;

  /// Hadith source for the supplication before entering the restroom
  ///
  /// In en, this message translates to:
  /// **'Bukhari, Wudu, 9'**
  String get duaRestroomSource;

  /// Title for the supplication after eating
  ///
  /// In en, this message translates to:
  /// **'After Eating'**
  String get duaAfterMealTitle;

  /// Usage context for the supplication after eating
  ///
  /// In en, this message translates to:
  /// **'After eating or drinking.'**
  String get duaAfterMealWhen;

  /// Arabic text of the supplication after eating
  ///
  /// In en, this message translates to:
  /// **'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِينَ'**
  String get duaAfterMealArabic;

  /// Transliteration of the supplication after eating
  ///
  /// In en, this message translates to:
  /// **'Al-hamdu lillahil-ladhi at\'amana wa saqana wa ja\'alana minal-muslimin.'**
  String get duaAfterMealTransliteration;

  /// Meaning of the supplication after eating
  ///
  /// In en, this message translates to:
  /// **'All praise is for Allah who fed us, gave us drink, and made us among the Muslims.'**
  String get duaAfterMealMeaning;

  /// Hadith source for the supplication after eating
  ///
  /// In en, this message translates to:
  /// **'Tirmidhi, Da\'awat, 56'**
  String get duaAfterMealSource;

  /// Title for the travel supplication
  ///
  /// In en, this message translates to:
  /// **'Travel'**
  String get duaTravelTitle;

  /// Usage context for the travel supplication
  ///
  /// In en, this message translates to:
  /// **'When setting out on a journey.'**
  String get duaTravelWhen;

  /// Arabic text of the travel supplication
  ///
  /// In en, this message translates to:
  /// **'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُونَ اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى وَمِنَ الْعَمَلِ مَا تَرْضَى اللَّهُمَّ هَوِّنْ عَلَيْنَا سَفَرَنَا هَذَا وَاطْوِ عَنَّا بُعْدَهُ اللَّهُمَّ أَنْتَ الصَّاحِبُ فِي السَّفَرِ وَالْخَلِيفَةُ فِي الْأَهْلِ اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ وَعْثَاءِ السَّفَرِ وَكَآبَةِ الْمَنْظَرِ وَسُوءِ الْمُنْقَلَبِ فِي الْمَالِ وَالْأَهْلِ'**
  String get duaTravelArabic;

  /// Transliteration of the travel supplication
  ///
  /// In en, this message translates to:
  /// **'Subhanalladhi sakhkhara lana hadha wa ma kunna lahu muqrinin, wa inna ila rabbina lamunqalibun. Allahumma inna nas\'aluka fi safarina hadhal-birra wat-taqwa wa minal-\'amali ma tarda. Allahumma hawwin \'alayna safarana hadha watwi \'anna bu\'dahu. Allahumma antas-sahibu fis-safari wal-khalifatu fil-ahli. Allahumma inni a\'udhu bika min wa\'tha\'is-safari wa ka\'abatil-manzari wa su\'il-munqalabi fil-mali wal-ahli.'**
  String get duaTravelTransliteration;

  /// Meaning of the travel supplication
  ///
  /// In en, this message translates to:
  /// **'Glory is to the One who placed this at our service, though we could not have controlled it ourselves, and surely to our Lord we will return. O Allah, we ask You on this journey for righteousness, mindfulness of You, and deeds that please You. Make this journey easy for us and shorten its distance. You are our Companion on the journey and the Guardian of our family. I seek refuge in You from the hardship of travel, distressing sights, and an unhappy return to family and property.'**
  String get duaTravelMeaning;

  /// Hadith source for the travel supplication
  ///
  /// In en, this message translates to:
  /// **'Muslim, Hajj, 425'**
  String get duaTravelSource;

  /// Title for recommended remembrance after prayer
  ///
  /// In en, this message translates to:
  /// **'Remembrance After Prayer'**
  String get duaAfterPrayerDhikrTitle;

  /// Usage and religious status note for remembrance after prayer
  ///
  /// In en, this message translates to:
  /// **'After the obligatory prayer. This remembrance is recommended and is not part of the prayer itself.'**
  String get duaAfterPrayerDhikrWhen;

  /// Arabic text for recommended remembrance after prayer
  ///
  /// In en, this message translates to:
  /// **'سُبْحَانَ اللَّهِ ×٣٣\nالْحَمْدُ لِلَّهِ ×٣٣\nاللَّهُ أَكْبَرُ ×٣٣\nلَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ'**
  String get duaAfterPrayerDhikrArabic;

  /// Transliteration for recommended remembrance after prayer
  ///
  /// In en, this message translates to:
  /// **'Subhanallah ×33\nAlhamdulillah ×33\nAllahu Akbar ×33\nLa ilaha illallahu wahdahu la sharika lah, lahul-mulku wa lahul-hamdu wa huwa \'ala kulli shay\'in qadir.'**
  String get duaAfterPrayerDhikrTransliteration;

  /// Meaning and sequence of recommended remembrance after prayer
  ///
  /// In en, this message translates to:
  /// **'Glory is to Allah ×33. All praise is for Allah ×33. Allah is the Greatest ×33. Then complete one hundred with: There is no deity except Allah alone, without partner. His is the dominion and His is all praise, and He has power over all things.'**
  String get duaAfterPrayerDhikrMeaning;

  /// Hadith source for recommended remembrance after prayer
  ///
  /// In en, this message translates to:
  /// **'Muslim, Masajid, 146'**
  String get duaAfterPrayerDhikrSource;

  /// Menu item opening the user's personal worship records
  ///
  /// In en, this message translates to:
  /// **'Worship Records'**
  String get menuWorshipRecords;

  /// Title of the Ramadan hub
  ///
  /// In en, this message translates to:
  /// **'Ramadan'**
  String get ramadanTitle;

  /// Short introduction shown in the Ramadan hub
  ///
  /// In en, this message translates to:
  /// **'A simple view of fasting times based on your current prayer location and calculation settings.'**
  String get ramadanIntro;

  /// Section title for today's imsak and iftar times
  ///
  /// In en, this message translates to:
  /// **'Today\'s Fasting Times'**
  String get ramadanTodayTimes;

  /// Label for the beginning of the daily fasting period
  ///
  /// In en, this message translates to:
  /// **'Imsak'**
  String get ramadanImsak;

  /// Label for the daily iftar time
  ///
  /// In en, this message translates to:
  /// **'Iftar'**
  String get ramadanIftar;

  /// Countdown label shown before imsak
  ///
  /// In en, this message translates to:
  /// **'Until Imsak'**
  String get ramadanUntilImsak;

  /// Countdown label shown during the fasting period
  ///
  /// In en, this message translates to:
  /// **'Until Iftar'**
  String get ramadanUntilIftar;

  /// Countdown label shown after today's iftar
  ///
  /// In en, this message translates to:
  /// **'Until Tomorrow\'s Imsak'**
  String get ramadanUntilTomorrowImsak;

  /// Status shown after the daily iftar time has begun
  ///
  /// In en, this message translates to:
  /// **'Iftar time has begun'**
  String get ramadanIftarEntered;

  /// Label for today's iftar time after iftar
  ///
  /// In en, this message translates to:
  /// **'Today\'s Iftar'**
  String get ramadanTodayIftar;

  /// Label for the next day's imsak time
  ///
  /// In en, this message translates to:
  /// **'Tomorrow\'s Imsak'**
  String get ramadanTomorrowImsak;

  /// Explains that Ramadan times reuse the user's prayer calculation settings
  ///
  /// In en, this message translates to:
  /// **'Imsak and iftar times follow the prayer location and calculation method currently selected in IslamFull.'**
  String get ramadanTimesNote;

  /// Button opening the main prayer times screen from Ramadan hub
  ///
  /// In en, this message translates to:
  /// **'View Prayer Times'**
  String get ramadanViewPrayerTimes;

  /// Title displayed in the Ramadan hub outside Ramadan
  ///
  /// In en, this message translates to:
  /// **'Ramadan is not currently in progress'**
  String get ramadanOutsideTitle;

  /// Message displayed in the Ramadan hub outside Ramadan
  ///
  /// In en, this message translates to:
  /// **'The current Hijri date in your prayer schedule is outside Ramadan. You can still return to this page whenever you need it.'**
  String get ramadanOutsideDesc;

  /// Title displayed when Ramadan timing data cannot be resolved
  ///
  /// In en, this message translates to:
  /// **'Fasting times are not available yet'**
  String get ramadanUnavailableTitle;

  /// Message displayed when Ramadan timing data cannot be resolved
  ///
  /// In en, this message translates to:
  /// **'Prayer or Hijri date information is not available yet. Refresh the prayer times and try again.'**
  String get ramadanUnavailableDesc;

  /// Error message shown when the daily Quran verse content cannot be loaded on Home
  ///
  /// In en, this message translates to:
  /// **'The daily verse could not be loaded.'**
  String get homeDailyVerseLoadFailed;

  /// Title of the educational Ramadan guide screen
  ///
  /// In en, this message translates to:
  /// **'Ramadan Guide'**
  String get ramadanGuideTitle;

  /// Short description for links to the Ramadan guide
  ///
  /// In en, this message translates to:
  /// **'Learn the essentials of fasting, sahur, iftar, Tarawih, fitra, Laylat al-Qadr and Eid.'**
  String get ramadanGuideMenuDesc;

  /// Introduction to the Ramadan educational guide
  ///
  /// In en, this message translates to:
  /// **'A concise reference for common Ramadan practices. Open a topic when you need it; the guide is for learning and reference, not for measuring worship.'**
  String get ramadanGuideIntro;

  /// Ramadan guide topic about the basic meaning of fasting
  ///
  /// In en, this message translates to:
  /// **'Fasting in Ramadan'**
  String get ramadanGuideFastingTitle;

  /// Basic educational explanation of Ramadan fasting
  ///
  /// In en, this message translates to:
  /// **'Fasting in Ramadan is obligatory for Muslims who meet the conditions of religious responsibility. The daily fast begins at imsak (true dawn) and continues until sunset. During this period, the fasting person abstains from eating, drinking and sexual relations with the intention of worship. Intention is a condition of the fast. Details concerning the timing of intention and valid exemptions can differ according to circumstances and schools of law.'**
  String get ramadanGuideFastingDesc;

  /// Source label for basic Ramadan fasting information
  ///
  /// In en, this message translates to:
  /// **'Source: Din İşleri Yüksek Kurulu — Orucun Mahiyeti, Farzları, Sünnetleri ve Adabı.'**
  String get ramadanGuideFastingSource;

  /// Ramadan guide topic about sahur and iftar
  ///
  /// In en, this message translates to:
  /// **'Sahur and Iftar'**
  String get ramadanGuideSahurIftarTitle;

  /// Educational information about sahur and iftar
  ///
  /// In en, this message translates to:
  /// **'Sahur is the meal eaten before imsak. The Prophet encouraged Muslims to eat sahur, and delaying it without entering a doubtful time is regarded as recommended practice. Once sunset and the iftar time have certainly begun, unnecessarily delaying the breaking of the fast is not recommended. Iftar does not require a particular food; commonly mentioned foods such as dates or water are recommendations rather than conditions.'**
  String get ramadanGuideSahurIftarDesc;

  /// Source label for sahur and iftar information
  ///
  /// In en, this message translates to:
  /// **'Source: Din İşleri Yüksek Kurulu — Sahur Yemeğinin Dindeki Önemi; Diyanet Oruç İlmihali.'**
  String get ramadanGuideSahurIftarSource;

  /// Ramadan guide topic about actions that may break the fast
  ///
  /// In en, this message translates to:
  /// **'What Breaks the Fast?'**
  String get ramadanGuideBreaksFastTitle;

  /// Carefully scoped overview of actions that break or do not break fasting
  ///
  /// In en, this message translates to:
  /// **'Intentionally eating, drinking or having sexual relations during the fasting period breaks the fast. Eating or drinking because one genuinely forgot that one was fasting does not break it; once remembered, the person stops and continues the fast. Medical treatments, medicines, injections, dental procedures and accidental swallowing can involve more detailed rulings. Do not rely on a short general list for an individual medical or legal case.'**
  String get ramadanGuideBreaksFastDesc;

  /// Source label for fasting validity information
  ///
  /// In en, this message translates to:
  /// **'Source: Din İşleri Yüksek Kurulu — Orucu Bozan ve Bozmayan Haller.'**
  String get ramadanGuideBreaksFastSource;

  /// Ramadan guide topic about Tarawih prayer
  ///
  /// In en, this message translates to:
  /// **'Tarawih Prayer'**
  String get ramadanGuideTarawihTitle;

  /// Educational explanation of Tarawih prayer
  ///
  /// In en, this message translates to:
  /// **'Tarawih is a voluntary prayer associated with the nights of Ramadan. It is performed after the obligatory Isha prayer and may be prayed until the beginning of Fajr time. In the commonly taught Diyanet framework it is regarded as a strongly emphasized Sunnah for both women and men. It may be prayed individually or in congregation.'**
  String get ramadanGuideTarawihDesc;

  /// Source label for Tarawih information
  ///
  /// In en, this message translates to:
  /// **'Source: Din İşleri Yüksek Kurulu — Teravih Namazının Hükmü ve Mahiyeti.'**
  String get ramadanGuideTarawihSource;

  /// Ramadan guide topic explaining fitra and fidya
  ///
  /// In en, this message translates to:
  /// **'Fitra and Fidya'**
  String get ramadanGuideFitraFidyaTitle;

  /// Educational distinction between fitra and fasting fidya
  ///
  /// In en, this message translates to:
  /// **'Fitra (sadaqat al-fitr) is a financial act of worship connected with reaching Eid al-Fitr and helping those in need. Fidya is different: in the fasting context it applies principally when a person cannot fast and also has no realistic ability to make up the missed fasts, such as permanent illness or advanced age. The monetary amount is determined according to current conditions and can change over time, so the current official amount should be checked rather than relying on an old figure.'**
  String get ramadanGuideFitraFidyaDesc;

  /// Source label for fitra and fidya information
  ///
  /// In en, this message translates to:
  /// **'Source: Din İşleri Yüksek Kurulu — Fıtır Sadakası and Oruç Fidyesi guidance.'**
  String get ramadanGuideFitraFidyaSource;

  /// Ramadan guide topic about Laylat al-Qadr
  ///
  /// In en, this message translates to:
  /// **'Laylat al-Qadr'**
  String get ramadanGuideLaylatQadrTitle;

  /// Educational explanation of Laylat al-Qadr without claiming a certain date
  ///
  /// In en, this message translates to:
  /// **'Laylat al-Qadr is a night within Ramadan described in the Quran as better than a thousand months. The Prophet encouraged Muslims to seek it during the last ten nights of Ramadan, especially the odd-numbered nights. The 27th night is widely observed, but the guide does not present it as a date known with absolute certainty. Quran recitation, prayer, remembrance, repentance and supplication are appropriate ways to spend these nights.'**
  String get ramadanGuideLaylatQadrDesc;

  /// Source label for Laylat al-Qadr information
  ///
  /// In en, this message translates to:
  /// **'Source: Quran 97:1–5; Diyanet guidance on Laylat al-Qadr and the last ten nights of Ramadan.'**
  String get ramadanGuideLaylatQadrSource;

  /// Ramadan guide topic about Eid al-Fitr
  ///
  /// In en, this message translates to:
  /// **'Eid al-Fitr'**
  String get ramadanGuideEidTitle;

  /// Educational explanation of Eid al-Fitr
  ///
  /// In en, this message translates to:
  /// **'Eid al-Fitr follows the completion of Ramadan. Eid prayer is performed in congregation; detailed legal classifications and some practices differ between schools of law. Fitra may be given before Eid and giving it before the Eid prayer is recommended so that those in need can share in the occasion.'**
  String get ramadanGuideEidDesc;

  /// Source label for Eid al-Fitr information
  ///
  /// In en, this message translates to:
  /// **'Source: Din İşleri Yüksek Kurulu — Fıtır Sadakası and guidance on congregational Eid prayer.'**
  String get ramadanGuideEidSource;

  /// Heading for the Ramadan guide caution note
  ///
  /// In en, this message translates to:
  /// **'When personal guidance is needed'**
  String get ramadanGuideImportantNoteTitle;

  /// Caution note for health, personal circumstances and school-specific rulings
  ///
  /// In en, this message translates to:
  /// **'Health conditions, pregnancy, breastfeeding, travel, medicines and medical procedures can require individual assessment. For a personal health decision, consult a qualified healthcare professional; for a detailed religious ruling, consult a reliable religious authority. Differences between schools of law may also affect some details.'**
  String get ramadanGuideImportantNote;

  /// General source and scope note for Ramadan guidance
  ///
  /// In en, this message translates to:
  /// **'Primary religious reference: Presidency of Religious Affairs (Diyanet) and the High Board of Religious Affairs. This screen is a concise learning guide and does not replace an individual fatwa.'**
  String get ramadanGuideSourceNote;

  /// Title of the Qurban hub
  ///
  /// In en, this message translates to:
  /// **'Qurban'**
  String get qurbanTitle;

  /// Introduction shown in the Qurban hub
  ///
  /// In en, this message translates to:
  /// **'Learn the essential guidance for the udhiyah offered during Eid al-Adha, including eligibility, animals, shares, timing, proxy arrangements and distribution.'**
  String get qurbanIntro;

  /// Clarifies the scope of the Qurban hub
  ///
  /// In en, this message translates to:
  /// **'This section focuses on udhiyah offered during Eid al-Adha. Hajj-related hady, vows and other types of sacrifice have separate rulings.'**
  String get qurbanScopeNote;

  /// Title of the Qurban religious guide
  ///
  /// In en, this message translates to:
  /// **'Qurban Guide'**
  String get qurbanGuideTitle;

  /// Short description for Qurban guide navigation
  ///
  /// In en, this message translates to:
  /// **'Learn the essentials of udhiyah, eligible animals, shares, timing and proxy sacrifice.'**
  String get qurbanGuideMenuDesc;

  /// Introduction to the Qurban guide
  ///
  /// In en, this message translates to:
  /// **'A concise guide to the shared fundamentals of udhiyah during Eid al-Adha. Detailed rulings can differ between schools of law and personal circumstances.'**
  String get qurbanGuideIntro;

  /// Heading above the Qurban guide topics
  ///
  /// In en, this message translates to:
  /// **'Qurban Topics'**
  String get qurbanGuideTopicsTitle;

  /// Title of the meaning and purpose topic
  ///
  /// In en, this message translates to:
  /// **'Meaning and Purpose'**
  String get qurbanGuideMeaningTitle;

  /// Explanation of the meaning of udhiyah
  ///
  /// In en, this message translates to:
  /// **'Udhiyah is the sacrifice of an eligible animal during the specified days of Eid al-Adha as an act of worship seeking closeness to Allah. Its purpose is worship, gratitude and sharing rather than merely obtaining meat.'**
  String get qurbanGuideMeaningDesc;

  /// Title of the Qurban responsibility topic
  ///
  /// In en, this message translates to:
  /// **'Who Is Responsible?'**
  String get qurbanGuideResponsibilityTitle;

  /// High-level explanation of who may be responsible for udhiyah
  ///
  /// In en, this message translates to:
  /// **'The legal ruling differs among schools of law. In the Hanafi school, an adult, sane and resident Muslim who owns nisab beyond basic needs and debts is responsible for udhiyah. Most other jurists regard it as an emphasized Sunnah for those who are able to offer it.'**
  String get qurbanGuideResponsibilityDesc;

  /// Title of the eligible Qurban animals topic
  ///
  /// In en, this message translates to:
  /// **'Eligible Animals and Ages'**
  String get qurbanGuideAnimalsTitle;

  /// Explanation of eligible animals, age limits and health requirements
  ///
  /// In en, this message translates to:
  /// **'Udhiyah may be offered from sheep, goats, cattle, buffalo and camels. Based on lunar years, camels must normally be at least five years old, cattle and buffalo two, and sheep and goats one. A sheep that has completed six months may be eligible if it is as developed as a one-year-old sheep. The animal must also be healthy and free from defects that prevent its use for udhiyah.'**
  String get qurbanGuideAnimalsDesc;

  /// Title of the Qurban shares topic
  ///
  /// In en, this message translates to:
  /// **'Shares and Joint Qurban'**
  String get qurbanGuideSharesTitle;

  /// Explanation of individual and shared Qurban
  ///
  /// In en, this message translates to:
  /// **'A sheep or goat is offered for one person. Cattle, buffalo and camels may be shared by up to seven people, provided that each person\'s share is at least one seventh. The participants must join with an intention of worship.'**
  String get qurbanGuideSharesDesc;

  /// Title of the Qurban timing topic
  ///
  /// In en, this message translates to:
  /// **'Time of Sacrifice'**
  String get qurbanGuideTimeTitle;

  /// Explanation of the period in which udhiyah is offered
  ///
  /// In en, this message translates to:
  /// **'In the common Hanafi guidance used by the Presidency of Religious Affairs, the time for udhiyah begins after the Eid prayer on the first day and continues until sunset on the third day. In the Shafii school it may continue until sunset on the fourth day.'**
  String get qurbanGuideTimeDesc;

  /// Title of the proxy Qurban topic
  ///
  /// In en, this message translates to:
  /// **'Proxy and Donations'**
  String get qurbanGuideProxyTitle;

  /// Explanation of proxy sacrifice and the distinction from ordinary donations
  ///
  /// In en, this message translates to:
  /// **'A person may appoint another person or an organization to purchase, sacrifice and distribute the animal on their behalf when the required proxy is given. Donating money without an eligible animal actually being sacrificed does not itself fulfill the udhiyah.'**
  String get qurbanGuideProxyDesc;

  /// Title of the Qurban meat distribution topic
  ///
  /// In en, this message translates to:
  /// **'Meat and Distribution'**
  String get qurbanGuideMeatTitle;

  /// General guidance for distributing Qurban meat
  ///
  /// In en, this message translates to:
  /// **'Sharing the meat between one\'s household, relatives or neighbors and people in need is recommended. Detailed distribution rules differ between schools of law. Meat, skin or other parts of the animal should not be used as payment for the slaughtering service.'**
  String get qurbanGuideMeatDesc;

  /// Title of the common Qurban misconceptions topic
  ///
  /// In en, this message translates to:
  /// **'Common Misconceptions'**
  String get qurbanGuideMisconceptionsTitle;

  /// Clarifies several common misconceptions about Qurban
  ///
  /// In en, this message translates to:
  /// **'Being unmarried does not prevent an eligible person from offering udhiyah. Shares in a large animal do not have to total an odd number such as three, five or seven. When an animal\'s age is reliably known, changing its front teeth is not an additional requirement.'**
  String get qurbanGuideMisconceptionsDesc;

  /// Madhhab and circumstance disclaimer for the Qurban guide
  ///
  /// In en, this message translates to:
  /// **'This guide provides shared fundamentals and brief orientation. Detailed rulings can vary by school of law, type of sacrifice and individual circumstances.'**
  String get qurbanGuideSchoolNote;

  /// Source note for Qurban religious guidance
  ///
  /// In en, this message translates to:
  /// **'Religious guidance is based primarily on information published by the Presidency of Religious Affairs and the High Board of Religious Affairs.'**
  String get qurbanGuideSourceNote;

  /// Title shown during the first eight days of Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'Dhul Hijjah · Day {day}'**
  String qurbanSeasonDhulHijjahDayTitle(int day);

  /// Neutral calendar context shown during the first eight days of Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'The current religious date is within the first eight days of Dhul Hijjah. Arafah is the 9th of Dhul Hijjah and Eid al-Adha begins on the 10th.'**
  String get qurbanSeasonDhulHijjahDesc;

  /// Seasonal title shown on 9 Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'Day of Arafah'**
  String get qurbanSeasonArafahTitle;

  /// Neutral calendar context shown on the Day of Arafah
  ///
  /// In en, this message translates to:
  /// **'Today is 9 Dhul Hijjah. Eid al-Adha begins on 10 Dhul Hijjah.'**
  String get qurbanSeasonArafahDesc;

  /// Seasonal title shown during the four days of Eid al-Adha
  ///
  /// In en, this message translates to:
  /// **'Eid al-Adha · Day {day}'**
  String qurbanSeasonEidDayTitle(int day);

  /// Neutral calendar context shown during Eid al-Adha
  ///
  /// In en, this message translates to:
  /// **'The current religious date is within 10–13 Dhul Hijjah, the days of Eid al-Adha.'**
  String get qurbanSeasonEidDesc;

  /// Heading for Qurban and Eid guidance links
  ///
  /// In en, this message translates to:
  /// **'Qurban & Eid Guidance'**
  String get qurbanGuidesTitle;

  /// Title of the Dhul Hijjah and Eid al-Adha guide
  ///
  /// In en, this message translates to:
  /// **'Dhul Hijjah & Eid al-Adha Guide'**
  String get qurbanEidGuideTitle;

  /// Navigation description for the Dhul Hijjah and Eid guide
  ///
  /// In en, this message translates to:
  /// **'Learn about the first days of Dhul Hijjah, Arafah, Eid prayer and the Takbirs of Tashriq.'**
  String get qurbanEidGuideMenuDesc;

  /// Introduction to the Dhul Hijjah and Eid guide
  ///
  /// In en, this message translates to:
  /// **'A concise guide to the days surrounding Eid al-Adha. Worship details that differ between schools of law are identified rather than presented as a single universal practice.'**
  String get qurbanEidGuideIntro;

  /// Heading above Dhul Hijjah and Eid topics
  ///
  /// In en, this message translates to:
  /// **'Dhul Hijjah & Eid'**
  String get qurbanEidGuideTopicsTitle;

  /// Title for guidance about the opening days of Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'The First Days of Dhul Hijjah'**
  String get qurbanEidFirstDaysTitle;

  /// Guidance about worship and fasting during the first days of Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'The first ten days of Dhul Hijjah are regarded as especially virtuous for righteous deeds. Fasting during the first nine days is considered recommended; a person may fast all of them or some of them. The 10th of Dhul Hijjah is the first day of Eid al-Adha and is not a fasting day.'**
  String get qurbanEidFirstDaysDesc;

  /// Title for the Day of Arafah guidance
  ///
  /// In en, this message translates to:
  /// **'Day of Arafah'**
  String get qurbanEidArafahTitle;

  /// Guidance about fasting on the Day of Arafah
  ///
  /// In en, this message translates to:
  /// **'Arafah is the 9th of Dhul Hijjah. Fasting on this day is especially encouraged for those who are not performing Hajj. For pilgrims standing at Arafat, not fasting is regarded as more appropriate so that the rites of Hajj can be performed with strength.'**
  String get qurbanEidArafahDesc;

  /// Title for the days of Eid al-Adha
  ///
  /// In en, this message translates to:
  /// **'Days of Eid al-Adha'**
  String get qurbanEidDaysTitle;

  /// General guidance for the days of Eid al-Adha
  ///
  /// In en, this message translates to:
  /// **'Eid al-Adha covers 10–13 Dhul Hijjah. These are days of worship, remembrance, family ties and sharing. Fasting is not observed during the days of Eid al-Adha.'**
  String get qurbanEidDaysDesc;

  /// Title for Eid prayer guidance
  ///
  /// In en, this message translates to:
  /// **'Eid Prayer'**
  String get qurbanEidPrayerTitle;

  /// High-level explanation of Eid prayer and school differences
  ///
  /// In en, this message translates to:
  /// **'Eid prayer consists of two rakahs and is performed without adhan or iqamah; the Eid sermon follows the prayer. In the Hanafi school it is wajib for those who meet its conditions and is performed in congregation. The common Hanafi method includes three additional takbirs in each rakah. Other schools differ in the ruling, number and placement of the additional takbirs; for example, the Shafii school regards the prayer as an emphasized Sunnah.'**
  String get qurbanEidPrayerDesc;

  /// Title for guidance about the Takbirs of Tashriq
  ///
  /// In en, this message translates to:
  /// **'Takbirs of Tashriq'**
  String get qurbanEidTashriqTitle;

  /// Explanation of the timing and school differences for the Takbirs of Tashriq
  ///
  /// In en, this message translates to:
  /// **'According to the preferred Hanafi view, the Takbir of Tashriq is recited once after each obligatory prayer from Fajr on the Day of Arafah through Asr on the fourth day of Eid, inclusive: 23 obligatory prayer times. This applies to men and women. In the Shafii school the practice is regarded as Sunnah.'**
  String get qurbanEidTashriqDesc;

  /// Heading above the transliteration of the Takbir of Tashriq
  ///
  /// In en, this message translates to:
  /// **'Takbir of Tashriq'**
  String get qurbanEidTashriqTextTitle;

  /// Transliteration of the Takbir of Tashriq
  ///
  /// In en, this message translates to:
  /// **'Allahu akbar, Allahu akbar. La ilaha illallahu wallahu akbar. Allahu akbar wa lillahil hamd.'**
  String get qurbanEidTashriqText;

  /// School-of-law disclaimer for the Dhul Hijjah and Eid guide
  ///
  /// In en, this message translates to:
  /// **'This guide gives a concise orientation. Eid prayer, additional takbirs and related rulings have differences between schools of law. Follow the practice of your congregation or seek qualified religious guidance when detailed application matters.'**
  String get qurbanEidSchoolNote;

  /// Introduction to the Hajj and Umrah hub
  ///
  /// In en, this message translates to:
  /// **'Learn the shared foundations of Hajj and the basic sequence of Umrah. Detailed rulings can differ by school of law, type of Hajj and individual circumstances.'**
  String get hajjHubIntro;

  /// Heading above Hajj and Umrah guides
  ///
  /// In en, this message translates to:
  /// **'Hajj & Umrah Guidance'**
  String get hajjLearnTitle;

  /// Heading for official Diyanet Hajj and Umrah information
  ///
  /// In en, this message translates to:
  /// **'Official Information'**
  String get hajjOfficialInfoTitle;

  /// Error shown when the external Diyanet Hajj and Umrah page cannot be opened
  ///
  /// In en, this message translates to:
  /// **'The official Hajj and Umrah page could not be opened.'**
  String get hajjOfficialLinkError;

  /// Title of the Hajj fundamentals guide
  ///
  /// In en, this message translates to:
  /// **'Hajj Fundamentals'**
  String get hajjFundamentalsTitle;

  /// Navigation description for the Hajj fundamentals guide
  ///
  /// In en, this message translates to:
  /// **'Learn the essential concepts of ihram, miqat, tawaf, sa\'y, Arafat, Muzdalifah and Mina.'**
  String get hajjFundamentalsMenuDesc;

  /// Introduction to the Hajj fundamentals guide
  ///
  /// In en, this message translates to:
  /// **'This guide introduces the main places and acts encountered during Hajj. It is an orientation guide rather than a personalized ruling or a complete day-by-day Hajj program.'**
  String get hajjFundamentalsIntro;

  /// Heading above Hajj fundamentals topics
  ///
  /// In en, this message translates to:
  /// **'Essential Concepts'**
  String get hajjFundamentalsTopicsTitle;

  /// Title of the Hajj meaning and obligation topic
  ///
  /// In en, this message translates to:
  /// **'Meaning and Obligation of Hajj'**
  String get hajjFundamentalsMeaningTitle;

  /// High-level explanation of Hajj and its obligation
  ///
  /// In en, this message translates to:
  /// **'Hajj is one of the five pillars of Islam and is required once in a lifetime from a Muslim who meets the religious conditions of ability. Its rites are performed in and around Makkah during the prescribed Hajj period.'**
  String get hajjFundamentalsMeaningDesc;

  /// Title of the ihram and miqat topic
  ///
  /// In en, this message translates to:
  /// **'Ihram and Miqat'**
  String get hajjFundamentalsIhramTitle;

  /// High-level explanation of ihram and miqat with school differences
  ///
  /// In en, this message translates to:
  /// **'Ihram is the state in which a person enters Hajj or Umrah by intention. Those travelling for Hajj or Umrah from outside the miqat boundaries enter ihram before crossing the relevant miqat. In Hanafi teaching, intention and talbiyah together form ihram; other schools differ in the legal status of the talbiyah.'**
  String get hajjFundamentalsIhramDesc;

  /// Title of the tawaf topic
  ///
  /// In en, this message translates to:
  /// **'Tawaf'**
  String get hajjFundamentalsTawafTitle;

  /// High-level explanation of tawaf in Hajj
  ///
  /// In en, this message translates to:
  /// **'Tawaf consists of seven circuits around the Ka\'bah, beginning from the line of the Black Stone with the Ka\'bah kept to the left. Hajj contains different types of tawaf; the visitation or ifadah tawaf is a pillar of Hajj.'**
  String get hajjFundamentalsTawafDesc;

  /// Title of the sa'y topic
  ///
  /// In en, this message translates to:
  /// **'Sa\'y'**
  String get hajjFundamentalsSayTitle;

  /// High-level explanation of sa'y
  ///
  /// In en, this message translates to:
  /// **'Sa\'y is performed between Safa and Marwah in seven traversals, beginning at Safa and ending at Marwah. Its detailed legal classification and some conditions differ between schools of law.'**
  String get hajjFundamentalsSayDesc;

  /// Title of the Arafat topic
  ///
  /// In en, this message translates to:
  /// **'Arafat'**
  String get hajjFundamentalsArafatTitle;

  /// Explanation of the importance of the standing at Arafat
  ///
  /// In en, this message translates to:
  /// **'Standing at Arafat within its valid time is a pillar of Hajj. Missing the valid Arafat standing means that the Hajj cannot be completed for that year.'**
  String get hajjFundamentalsArafatDesc;

  /// Title of the Muzdalifah topic
  ///
  /// In en, this message translates to:
  /// **'Muzdalifah'**
  String get hajjFundamentalsMuzdalifahTitle;

  /// High-level explanation of Muzdalifah while acknowledging school differences
  ///
  /// In en, this message translates to:
  /// **'After Arafat, pilgrims proceed to Muzdalifah as part of the Hajj rites. The legal ruling and precise valid period for the Muzdalifah standing contain differences between schools of law, especially regarding the minimum time required.'**
  String get hajjFundamentalsMuzdalifahDesc;

  /// Title of the Mina and Jamarat topic
  ///
  /// In en, this message translates to:
  /// **'Mina and the Jamarat'**
  String get hajjFundamentalsMinaTitle;

  /// High-level explanation of Mina and the Jamarat
  ///
  /// In en, this message translates to:
  /// **'Mina is central to several rites of the Hajj days, including the stoning of the Jamarat. The timing, order and detailed rulings of these rites depend on the day, type of Hajj and school of law.'**
  String get hajjFundamentalsMinaDesc;

  /// Title of the Hajj haircut and release from ihram topic
  ///
  /// In en, this message translates to:
  /// **'Haircut and Leaving Ihram'**
  String get hajjFundamentalsReleaseTitle;

  /// High-level explanation of haircut and release from ihram
  ///
  /// In en, this message translates to:
  /// **'At the appropriate stage of Hajj, shaving or shortening the hair forms part of leaving the restrictions of ihram. The exact sequence with sacrifice, stoning and tawaf, and the legal consequences of changing that sequence, differ in detail between schools of law.'**
  String get hajjFundamentalsReleaseDesc;

  /// Scope and school-of-law disclaimer for Hajj fundamentals
  ///
  /// In en, this message translates to:
  /// **'This screen introduces shared Hajj concepts. The exact sequence and legal details vary according to the type of Hajj, school of law and personal circumstances. A day-by-day guide and the types of Hajj are handled separately.'**
  String get hajjFundamentalsSchoolNote;

  /// Source note shared by Hajj and Umrah guides
  ///
  /// In en, this message translates to:
  /// **'Religious guidance is based primarily on information published by the Presidency of Religious Affairs and the High Board of Religious Affairs.'**
  String get hajjUmrahSourceNote;

  /// Title of the Umrah guide
  ///
  /// In en, this message translates to:
  /// **'Umrah Guide'**
  String get umrahGuideTitle;

  /// Navigation description for the Umrah guide
  ///
  /// In en, this message translates to:
  /// **'Learn the basic sequence of ihram, tawaf, sa\'y and leaving ihram.'**
  String get umrahGuideMenuDesc;

  /// Introduction to the Umrah guide
  ///
  /// In en, this message translates to:
  /// **'Umrah is performed through a concise sequence centered on ihram, tawaf, sa\'y and leaving ihram. This guide explains that shared basic flow without treating school-specific details as universal.'**
  String get umrahGuideIntro;

  /// Heading above the Umrah steps
  ///
  /// In en, this message translates to:
  /// **'Basic Umrah Sequence'**
  String get umrahGuideStepsTitle;

  /// Title of the first Umrah step
  ///
  /// In en, this message translates to:
  /// **'1. Enter Ihram'**
  String get umrahGuideStep1Title;

  /// Description of entering ihram for Umrah
  ///
  /// In en, this message translates to:
  /// **'Enter ihram for Umrah before crossing the relevant miqat. Ihram is a state of worship entered by intention, not merely the wearing of ihram clothing. Details concerning talbiyah and some ihram rules differ between schools of law.'**
  String get umrahGuideStep1Desc;

  /// Title of the second Umrah step
  ///
  /// In en, this message translates to:
  /// **'2. Perform Tawaf'**
  String get umrahGuideStep2Title;

  /// Description of Umrah tawaf
  ///
  /// In en, this message translates to:
  /// **'Perform the Umrah tawaf around the Ka\'bah in seven circuits. Tawaf is an essential part of Umrah according to all schools of law.'**
  String get umrahGuideStep2Desc;

  /// Title of the third Umrah step
  ///
  /// In en, this message translates to:
  /// **'3. Perform Sa\'y'**
  String get umrahGuideStep3Title;

  /// Description of Umrah sa'y
  ///
  /// In en, this message translates to:
  /// **'Perform seven traversals between Safa and Marwah: four journeys from Safa to Marwah and three from Marwah to Safa, finishing at Marwah. The detailed legal classification of sa\'y differs between schools of law.'**
  String get umrahGuideStep3Desc;

  /// Title of the fourth Umrah step
  ///
  /// In en, this message translates to:
  /// **'4. Cut the Hair and Leave Ihram'**
  String get umrahGuideStep4Title;

  /// Description of leaving ihram after Umrah
  ///
  /// In en, this message translates to:
  /// **'After completing the Umrah rites, the hair is shaved or shortened as applicable and the person leaves the state of ihram. The amount and detailed rules differ according to circumstances and school of law.'**
  String get umrahGuideStep4Desc;

  /// Scope and religious-guidance disclaimer for the Umrah guide
  ///
  /// In en, this message translates to:
  /// **'This is a basic learning sequence, not an individual fatwa. Questions involving missed rites, illness, menstruation, miqat mistakes, penalties or other exceptional circumstances require more specific guidance.'**
  String get umrahGuideSchoolNote;

  /// Title of the Hajj types guide
  ///
  /// In en, this message translates to:
  /// **'Types of Hajj'**
  String get hajjTypesTitle;

  /// Navigation description for the Hajj types guide
  ///
  /// In en, this message translates to:
  /// **'Compare Ifrad, Tamattu and Qiran and understand their basic differences.'**
  String get hajjTypesMenuDesc;

  /// Introduction to the three types of Hajj
  ///
  /// In en, this message translates to:
  /// **'Hajj can be performed as Ifrad, Tamattu or Qiran. The main differences concern whether Umrah is combined with Hajj, whether ihram is exited between them, and whether a thanksgiving sacrifice is required.'**
  String get hajjTypesIntro;

  /// Heading above the three Hajj types
  ///
  /// In en, this message translates to:
  /// **'The Three Types'**
  String get hajjTypesThreeTitle;

  /// Title of the Ifrad Hajj type
  ///
  /// In en, this message translates to:
  /// **'Ifrad'**
  String get hajjTypeIfradTitle;

  /// Explanation of Ifrad Hajj
  ///
  /// In en, this message translates to:
  /// **'Ifrad is Hajj performed without performing Umrah as part of the same Hajj season. The pilgrim enters ihram with the intention of Hajj and remains in ihram through the relevant Hajj rites. A thanksgiving sacrifice is not required merely because the Hajj is Ifrad.'**
  String get hajjTypeIfradDesc;

  /// Title of the Tamattu Hajj type
  ///
  /// In en, this message translates to:
  /// **'Tamattu'**
  String get hajjTypeTamattuTitle;

  /// Explanation of Tamattu Hajj
  ///
  /// In en, this message translates to:
  /// **'In Tamattu, the pilgrim first enters ihram for Umrah during the Hajj season, completes Umrah and leaves ihram. Before Arafat, the pilgrim enters ihram again for Hajj. A thanksgiving sacrifice is required for Tamattu according to the applicable rules.'**
  String get hajjTypeTamattuDesc;

  /// Title of the Qiran Hajj type
  ///
  /// In en, this message translates to:
  /// **'Qiran'**
  String get hajjTypeQiranTitle;

  /// Explanation of Qiran Hajj
  ///
  /// In en, this message translates to:
  /// **'In Qiran, Hajj and Umrah are intended together and performed within one continuous state of ihram. After completing the Umrah rites, the pilgrim does not leave ihram before continuing with Hajj. A thanksgiving sacrifice is required for Qiran according to the applicable rules.'**
  String get hajjTypeQiranDesc;

  /// Disclaimer for the Hajj types guide
  ///
  /// In en, this message translates to:
  /// **'The three types share the central rites of Hajj but differ in intention, ihram and the relationship between Hajj and Umrah. Changing from one type to another and exceptional situations have detailed school-specific rulings; follow qualified guidance for your actual Hajj.'**
  String get hajjTypesNote;

  /// Title of the day-by-day Hajj guide
  ///
  /// In en, this message translates to:
  /// **'Hajj Days'**
  String get hajjDaysTitle;

  /// Navigation description for the Hajj days guide
  ///
  /// In en, this message translates to:
  /// **'Follow a concise overview of the main rites from 8 through 13 Dhul Hijjah.'**
  String get hajjDaysMenuDesc;

  /// Introduction to the day-by-day Hajj guide
  ///
  /// In en, this message translates to:
  /// **'This screen gives a learning overview of the main Hajj days. It is not a live itinerary: exact movement times, concessions and the order of some rites can differ by school of law, Hajj type, health, crowd conditions and official organization instructions.'**
  String get hajjDaysIntro;

  /// Heading above the day-by-day Hajj sequence
  ///
  /// In en, this message translates to:
  /// **'Main Hajj Flow'**
  String get hajjDaysFlowTitle;

  /// Title for 8 Dhul Hijjah in the Hajj guide
  ///
  /// In en, this message translates to:
  /// **'8 Dhul Hijjah · Tarwiyah'**
  String get hajjDay8Title;

  /// Learning summary for 8 Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'Those performing Tamattu enter ihram again for Hajj on this day or earlier if they have not already done so. In the established Hajj sequence, pilgrims prepare for the days of Hajj and proceed toward Mina before Arafat.'**
  String get hajjDay8Desc;

  /// Title for the Day of Arafah in the Hajj guide
  ///
  /// In en, this message translates to:
  /// **'9 Dhul Hijjah · Arafah'**
  String get hajjDay9Title;

  /// Learning summary for 9 Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'The standing at Arafat is a pillar of Hajj and must occur within its valid period. After Arafat, pilgrims proceed to Muzdalifah, where the Muzdalifah standing forms part of the Hajj rites. Detailed timing rules differ between schools of law.'**
  String get hajjDay9Desc;

  /// Title for 10 Dhul Hijjah in the Hajj guide
  ///
  /// In en, this message translates to:
  /// **'10 Dhul Hijjah · First Day of Eid'**
  String get hajjDay10Title;

  /// Learning summary for 10 Dhul Hijjah with school differences
  ///
  /// In en, this message translates to:
  /// **'The common sequence includes stoning the Aqabah Jamarah, the thanksgiving sacrifice for those performing Tamattu or Qiran, shaving or shortening the hair and the visitation tawaf. The legal status of this order differs between schools of law; the current Presidency of Religious Affairs fatwa and practice allow flexibility in the sequence without treating every change of order as requiring a penalty.'**
  String get hajjDay10Desc;

  /// Title for 11 and 12 Dhul Hijjah in the Hajj guide
  ///
  /// In en, this message translates to:
  /// **'11–12 Dhul Hijjah · Days of Tashriq'**
  String get hajjDays11And12Title;

  /// Learning summary for 11 and 12 Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'These are Mina and Jamarat days. The three Jamarat are stoned as part of the Hajj rites. Detailed valid times and concessions can differ, especially in cases involving crowding, illness or inability.'**
  String get hajjDays11And12Desc;

  /// Title for 13 Dhul Hijjah in the Hajj guide
  ///
  /// In en, this message translates to:
  /// **'13 Dhul Hijjah · Final Tashriq Day'**
  String get hajjDay13Title;

  /// Learning summary for 13 Dhul Hijjah
  ///
  /// In en, this message translates to:
  /// **'Some pilgrims will have completed their Mina duties earlier, while those remaining in Mina can have further Jamarat duties on the fourth day of Eid. The point at which this duty applies differs between schools of law, so this screen does not make an automatic personal ruling.'**
  String get hajjDay13Desc;

  /// Disclaimer for the day-by-day Hajj guide
  ///
  /// In en, this message translates to:
  /// **'Treat this as an educational map, not as a substitute for your group leader, current official Hajj instructions or qualified religious guidance. In particular, timing, crowd-management concessions and penalties require situation-specific assessment.'**
  String get hajjDaysNote;

  /// Title of the Ihram rules guide
  ///
  /// In en, this message translates to:
  /// **'Ihram Rules'**
  String get ihramRulesTitle;

  /// Navigation description for the Ihram rules guide
  ///
  /// In en, this message translates to:
  /// **'Learn what Ihram means and the main restrictions observed during Ihram.'**
  String get ihramRulesMenuDesc;

  /// Introduction to the Ihram rules guide
  ///
  /// In en, this message translates to:
  /// **'Ihram is a state of worship entered for Hajj or Umrah, not simply a set of clothes. While in Ihram, some actions that are normally permitted become restricted. The consequences of a violation can differ according to the action, circumstances and school of law.'**
  String get ihramRulesIntro;

  /// Heading above Ihram rules topics
  ///
  /// In en, this message translates to:
  /// **'While in Ihram'**
  String get ihramRulesTopicsTitle;

  /// Title explaining the meaning of Ihram
  ///
  /// In en, this message translates to:
  /// **'Ihram Is a State of Worship'**
  String get ihramRulesMeaningTitle;

  /// Explanation that Ihram is a religious state
  ///
  /// In en, this message translates to:
  /// **'Ihram begins through the religious intention for Hajj or Umrah. In Hanafi teaching, intention and talbiyah together are integral to entering Ihram; other schools differ regarding the legal status of the talbiyah. Wearing Ihram clothing alone does not by itself explain the whole religious state.'**
  String get ihramRulesMeaningDesc;

  /// Title for clothing rules during Ihram
  ///
  /// In en, this message translates to:
  /// **'Clothing'**
  String get ihramRulesClothingTitle;

  /// General explanation of clothing rules during Ihram
  ///
  /// In en, this message translates to:
  /// **'Clothing restrictions differ between men and women. Men in Ihram leave ordinary fitted clothing and use the customary izar and rida coverings. Women do not have a special two-piece Ihram garment and continue to observe their normal modest clothing requirements. Detailed cases involving coverings, medical supports or exceptional needs should be assessed separately.'**
  String get ihramRulesClothingDesc;

  /// Title for hair and nail restrictions during Ihram
  ///
  /// In en, this message translates to:
  /// **'Hair and Nails'**
  String get ihramRulesHairNailsTitle;

  /// General explanation of hair and nail restrictions
  ///
  /// In en, this message translates to:
  /// **'Deliberately cutting or removing hair and cutting the nails are among the actions restricted during Ihram. Accidental breakage, medical necessity and the amount involved can affect the ruling, so this app does not calculate a penalty automatically.'**
  String get ihramRulesHairNailsDesc;

  /// Title for fragrance restrictions during Ihram
  ///
  /// In en, this message translates to:
  /// **'Fragrance and Grooming'**
  String get ihramRulesFragranceTitle;

  /// General explanation of fragrance and grooming restrictions
  ///
  /// In en, this message translates to:
  /// **'Using fragrance for the purpose of perfuming oneself is restricted during Ihram. Grooming products applied for adornment can also involve Ihram rulings. Medicines, ointments and treatments used for genuine medical purposes are assessed differently.'**
  String get ihramRulesFragranceDesc;

  /// Title for cleanliness during Ihram
  ///
  /// In en, this message translates to:
  /// **'Bathing and Cleanliness'**
  String get ihramRulesCleanlinessTitle;

  /// Explanation that bathing is permitted during Ihram
  ///
  /// In en, this message translates to:
  /// **'Being in Ihram does not prevent bathing or performing ghusl. Unscented cleaning products are a simple precaution. The Presidency of Religious Affairs also distinguishes ordinary cleaning from deliberately applying fragrance.'**
  String get ihramRulesCleanlinessDesc;

  /// Title for marital intimacy restrictions during Ihram
  ///
  /// In en, this message translates to:
  /// **'Marital Intimacy'**
  String get ihramRulesIntimacyTitle;

  /// General explanation of marital intimacy restrictions during Ihram
  ///
  /// In en, this message translates to:
  /// **'Sexual intercourse is among the serious restrictions associated with Ihram. During Hajj, some related restrictions can continue beyond the first release from Ihram until the required visitation tawaf is performed. Questions involving an actual incident require individual religious guidance.'**
  String get ihramRulesIntimacyDesc;

  /// Warning against automatically calculating penalties for Ihram violations
  ///
  /// In en, this message translates to:
  /// **'Do not use this screen to determine your own penalty. The result of an Ihram violation can depend on the act, amount, duration, intention or forgetfulness, necessity, type of Hajj and school of law.'**
  String get ihramRulesPenaltyNote;

  /// Title of the common Hajj and Umrah situations guide
  ///
  /// In en, this message translates to:
  /// **'Common Hajj & Umrah Situations'**
  String get hajjSpecialCasesTitle;

  /// Navigation description for the common situations guide
  ///
  /// In en, this message translates to:
  /// **'Review common mistakes and situations that require more specific guidance.'**
  String get hajjSpecialCasesMenuDesc;

  /// Introduction to common Hajj and Umrah situations
  ///
  /// In en, this message translates to:
  /// **'Some Hajj and Umrah questions cannot be answered safely with a single rule. This guide highlights common situations and explains when a person should stop relying on a general checklist and seek situation-specific guidance.'**
  String get hajjSpecialCasesIntro;

  /// Heading above common Hajj and Umrah situations
  ///
  /// In en, this message translates to:
  /// **'Common Situations'**
  String get hajjSpecialCasesTopicsTitle;

  /// Title for crossing the Miqat without Ihram
  ///
  /// In en, this message translates to:
  /// **'Crossing the Miqat Without Ihram'**
  String get hajjSpecialMiqatTitle;

  /// Guidance for accidentally crossing the Miqat without Ihram
  ///
  /// In en, this message translates to:
  /// **'If a person intending Hajj or Umrah crosses the relevant miqat without entering Ihram, the next step depends on what has happened since then. Returning to a valid miqat before beginning the rites can affect the ruling. Do not guess a penalty from the app; seek guidance before continuing where possible.'**
  String get hajjSpecialMiqatDesc;

  /// Title for menstruation and postpartum situations
  ///
  /// In en, this message translates to:
  /// **'Menstruation or Postpartum Bleeding'**
  String get hajjSpecialMenstruationTitle;

  /// High-level guidance for menstruation or postpartum bleeding during Hajj or Umrah
  ///
  /// In en, this message translates to:
  /// **'Menstruation or postpartum bleeding does not prevent a woman from entering Ihram. Tawaf, however, has separate purity rulings, and the legal consequences differ between schools of law and according to the circumstances. Follow qualified guidance rather than treating the entire Hajj or Umrah as cancelled.'**
  String get hajjSpecialMenstruationDesc;

  /// Title for forgotten or unknown Ihram violations
  ///
  /// In en, this message translates to:
  /// **'A Restriction Was Broken by Mistake'**
  String get hajjSpecialForgottenViolationTitle;

  /// Guidance for accidental or unknown Ihram violations
  ///
  /// In en, this message translates to:
  /// **'Forgetfulness or not knowing the rule does not have one universal consequence. Hanafi, Maliki, Shafii and Hanbali rulings differ, and some schools distinguish between types of restrictions. Record what happened and seek qualified guidance rather than assuming either that nothing is required or that a penalty is definitely due.'**
  String get hajjSpecialForgottenViolationDesc;

  /// Title for illness or medical necessity during Ihram
  ///
  /// In en, this message translates to:
  /// **'Illness or Medical Need'**
  String get hajjSpecialMedicalNeedTitle;

  /// Guidance for medical needs during Ihram
  ///
  /// In en, this message translates to:
  /// **'Medical treatment should not be abandoned merely because a person is in Ihram. Medicines and treatment creams are treated differently from products used for adornment. If treatment requires an action that is normally restricted, the person should receive the needed care and then ask about any religious consequence separately.'**
  String get hajjSpecialMedicalNeedDesc;

  /// Title for crowding and physical difficulty
  ///
  /// In en, this message translates to:
  /// **'Crowding, Age or Physical Difficulty'**
  String get hajjSpecialCrowdingTitle;

  /// Guidance for crowding age and physical difficulty during Hajj
  ///
  /// In en, this message translates to:
  /// **'Hajj rulings include concessions for genuine difficulty. For example, current Presidency of Religious Affairs guidance allows the visitation tawaf to be delayed because of severe crowding, old age or illness without automatically requiring a penalty. Follow official organization instructions and qualified religious guidance for the actual situation.'**
  String get hajjSpecialCrowdingDesc;

  /// Title for cutting hair before the appropriate stage
  ///
  /// In en, this message translates to:
  /// **'Hair Was Cut Too Early'**
  String get hajjSpecialEarlyHaircutTitle;

  /// Guidance when hair was cut before the appropriate stage
  ///
  /// In en, this message translates to:
  /// **'Cutting the hair does not always mean that a person has validly completed Hajj or Umrah or left Ihram. The result depends on which rites had already been completed and on the school of law. Do not simply continue as though the rites are finished; ask for situation-specific guidance.'**
  String get hajjSpecialEarlyHaircutDesc;

  /// Disclaimer for special Hajj and Umrah situations
  ///
  /// In en, this message translates to:
  /// **'This guide intentionally avoids assigning penalties. When a rite was missed, performed in the wrong order or affected by illness, menstruation, crowding or an Ihram violation, use current official guidance and a qualified religious advisor who can evaluate the complete situation.'**
  String get hajjSpecialCasesNote;

  /// Manual prayer location sheet title
  ///
  /// In en, this message translates to:
  /// **'Set location manually'**
  String get manualLocationTitle;

  /// Explanation shown above manual coordinate fields
  ///
  /// In en, this message translates to:
  /// **'Enter latitude and longitude from a trusted map when your device cannot provide a precise location.'**
  String get manualLocationDescription;

  /// Button for opening manual location entry
  ///
  /// In en, this message translates to:
  /// **'Enter coordinates manually'**
  String get manualLocationButton;

  /// Manual latitude input label
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get manualLatitudeLabel;

  /// Manual longitude input label
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get manualLongitudeLabel;

  /// Validation message for invalid manual coordinate text
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number.'**
  String get manualCoordinateRequired;

  /// Manual latitude validation message
  ///
  /// In en, this message translates to:
  /// **'Latitude must be between -90 and 90.'**
  String get manualLatitudeRange;

  /// Manual longitude validation message
  ///
  /// In en, this message translates to:
  /// **'Longitude must be between -180 and 180.'**
  String get manualLongitudeRange;

  /// Manual location confirmation button
  ///
  /// In en, this message translates to:
  /// **'Use this location'**
  String get manualLocationSave;

  /// Manual location save failure
  ///
  /// In en, this message translates to:
  /// **'This location could not be saved. Check the coordinates and try again.'**
  String get manualLocationSaveFailed;

  /// Displayed when device geolocation accuracy is insufficient
  ///
  /// In en, this message translates to:
  /// **'Your device location is too approximate for reliable prayer times. Try again or enter coordinates manually.'**
  String get locationAccuracyInsufficientMessage;

  /// Displayed when location services are disabled
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled on this device.'**
  String get locationServiceDisabledMessage;

  /// Displayed when location permission is denied
  ///
  /// In en, this message translates to:
  /// **'Location permission was denied. You can allow location access or enter coordinates manually.'**
  String get locationPermissionDeniedMessage;

  /// Displayed when location permission is permanently denied
  ///
  /// In en, this message translates to:
  /// **'Location access is blocked in system or browser settings. Change the permission there or enter coordinates manually.'**
  String get locationPermissionDeniedForeverMessage;

  /// Displayed when device location request times out
  ///
  /// In en, this message translates to:
  /// **'A precise location could not be obtained in time. Try again or enter coordinates manually.'**
  String get locationTimeoutMessage;

  /// Displayed when coordinates fail validation
  ///
  /// In en, this message translates to:
  /// **'The location coordinates are invalid.'**
  String get locationInvalidCoordinatesMessage;

  /// Displayed when timezone resolution fails
  ///
  /// In en, this message translates to:
  /// **'The timezone for this location could not be determined.'**
  String get locationTimezoneErrorMessage;

  /// Displayed when persistence of location fails
  ///
  /// In en, this message translates to:
  /// **'The selected location could not be saved.'**
  String get locationSaveFailedMessage;

  /// Displayed when prayer calculations have no usable location
  ///
  /// In en, this message translates to:
  /// **'A location is required before prayer times can be calculated. Refresh the device location or enter coordinates manually.'**
  String get prayerLocationUnavailableMessage;

  /// Title for the optional local religious progress privacy preference
  ///
  /// In en, this message translates to:
  /// **'Optional Local Religious Progress'**
  String get privacyReligiousProgressTitle;

  /// Explains the scope and deletion behavior of optional local religious progress saving
  ///
  /// In en, this message translates to:
  /// **'Optional local religious progress saving covers worship activity (including custom goals and reflection notes), New Muslim Journey reviewed/visited steps, the last-read Quran verse, Quran bookmarks, and ElifBa learning progress on this device. You can decline and continue reading the Quran, studying ElifBa, and using the rest of IslamFull. These records are not sent to an IslamFull account or analytics service. You can withdraw permission and delete these records at any time. When this consent scope changes, an earlier permission is not reused; previously saved local religious progress is deleted before a new opt-in.'**
  String get privacyReligiousProgressDesc;

  /// Button label for enabling optional local religious progress saving
  ///
  /// In en, this message translates to:
  /// **'Allow Local Progress Saving'**
  String get privacyReligiousProgressAllow;

  /// Button label for withdrawing optional local religious progress saving and deleting related records
  ///
  /// In en, this message translates to:
  /// **'Stop & Delete Local Progress'**
  String get privacyReligiousProgressWithdraw;

  /// Confirmation dialog title before withdrawing religious progress saving
  ///
  /// In en, this message translates to:
  /// **'Delete local religious progress?'**
  String get privacyReligiousProgressWithdrawConfirmTitle;

  /// Confirmation explanation shown before deleting optional local religious progress
  ///
  /// In en, this message translates to:
  /// **'This will stop optional local progress saving, disable the optional worship log reminder, and delete worship activity, New Muslim Journey progress, your last-read Quran verse, Quran bookmarks, and ElifBa learning progress from this device. Quran reading, ElifBa lessons, learning guides, and prayer calculations remain available.'**
  String get privacyReligiousProgressWithdrawConfirmDesc;

  /// Error shown when optional religious progress privacy preference cannot be updated
  ///
  /// In en, this message translates to:
  /// **'The privacy preference could not be updated. Please try again.'**
  String get privacyReligiousProgressActionFailed;

  /// Activity screen explanation shown when optional local religious progress saving is disabled
  ///
  /// In en, this message translates to:
  /// **'To record daily prayers, Quran reading, dhikr, fasting, personal worship goals, and notes in this section, allow optional local progress saving. These records stay strictly on this device and are not required to use IslamFull.'**
  String get activityReligiousProgressConsentDesc;

  /// New Muslim Journey explanation shown when optional local progress saving is disabled
  ///
  /// In en, this message translates to:
  /// **'You can use every learning guide without saving progress. If you choose to allow optional local progress saving, IslamFull can remember reviewed steps and where you last stopped on this device.'**
  String get journeyReligiousProgressConsentDesc;

  /// Optional local Quran reading/bookmark saving explanation
  ///
  /// In en, this message translates to:
  /// **'Allow optional local progress saving to remember your last-read Quran verse and bookmarks on this device. You can still read the Quran without allowing it.'**
  String get quranLocalProgressConsentDesc;

  /// Blocked bookmark feedback with privacy settings action
  ///
  /// In en, this message translates to:
  /// **'To save bookmarks, allow optional local progress saving in Privacy settings.'**
  String get quranBookmarkConsentRequired;

  /// Open device-wide location services settings when GPS is disabled.
  ///
  /// In en, this message translates to:
  /// **'Open location settings'**
  String get locationOpenDeviceSettings;

  /// Open this application permission settings when location permission is blocked.
  ///
  /// In en, this message translates to:
  /// **'Open app settings'**
  String get locationOpenAppSettings;

  /// Notification body displayed when a prayer time begins
  ///
  /// In en, this message translates to:
  /// **'It is time for {prayerName} prayer.'**
  String prayerNotificationAtTime(String prayerName);

  /// Title of the home screen location setup section
  ///
  /// In en, this message translates to:
  /// **'Set your location'**
  String get homeLocationSetupTitle;

  /// Description of the home screen location setup section
  ///
  /// In en, this message translates to:
  /// **'IslamFull uses your location to calculate prayer times and Qibla direction. You can also enter coordinates manually.'**
  String get homeLocationSetupDescription;

  /// Label for the option to use current location
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get homeUseCurrentLocation;

  /// Title of the home screen notification setup section
  ///
  /// In en, this message translates to:
  /// **'Stay informed about prayer times'**
  String get homeNotificationSetupTitle;

  /// Description of the home screen notification setup section
  ///
  /// In en, this message translates to:
  /// **'Allow notifications to receive reminders before prayer and alerts when each prayer time begins. You can change this anytime in Settings.'**
  String get homeNotificationSetupDescription;

  /// Label for the option to enable notifications
  ///
  /// In en, this message translates to:
  /// **'Enable notifications'**
  String get homeEnableNotifications;

  /// Label for the option to defer notification setup
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get homeNotificationLater;

  /// Label for the digital tasbih tab
  ///
  /// In en, this message translates to:
  /// **'Digital'**
  String get tasbihDigitalTab;

  /// Label for the physical tasbih tab
  ///
  /// In en, this message translates to:
  /// **'Physical Tasbih'**
  String get tasbihPhysicalTab;

  /// Confirmation message before resetting the digital counter
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset the count?'**
  String get tasbihResetConfirmation;

  /// Instruction displayed below the digital tasbih counter
  ///
  /// In en, this message translates to:
  /// **'Tap to increment the counter'**
  String get tasbihTapToCount;

  /// Initial status of the physical tasbih
  ///
  /// In en, this message translates to:
  /// **'Start / Imamah'**
  String get tasbihPhysicalStart;

  /// Instruction for starting the physical tasbih
  ///
  /// In en, this message translates to:
  /// **'Scroll down to move the beads'**
  String get tasbihPhysicalStartHint;

  /// Status displayed when reaching a physical tasbih separator
  ///
  /// In en, this message translates to:
  /// **'Separator'**
  String get tasbihPhysicalSeparator;

  /// Instruction displayed at a physical tasbih separator
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get tasbihPhysicalContinue;

  /// First dhikr phrase in a 33-bead tasbih
  ///
  /// In en, this message translates to:
  /// **'SubhanAllah'**
  String get tasbihDhikrSubhanallah;

  /// Second dhikr phrase in a 33-bead tasbih
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah'**
  String get tasbihDhikrAlhamdulillah;

  /// Third dhikr phrase in a 33-bead tasbih
  ///
  /// In en, this message translates to:
  /// **'Allahu Akbar'**
  String get tasbihDhikrAllahuAkbar;

  /// Overall physical tasbih progress
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String tasbihTotalProgress(int current, int total);

  /// Progress within the current dhikr segment
  ///
  /// In en, this message translates to:
  /// **'{dhikr} ({current}/33)'**
  String tasbihSegmentProgress(String dhikr, int current);

  /// Section title for upcoming religious days on the Home screen
  ///
  /// In en, this message translates to:
  /// **'Upcoming Special Days'**
  String get homeUpcomingReligiousDaysTitle;

  /// Note indicating that religious day dates follow Türkiye Diyanet calendar coverage
  ///
  /// In en, this message translates to:
  /// **'Türkiye (Diyanet) calendar ({startYear}–{endYear})'**
  String religiousDaysCalendarFootnote(int startYear, int endYear);

  /// Category label for upcoming Kandil or blessed night
  ///
  /// In en, this message translates to:
  /// **'Upcoming Kandil / Blessed Night'**
  String get religiousDaysCategoryKandil;

  /// Category label for upcoming Eid holiday
  ///
  /// In en, this message translates to:
  /// **'Upcoming Eid'**
  String get religiousDaysCategoryBayram;

  /// Category label for upcoming religious day
  ///
  /// In en, this message translates to:
  /// **'Upcoming Religious Day'**
  String get religiousDaysCategoryReligiousDay;

  /// Countdown label when a religious day is today
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get religiousDaysCountdownToday;

  /// Countdown label when a Kandil or blessed night starts this evening
  ///
  /// In en, this message translates to:
  /// **'Tonight'**
  String get religiousDaysCountdownTonight;

  /// Countdown label when a religious event is tomorrow
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get religiousDaysCountdownTomorrow;

  /// Countdown label when a religious event is multiple days away
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day left} other{{days} days left}}'**
  String religiousDaysCountdownInDays(int days);

  /// Status label while a multi-day Eid holiday is ongoing
  ///
  /// In en, this message translates to:
  /// **'Eid ongoing · Day {day}'**
  String religiousDaysBayramOngoing(int day);

  /// Clarifies which evening a Kandil or blessed night starts
  ///
  /// In en, this message translates to:
  /// **'{weekday} evening'**
  String religiousDaysEveningStart(String weekday);

  /// Notice shown when the current date is beyond the bundled calendar coverage
  ///
  /// In en, this message translates to:
  /// **'An updated Türkiye (Diyanet) religious days calendar is not yet available after {year}.'**
  String religiousDaysCalendarOutdated(int year);

  /// Fallback shown for a category with no remaining events in the bundled coverage range
  ///
  /// In en, this message translates to:
  /// **'No further dates in the bundled {startYear}–{endYear} calendar'**
  String religiousDaysCategoryNoUpcoming(int startYear, int endYear);

  /// Error message when the bundled religious days asset fails to load
  ///
  /// In en, this message translates to:
  /// **'Religious days calendar could not be loaded.'**
  String get religiousDaysLoadFailed;

  /// Title of Miraj Kandili
  ///
  /// In en, this message translates to:
  /// **'Miraj Night'**
  String get religiousDayMiracKandili;

  /// Title of Berat Kandili
  ///
  /// In en, this message translates to:
  /// **'Bara\'ah Night'**
  String get religiousDayBeratKandili;

  /// Title of Start of Ramadan
  ///
  /// In en, this message translates to:
  /// **'Start of Ramadan'**
  String get religiousDayRamazanBaslangici;

  /// Title of Laylat al-Qadr
  ///
  /// In en, this message translates to:
  /// **'Laylat al-Qadr'**
  String get religiousDayKadirGecesi;

  /// Title of Eve of Eid al-Fitr
  ///
  /// In en, this message translates to:
  /// **'Eve of Eid al-Fitr'**
  String get religiousDayRamazanBayramiArefesi;

  /// Title of Eid al-Fitr
  ///
  /// In en, this message translates to:
  /// **'Eid al-Fitr'**
  String get religiousDayRamazanBayrami;

  /// Title of Eve of Eid al-Adha
  ///
  /// In en, this message translates to:
  /// **'Eve of Eid al-Adha (Arafah)'**
  String get religiousDayKurbanBayramiArefesi;

  /// Title of Eid al-Adha
  ///
  /// In en, this message translates to:
  /// **'Eid al-Adha'**
  String get religiousDayKurbanBayrami;

  /// Title of Islamic New Year
  ///
  /// In en, this message translates to:
  /// **'Islamic New Year'**
  String get religiousDayHicriYilbasi;

  /// Title of Day of Ashura
  ///
  /// In en, this message translates to:
  /// **'Day of Ashura'**
  String get religiousDayAsureGunu;

  /// Title of Mawlid Kandili
  ///
  /// In en, this message translates to:
  /// **'Mawlid Night'**
  String get religiousDayMevlidKandili;

  /// Title of Start of the Three Months
  ///
  /// In en, this message translates to:
  /// **'Start of the Three Months'**
  String get religiousDayUcAylarinBaslangici;

  /// Title of Regaib Kandili
  ///
  /// In en, this message translates to:
  /// **'Raghaib Night'**
  String get religiousDayRegaibKandili;

  /// Tooltip for the Quran sources info button on the Quran home screen
  ///
  /// In en, this message translates to:
  /// **'Sources and attributions'**
  String get quranSourcesTooltip;

  /// App bar title for the Quran sources and attributions screen
  ///
  /// In en, this message translates to:
  /// **'Quran sources and attributions'**
  String get quranSourcesTitle;

  /// Introduction text on the Quran sources and attributions screen
  ///
  /// In en, this message translates to:
  /// **'Source and attribution details for the Quran text and bundled translations are provided below.'**
  String get quranSourcesIntro;

  /// Card title for the Arabic Quran text source
  ///
  /// In en, this message translates to:
  /// **'Arabic Quran text'**
  String get quranSourcesArabicTitle;

  /// Description for the Arabic Quran text source
  ///
  /// In en, this message translates to:
  /// **'Source: Tanzil Project. The Arabic text must remain unmodified, and its source attribution must be retained.'**
  String get quranSourcesArabicDescription;

  /// License text for the Arabic Quran text source
  ///
  /// In en, this message translates to:
  /// **'License: Creative Commons Attribution 3.0 (CC BY 3.0).'**
  String get quranSourcesArabicLicense;

  /// Link label to open the Tanzil website
  ///
  /// In en, this message translates to:
  /// **'Open Tanzil website'**
  String get quranSourcesTanzilLinkLabel;

  /// Link label to open the Tanzil license terms
  ///
  /// In en, this message translates to:
  /// **'View Tanzil license terms'**
  String get quranSourcesTanzilLicenseLinkLabel;

  /// Card title for the Turkish Quran translation source
  ///
  /// In en, this message translates to:
  /// **'Turkish translation'**
  String get quranSourcesTurkishTitle;

  /// Description for the Turkish Quran translation source
  ///
  /// In en, this message translates to:
  /// **'Translator / publisher: Rowwad Translation Center team (in cooperation with Rabwah Dawah Association, Islamic Content Service Association in Languages, and IslamHouse.com). Source: QuranEnc.com (Encyclopedia of the Noble Quran) — Version V1.0.4 (2025-09-28). Presented unmodified, without additions or deletions.'**
  String get quranSourcesTurkishDescription;

  /// License and republishing terms for the Turkish Quran translation source
  ///
  /// In en, this message translates to:
  /// **'License / republishing: Distributed offline under the QuranEnc.com / IslamHouse republishing policy, preserving the original text, source attribution, and version number (V1.0.4). Notes on the translation may be sent to info@quranenc.com.'**
  String get quranSourcesTurkishLicense;

  /// Link label to open the Turkish translation page on QuranEnc.com
  ///
  /// In en, this message translates to:
  /// **'Open Turkish translation on QuranEnc.com'**
  String get quranSourcesTurkishLinkLabel;

  /// Card title for the English Quran translation source
  ///
  /// In en, this message translates to:
  /// **'English translation'**
  String get quranSourcesEnglishTitle;

  /// Description for the English Quran translation source
  ///
  /// In en, this message translates to:
  /// **'Translator / publisher: Rowwad Translation Center team (in cooperation with Rabwah Dawah Association, Islamic Content Service Association in Languages, and IslamHouse.com). Source: QuranEnc.com (Encyclopedia of the Noble Quran) — Version V1.0.22 (2026-12-09). Presented unmodified, without additions or deletions.'**
  String get quranSourcesEnglishDescription;

  /// License and republishing terms for the English Quran translation source
  ///
  /// In en, this message translates to:
  /// **'License / republishing: Distributed offline under the QuranEnc.com / IslamHouse republishing policy, preserving the original text, source attribution, and version number (V1.0.22). Notes on the translation may be sent to info@quranenc.com.'**
  String get quranSourcesEnglishLicense;

  /// Link label to open the English translation page on QuranEnc.com
  ///
  /// In en, this message translates to:
  /// **'Open English translation on QuranEnc.com'**
  String get quranSourcesEnglishLinkLabel;

  /// Link label to open the QuranEnc / IslamHouse republishing policy
  ///
  /// In en, this message translates to:
  /// **'View republishing policy'**
  String get quranSourcesPolicyLinkLabel;

  /// Application version label shown on the splash screen
  ///
  /// In en, this message translates to:
  /// **'Version: {version}'**
  String appVersionLabel(String version);

  /// Fallback Surah title with its number while details are loading
  ///
  /// In en, this message translates to:
  /// **'Surah {number}'**
  String quranSurahNumber(int number);

  /// Switch label for optional daily worship log reminder in notification settings
  ///
  /// In en, this message translates to:
  /// **'Daily Worship Reminder'**
  String get activityReminderEnabled;

  /// Setting label for daily worship log reminder time
  ///
  /// In en, this message translates to:
  /// **'Worship Reminder Time'**
  String get activityReminderTime;

  /// Title of the optional daily worship log reminder notification
  ///
  /// In en, this message translates to:
  /// **'Daily Worship Log'**
  String get activityReminderNotificationTitle;

  /// Body of the optional daily worship log reminder notification
  ///
  /// In en, this message translates to:
  /// **'Take a quiet moment to update today\'s prayers and worship.'**
  String get activityReminderNotificationBody;

  /// Activity screen tab label for daily worship log
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get activityTabDaily;

  /// Activity screen tab label for monthly calendar and history
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get activityTabCalendar;

  /// Activity screen tab label for worship statistics and insights
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get activityTabInsights;

  /// Tooltip and semantic label for navigating to the previous day
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get activityPreviousDay;

  /// Tooltip and semantic label for navigating to the next day
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get activityNextDay;

  /// Button label to return from a past date to today
  ///
  /// In en, this message translates to:
  /// **'Jump to Today'**
  String get activityBackToToday;

  /// Overview card title when viewing a past date
  ///
  /// In en, this message translates to:
  /// **'Day Overview'**
  String get activityDailySummaryTitle;

  /// Summary text showing how many tracked worship items were recorded on the selected day
  ///
  /// In en, this message translates to:
  /// **'{recorded} of {total} worship items recorded'**
  String activityDailyRecordedProgress(int recorded, int total);

  /// Calm helper text shown when no worship items are recorded on the selected day
  ///
  /// In en, this message translates to:
  /// **'No entries recorded for this day yet. Tap any item below to log it.'**
  String get activityDailyUnrecordedHint;

  /// Action label to mark all five daily prayers recorded for the selected day
  ///
  /// In en, this message translates to:
  /// **'Mark all'**
  String get activityMarkAllPrayers;

  /// Action label to remove all recorded entries for the selected day
  ///
  /// In en, this message translates to:
  /// **'Clear day'**
  String get activityClearDay;

  /// Confirmation dialog title before clearing the selected day's records
  ///
  /// In en, this message translates to:
  /// **'Clear this day\'s entries?'**
  String get activityClearDayConfirmTitle;

  /// Confirmation dialog message before clearing the selected day's records
  ///
  /// In en, this message translates to:
  /// **'This removes all saved worship entries and notes for the selected date. You can undo right away.'**
  String get activityClearDayConfirmDesc;

  /// Snackbar confirmation shown after clearing a day's activity entries
  ///
  /// In en, this message translates to:
  /// **'Day\'s entries cleared.'**
  String get activityDayClearedMessage;

  /// Snackbar action label to restore a cleared day's activity entries
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get activityUndo;

  /// Cancel button label in activity sheets and dialogs
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get activityCancel;

  /// Section header for Quran reading, dhikr, and fasting controls
  ///
  /// In en, this message translates to:
  /// **'Daily Worship'**
  String get activityCoreWorshipSection;

  /// Worship log item label for daily dua and dhikr
  ///
  /// In en, this message translates to:
  /// **'Dua & Dhikr'**
  String get activityDhikr;

  /// Worship log item label for fasting
  ///
  /// In en, this message translates to:
  /// **'Fasting'**
  String get activityFasting;

  /// Section header for user-defined custom worship habits
  ///
  /// In en, this message translates to:
  /// **'Personal Worship Goals'**
  String get activityPersonalGoalsSection;

  /// Action label and sheet title to manage personal worship goals
  ///
  /// In en, this message translates to:
  /// **'Manage goals'**
  String get activityManageGoals;

  /// Action label and sheet title to add a new personal worship goal
  ///
  /// In en, this message translates to:
  /// **'Add personal goal'**
  String get activityAddGoal;

  /// Action label and sheet title to edit a personal worship goal
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get activityEditGoal;

  /// Tooltip label for deleting a personal worship goal
  ///
  /// In en, this message translates to:
  /// **'Delete goal'**
  String get activityDeleteGoal;

  /// Input label for personal worship goal title
  ///
  /// In en, this message translates to:
  /// **'Goal name'**
  String get activityGoalNameLabel;

  /// Input placeholder for personal worship goal title
  ///
  /// In en, this message translates to:
  /// **'e.g. Duha prayer or daily charity'**
  String get activityGoalNameHint;

  /// Section label for selecting an icon for a personal worship goal
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get activityGoalIconLabel;

  /// Section label for suggested personal worship goal presets
  ///
  /// In en, this message translates to:
  /// **'Suggestions'**
  String get activityGoalSuggestionsLabel;

  /// Validation message shown when a duplicate personal worship goal name is entered
  ///
  /// In en, this message translates to:
  /// **'A goal with this name already exists.'**
  String get activityGoalDuplicateError;

  /// Empty state explanation for personal worship goals
  ///
  /// In en, this message translates to:
  /// **'Optionally add your own worship practices such as Duha, Tahajjud, Salawat, or charity to track at your own pace.'**
  String get activityPersonalGoalsEmptyDesc;

  /// Suggested personal worship goal preset for Duha prayer
  ///
  /// In en, this message translates to:
  /// **'Duha Prayer'**
  String get activityPresetDuha;

  /// Suggested personal worship goal preset for Tahajjud night prayer
  ///
  /// In en, this message translates to:
  /// **'Tahajjud'**
  String get activityPresetTahajjud;

  /// Suggested personal worship goal preset for charity
  ///
  /// In en, this message translates to:
  /// **'Charity (Sadaqah)'**
  String get activityPresetCharity;

  /// Suggested personal worship goal preset for sending blessings upon the Prophet
  ///
  /// In en, this message translates to:
  /// **'Salawat'**
  String get activityPresetSalawat;

  /// Suggested personal worship goal preset for morning and evening remembrance
  ///
  /// In en, this message translates to:
  /// **'Morning & Evening Adhkar'**
  String get activityPresetAdhkar;

  /// Accessible label for sparkle worship goal icon
  ///
  /// In en, this message translates to:
  /// **'Remembrance'**
  String get activityIconSparkle;

  /// Accessible label for sun worship goal icon
  ///
  /// In en, this message translates to:
  /// **'Daytime'**
  String get activityIconSun;

  /// Accessible label for moon worship goal icon
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get activityIconMoon;

  /// Accessible label for heart worship goal icon
  ///
  /// In en, this message translates to:
  /// **'Devotion'**
  String get activityIconHeart;

  /// Accessible label for book worship goal icon
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get activityIconBook;

  /// Accessible label for charity worship goal icon
  ///
  /// In en, this message translates to:
  /// **'Charity'**
  String get activityIconCharity;

  /// Section header for daily personal reflection note
  ///
  /// In en, this message translates to:
  /// **'Personal Note'**
  String get activityNoteSection;

  /// Placeholder text shown on the daily note card when no note is saved
  ///
  /// In en, this message translates to:
  /// **'Add a private reflection or note for this day...'**
  String get activityAddNoteHint;

  /// Bottom sheet title for editing the daily reflection note
  ///
  /// In en, this message translates to:
  /// **'Daily Reflection Note'**
  String get activityEditNote;

  /// Input hint inside the daily reflection note sheet
  ///
  /// In en, this message translates to:
  /// **'Write a short personal reminder or gratitude note (stays only on this device).'**
  String get activityNotePlaceholder;

  /// Save button label in activity sheets
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get activitySave;

  /// Button label to remove an existing daily reflection note
  ///
  /// In en, this message translates to:
  /// **'Remove note'**
  String get activityRemoveNote;

  /// Tooltip label for navigating to the previous month in the calendar
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get activityPreviousMonth;

  /// Tooltip label for navigating to the next month in the calendar
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get activityNextMonth;

  /// Calendar legend label for days with recorded worship entries
  ///
  /// In en, this message translates to:
  /// **'Recorded'**
  String get activityLegendRecorded;

  /// Calendar legend label for days without saved entries
  ///
  /// In en, this message translates to:
  /// **'Not recorded'**
  String get activityLegendUnrecorded;

  /// Calm note below the calendar explaining unrecorded days are not treated as missed worship
  ///
  /// In en, this message translates to:
  /// **'Days without a dot simply have no saved log entry and are never treated as missed worship.'**
  String get activityCalendarHonestyNote;

  /// Message shown in the calendar selected-day card when no record exists
  ///
  /// In en, this message translates to:
  /// **'No worship log entry has been saved for this date.'**
  String get activityCalendarNoRecordForDay;

  /// Button label to open an unrecorded date in the daily log view
  ///
  /// In en, this message translates to:
  /// **'Log this day'**
  String get activityLogThisDay;

  /// Button label to edit a recorded date in the daily log view
  ///
  /// In en, this message translates to:
  /// **'Edit this day'**
  String get activityEditThisDay;

  /// Pluralized count of recorded worship items on a history list tile
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recorded item} other{{count} recorded items}}'**
  String activityRecordedItemsCount(int count);

  /// Empty state description when the currently displayed calendar month has no recorded days
  ///
  /// In en, this message translates to:
  /// **'No entries have been recorded in this month yet. Select any past or current date above to add one.'**
  String get activityMonthEmptyDesc;

  /// Insights period option for trailing 7 days
  ///
  /// In en, this message translates to:
  /// **'7 Days'**
  String get activityPeriodWeek;

  /// Insights period option for trailing 30 days
  ///
  /// In en, this message translates to:
  /// **'30 Days'**
  String get activityPeriodMonth;

  /// Empty state title on the Activity insights tab
  ///
  /// In en, this message translates to:
  /// **'No recorded days in this period'**
  String get activityInsightsEmptyTitle;

  /// Empty state explanation on the Activity insights tab
  ///
  /// In en, this message translates to:
  /// **'Insights are calculated strictly from days you record. Add an entry in the Daily view to see your personal trends here.'**
  String get activityInsightsEmptyDesc;

  /// Button label on insights empty state to switch to the Daily tab
  ///
  /// In en, this message translates to:
  /// **'Go to Daily Log'**
  String get activityInsightsGoToDaily;

  /// Scope header indicating how many days in the selected window have saved entries
  ///
  /// In en, this message translates to:
  /// **'Recorded on {recorded} of {total} days'**
  String activityInsightsRecordedScope(int recorded, int total);

  /// Honesty note on the insights screen explaining that unrecorded days are excluded from averages
  ///
  /// In en, this message translates to:
  /// **'All averages and breakdowns are calculated strictly from your recorded days. Unrecorded days are never counted as missed.'**
  String get activityInsightsHonestNote;

  /// Insights metric card title for count of recorded days
  ///
  /// In en, this message translates to:
  /// **'Recorded Days'**
  String get activityMetricRecordedDays;

  /// Insights metric card title for total recorded prayers
  ///
  /// In en, this message translates to:
  /// **'Recorded Prayers'**
  String get activityMetricRecordedPrayers;

  /// Caption showing average recorded prayers per recorded day
  ///
  /// In en, this message translates to:
  /// **'Avg {average} / 5 on recorded days'**
  String activityAvgPrayersPerRecordedDay(String average);

  /// Neutral period-over-period increase caption
  ///
  /// In en, this message translates to:
  /// **'+{count} vs previous period'**
  String activityDeltaMore(int count);

  /// Neutral period-over-period decrease caption
  ///
  /// In en, this message translates to:
  /// **'-{count} vs previous period'**
  String activityDeltaLess(int count);

  /// Neutral period-over-period unchanged caption
  ///
  /// In en, this message translates to:
  /// **'Same as previous period'**
  String get activityDeltaSame;

  /// Section header for the worship recording trend bar chart
  ///
  /// In en, this message translates to:
  /// **'Recording Trend'**
  String get activityTrendTitle;

  /// Short week label used on the 30-day trend chart
  ///
  /// In en, this message translates to:
  /// **'W{weekNumber}'**
  String activityTrendWeekLabel(int weekNumber);

  /// Section header for per-prayer breakdown in Insights
  ///
  /// In en, this message translates to:
  /// **'Prayer Distribution'**
  String get activityPrayerDistributionTitle;

  /// Section header for personal worship goals breakdown in Insights
  ///
  /// In en, this message translates to:
  /// **'Personal Goals Distribution'**
  String get activityGoalsDistributionTitle;

  /// Localized error message for invalid or future activity date
  ///
  /// In en, this message translates to:
  /// **'The selected date is not valid for recording.'**
  String get activityErrorInvalidDate;

  /// Localized error message when loading worship records fails
  ///
  /// In en, this message translates to:
  /// **'Your worship records could not be loaded right now. Please try again.'**
  String get activityErrorLoadFailed;

  /// Localized error message when saving worship records fails
  ///
  /// In en, this message translates to:
  /// **'Your changes could not be saved right now. Please try again.'**
  String get activityErrorSaveFailed;

  /// Localized error message when loading past worship history fails
  ///
  /// In en, this message translates to:
  /// **'Some past records could not be loaded right now.'**
  String get activityErrorHistoryFailed;

  /// Title of the ElifBa learning module
  ///
  /// In en, this message translates to:
  /// **'ElifBa'**
  String get elifbaTitle;

  /// Subtitle for ElifBa inside Info Center
  ///
  /// In en, this message translates to:
  /// **'Learn Arabic letters, vowels, and foundational Qur\'an reading step by step.'**
  String get elifbaMenuDesc;

  /// Compact card title on Quran home screen linking to ElifBa
  ///
  /// In en, this message translates to:
  /// **'New to Arabic letters? Learn ElifBa'**
  String get elifbaQuranEntryTitle;

  /// Compact card subtitle on Quran home screen linking to ElifBa
  ///
  /// In en, this message translates to:
  /// **'Step-by-step beginner guide from letters to short Qur\'anic words.'**
  String get elifbaQuranEntrySubtitle;

  /// Badge clarifying the beginner scope of ElifBa
  ///
  /// In en, this message translates to:
  /// **'Beginner · Qur\'an Reading Readiness'**
  String get elifbaScopeBadge;

  /// Main headline on the ElifBa hub screen
  ///
  /// In en, this message translates to:
  /// **'Learn to Read the Qur\'an Step by Step'**
  String get elifbaHubHeadline;

  /// Encouraging intro subtitle on the ElifBa hub screen
  ///
  /// In en, this message translates to:
  /// **'Start from the 28 Arabic letters and move calmly through shapes, vowels, sukun, shaddah, madd, and short reading practice.'**
  String get elifbaHubSubtitle;

  /// Header for overall ElifBa progress card
  ///
  /// In en, this message translates to:
  /// **'Your Learning Progress'**
  String get elifbaOverallProgressTitle;

  /// Completed lessons ratio
  ///
  /// In en, this message translates to:
  /// **'{completed} / {total} lessons'**
  String elifbaLessonsProgressCount(int completed, int total);

  /// Continue prompt showing module and lesson names
  ///
  /// In en, this message translates to:
  /// **'Continue: {module} · {lesson}'**
  String elifbaContinueFrom(String module, String lesson);

  /// Hint shown on ElifBa hub before any lesson is started
  ///
  /// In en, this message translates to:
  /// **'Begin with Lesson 1 to meet the Arabic letters at your own pace.'**
  String get elifbaStartFirstLessonHint;

  /// Primary CTA to start ElifBa from the first lesson
  ///
  /// In en, this message translates to:
  /// **'Start Learning'**
  String get elifbaStartButton;

  /// Primary CTA to resume ElifBa from the last lesson
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get elifbaContinueButton;

  /// Section header above the 7 ElifBa modules
  ///
  /// In en, this message translates to:
  /// **'Learning Modules'**
  String get elifbaModulesHeader;

  /// Numbered ElifBa module heading
  ///
  /// In en, this message translates to:
  /// **'{number}. {title}'**
  String elifbaModuleNumberedTitle(int number, String title);

  /// Button label to open lessons of an ElifBa module
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get elifbaOpenLessonButton;

  /// Button label to open interactive practice for a module
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get elifbaPracticeButton;

  /// Title of the pedagogical scope card on ElifBa hub
  ///
  /// In en, this message translates to:
  /// **'Foundational Scope'**
  String get elifbaScopeNoteTitle;

  /// Body text explaining foundational scope of ElifBa
  ///
  /// In en, this message translates to:
  /// **'This module focuses on foundational ElifBa and readiness for reading the Qur\'an. It does not replace full tajwid study or reading directly with a qualified teacher.'**
  String get elifbaScopeNoteBody;

  /// Link button opening the ElifBa sources screen
  ///
  /// In en, this message translates to:
  /// **'Pedagogical sources & scope'**
  String get elifbaViewSourcesButton;

  /// Tooltip and button label to reset local ElifBa progress
  ///
  /// In en, this message translates to:
  /// **'Reset progress'**
  String get elifbaResetAction;

  /// Confirmation dialog title before resetting ElifBa progress
  ///
  /// In en, this message translates to:
  /// **'Reset ElifBa progress?'**
  String get elifbaResetConfirmTitle;

  /// Confirmation dialog message before resetting ElifBa progress
  ///
  /// In en, this message translates to:
  /// **'This clears your completed ElifBa lessons and practice records on this device so you can start fresh.'**
  String get elifbaResetConfirmDesc;

  /// Module 1 title
  ///
  /// In en, this message translates to:
  /// **'Arabic Letters'**
  String get elifbaModuleLettersTitle;

  /// Module 1 description
  ///
  /// In en, this message translates to:
  /// **'Meet all 28 letters, their names, dot patterns, and core sound groups.'**
  String get elifbaModuleLettersDesc;

  /// Module 2 title
  ///
  /// In en, this message translates to:
  /// **'Letter Shapes & Connections'**
  String get elifbaModuleFormsTitle;

  /// Module 2 description
  ///
  /// In en, this message translates to:
  /// **'See how letters look alone and at the start, middle, and end of words.'**
  String get elifbaModuleFormsDesc;

  /// Module 3 title
  ///
  /// In en, this message translates to:
  /// **'Short Vowels (Harakat)'**
  String get elifbaModuleHarakatTitle;

  /// Module 3 description
  ///
  /// In en, this message translates to:
  /// **'Read consonants smoothly with Fatha, Kasra, and Damma in simple words.'**
  String get elifbaModuleHarakatDesc;

  /// Module 4 title
  ///
  /// In en, this message translates to:
  /// **'Tanwin (Double Vowels)'**
  String get elifbaModuleTanwinTitle;

  /// Module 4 description
  ///
  /// In en, this message translates to:
  /// **'Recognize double Fatha, double Kasra, and double Damma endings.'**
  String get elifbaModuleTanwinDesc;

  /// Module 5 title
  ///
  /// In en, this message translates to:
  /// **'Sukun (Cezm) & Shaddah'**
  String get elifbaModuleSukunShaddahTitle;

  /// Module 5 description
  ///
  /// In en, this message translates to:
  /// **'Join silent letters cleanly with Sukun and read doubled letters with Shaddah.'**
  String get elifbaModuleSukunShaddahDesc;

  /// Module 6 title
  ///
  /// In en, this message translates to:
  /// **'Madd (Lengthening) Letters'**
  String get elifbaModuleMaddTitle;

  /// Module 6 description
  ///
  /// In en, this message translates to:
  /// **'Distinguish short vowels from natural lengthening with Alif, Waw, and Ya.'**
  String get elifbaModuleMaddDesc;

  /// Module 7 title
  ///
  /// In en, this message translates to:
  /// **'Word & Short Reading Practice'**
  String get elifbaModuleReadingTitle;

  /// Module 7 description
  ///
  /// In en, this message translates to:
  /// **'Combine letters and syllables into whole words and short Qur\'anic expressions.'**
  String get elifbaModuleReadingDesc;

  /// Chip label in lesson stepper
  ///
  /// In en, this message translates to:
  /// **'Lesson {number}'**
  String elifbaLessonChipLabel(int number);

  /// Helper text above the interactive 28-letter grid
  ///
  /// In en, this message translates to:
  /// **'Tap any letter to inspect its sound clue, four written shapes, and vowels.'**
  String get elifbaTapLetterHint;

  /// Title of info card explaining the Lam-Alif ligature
  ///
  /// In en, this message translates to:
  /// **'About Lamelif (لا)'**
  String get elifbaLamelifNoteTitle;

  /// Explanation of Lam-Alif ligature
  ///
  /// In en, this message translates to:
  /// **'Although shown in some traditional charts, لا is not an independent 29th letter; it is the standard written combination of Lam (ل) followed by Alif (ا).'**
  String get elifbaLamelifNoteBody;

  /// Subheading inside letter detail sheet
  ///
  /// In en, this message translates to:
  /// **'Written Shapes by Position'**
  String get elifbaLetterFormsHeader;

  /// Subheading inside letter detail sheet for harakat
  ///
  /// In en, this message translates to:
  /// **'With Short Vowels'**
  String get elifbaLetterHarakatHeader;

  /// Isolated letter position label
  ///
  /// In en, this message translates to:
  /// **'Isolated'**
  String get elifbaFormIsolated;

  /// Initial letter position label
  ///
  /// In en, this message translates to:
  /// **'Initial'**
  String get elifbaFormInitial;

  /// Medial letter position label
  ///
  /// In en, this message translates to:
  /// **'Medial'**
  String get elifbaFormMedial;

  /// Final letter position label
  ///
  /// In en, this message translates to:
  /// **'Final'**
  String get elifbaFormFinal;

  /// Badge for emphatic/heavy Arabic letters
  ///
  /// In en, this message translates to:
  /// **'Heavy'**
  String get elifbaTraitHeavy;

  /// Badge for interdental letters (tha, dhal, zza)
  ///
  /// In en, this message translates to:
  /// **'Interdental'**
  String get elifbaTraitInterdental;

  /// Badge for throat letters
  ///
  /// In en, this message translates to:
  /// **'Throat'**
  String get elifbaTraitThroat;

  /// Badge for the 6 right-joining-only Arabic letters
  ///
  /// In en, this message translates to:
  /// **'No left join'**
  String get elifbaTraitNonConnector;

  /// Tooltip for future verified letter audio playback button
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get elifbaAudioPlay;

  /// Transparent note inside letter detail sheet when audio is unavailable
  ///
  /// In en, this message translates to:
  /// **'Verified studio audio recitations are not bundled in this initial version. Practice accurate pronunciation alongside a qualified teacher or trusted recitation.'**
  String get elifbaAudioUpcomingNote;

  /// Header above reading examples in a lesson
  ///
  /// In en, this message translates to:
  /// **'Reading Examples'**
  String get elifbaExamplesHeader;

  /// Badge on short-vowel side of Madd contrast pair
  ///
  /// In en, this message translates to:
  /// **'Short vowel'**
  String get elifbaShortSoundLabel;

  /// Badge on lengthened side of Madd contrast pair
  ///
  /// In en, this message translates to:
  /// **'Lengthened (Madd)'**
  String get elifbaLongSoundLabel;

  /// Primary button to mark an ElifBa lesson completed
  ///
  /// In en, this message translates to:
  /// **'Mark lesson as completed'**
  String get elifbaMarkLessonCompleted;

  /// State label when the current ElifBa lesson is already completed
  ///
  /// In en, this message translates to:
  /// **'Lesson completed'**
  String get elifbaLessonCompletedBadge;

  /// Button to move to the previous lesson in the module
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get elifbaPreviousLesson;

  /// Button to move to the next lesson in the module
  ///
  /// In en, this message translates to:
  /// **'Next Lesson'**
  String get elifbaNextLesson;

  /// Button at the end of a module's lessons to open its practice
  ///
  /// In en, this message translates to:
  /// **'Module Practice'**
  String get elifbaGoToPractice;

  /// Readiness encouragement at the end of Module 7
  ///
  /// In en, this message translates to:
  /// **'You have reviewed the core ElifBa building blocks. Open Surah Al-Fatihah whenever you feel ready to practice slow, attentive reading.'**
  String get elifbaReadyForQuranDesc;

  /// CTA button opening the Quran screen from ElifBa readiness lesson
  ///
  /// In en, this message translates to:
  /// **'Open Qur\'an'**
  String get elifbaOpenQuranButton;

  /// Name of Fatha short vowel mark
  ///
  /// In en, this message translates to:
  /// **'Fatha'**
  String get elifbaMarkFatha;

  /// Name of Kasra short vowel mark
  ///
  /// In en, this message translates to:
  /// **'Kasra'**
  String get elifbaMarkKasra;

  /// Name of Damma short vowel mark
  ///
  /// In en, this message translates to:
  /// **'Damma'**
  String get elifbaMarkDamma;

  /// Name of double Fatha tanwin
  ///
  /// In en, this message translates to:
  /// **'Fathatan (Double Fatha)'**
  String get elifbaMarkFathatan;

  /// Name of double Kasra tanwin
  ///
  /// In en, this message translates to:
  /// **'Kasratan (Double Kasra)'**
  String get elifbaMarkKasratan;

  /// Name of double Damma tanwin
  ///
  /// In en, this message translates to:
  /// **'Dammatan (Double Damma)'**
  String get elifbaMarkDammatan;

  /// Name of Sukun mark
  ///
  /// In en, this message translates to:
  /// **'Sukun (Cezm)'**
  String get elifbaMarkSukun;

  /// Name of Shaddah mark
  ///
  /// In en, this message translates to:
  /// **'Shaddah'**
  String get elifbaMarkShaddah;

  /// Name of Alif lengthening letter
  ///
  /// In en, this message translates to:
  /// **'Madd Alif (ا)'**
  String get elifbaMarkMaddAlif;

  /// Name of Waw lengthening letter
  ///
  /// In en, this message translates to:
  /// **'Madd Waw (و)'**
  String get elifbaMarkMaddWaw;

  /// Name of Ya lengthening letter
  ///
  /// In en, this message translates to:
  /// **'Madd Ya (ي)'**
  String get elifbaMarkMaddYa;

  /// Lesson 1.1 title
  ///
  /// In en, this message translates to:
  /// **'The 28 Arabic Letters'**
  String get elifbaLessonAlphabetTitle;

  /// Lesson 1.1 body
  ///
  /// In en, this message translates to:
  /// **'Arabic is written and read from right to left. The Qur\'anic alphabet consists of 28 consonant letters. Learning each letter\'s shape and name calmly is the foundation for every next step.'**
  String get elifbaLessonAlphabetBody;

  /// Lesson 1.1 tip
  ///
  /// In en, this message translates to:
  /// **'Focus on 4 to 5 letters at a time rather than rushing all 28 in one sitting. Tap any tile to see its shapes and vowel syllables.'**
  String get elifbaLessonAlphabetTip;

  /// Lesson 1.2 title
  ///
  /// In en, this message translates to:
  /// **'Distinguishing Similar Letters'**
  String get elifbaLessonSimilarTitle;

  /// Lesson 1.2 body
  ///
  /// In en, this message translates to:
  /// **'Many Arabic letters share an identical base outline and are distinguished only by the number and placement of their dots (above, below, or inside).'**
  String get elifbaLessonSimilarBody;

  /// Lesson 1.2 tip
  ///
  /// In en, this message translates to:
  /// **'Check the dot position first: below, inside, or above. Comparing sibling letters side by side prevents common reading mix-ups.'**
  String get elifbaLessonSimilarTip;

  /// Lesson 1.3 title
  ///
  /// In en, this message translates to:
  /// **'Core Pronunciation Groups'**
  String get elifbaLessonArticulationTitle;

  /// Lesson 1.3 body
  ///
  /// In en, this message translates to:
  /// **'Recognizing three broad families early—heavy letters, gentle interdental letters, and throat letters—helps you notice sound differences that do not exist in every language.'**
  String get elifbaLessonArticulationBody;

  /// Lesson 1.3 tip
  ///
  /// In en, this message translates to:
  /// **'Do not stress over advanced tajwid yet. First learn which letters belong to each group, then refine exact articulation by listening to a teacher.'**
  String get elifbaLessonArticulationTip;

  /// Lesson 2.1 title
  ///
  /// In en, this message translates to:
  /// **'Shapes in Start, Middle & End'**
  String get elifbaLessonPositionsTitle;

  /// Lesson 2.1 body
  ///
  /// In en, this message translates to:
  /// **'Arabic is a connected script: letters adapt slightly depending on whether they appear alone, at the beginning, in the middle, or at the end of a word. Their defining dots never disappear.'**
  String get elifbaLessonPositionsBody;

  /// Lesson 2.1 tip
  ///
  /// In en, this message translates to:
  /// **'Read every row from right to left: Isolated -> Initial -> Medial -> Final. Notice how the main head and dots of each letter stay recognizable.'**
  String get elifbaLessonPositionsTip;

  /// Lesson 2.2 title
  ///
  /// In en, this message translates to:
  /// **'Letters That Do Not Connect Forward'**
  String get elifbaLessonNonConnectorsTitle;

  /// Lesson 2.2 body
  ///
  /// In en, this message translates to:
  /// **'Six letters — ا، د، ذ، ر، ز، و — connect to the letter before them on the right, but always leave a small break before the next letter on the left.'**
  String get elifbaLessonNonConnectorsBody;

  /// Lesson 2.2 tip
  ///
  /// In en, this message translates to:
  /// **'A visual gap inside an Arabic word does not always mean a new word started; check whether the letter before the gap is one of these six.'**
  String get elifbaLessonNonConnectorsTip;

  /// Lesson 2.3 title
  ///
  /// In en, this message translates to:
  /// **'Shapes That Change Most'**
  String get elifbaLessonTrickyShapesTitle;

  /// Lesson 2.3 body
  ///
  /// In en, this message translates to:
  /// **'A few letters — especially ه، ع، غ، ك، م، ي — look noticeably different inside a word compared to their isolated form. Also watch for Tâ Marbûtah (ة / ـة) at the end of words.'**
  String get elifbaLessonTrickyShapesBody;

  /// Lesson 2.3 tip
  ///
  /// In en, this message translates to:
  /// **'Pay special attention to medial ه (ـهـ) and medial ع (ـعـ), as beginners most frequently pause on these two shapes.'**
  String get elifbaLessonTrickyShapesTip;

  /// Lesson 3.1 title
  ///
  /// In en, this message translates to:
  /// **'Fatha (Üstün · ◌َ)'**
  String get elifbaLessonFathaTitle;

  /// Lesson 3.1 body
  ///
  /// In en, this message translates to:
  /// **'Fatha is a small slanted stroke written above a letter. It gives a crisp, short open vowel: light letters sound like a clear \'e/a\', while heavy letters (خ ص ض غ ط ق ظ) take a fuller \'a\' sound.'**
  String get elifbaLessonFathaBody;

  /// Lesson 3.1 tip
  ///
  /// In en, this message translates to:
  /// **'Keep every Fatha short and crisp — avoid stretching it into a long vowel.'**
  String get elifbaLessonFathaTip;

  /// Lesson 3.2 title
  ///
  /// In en, this message translates to:
  /// **'Kasra (Esre · ◌ِ)'**
  String get elifbaLessonKasraTitle;

  /// Lesson 3.2 body
  ///
  /// In en, this message translates to:
  /// **'Kasra is a small slanted stroke placed beneath a letter. It produces a clean, short \'i\' sound (with a slightly deeper resonance on heavy letters).'**
  String get elifbaLessonKasraBody;

  /// Lesson 3.2 tip
  ///
  /// In en, this message translates to:
  /// **'Notice that Kasra is the only primary vowel written below the letter, making it quick to spot.'**
  String get elifbaLessonKasraTip;

  /// Lesson 3.3 title
  ///
  /// In en, this message translates to:
  /// **'Damma (Ötre · ◌ُ)'**
  String get elifbaLessonDammaTitle;

  /// Lesson 3.3 body
  ///
  /// In en, this message translates to:
  /// **'Damma looks like a tiny Waw placed above a letter. It rounds the lips briefly to give a short \'u\' sound.'**
  String get elifbaLessonDammaBody;

  /// Lesson 3.3 tip
  ///
  /// In en, this message translates to:
  /// **'Round your lips briefly for Damma, then release cleanly before moving to the next letter.'**
  String get elifbaLessonDammaTip;

  /// Lesson 3.4 title
  ///
  /// In en, this message translates to:
  /// **'Mixing All Three Harakat'**
  String get elifbaLessonHarakatSyllablesTitle;

  /// Lesson 3.4 body
  ///
  /// In en, this message translates to:
  /// **'Now combine Fatha, Kasra, and Damma inside real three-letter words. Read one letter and its vowel at a time from right to left, then join them smoothly.'**
  String get elifbaLessonHarakatSyllablesBody;

  /// Lesson 3.4 tip
  ///
  /// In en, this message translates to:
  /// **'Give each of the three short vowels equal, unhurried rhythm: none of them should be stretched.'**
  String get elifbaLessonHarakatSyllablesTip;

  /// Lesson 4.1 title
  ///
  /// In en, this message translates to:
  /// **'Double Fatha (İki Üstün · ◌ً)'**
  String get elifbaLessonFathatanTitle;

  /// Lesson 4.1 body
  ///
  /// In en, this message translates to:
  /// **'Tanwin means doubling a short vowel at the end of a noun to add a light \'-n\' sound. Double Fatha adds \'-an / -en\' and is usually accompanied by a silent supporting Alif (ا) or Alif Maqsurah (ى).'**
  String get elifbaLessonFathatanBody;

  /// Lesson 4.1 tip
  ///
  /// In en, this message translates to:
  /// **'Do not read the trailing supporting Alif as a separate letter; focus on the \'-an / -en\' ending on the letter carrying the two strokes.'**
  String get elifbaLessonFathatanTip;

  /// Lesson 4.2 title
  ///
  /// In en, this message translates to:
  /// **'Double Kasra (İki Esre · ◌ٍ)'**
  String get elifbaLessonKasratanTitle;

  /// Lesson 4.2 body
  ///
  /// In en, this message translates to:
  /// **'Double Kasra consists of two small strokes beneath the final letter of a word, adding a clear \'-in\' ending sound.'**
  String get elifbaLessonKasratanBody;

  /// Lesson 4.2 tip
  ///
  /// In en, this message translates to:
  /// **'Hear the clear difference between single Kasra (بِ = bi) and double Kasra (بٍ = bin).'**
  String get elifbaLessonKasratanTip;

  /// Lesson 4.3 title
  ///
  /// In en, this message translates to:
  /// **'Double Damma (İki Ötre · ◌ٌ)'**
  String get elifbaLessonDammatanTitle;

  /// Lesson 4.3 body
  ///
  /// In en, this message translates to:
  /// **'Double Damma appears above the final letter of a word and adds a clean \'-un / -ün\' ending sound.'**
  String get elifbaLessonDammatanBody;

  /// Lesson 4.3 tip
  ///
  /// In en, this message translates to:
  /// **'In different Qur\'an print styles, double Damma can look like two tiny Waws or one Waw with a curved tail — both represent the exact same sound.'**
  String get elifbaLessonDammatanTip;

  /// Lesson 5.1 title
  ///
  /// In en, this message translates to:
  /// **'Sukun / Cezm (◌ْ)'**
  String get elifbaLessonSukunTitle;

  /// Lesson 5.1 body
  ///
  /// In en, this message translates to:
  /// **'Sukun (cezm) is a small circle or open semicircle above a letter showing it has no vowel of its own. You join it directly to the preceding voweled letter to form one closed syllable.'**
  String get elifbaLessonSukunBody;

  /// Lesson 5.1 tip
  ///
  /// In en, this message translates to:
  /// **'Stop cleanly on the sakin letter without adding an accidental \'e\' or \'ı\' vowel after it (for example: \'min\', not \'mine\').'**
  String get elifbaLessonSukunTip;

  /// Lesson 5.2 title
  ///
  /// In en, this message translates to:
  /// **'Shaddah (Şedde · ◌ّ)'**
  String get elifbaLessonShaddahTitle;

  /// Lesson 5.2 body
  ///
  /// In en, this message translates to:
  /// **'Shaddah looks like a small \'w\' above a letter and means the letter is read twice in a row: first silently joined to the previous vowel, then immediately released with its own vowel.'**
  String get elifbaLessonShaddahBody;

  /// Lesson 5.2 tip
  ///
  /// In en, this message translates to:
  /// **'Think of رَبَّ as رَبْ + بَ (rab-be). Watch whether the vowel sits above the Shaddah (Fatha/Damma) or below the Shaddah/letter (Kasra).'**
  String get elifbaLessonShaddahTip;

  /// Lesson 5.3 title
  ///
  /// In en, this message translates to:
  /// **'Combining Cezm & Shaddah'**
  String get elifbaLessonSukunShaddahComboTitle;

  /// Lesson 5.3 body
  ///
  /// In en, this message translates to:
  /// **'Many frequent Qur\'anic words combine Sukun and Shaddah in the same word. Break each word calmly into closed syllables, then connect them smoothly.'**
  String get elifbaLessonSukunShaddahComboBody;

  /// Lesson 5.3 tip
  ///
  /// In en, this message translates to:
  /// **'Notice how the definite prefix الْـ (el-) forms a neat closed syllable right at the start of words like الْحَقُّ.'**
  String get elifbaLessonSukunShaddahComboTip;

  /// Lesson 6.1 title
  ///
  /// In en, this message translates to:
  /// **'Madd with Alif (ا)'**
  String get elifbaLessonMaddAlifTitle;

  /// Lesson 6.1 body
  ///
  /// In en, this message translates to:
  /// **'When an unvoweled Alif (ا) follows a letter with Fatha, it lengthens the Fatha sound smoothly by one natural count (two beats). A tiny vertical stroke (◌ٰ, dagger alif) works the same way in words like رَحْمٰنِ.'**
  String get elifbaLessonMaddAlifBody;

  /// Lesson 6.1 tip
  ///
  /// In en, this message translates to:
  /// **'Remember the rule: Madd Alif itself has no haraka and always follows Fatha.'**
  String get elifbaLessonMaddAlifTip;

  /// Lesson 6.2 title
  ///
  /// In en, this message translates to:
  /// **'Madd with Waw (و) & Ya (ي)'**
  String get elifbaLessonMaddWawYaTitle;

  /// Lesson 6.2 body
  ///
  /// In en, this message translates to:
  /// **'Unvoweled Waw (و) after Damma smoothly lengthens the \'u\' sound (as in نُورٌ). Unvoweled Ya (ي) after Kasra smoothly lengthens the \'i\' sound (as in كَرِيمٌ).'**
  String get elifbaLessonMaddWawYaBody;

  /// Lesson 6.2 tip
  ///
  /// In en, this message translates to:
  /// **'Match each vowel to its lengthening partner: Fatha -> ا, Damma -> و, Kasra -> ي.'**
  String get elifbaLessonMaddWawYaTip;

  /// Lesson 6.3 title
  ///
  /// In en, this message translates to:
  /// **'Short vs Lengthened Sounds'**
  String get elifbaLessonMaddContrastTitle;

  /// Lesson 6.3 body
  ///
  /// In en, this message translates to:
  /// **'In Arabic, stretching or shortening a vowel can change a word\'s meaning. Compare these word pairs side by side to train your eye and ear for natural Madd.'**
  String get elifbaLessonMaddContrastBody;

  /// Lesson 6.3 tip
  ///
  /// In en, this message translates to:
  /// **'This lesson teaches natural Madd (two counts). Longer tajwid madd rules (such as Muttasil or Lazim) belong to intermediate tajwid study after ElifBa.'**
  String get elifbaLessonMaddContrastTip;

  /// Lesson 7.1 title
  ///
  /// In en, this message translates to:
  /// **'Building Complete Words'**
  String get elifbaLessonWordBuildingTitle;

  /// Lesson 7.1 body
  ///
  /// In en, this message translates to:
  /// **'You now know every core symbol needed to decode Arabic words: letters, shapes, harakat, tanwin, sukun, shaddah, and madd. Practice reading each syllable, then the whole word.'**
  String get elifbaLessonWordBuildingBody;

  /// Lesson 7.1 tip
  ///
  /// In en, this message translates to:
  /// **'Read slowly and aloud. Accuracy always comes before speed when building Qur\'an reading confidence.'**
  String get elifbaLessonWordBuildingTip;

  /// Lesson 7.2 title
  ///
  /// In en, this message translates to:
  /// **'Short Qur\'anic Expressions'**
  String get elifbaLessonShortPhrasesTitle;

  /// Lesson 7.2 body
  ///
  /// In en, this message translates to:
  /// **'Apply everything you learned to familiar short phrases and brief verses. Notice how the pieces you practiced fit together naturally on the Qur\'an page.'**
  String get elifbaLessonShortPhrasesBody;

  /// Lesson 7.2 tip
  ///
  /// In en, this message translates to:
  /// **'When reading the Qur\'an next, start with short surahs such as Al-Fatihah and Al-Ikhlas, and continue improving pronunciation with a qualified teacher.'**
  String get elifbaLessonShortPhrasesTip;

  /// Arabic letter Alif name
  ///
  /// In en, this message translates to:
  /// **'Alif'**
  String get elifbaLetterAlif;

  /// Arabic letter Ba name
  ///
  /// In en, this message translates to:
  /// **'Ba'**
  String get elifbaLetterBa;

  /// Arabic letter Ta name
  ///
  /// In en, this message translates to:
  /// **'Ta'**
  String get elifbaLetterTa;

  /// Arabic letter Tha name
  ///
  /// In en, this message translates to:
  /// **'Tha'**
  String get elifbaLetterTha;

  /// Arabic letter Jim name
  ///
  /// In en, this message translates to:
  /// **'Jim'**
  String get elifbaLetterJim;

  /// Arabic letter Ha name
  ///
  /// In en, this message translates to:
  /// **'Ha'**
  String get elifbaLetterHa;

  /// Arabic letter Kha name
  ///
  /// In en, this message translates to:
  /// **'Kha'**
  String get elifbaLetterKha;

  /// Arabic letter Dal name
  ///
  /// In en, this message translates to:
  /// **'Dal'**
  String get elifbaLetterDal;

  /// Arabic letter Dhal name
  ///
  /// In en, this message translates to:
  /// **'Dhal'**
  String get elifbaLetterDhal;

  /// Arabic letter Ra name
  ///
  /// In en, this message translates to:
  /// **'Ra'**
  String get elifbaLetterRa;

  /// Arabic letter Zay name
  ///
  /// In en, this message translates to:
  /// **'Zay'**
  String get elifbaLetterZay;

  /// Arabic letter Sin name
  ///
  /// In en, this message translates to:
  /// **'Sin'**
  String get elifbaLetterSin;

  /// Arabic letter Shin name
  ///
  /// In en, this message translates to:
  /// **'Shin'**
  String get elifbaLetterShin;

  /// Arabic letter Sad name
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get elifbaLetterSad;

  /// Arabic letter Dad name
  ///
  /// In en, this message translates to:
  /// **'Dad'**
  String get elifbaLetterDad;

  /// Arabic letter Tta name
  ///
  /// In en, this message translates to:
  /// **'Ta (Heavy)'**
  String get elifbaLetterTta;

  /// Arabic letter Zza name
  ///
  /// In en, this message translates to:
  /// **'Za (Heavy)'**
  String get elifbaLetterZza;

  /// Arabic letter Ayn name
  ///
  /// In en, this message translates to:
  /// **'Ayn'**
  String get elifbaLetterAyn;

  /// Arabic letter Ghayn name
  ///
  /// In en, this message translates to:
  /// **'Ghayn'**
  String get elifbaLetterGhayn;

  /// Arabic letter Fa name
  ///
  /// In en, this message translates to:
  /// **'Fa'**
  String get elifbaLetterFa;

  /// Arabic letter Qaf name
  ///
  /// In en, this message translates to:
  /// **'Qaf'**
  String get elifbaLetterQaf;

  /// Arabic letter Kaf name
  ///
  /// In en, this message translates to:
  /// **'Kaf'**
  String get elifbaLetterKaf;

  /// Arabic letter Lam name
  ///
  /// In en, this message translates to:
  /// **'Lam'**
  String get elifbaLetterLam;

  /// Arabic letter Mim name
  ///
  /// In en, this message translates to:
  /// **'Mim'**
  String get elifbaLetterMim;

  /// Arabic letter Nun name
  ///
  /// In en, this message translates to:
  /// **'Nun'**
  String get elifbaLetterNun;

  /// Arabic letter Hah name
  ///
  /// In en, this message translates to:
  /// **'Ha (Soft)'**
  String get elifbaLetterHah;

  /// Arabic letter Waw name
  ///
  /// In en, this message translates to:
  /// **'Waw'**
  String get elifbaLetterWaw;

  /// Arabic letter Ya name
  ///
  /// In en, this message translates to:
  /// **'Ya'**
  String get elifbaLetterYa;

  /// Sound clue for Alif
  ///
  /// In en, this message translates to:
  /// **'Long \'a\' carrier; with Hamza/haraka starts a crisp vowel.'**
  String get elifbaSoundAlif;

  /// Sound clue for Ba
  ///
  /// In en, this message translates to:
  /// **'Clear \'b\' sound formed by closing both lips.'**
  String get elifbaSoundBa;

  /// Sound clue for Ta
  ///
  /// In en, this message translates to:
  /// **'Light, crisp \'t\' from the tip of the tongue behind upper teeth.'**
  String get elifbaSoundTa;

  /// Sound clue for Tha
  ///
  /// In en, this message translates to:
  /// **'Soft \'th\' as in \'think\', tongue tip gently at upper teeth.'**
  String get elifbaSoundTha;

  /// Sound clue for Jim
  ///
  /// In en, this message translates to:
  /// **'Clear \'j\' sound as in \'jam\' from the middle of the tongue.'**
  String get elifbaSoundJim;

  /// Sound clue for Ha
  ///
  /// In en, this message translates to:
  /// **'Clean, breathy \'h\' from the middle of the throat (no rasp).'**
  String get elifbaSoundHa;

  /// Sound clue for Kha
  ///
  /// In en, this message translates to:
  /// **'Heavy, slightly raspy \'kh\' from the upper throat.'**
  String get elifbaSoundKha;

  /// Sound clue for Dal
  ///
  /// In en, this message translates to:
  /// **'Light, clear \'d\' from the tongue tip behind upper teeth.'**
  String get elifbaSoundDal;

  /// Sound clue for Dhal
  ///
  /// In en, this message translates to:
  /// **'Soft \'th\' as in \'this\', tongue tip gently between the front teeth.'**
  String get elifbaSoundDhal;

  /// Sound clue for Ra
  ///
  /// In en, this message translates to:
  /// **'Clear rolled \'r\'; sounds fuller with Fatha/Damma and lighter with Kasra.'**
  String get elifbaSoundRa;

  /// Sound clue for Zay
  ///
  /// In en, this message translates to:
  /// **'Sharp, buzzing \'z\' as in \'zoo\'.'**
  String get elifbaSoundZay;

  /// Sound clue for Sin
  ///
  /// In en, this message translates to:
  /// **'Light, crisp \'s\' as in \'sun\'.'**
  String get elifbaSoundSin;

  /// Sound clue for Shin
  ///
  /// In en, this message translates to:
  /// **'Soft \'sh\' sound as in \'shine\'.'**
  String get elifbaSoundShin;

  /// Sound clue for Sad
  ///
  /// In en, this message translates to:
  /// **'Heavy, full-mouthed \'s\' with the back of the tongue raised.'**
  String get elifbaSoundSad;

  /// Sound clue for Dad
  ///
  /// In en, this message translates to:
  /// **'Deep, heavy \'d\' articulated from the side edge of the tongue.'**
  String get elifbaSoundDad;

  /// Sound clue for Tta
  ///
  /// In en, this message translates to:
  /// **'Heavy, emphatic \'t\' with a full-mouth resonance.'**
  String get elifbaSoundTta;

  /// Sound clue for Zza
  ///
  /// In en, this message translates to:
  /// **'Heavy, interdental \'z\' with the tongue tip at the upper teeth.'**
  String get elifbaSoundZza;

  /// Sound clue for Ayn
  ///
  /// In en, this message translates to:
  /// **'Deep voiced throat sound from the middle of the throat.'**
  String get elifbaSoundAyn;

  /// Sound clue for Ghayn
  ///
  /// In en, this message translates to:
  /// **'Heavy voiced throat sound similar to a gentle French \'r\'.'**
  String get elifbaSoundGhayn;

  /// Sound clue for Fa
  ///
  /// In en, this message translates to:
  /// **'Clear \'f\' from upper front teeth touching the lower lip.'**
  String get elifbaSoundFa;

  /// Sound clue for Qaf
  ///
  /// In en, this message translates to:
  /// **'Deep, heavy \'q\' from the very back of the tongue.'**
  String get elifbaSoundQaf;

  /// Sound clue for Kaf
  ///
  /// In en, this message translates to:
  /// **'Light, crisp \'k\' as in \'key\', forward of Qaf.'**
  String get elifbaSoundKaf;

  /// Sound clue for Lam
  ///
  /// In en, this message translates to:
  /// **'Clear \'l\' sound from the front edge of the tongue.'**
  String get elifbaSoundLam;

  /// Sound clue for Mim
  ///
  /// In en, this message translates to:
  /// **'Clear \'m\' formed by gently closing both lips.'**
  String get elifbaSoundMim;

  /// Sound clue for Nun
  ///
  /// In en, this message translates to:
  /// **'Clear \'n\' from the tongue tip against the upper gum ridge.'**
  String get elifbaSoundNun;

  /// Sound clue for Hah
  ///
  /// In en, this message translates to:
  /// **'Gentle, airy \'h\' as in \'hello\', from the lower throat.'**
  String get elifbaSoundHah;

  /// Sound clue for Waw
  ///
  /// In en, this message translates to:
  /// **'Rounded \'w\' formed by rounding the lips forward.'**
  String get elifbaSoundWaw;

  /// Sound clue for Ya
  ///
  /// In en, this message translates to:
  /// **'Clear \'y\' as in \'yes\' from the middle of the tongue.'**
  String get elifbaSoundYa;

  /// Comparison group title for ba/ta/tha
  ///
  /// In en, this message translates to:
  /// **'Ba · Ta · Tha (ب ت ث)'**
  String get elifbaGroupBaTaTha;

  /// Comparison group description for ba/ta/tha
  ///
  /// In en, this message translates to:
  /// **'Same shallow bowl shape: 1 dot below (ب), 2 dots above (ت), 3 dots above (ث).'**
  String get elifbaGroupBaTaThaDesc;

  /// Comparison group title for jim/ha/kha
  ///
  /// In en, this message translates to:
  /// **'Jim · Ha · Kha (ج ح خ)'**
  String get elifbaGroupJimHaKha;

  /// Comparison group description for jim/ha/kha
  ///
  /// In en, this message translates to:
  /// **'Same curved hook: 1 dot inside (ج), no dot (ح), 1 dot above (خ).'**
  String get elifbaGroupJimHaKhaDesc;

  /// Comparison group title for dal/dhal
  ///
  /// In en, this message translates to:
  /// **'Dal · Dhal (د ذ)'**
  String get elifbaGroupDalDhal;

  /// Comparison group description for dal/dhal
  ///
  /// In en, this message translates to:
  /// **'No dot is Dal (د); 1 dot above is soft interdental Dhal (ذ).'**
  String get elifbaGroupDalDhalDesc;

  /// Comparison group title for ra/zay
  ///
  /// In en, this message translates to:
  /// **'Ra · Zay (ر ز)'**
  String get elifbaGroupRaZay;

  /// Comparison group description for ra/zay
  ///
  /// In en, this message translates to:
  /// **'Longer descending curve: no dot is Ra (ر), 1 dot above is Zay (ز).'**
  String get elifbaGroupRaZayDesc;

  /// Comparison group title for sin/shin
  ///
  /// In en, this message translates to:
  /// **'Sin · Shin (س ش)'**
  String get elifbaGroupSinShin;

  /// Comparison group description for sin/shin
  ///
  /// In en, this message translates to:
  /// **'Three teeth: plain is Sin (س); 3 dots above is Shin (ش).'**
  String get elifbaGroupSinShinDesc;

  /// Comparison group title for sad/dad
  ///
  /// In en, this message translates to:
  /// **'Sad · Dad (ص ض)'**
  String get elifbaGroupSadDad;

  /// Comparison group description for sad/dad
  ///
  /// In en, this message translates to:
  /// **'Rounded loop with tail: plain is Sad (ص); 1 dot above is Dad (ض).'**
  String get elifbaGroupSadDadDesc;

  /// Comparison group title for tta/zza
  ///
  /// In en, this message translates to:
  /// **'Ta · Za (ط ظ)'**
  String get elifbaGroupTtaZza;

  /// Comparison group description for tta/zza
  ///
  /// In en, this message translates to:
  /// **'Loop with tall vertical stem: plain is heavy Ta (ط); 1 dot is heavy Za (ظ).'**
  String get elifbaGroupTtaZzaDesc;

  /// Comparison group title for ayn/ghayn
  ///
  /// In en, this message translates to:
  /// **'Ayn · Ghayn (ع غ)'**
  String get elifbaGroupAynGhayn;

  /// Comparison group description for ayn/ghayn
  ///
  /// In en, this message translates to:
  /// **'Open upper curve: plain is Ayn (ع); 1 dot above is Ghayn (غ).'**
  String get elifbaGroupAynGhaynDesc;

  /// Comparison group title for fa/qaf
  ///
  /// In en, this message translates to:
  /// **'Fa · Qaf (ف ق)'**
  String get elifbaGroupFaQaf;

  /// Comparison group description for fa/qaf
  ///
  /// In en, this message translates to:
  /// **'1 dot on a wide shallow line is Fa (ف); 2 dots on a deeper bowl is heavy Qaf (ق).'**
  String get elifbaGroupFaQafDesc;

  /// Articulation group title for the 7 heavy letters
  ///
  /// In en, this message translates to:
  /// **'Heavy (Full-Mouth) Letters'**
  String get elifbaArticulationHeavyTitle;

  /// Articulation group description for heavy letters
  ///
  /// In en, this message translates to:
  /// **'These 7 letters (خ ص ض غ ط ق ظ) are pronounced with a fuller, resonant mouth posture even when carrying short vowels.'**
  String get elifbaArticulationHeavyDesc;

  /// Articulation group title for interdental letters
  ///
  /// In en, this message translates to:
  /// **'Interdental (Soft Tongue-Tip) Letters'**
  String get elifbaArticulationInterdentalTitle;

  /// Articulation group description for interdental letters
  ///
  /// In en, this message translates to:
  /// **'For ث، ذ، ظ, the tip of the tongue gently touches the edge of the upper front teeth — distinct from sharp س، ز، ص.'**
  String get elifbaArticulationInterdentalDesc;

  /// Articulation group title for throat letters
  ///
  /// In en, this message translates to:
  /// **'Throat Letters'**
  String get elifbaArticulationThroatTitle;

  /// Articulation group description for throat letters
  ///
  /// In en, this message translates to:
  /// **'ح، ع، ه، خ، غ originate from different depths of the throat. Listening closely helps distinguish soft ه from clean ح and raspy خ.'**
  String get elifbaArticulationThroatDesc;

  /// AppBar title on ElifBa practice screen
  ///
  /// In en, this message translates to:
  /// **'{module} · Practice'**
  String elifbaPracticeScreenTitle(String module);

  /// Progress counter in ElifBa practice screen
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String elifbaPracticeStepCount(int current, int total);

  /// Practice prompt asking user to pick a letter by name
  ///
  /// In en, this message translates to:
  /// **'Which Arabic letter is \'{letter}\'?'**
  String elifbaPracticePromptByName(String letter);

  /// Practice prompt matching a sound description to a letter
  ///
  /// In en, this message translates to:
  /// **'Which letter matches this pronunciation clue: {sound}'**
  String elifbaPracticePromptBySound(String sound);

  /// Practice prompt identifying a letter from a contextual shape
  ///
  /// In en, this message translates to:
  /// **'Which letter is written in this {position} shape?'**
  String elifbaPracticePromptFromForm(String position);

  /// Practice prompt asking to pick a non-connecting letter
  ///
  /// In en, this message translates to:
  /// **'Which of these letters does NOT connect to the letter after it?'**
  String get elifbaPracticePromptNonConnector;

  /// Practice prompt asking user to read a voweled Arabic item
  ///
  /// In en, this message translates to:
  /// **'How is this Arabic syllable or word read?'**
  String get elifbaPracticePromptReadArabic;

  /// Practice prompt asking user to identify a haraka/tanwin/sukun/shaddah/madd mark
  ///
  /// In en, this message translates to:
  /// **'Which mark or lengthening letter appears in this word?'**
  String get elifbaPracticePromptIdentifyMark;

  /// Practice prompt asking user to combine syllables into a word
  ///
  /// In en, this message translates to:
  /// **'Which word is formed when you combine these parts?'**
  String get elifbaPracticePromptBuildWord;

  /// Gentle positive feedback on correct practice answer
  ///
  /// In en, this message translates to:
  /// **'Well done! That is the right match.'**
  String get elifbaPracticeCorrectFeedback;

  /// Calm non-punitive retry feedback on incorrect practice answer
  ///
  /// In en, this message translates to:
  /// **'Not quite yet — take a calm look at the dots or vowel marks and try another option.'**
  String get elifbaPracticeTryAgainFeedback;

  /// Button to move to the next practice question
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get elifbaPracticeNextQuestion;

  /// Button after the final practice question
  ///
  /// In en, this message translates to:
  /// **'Complete Practice'**
  String get elifbaPracticeFinishButton;

  /// Heading on practice completion summary card
  ///
  /// In en, this message translates to:
  /// **'Practice Completed'**
  String get elifbaPracticeCompleteTitle;

  /// Calm non-judgmental completion summary on practice screen
  ///
  /// In en, this message translates to:
  /// **'You answered {correct} of {total} items on the first try. Every repetition builds calm fluency — feel free to repeat anytime.'**
  String elifbaPracticeCompleteDesc(int correct, int total);

  /// Button to replay the current module's practice
  ///
  /// In en, this message translates to:
  /// **'Practice Again'**
  String get elifbaPracticeRetryButton;

  /// Button advancing from completed practice to the next module
  ///
  /// In en, this message translates to:
  /// **'Next Module'**
  String get elifbaNextModuleButton;

  /// AppBar title on ElifBa sources screen
  ///
  /// In en, this message translates to:
  /// **'ElifBa Scope & Sources'**
  String get elifbaSourcesTitle;

  /// Introductory paragraph on ElifBa sources screen
  ///
  /// In en, this message translates to:
  /// **'IslamFull\'s ElifBa module is designed as a calm, step-by-step introductory guide from recognizing Arabic letters to reading short Qur\'anic words.'**
  String get elifbaSourcesIntro;

  /// Card title explaining original authorship of ElifBa
  ///
  /// In en, this message translates to:
  /// **'Original Authoring & Scope'**
  String get elifbaSourcesOriginalTitle;

  /// Card body explaining original authoring and foundational scope
  ///
  /// In en, this message translates to:
  /// **'All lesson explanations, interactive practice items, layouts, and illustrations in this module were authored originally for IslamFull. No text, graphics, or recordings were copied from external publications. Advanced tajwid rules are intentionally outside this beginner module.'**
  String get elifbaSourcesOriginalDesc;

  /// Card title listing official educational references
  ///
  /// In en, this message translates to:
  /// **'Pedagogical References Consulted'**
  String get elifbaSourcesReferenceTitle;

  /// Description of verified educational references
  ///
  /// In en, this message translates to:
  /// **'The gradual lesson sequence (28 letters, Lam-Alif note, positional shapes, harakat, tanwin, sukun, shaddah, natural madd, and short word reading) was verified against publicly accessible Qur\'an education curricula of the Presidency of Religious Affairs of Türkiye (Diyanet İşleri Başkanlığı).'**
  String get elifbaSourcesReferenceDesc;

  /// External link label to kuran.diyanet.gov.tr/elifba
  ///
  /// In en, this message translates to:
  /// **'Diyanet Elif-Ba Learning Portal'**
  String get elifbaSourcesDiyanetPortalLink;

  /// External link label to Diyanet Education Services ElifBa PDF
  ///
  /// In en, this message translates to:
  /// **'Diyanet — Elif-Bâ Kur\'an Öğreniyorum (PDF)'**
  String get elifbaSourcesDiyanetPdfLink;

  /// External link label to Diyanet Digital library ElifBa reference
  ///
  /// In en, this message translates to:
  /// **'Diyanet Dijital — Tecvidli Kur\'an-ı Kerim Elif-Bâ\'sı'**
  String get elifbaSourcesDiyanetDigitalLink;

  /// Card title explaining audio policy in ElifBa v1
  ///
  /// In en, this message translates to:
  /// **'Audio Policy (Audio-Ready Architecture)'**
  String get elifbaSourcesAudioTitle;

  /// Card body explaining audio policy and future-ready design
  ///
  /// In en, this message translates to:
  /// **'To uphold recitation accuracy and copyright compliance, this first version does not include synthetic TTS or unverified third-party recordings. The data model includes dedicated audio slots so licensed, verified studio recitations can be added cleanly in a future update.'**
  String get elifbaSourcesAudioDesc;

  /// Skip onboarding button
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// Advance to the next onboarding step
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingNext;

  /// Return to the previous onboarding step
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// Finish onboarding and open the home screen
  ///
  /// In en, this message translates to:
  /// **'Start Using IslamFull'**
  String get onboardingStart;

  /// Current onboarding step progress indicator
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingStepProgress(int current, int total);

  /// Welcome headline on the first onboarding step
  ///
  /// In en, this message translates to:
  /// **'Welcome to IslamFull'**
  String get onboardingWelcomeTitle;

  /// Welcome summary on the first onboarding step
  ///
  /// In en, this message translates to:
  /// **'Prayer times, the Quran, Qibla, worship tracking, and ElifBa — calm, ad-free, and offline-first.'**
  String get onboardingWelcomeSubtitle;

  /// Language picker prompt during onboarding
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get onboardingLanguagePrompt;

  /// Location step title during onboarding
  ///
  /// In en, this message translates to:
  /// **'Set Your Prayer Location'**
  String get onboardingLocationTitle;

  /// Location step description during onboarding
  ///
  /// In en, this message translates to:
  /// **'Used locally on your device to calculate accurate prayer times and Qibla direction. Use GPS, choose a city offline, or enter coordinates manually.'**
  String get onboardingLocationDesc;

  /// Button to request GPS device location during onboarding
  ///
  /// In en, this message translates to:
  /// **'Use Device Location'**
  String get onboardingUseDeviceLocation;

  /// Label above offline preset city chips during onboarding
  ///
  /// In en, this message translates to:
  /// **'Or pick a city offline'**
  String get onboardingQuickCitiesLabel;

  /// Confirmation badge showing the selected prayer location
  ///
  /// In en, this message translates to:
  /// **'Selected: {location}'**
  String onboardingLocationSelected(String location);

  /// Preset city chip label for Istanbul
  ///
  /// In en, this message translates to:
  /// **'Istanbul'**
  String get onboardingCityIstanbul;

  /// Preset city chip label for Ankara
  ///
  /// In en, this message translates to:
  /// **'Ankara'**
  String get onboardingCityAnkara;

  /// Preset city chip label for Izmir
  ///
  /// In en, this message translates to:
  /// **'Izmir'**
  String get onboardingCityIzmir;

  /// Preset city chip label for Makkah
  ///
  /// In en, this message translates to:
  /// **'Makkah'**
  String get onboardingCityMakkah;

  /// Preset city chip label for Madinah
  ///
  /// In en, this message translates to:
  /// **'Madinah'**
  String get onboardingCityMadinah;

  /// Preset city chip label for London
  ///
  /// In en, this message translates to:
  /// **'London'**
  String get onboardingCityLondon;

  /// Privacy step title during onboarding
  ///
  /// In en, this message translates to:
  /// **'Your Privacy Comes First'**
  String get onboardingPrivacyTitle;

  /// Privacy step description during onboarding
  ///
  /// In en, this message translates to:
  /// **'IslamFull requires no account, contains no ads or trackers, and keeps your records on your device. You may optionally allow local saving for worship tracking, Quran bookmarks, last-read position, and ElifBa progress.'**
  String get onboardingPrivacyDesc;

  /// Opt-in button to grant religious progress consent during onboarding
  ///
  /// In en, this message translates to:
  /// **'Allow Optional Local Saving'**
  String get onboardingPrivacyAllow;

  /// Status message shown once consent is enabled during onboarding
  ///
  /// In en, this message translates to:
  /// **'Local progress saving enabled'**
  String get onboardingPrivacyAllowed;

  /// Reassurance note that optional progress saving is never mandatory
  ///
  /// In en, this message translates to:
  /// **'You can skip this and still read the Quran, study ElifBa, use Qibla, and view prayer times.'**
  String get onboardingPrivacySkipNote;

  /// Notifications step title during onboarding
  ///
  /// In en, this message translates to:
  /// **'Gentle Local Reminders'**
  String get onboardingNotificationsTitle;

  /// Notifications step description during onboarding
  ///
  /// In en, this message translates to:
  /// **'Optionally enable local notifications on your device for prayer times and the Verse of the Day. You can customize or turn them off anytime in Settings.'**
  String get onboardingNotificationsDesc;

  /// Button to opt in to local notifications during onboarding
  ///
  /// In en, this message translates to:
  /// **'Enable Local Notifications'**
  String get onboardingEnableNotifications;

  /// Confirmation text once local notifications are enabled during onboarding
  ///
  /// In en, this message translates to:
  /// **'Local notifications enabled'**
  String get onboardingNotificationsEnabled;

  /// Search filter tab for surahs
  ///
  /// In en, this message translates to:
  /// **'Surahs'**
  String get quranSearchTabSurahs;

  /// Search filter tab for full-text Quran verses
  ///
  /// In en, this message translates to:
  /// **'Verses'**
  String get quranSearchTabVerses;

  /// Hint displayed before searching Quran verses
  ///
  /// In en, this message translates to:
  /// **'Type at least 2 characters to search across all 6,236 verses, or enter a reference like 2:255.'**
  String get quranSearchVersesMinChars;

  /// Empty state when verse search yields no matches
  ///
  /// In en, this message translates to:
  /// **'No matching verses found.'**
  String get quranSearchNoVersesFound;

  /// Direct jump banner for a surah:ayah reference query
  ///
  /// In en, this message translates to:
  /// **'Go to {surahName} ({surahNumber}:{ayahNumber})'**
  String quranSearchJumpToReference(
      String surahName, int surahNumber, int ayahNumber);

  /// Number of matching Quran verses
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 matching verse} other{{count} matching verses}}'**
  String quranSearchResultsCount(int count);

  /// Caption when Quran verse search results are capped
  ///
  /// In en, this message translates to:
  /// **'Showing top {shown} of {total} matches'**
  String quranSearchShowingTop(int shown, int total);

  /// Tooltip for clearing the search text field
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get quranClearSearch;

  /// Tooltip for copying an ayah to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy verse'**
  String get quranCopyAyah;

  /// SnackBar feedback when an ayah is copied
  ///
  /// In en, this message translates to:
  /// **'Verse copied to clipboard'**
  String get quranAyahCopied;

  /// Tooltip and dialog title for jumping to a specific ayah
  ///
  /// In en, this message translates to:
  /// **'Go to Ayah'**
  String get quranJumpToAyah;

  /// Text field hint inside the Go to Ayah dialog
  ///
  /// In en, this message translates to:
  /// **'Enter ayah number (1–{maxAyah})'**
  String quranJumpToAyahHint(int maxAyah);

  /// Validation error inside the Go to Ayah dialog
  ///
  /// In en, this message translates to:
  /// **'Please enter a number between 1 and {maxAyah}.'**
  String quranJumpToAyahInvalid(int maxAyah);

  /// Confirm button inside the Go to Ayah dialog
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get quranJumpGo;

  /// Footer button to open the previous surah
  ///
  /// In en, this message translates to:
  /// **'Previous Surah'**
  String get quranPreviousSurah;

  /// Footer button to open the next surah
  ///
  /// In en, this message translates to:
  /// **'Next Surah'**
  String get quranNextSurah;

  /// Label for adjusting Quran translation text size
  ///
  /// In en, this message translates to:
  /// **'Translation Size'**
  String get quranTranslationTextSize;

  /// Search input hint on the Duas screen
  ///
  /// In en, this message translates to:
  /// **'Search duas by title or meaning...'**
  String get duasSearchHint;

  /// Filter chip showing all dua categories
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get duasCategoryAll;

  /// Section title and filter label for Quranic Rabbana duas
  ///
  /// In en, this message translates to:
  /// **'Quranic Duas (Rabbana)'**
  String get duasQuranicSection;

  /// Empty state when dua search finds no matches
  ///
  /// In en, this message translates to:
  /// **'No matching duas found.'**
  String get duasNoResults;

  /// Button label/tooltip to copy a dua
  ///
  /// In en, this message translates to:
  /// **'Copy dua'**
  String get duaCopyAction;

  /// SnackBar feedback when a dua is copied
  ///
  /// In en, this message translates to:
  /// **'Dua copied to clipboard'**
  String get duaCopied;

  /// Title for Rabbana dua from Al-Baqarah 2:201
  ///
  /// In en, this message translates to:
  /// **'Goodness in Both Worlds'**
  String get duaRabbanaGoodnessTitle;

  /// Context for Al-Baqarah 2:201 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'A comprehensive Quranic supplication for well-being in this world and the Hereafter.'**
  String get duaRabbanaGoodnessWhen;

  /// Arabic text of Al-Baqarah 2:201 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'رَبَّنَآ ءَاتِنَا فِى ٱلدُّنْيَا حَسَنَةًۭ وَفِى ٱلْءَاخِرَةِ حَسَنَةًۭ وَقِنَا عَذَابَ ٱلنَّارِ'**
  String get duaRabbanaGoodnessArabic;

  /// Transliteration of Al-Baqarah 2:201 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Rabbana atina fid-dunya hasanatan wa fil-akhirati hasanatan wa qina \'adhaban-nar.'**
  String get duaRabbanaGoodnessTransliteration;

  /// Meaning of Al-Baqarah 2:201 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Our Lord, give us good in this world and good in the Hereafter, and protect us from the punishment of the Fire.'**
  String get duaRabbanaGoodnessMeaning;

  /// Source reference for Al-Baqarah 2:201
  ///
  /// In en, this message translates to:
  /// **'Quran, Al-Baqarah 2:201'**
  String get duaRabbanaGoodnessSource;

  /// Title for Rabbana dua from Ali 'Imran 3:8
  ///
  /// In en, this message translates to:
  /// **'Steadfastness of the Heart'**
  String get duaRabbanaSteadfastTitle;

  /// Context for Ali 'Imran 3:8 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Asking Allah to keep the heart firm upon guidance and grant mercy.'**
  String get duaRabbanaSteadfastWhen;

  /// Arabic text of Ali 'Imran 3:8 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً ۚ إِنَّكَ أَنتَ ٱلْوَهَّابُ'**
  String get duaRabbanaSteadfastArabic;

  /// Transliteration of Ali 'Imran 3:8 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Rabbana la tuzigh qulubana ba\'da idh hadaytana wa hab lana min ladunka rahmah, innaka antal-Wahhab.'**
  String get duaRabbanaSteadfastTransliteration;

  /// Meaning of Ali 'Imran 3:8 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Our Lord, do not let our hearts deviate after You have guided us, and grant us Your mercy; for You are the Munificent Bestower.'**
  String get duaRabbanaSteadfastMeaning;

  /// Source reference for Ali 'Imran 3:8
  ///
  /// In en, this message translates to:
  /// **'Quran, Ali \'Imran 3:8'**
  String get duaRabbanaSteadfastSource;

  /// Title for Rabbana dua from Ibrahim 14:40
  ///
  /// In en, this message translates to:
  /// **'Steadfastness in Prayer'**
  String get duaRabbanaPrayerTitle;

  /// Context for Ibrahim 14:40 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Prophet Ibrahim\'s supplication for steadfastness in prayer for oneself and one\'s family.'**
  String get duaRabbanaPrayerWhen;

  /// Arabic text of Ibrahim 14:40 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'رَبِّ ٱجْعَلْنِى مُقِيمَ ٱلصَّلَوٰةِ وَمِن ذُرِّيَّتِى ۚ رَبَّنَا وَتَقَبَّلْ دُعَآءِ'**
  String get duaRabbanaPrayerArabic;

  /// Transliteration of Ibrahim 14:40 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Rabbij-\'alni muqimas-salati wa min dhurriyyati, rabbana wa taqabbal du\'a.'**
  String get duaRabbanaPrayerTransliteration;

  /// Meaning of Ibrahim 14:40 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'My Lord, make me steadfast in prayer and likewise some of my offspring. Our Lord, accept my supplication.'**
  String get duaRabbanaPrayerMeaning;

  /// Source reference for Ibrahim 14:40
  ///
  /// In en, this message translates to:
  /// **'Quran, Ibrahim 14:40'**
  String get duaRabbanaPrayerSource;

  /// Title for Quranic dua from Ta-Ha 20:114
  ///
  /// In en, this message translates to:
  /// **'Seeking Beneficial Knowledge'**
  String get duaRabbanaKnowledgeTitle;

  /// Context for Ta-Ha 20:114 dua
  ///
  /// In en, this message translates to:
  /// **'Before studying, reading the Quran, or seeking beneficial knowledge.'**
  String get duaRabbanaKnowledgeWhen;

  /// Arabic text of Ta-Ha 20:114 dua
  ///
  /// In en, this message translates to:
  /// **'رَّبِّ زِدْنِى عِلْمًۭا'**
  String get duaRabbanaKnowledgeArabic;

  /// Transliteration of Ta-Ha 20:114 dua
  ///
  /// In en, this message translates to:
  /// **'Rabbi zidni \'ilma.'**
  String get duaRabbanaKnowledgeTransliteration;

  /// Meaning of Ta-Ha 20:114 dua
  ///
  /// In en, this message translates to:
  /// **'My Lord, increase me in knowledge.'**
  String get duaRabbanaKnowledgeMeaning;

  /// Source reference for Ta-Ha 20:114
  ///
  /// In en, this message translates to:
  /// **'Quran, Ta-Ha 20:114'**
  String get duaRabbanaKnowledgeSource;

  /// Title for Rabbana dua from Al-Furqan 25:74
  ///
  /// In en, this message translates to:
  /// **'Blessing for Family & Loved Ones'**
  String get duaRabbanaFamilyTitle;

  /// Context for Al-Furqan 25:74 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Praying for peace, joy, and righteousness in one\'s family.'**
  String get duaRabbanaFamilyWhen;

  /// Arabic text of Al-Furqan 25:74 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَٰجِنَا وَذُرِّيَّٰتِنَا قُرَّةَ أَعْيُنٍۢ وَٱجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا'**
  String get duaRabbanaFamilyArabic;

  /// Transliteration of Al-Furqan 25:74 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Rabbana hab lana min azwajina wa dhurriyyatina qurrata a\'yunin waj-\'alna lil-muttaqina imama.'**
  String get duaRabbanaFamilyTransliteration;

  /// Meaning of Al-Furqan 25:74 Rabbana dua
  ///
  /// In en, this message translates to:
  /// **'Our Lord, let our spouses and children be a source of joy for us, and make us good examples for the righteous.'**
  String get duaRabbanaFamilyMeaning;

  /// Source reference for Al-Furqan 25:74
  ///
  /// In en, this message translates to:
  /// **'Quran, Al-Furqan 25:74'**
  String get duaRabbanaFamilySource;

  /// Title for the full religious days calendar screen
  ///
  /// In en, this message translates to:
  /// **'Religious Days Calendar'**
  String get religiousDaysCalendarTitle;

  /// Action button to open the full religious days calendar
  ///
  /// In en, this message translates to:
  /// **'Full calendar'**
  String get religiousDaysViewFullCalendar;

  /// Subtitle for the religious days calendar entry in Info Center
  ///
  /// In en, this message translates to:
  /// **'2027–2028 Türkiye Diyanet kandil, Eid, and religious days calendar'**
  String get religiousDaysMenuDesc;

  /// Filter chip label for showing all religious days categories
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get religiousDaysFilterAll;

  /// Badge label for religious day events earlier than the current date
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get religiousDaysStatusPassed;

  /// Empty state text when no religious days match the chosen filters
  ///
  /// In en, this message translates to:
  /// **'No religious days match the selected filter.'**
  String get religiousDaysNoMatchingEvents;

  /// Section title for the 7-day offline prayer times schedule
  ///
  /// In en, this message translates to:
  /// **'7-Day Prayer Schedule'**
  String get prayerWeeklyScheduleTitle;

  /// Short helper description above the 7-day prayer schedule
  ///
  /// In en, this message translates to:
  /// **'Upcoming 7 days calculated offline for your selected location and calculation method.'**
  String get prayerWeeklyScheduleDesc;

  /// Badge label identifying today in the 7-day prayer schedule
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get prayerTodayLabel;

  /// Tasbih preset for open counting without a fixed phrase
  ///
  /// In en, this message translates to:
  /// **'Free Dhikr'**
  String get tasbihPresetFree;

  /// Tasbih preset label for SubhanAllah
  ///
  /// In en, this message translates to:
  /// **'SubhanAllah'**
  String get tasbihPresetSubhanallah;

  /// Tasbih preset label for Alhamdulillah
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah'**
  String get tasbihPresetAlhamdulillah;

  /// Tasbih preset label for Allahu Akbar
  ///
  /// In en, this message translates to:
  /// **'Allahu Akbar'**
  String get tasbihPresetAllahuAkbar;

  /// Tasbih preset label for La ilaha illallah
  ///
  /// In en, this message translates to:
  /// **'La ilaha illallah'**
  String get tasbihPresetTahlil;

  /// Tasbih preset label for Astaghfirullah
  ///
  /// In en, this message translates to:
  /// **'Astaghfirullah'**
  String get tasbihPresetIstighfar;

  /// Label for the tasbih target selector
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get tasbihTargetLabel;

  /// Number of completed tasbih rounds for the current target
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 rounds} =1{1 round completed} other{{count} rounds completed}}'**
  String tasbihRoundsCompleted(int count);

  /// Total count across completed rounds in the current tasbih session
  ///
  /// In en, this message translates to:
  /// **'Total: {count}'**
  String tasbihTotalCount(int count);

  /// Tooltip for decrementing the digital tasbih count by one
  ///
  /// In en, this message translates to:
  /// **'Decrease by 1'**
  String get tasbihDecrementTooltip;

  /// Card title for offline local JSON backup and restore on Privacy screen
  ///
  /// In en, this message translates to:
  /// **'Local Backup & Restore'**
  String get privacyBackupTitle;

  /// Description of the local JSON backup and restore feature
  ///
  /// In en, this message translates to:
  /// **'Copy your locally saved worship logs, Quran bookmarks, reading progress, ElifBa, and guide progress as offline JSON, or restore a previous backup. No data is ever sent to any server.'**
  String get privacyBackupDesc;

  /// Button label to export local progress as JSON
  ///
  /// In en, this message translates to:
  /// **'Export Backup'**
  String get privacyBackupExportButton;

  /// Button label to restore local progress from a JSON backup
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get privacyBackupImportButton;

  /// Dialog title showing exported JSON backup
  ///
  /// In en, this message translates to:
  /// **'Local JSON Backup'**
  String get privacyBackupExportDialogTitle;

  /// Privacy reminder shown inside the backup export dialog
  ///
  /// In en, this message translates to:
  /// **'This text contains your personal worship and reading records. Keep it in a place you trust.'**
  String get privacyBackupSensitiveNotice;

  /// Action button to copy exported backup JSON to clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy JSON'**
  String get privacyBackupCopyJson;

  /// SnackBar confirmation after copying backup JSON
  ///
  /// In en, this message translates to:
  /// **'Backup JSON copied to clipboard.'**
  String get privacyBackupCopied;

  /// SnackBar notice when user has no saved local progress records yet
  ///
  /// In en, this message translates to:
  /// **'There is no saved local progress to export yet.'**
  String get privacyBackupExportEmpty;

  /// Dialog title for pasting and restoring a JSON backup
  ///
  /// In en, this message translates to:
  /// **'Restore from Backup'**
  String get privacyBackupImportDialogTitle;

  /// Hint text inside the backup restore JSON input field
  ///
  /// In en, this message translates to:
  /// **'Paste a previously exported IslamFull JSON backup here.'**
  String get privacyBackupImportHint;

  /// Confirm button label inside the restore backup dialog
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get privacyBackupImportConfirm;

  /// SnackBar confirmation after successfully restoring a local backup
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 data category restored successfully.} other{{count} data categories restored successfully.}}'**
  String privacyBackupImportSuccess(int count);

  /// Validation error shown when pasted backup JSON is invalid
  ///
  /// In en, this message translates to:
  /// **'Could not validate this IslamFull JSON backup. Please check the text.'**
  String get privacyBackupImportInvalid;

  /// Helper notice shown when local religious progress consent is not granted
  ///
  /// In en, this message translates to:
  /// **'Enable local progress storage permission first to export or restore a backup.'**
  String get privacyBackupRequiresConsent;

  /// Tile title in Preferences to reopen the 4-step setup onboarding flow
  ///
  /// In en, this message translates to:
  /// **'Open Setup Guide'**
  String get prefReplayOnboarding;

  /// Tile subtitle in Preferences for reopening the setup guide
  ///
  /// In en, this message translates to:
  /// **'Review language, location, privacy, and notification steps again'**
  String get prefReplayOnboardingDesc;

  /// Button label to open the searchable offline city and district picker
  ///
  /// In en, this message translates to:
  /// **'Choose City / District'**
  String get cityPickerButton;

  /// Title of the offline city picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Select City or District'**
  String get cityPickerTitle;

  /// Search input hint inside the offline city picker
  ///
  /// In en, this message translates to:
  /// **'Search city, district, or country (e.g. Istanbul, Muş, London)...'**
  String get cityPickerSearchHint;

  /// Empty state text when no offline city matches the search query
  ///
  /// In en, this message translates to:
  /// **'No matching city or district found.'**
  String get cityPickerNoResults;

  /// Section heading for Turkish provinces and districts in the city picker
  ///
  /// In en, this message translates to:
  /// **'Türkiye (Provinces & Districts)'**
  String get cityPickerTurkeySection;

  /// Section heading for international cities in the city picker
  ///
  /// In en, this message translates to:
  /// **'World Cities'**
  String get cityPickerWorldSection;

  /// Informational note shown on Web explaining desktop browser geolocation accuracy
  ///
  /// In en, this message translates to:
  /// **'Desktop browser location relies on Wi-Fi/IP instead of GPS and may report a distant location. If coordinates look wrong, use Choose City / District or Enter Manual Coordinates.'**
  String get locationWebBrowserNote;

  /// SnackBar confirmation after selecting a city or district
  ///
  /// In en, this message translates to:
  /// **'Location updated: {location}'**
  String locationSavedCityFeedback(String location);

  /// Search hint inside the Quran bookmarks screen
  ///
  /// In en, this message translates to:
  /// **'Filter bookmarks by surah...'**
  String get quranBookmarksSearchHint;

  /// Empty state when bookmark filter has no matches
  ///
  /// In en, this message translates to:
  /// **'No bookmarks match your search.'**
  String get quranBookmarksNoResults;

  /// SnackBar confirmation when a Quran bookmark is removed
  ///
  /// In en, this message translates to:
  /// **'Bookmark removed.'**
  String get quranBookmarkRemoved;

  /// Action label to restore a recently removed Quran bookmark
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get quranBookmarkUndo;

  /// Secondary label indicating the currently active prayer window
  ///
  /// In en, this message translates to:
  /// **'Current: {prayer}'**
  String prayerCurrentLabel(String prayer);

  /// Option to choose the central city of a selected Turkish province
  ///
  /// In en, this message translates to:
  /// **'Province Center'**
  String get cityPickerProvinceCenter;

  /// Section heading for districts inside a selected province
  ///
  /// In en, this message translates to:
  /// **'Districts'**
  String get cityPickerDistrictsSection;

  /// Subtitle showing how many districts belong to a province
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 district} other{{count} districts}}'**
  String cityPickerDistrictCount(int count);

  /// Search field hint when viewing districts of a specific province
  ///
  /// In en, this message translates to:
  /// **'Search district in {province}...'**
  String cityPickerDistrictSearchHint(String province);

  /// Tooltip for back button returning from district list to 81 provinces
  ///
  /// In en, this message translates to:
  /// **'Back to provinces'**
  String get cityPickerBackToProvinces;

  /// Label for total zakatable assets before subtracting debts
  ///
  /// In en, this message translates to:
  /// **'Total Zakatable Assets:'**
  String get zakatGrossAssets;

  /// Breakdown line label for entered gold grams multiplied by gram price
  ///
  /// In en, this message translates to:
  /// **'Gold Value'**
  String get zakatGoldValueRow;

  /// Breakdown line label for deductible liabilities
  ///
  /// In en, this message translates to:
  /// **'Deducted Debts:'**
  String get zakatDeductedDebts;

  /// Badge explaining the standard 2.5 percent lunar-year zakat rate
  ///
  /// In en, this message translates to:
  /// **'Applied Rate (2.5% / 1/40)'**
  String get zakatAppliedRate;

  /// Indicates how much net wealth is below the calculated nisab threshold
  ///
  /// In en, this message translates to:
  /// **'Below nisab by {amount}'**
  String zakatNisabShortfall(String amount);

  /// Button label to reset all zakat calculator inputs
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get zakatResetButton;

  /// Subheading inside the zakat result card detailing input totals
  ///
  /// In en, this message translates to:
  /// **'Calculation Breakdown'**
  String get zakatBreakdownTitle;

  /// Live nisab threshold preview shown once the user enters a gold gram price
  ///
  /// In en, this message translates to:
  /// **'Calculated nisab (80.18 g): {amount}'**
  String zakatNisabLiveHint(String amount);

  /// Mode toggle label for standard dhikr counting inside Digital Tasbih
  ///
  /// In en, this message translates to:
  /// **'Dhikr Counter'**
  String get tasbihModeDhikr;

  /// Mode toggle label for the independent Salavat counter inside Digital Tasbih
  ///
  /// In en, this message translates to:
  /// **'Salavat Counter'**
  String get tasbihModeSalavat;

  /// Label for the resettable current Salavat session counter
  ///
  /// In en, this message translates to:
  /// **'Current Session'**
  String get salavatSessionLabel;

  /// Label for the permanently preserved lifetime total Salavat counter
  ///
  /// In en, this message translates to:
  /// **'Permanent Total Salavat'**
  String get salavatLifetimeLabel;

  /// Reassuring note indicating the permanent Salavat total is never cleared by session resets
  ///
  /// In en, this message translates to:
  /// **'Always preserved — never cleared by session resets'**
  String get salavatLifetimeProtectedNote;

  /// Instruction displayed below the Salavat counter circle
  ///
  /// In en, this message translates to:
  /// **'Tap to send salavat'**
  String get salavatTapToCount;

  /// Badge displayed when the Salavat session count reaches or exceeds the selected target
  ///
  /// In en, this message translates to:
  /// **'Session target reached'**
  String get salavatTargetReached;

  /// Action button label to reset only the current Salavat session count
  ///
  /// In en, this message translates to:
  /// **'Reset Session'**
  String get salavatResetSessionButton;

  /// Confirmation text explaining that resetting the Salavat session preserves the permanent lifetime total
  ///
  /// In en, this message translates to:
  /// **'Only the current Salavat session count will be reset to 0. Your permanent total Salavat count will remain preserved.'**
  String get salavatResetSessionConfirm;

  /// Title of the Salavat target and feedback settings sheet
  ///
  /// In en, this message translates to:
  /// **'Salavat Settings'**
  String get salavatSettingsTitle;

  /// Input label for entering a custom Salavat session target
  ///
  /// In en, this message translates to:
  /// **'Custom Target'**
  String get salavatCustomTargetLabel;

  /// Hint text for the custom Salavat target numeric field
  ///
  /// In en, this message translates to:
  /// **'Enter a number (1 - 1,000,000)'**
  String get salavatCustomTargetHint;

  /// Validation error shown for invalid custom Salavat target input
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive number between 1 and 1,000,000.'**
  String get salavatCustomTargetError;

  /// Switch label for haptic feedback upon reaching the Salavat session target
  ///
  /// In en, this message translates to:
  /// **'Vibrate when session target is reached'**
  String get salavatTargetHapticLabel;

  /// Switch subtitle clarifying target feedback never resets either counter
  ///
  /// In en, this message translates to:
  /// **'Alerts you at the target without resetting your session or total.'**
  String get salavatTargetHapticDesc;

  /// Button label to apply a custom Salavat target
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get salavatApplyTarget;

  /// Subtle footer tip explaining that physical tasbih beads can be swiped or tapped
  ///
  /// In en, this message translates to:
  /// **'Swipe or tap beads to advance'**
  String get tasbihPhysicalTapHint;

  /// Subtitle for the Tasbih access shortcut card on the Prayer tab
  ///
  /// In en, this message translates to:
  /// **'Open digital dhikr, Salavat counter, and physical tasbih'**
  String get tasbihShortcutDesc;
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
      <String>['ar', 'en', 'tr'].contains(locale.languageCode);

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
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
