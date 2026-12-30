// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'IslamFull';

  @override
  String get splashLoading => 'Uygulama yükleniyor...';

  @override
  String get generalError =>
      'Beklenmeyen bir hata oluştu. Lütfen tekrar deneyin.';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navPrayer => 'Namaz';

  @override
  String get navQuran => 'Kur\'an';

  @override
  String get navActivity => 'İbadetim';

  @override
  String get prayerTitle => 'Namaz Vakitleri';

  @override
  String get quranTitle => 'Kur\'an-ı Kerim';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get emptyStateDefaultTitle => 'İçerik Bulunmuyor';

  @override
  String get emptyStateDefaultDesc =>
      'Bu bölüm henüz geliştirme aşamasındadır.';

  @override
  String get errorStateDefaultTitle => 'Bir Hata Oluştu';

  @override
  String get retryButton => 'Tekrar Dene';

  @override
  String get prayerFajr => 'İmsak';

  @override
  String get prayerSunrise => 'Güneş';

  @override
  String get prayerDhuhr => 'Öğle';

  @override
  String get prayerAsr => 'İkindi';

  @override
  String get prayerMaghrib => 'Akşam';

  @override
  String get prayerIsha => 'Yatsı';

  @override
  String get prayerNextPrayer => 'Sıradaki Vakit';

  @override
  String get prayerRemainingTime => 'Kalan Süre';

  @override
  String get prayerRefreshButton => 'Vakitleri Yenile';

  @override
  String get locationTitle => 'Konum Ayarları';

  @override
  String get refreshLocation => 'Konumu Güncelle';

  @override
  String get locationUnavailable => 'Konum Bulunamadı';

  @override
  String get timezoneLabel => 'Zaman Dilimi';

  @override
  String get coordinatesLabel => 'Koordinatlar';

  @override
  String get prayerCalculationTitle => 'Hesaplama Yöntemleri';

  @override
  String get calculationMethodLabel => 'Hesaplama Yöntemi';

  @override
  String get asrConventionLabel => 'İkindi Hesaplama Kuralı';

  @override
  String get highLatitudeStrategyLabel => 'Yüksek Enlem Kuralı';

  @override
  String get settingsSaveFailed => 'Ayarlar kaydedilirken hata oluştu.';

  @override
  String get angleBasedLabel => 'Açı Tabanlı';

  @override
  String get oneSeventhLabel => 'Yedide Bir';

  @override
  String get nightMiddleLabel => 'Gecenin Yarısı';

  @override
  String get noneLabel => 'Yok';

  @override
  String get qiblaTitle => 'Kıble Yönü';

  @override
  String get qiblaDirection => 'Yön';

  @override
  String get qiblaLocation => 'Konum';

  @override
  String get qiblaUnavailable =>
      'Kıble yönü hesaplanamıyor. Lütfen konumunuzun ayarlı olduğundan emin olun.';

  @override
  String get qiblaCalculationError =>
      'Kıble yönü hesaplanırken bir hata oluştu.';

  @override
  String get dirNorth => 'K';

  @override
  String get dirNorthEast => 'KD';

  @override
  String get dirEast => 'D';

  @override
  String get dirSouthEast => 'GD';

  @override
  String get dirSouth => 'G';

  @override
  String get dirSouthWest => 'GB';

  @override
  String get dirWest => 'B';

  @override
  String get dirNorthWest => 'KB';

  @override
  String get qiblaDisclaimer =>
      'Bu açı konumunuzdan coğrafi kuzeye göre hesaplanır. Desteklenen telefonlarda aşağıdaki pusula ile yönlenebilirsiniz.';

  @override
  String get qiblaCompassUsageTip =>
      'Telefonu yatay tutup üst kenarını ok yönüne çevirin. Manyetik alanlar ve pusula kalibrasyonu sonucu etkileyebilir.';

  @override
  String get qiblaUndefinedAtKaaba => 'Kâbe\'desiniz. Kıble yönü tanımsızdır.';

  @override
  String get qiblaCompass => 'Kıble Pusulası';

  @override
  String get qiblaHeading => 'Cihaz Yönü';

  @override
  String get qiblaRelativeAngle => 'Göreceli Açı';

  @override
  String turnLeft(String degrees) {
    return '$degrees° sola dönün';
  }

  @override
  String turnRight(String degrees) {
    return '$degrees° sağa dönün';
  }

  @override
  String get qiblaAligned => 'Kıble yönündesiniz';

  @override
  String get compassSensorUnavailable =>
      'Cihazınızda pusula sensörü bulunmuyor.';

  @override
  String get compassUnsupportedPlatform =>
      'Pusula bu platformda desteklenmiyor.';

  @override
  String get compassError => 'Pusula sensörü okunamadı.';

  @override
  String get languageLabel => 'Uygulama Dili';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageArabic => 'Arapça';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeSystem => 'Sistem Varsayılanı';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get methodMWL => 'Müslüman Dünya Birliği';

  @override
  String get methodISNA => 'Kuzey Amerika İslam Cemiyeti';

  @override
  String get methodEgypt => 'Mısır Genel Araştırma Kurumu';

  @override
  String get methodMakkah => 'Ümmül Kura Üniversitesi, Mekke';

  @override
  String get methodKarachi => 'İslam Bilimleri Üniversitesi, Karaçi';

  @override
  String get methodTurkey => 'Diyanet Yaklaşım Profili';

  @override
  String get asrSingleShadowLabel => '1 Gölge Boyu';

  @override
  String get asrDoubleShadowLabel => '2 Gölge Boyu';

  @override
  String get hijriMuharram => 'Muharrem';

  @override
  String get hijriSafar => 'Safer';

  @override
  String get hijriRabiAlAwwal => 'Rebiülevvel';

  @override
  String get hijriRabiAlThani => 'Rebiülahir';

  @override
  String get hijriJumadaAlAwwal => 'Cemaziyelevvel';

  @override
  String get hijriJumadaAlThani => 'Cemaziyelahir';

  @override
  String get hijriRajab => 'Recep';

  @override
  String get hijriShaaban => 'Şaban';

  @override
  String get hijriRamadan => 'Ramazan';

  @override
  String get hijriShawwal => 'Şevval';

  @override
  String get hijriDhuAlQiDah => 'Zilkade';

  @override
  String get hijriDhuAlHijjah => 'Zilhicce';

  @override
  String get quranSearchHint => 'Sure Ara';

  @override
  String get quranNoSurahFound => 'Sure bulunamadı.';

  @override
  String get quranMeccan => 'Mekkî';

  @override
  String get quranMedinan => 'Medenî';

  @override
  String quranAyahCount(int count) {
    return '$count Ayet';
  }

  @override
  String get quranContinueReading => 'Okumaya Devam Et';

  @override
  String get quranAyah => 'Ayet';

  @override
  String get quranBookmarks => 'Yer İmleri';

  @override
  String get quranBookmarkAdd => 'Yer İmine Ekle';

  @override
  String get quranBookmarkRemove => 'Yer İmini Kaldır';

  @override
  String get quranNoBookmarksYet => 'Henüz yer imi yok.';

  @override
  String get quranReaderSettings => 'Okuyucu Ayarları';

  @override
  String get quranTextSize => 'Metin Boyutu';

  @override
  String get quranResetDefault => 'Varsayılana Sıfırla';

  @override
  String get quranShowTranslation => 'Meali Göster';

  @override
  String get quranTranslationUnavailable => 'Meal bulunamadı.';

  @override
  String get homeDailyOverview => 'Günün Özeti';

  @override
  String homeRemaining(String duration) {
    return '$duration kaldı';
  }

  @override
  String homeSavedAyahs(int count) {
    return '$count kayıtlı ayet';
  }

  @override
  String get homeQibla => 'Kıble';

  @override
  String get homeLocationUnavailable => 'Konum bulunamadı';

  @override
  String get descDiyarTurk =>
      'Diyanet Başkanlığı standart namaz ve temkin profili.';

  @override
  String get descMwl =>
      'Avrupa ve Asya\'da yaygın olarak kullanılan standart yöntem.';

  @override
  String get descIsna => 'Kuzey Amerika için standart hesaplama yöntemi.';

  @override
  String get descEgypt => 'Afrika ve Orta Doğu\'daki standart yöntem.';

  @override
  String get descMakkah => 'Arap Yarımadası\'ndaki standart yöntem.';

  @override
  String get activityTitle => 'İbadetlerim';

  @override
  String get activityToday => 'Bugünkü İbadetler';

  @override
  String get activityPrayers => 'Namazlar';

  @override
  String get activityCompleted => 'Tamamlandı';

  @override
  String get activityQuranReading => 'Kur\'an Okuma';

  @override
  String get activityNotRecorded => 'Kayıt Yok';

  @override
  String get activityHistory => 'Geçmiş';

  @override
  String get activityStatistics => 'İstatistikler';

  @override
  String statsDays(int count) {
    return '$count Gün';
  }

  @override
  String get dailyVerseTitle => 'Günün Ayeti';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get notificationsEnabled => 'Bildirimlere İzin Ver';

  @override
  String get prayerReminders => 'Namaz Hatırlatıcı';

  @override
  String prayerNotificationApproaching(String prayerName, int minutes) {
    return '$prayerName vaktine $minutes dakika kaldı.';
  }

  @override
  String get dailyVerseEnabled => 'Günlük Kur\'an Ayeti';

  @override
  String get notificationPermissionDeniedMessage =>
      'Bildirim izni reddedildi. Lütfen cihaz ayarlarından izin verin.';

  @override
  String get activityMotivation =>
      'Bugün kalbinizi ferahlatmak için güzel bir gün.';

  @override
  String get activityHistoryEmptyDesc =>
      'İbadetlerinizi kaydetmeye başladıkça burası manevi yolculuğunuzun haritası olacak.';

  @override
  String get homeShahadaArabic =>
      'أَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا ٱللَّٰهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ ٱللَّٰهِ';

  @override
  String get homeShahadaTransliteration =>
      'Eşhedü en lâ ilâhe illallah ve eşhedü enne Muhammeden Resûlullah.';

  @override
  String get navMenu => 'Menü';

  @override
  String get menuSettingsGroup => 'Uygulama Ayarları';

  @override
  String get menuPersonalizationGroup => 'Kişiselleştirme';

  @override
  String get menuToolsGroup => 'Araçlar ve Bilgi';

  @override
  String get menuAppGroup => 'Uygulama';

  @override
  String get menuAbout => 'Hakkında';

  @override
  String get menuPrivacy => 'Gizlilik ve Yasal Bilgiler';

  @override
  String get zakatTitle => 'Zekât Hesaplama';

  @override
  String get zakatGoldPriceLabel => 'Güncel 1 Gram Altın Fiyatı (TL)';

  @override
  String get zakatAssetsGroup => 'Varlıklarınız (Nisap Kapsamı)';

  @override
  String get zakatCashLabel => 'Nakit Para ve Banka (TL)';

  @override
  String get zakatGoldGramsLabel => 'Sahip Olunan Altın (Gram)';

  @override
  String get zakatTradeGoodsLabel => 'Ticari Mallar (TL)';

  @override
  String get zakatReceivablesLabel => 'Zekâta Tâbi Alacaklar (TL)';

  @override
  String get zakatDebtsGroup => 'Düşülecekler';

  @override
  String get zakatDebtsLabel =>
      'Bu Zekât Yılındaki Borçlar ve Temel İhtiyaçlar (TL)';

  @override
  String get zakatCalculateButton => 'Zekâtı Hesapla';

  @override
  String get zakatResultTitle => 'Hesaplama Sonucu';

  @override
  String get zakatTotalWealth => 'Toplam Net Varlık:';

  @override
  String get zakatNisabAmount => 'Nisap Sınırı (80,18 g):';

  @override
  String get zakatRequiredAmount => 'Tahmini Zekât Tutarı:';

  @override
  String get zakatNotRequired =>
      'Girdiğiniz değerlere göre mevcut net zekâta tâbi varlığınız nisap sınırının altındadır.';

  @override
  String get zakatDiyanetNote =>
      'Bu hesaplayıcı Diyanet İşleri Başkanlığının 80,18 gram altın nisap ölçüsünü ve genel zekât açıklamalarını esas alır. Oturulan ev ve kişisel kullanım aracı gibi temel kullanım varlıkları zekâta tâbi varlık olarak girilmez. Kişisel durumlara ve mezheplere göre ayrıntılı hükümler farklılık gösterebilir.';

  @override
  String get zakatLunarYearTitle => 'Kamerî Yıl Şartı';

  @override
  String get zakatLunarYearConfirmed => 'Bir kamerî zekât yılı tamamlandı';

  @override
  String get zakatLunarYearDesc =>
      'Bu seçeneği yalnızca zekâta tâbi varlığınız nisaba ulaştıktan sonra bir kamerî yıl geçmiş ve mevcut varlığınız hâlen nisap miktarında veya üzerinde ise işaretleyin. Güncel Diyanet yaklaşımına göre zekât yılı içinde elde edilen gelirler mevcut zekâta tâbi birikimle birlikte değerlendirilebilir.';

  @override
  String get zakatLunarYearNotConfirmed =>
      'Mevcut net zekâta tâbi varlığınız nisap tahminine ulaşıyor; ancak kamerî yıl şartı doğrulanmadı. Bu nedenle hesaplayıcı tahmini ödenecek zekât tutarı belirlemiyor.';

  @override
  String get zakatReceivablesHelp =>
      'Borçlu tarafından kabul edilen veya kesin delille ispatlanabilen ve zekât hesabınız açısından dikkate alınması gereken alacakları girin. Tahsili şüpheli veya ümidi kesilmiş alacaklar aynı şekilde değerlendirilmez.';

  @override
  String get zakatDebtsHelp =>
      'Gerçek temel ihtiyaçlarınızı ve bu zekât yılı içinde ödenmesi gereken borçları girin. Uzun vadeli bir borcun yalnızca var olması sebebiyle kalan bakiyesinin tamamını düşmeyin.';

  @override
  String get zakatEstimateNote =>
      'Bu sonuç bir hesaplama yardımcısıdır; kişiye özel fetva değildir. Alacaklar, borçlar, yıl içinde edinilen mallar ve diğer özel durumlar daha ayrıntılı değerlendirme gerektirebilir.';

  @override
  String get zakatGoldPriceRequired => 'Güncel gram altın fiyatını girin.';

  @override
  String get zakatGoldPricePositive =>
      'Sıfırdan büyük bir gram altın fiyatı girin.';

  @override
  String get hajjTitle => 'Hac ve Umre';

  @override
  String get hajjDiyanetInfo =>
      'Türkiye\'deki resmî hac ve umre kayıtları, organizasyon duyuruları ve güncel idari bilgiler için Diyanet İşleri Başkanlığı Hac ve Umre Genel Müdürlüğünün resmî sayfasını kullanabilirsiniz.';

  @override
  String get hajjOfficialLinkButton => 'Diyanet Hac ve Umre Sayfasını Aç';

  @override
  String get aboutAppDescription =>
      'IslamFull, günlük ibadetlerinizi takip etmeniz, Kur\'an okumanız ve manevi hedeflerinize ulaşmanız için geliştirilmiş yerel ve gizlilik odaklı bir İslami yaşam asistanıdır.';

  @override
  String get aboutVersion => 'Sürüm';

  @override
  String get aboutCopyright => '© 2026 IslamFull. Tüm hakları saklıdır.';

  @override
  String get privacyIntroTitle => 'Gizliliğe genel bakış';

  @override
  String get privacyIntroDesc =>
      'IslamFull kullanıcı hesabı gerektirmeden çalışacak şekilde tasarlanmıştır. Bu sayfa mevcut uygulama sürümünün hangi verilere erişebildiğini, hangi bilgilerin cihazınızda kalabildiğini ve hangi işletim sistemi veya harici hizmetlerin devreye girebildiğini açıklar.';

  @override
  String get privacyPublicPolicyTitle => 'Herkese açık gizlilik politikası';

  @override
  String privacyPublicPolicyDesc(String email) {
    return 'IslamFull\'un ayrıntılı Gizlilik Politikası IslamFull web sitesinde herkese açık olarak yayımlanır. Gizlilik iletişimi: $email';
  }

  @override
  String get privacyOpenPolicy => 'Gizlilik Politikasını Aç';

  @override
  String get privacyEmailContact => 'Gizlilik iletişimine e-posta gönder';

  @override
  String get privacyLinkOpenFailed => 'Bağlantı açılamadı.';

  @override
  String get privacyDataTitle => 'Uygulama verileri';

  @override
  String get privacyDataDesc =>
      'Özellik ayarları ve kişisel kullanım kayıtları cihazınızda yerel olarak saklanabilir. Bunlar namaz ayarları ve seçilen konum, bildirim ve görünüm tercihleri, Yeni Müslüman Yolculuğu ilerlemesi, Kur\'an okuma ilerlemesi ve yer imleri, ElifBa öğrenme ilerlemesi, okuyucu ayarları ve ibadet kayıtlarını içerebilir. IslamFull kişisel verileri satmaz ve mevcut uygulama bir IslamFull kullanıcı hesabı gerektirmez.';

  @override
  String get privacyLocationTitle => 'Konum';

  @override
  String get privacyLocationDesc =>
      'Cihaz konumunu kullanmayı istediğinizde IslamFull; namaz vakti hesaplama, kıble yönü ve zaman dilimi seçimi için ön plan konumunu kullanır. Seçilen namaz konumunun hatırlanabilmesi için enlem, boylam, şehir, ülke ve zaman dilimi bilgileri cihazda yerel olarak saklanabilir. Okunabilir yer adı elde etmek amacıyla cihazın veya işletim sisteminin coğrafi kodlama hizmeti kullanılabilir. Bunun yerine koordinatları elle girebilirsiniz. IslamFull sürekli arka plan konumu istemez.';

  @override
  String get privacyNotificationsTitle => 'Bildirimler';

  @override
  String get privacyNotificationsDesc =>
      'Hatırlatıcıları etkinleştirirseniz IslamFull namaz vakitleri, Günün Ayeti ve isteğe bağlı günlük ibadet kaydı bildirimlerini cihazınızda yerel olarak zamanlar. Bildirim izni işletim sistemi tarafından yönetilir. Desteklenen Android sürümlerinde hassas zamanlama ayrıca sistemin tam alarm erişimine bağlı olabilir.';

  @override
  String get privacyStorageTitle => 'Yerel depolama ve güvenlik';

  @override
  String get privacyStorageDesc =>
      'Bazı tercihler ve kayıtlar platform tarafından korunan güvenli depolama kullanılarak saklanır. Diğer özellik durumları da uygulamanın yerel depolama alanında kalabilir. Cihaz güvenliği ile işletim sisteminin yedekleme veya geri yükleme davranışı yerel verileri etkileyebilir.';

  @override
  String get privacyExternalTitle => 'Harici hizmetler ve bağlantılar';

  @override
  String get privacyExternalDesc =>
      'IslamFull okunabilir yer adı elde etmek amacıyla coğrafi kodlama gibi işletim sistemi hizmetlerini kullanabilir. İlgili platform sağlayıcısı bu isteği kendi gizlilik uygulamalarına göre işleyebilir. Diyanet, QuranEnc.com, Tanzil.net ve GitHub (IslamHouse-API) kaynak sayfaları dahil açmayı seçtiğiniz harici bağlantılar hedef hizmetin kendi kullanım şartları ve gizlilik uygulamalarına tabidir.';

  @override
  String get privacyRetentionTitle => 'Saklama ve silme';

  @override
  String get privacyRetentionDesc =>
      'İsteğe bağlı dinî ilerleme kayıtları rızanızı geri çektiğinizde veya eski rıza yeni kapsamı karşılamadığında cihazdan silinir. Diğer yerel uygulama verileri ilgili özellik sıfırlanana, desteklenen yerlerde uygulama depolaması temizlenene veya uygulama kaldırılana kadar kalabilir. İşletim sisteminin yedekleme, geri yükleme, güvenli depolama veya anahtar zinciri davranışı bazı bilgilerin uygulama dışı etkenlerle kalmasına ya da yeniden yüklenmesine neden olabilir. IslamFull şu anda bir IslamFull kullanıcı hesabı veritabanı tutmamaktadır.';

  @override
  String get privacyRightsTitle => 'Gizlilik talepleri';

  @override
  String get privacyRightsDesc =>
      'IslamFull ile ilgili gizlilik ve kişisel veri soruları islamfull.app@gmail.com adresine gönderilebilir. Ayrıntılı herkese açık Gizlilik Politikasına da bu ekrandan ulaşabilirsiniz.';

  @override
  String get privacyReligiousInfoTitle => 'Dinî bilgiler ve hesaplamalar';

  @override
  String get privacyReligiousInfoDesc =>
      'IslamFull eğitim amaçlı dinî içerikler ve hesaplama yardımcıları sunar. Namaz vakitleri, kıble, hicrî tarihler, zekât tahminleri ve rehber içerikleri; hesaplama yöntemi, konum, cihaz verileri ve fıkhî bağlama göre farklılık gösterebilir. Kişiye özel hüküm veya resmî işlem gerektiren konularda bilgiyi Diyanet veya yetkin başka bir merci ile doğrulayın.';

  @override
  String get privacyTermsTitle => 'Uygulamanın kullanımı';

  @override
  String get privacyTermsDesc =>
      'IslamFull bilgilendirme ve kişisel kullanım amaçlı bir yardımcıdır. Hesaplamalar ve rehber içerikleri garanti, kişiye özel fetva, tıbbî tavsiye, finansal tavsiye veya resmî idari karar olarak değerlendirilmemelidir. Uygulamadan yararlanılarak alınan kararların sorumluluğu kullanıcıya aittir.';

  @override
  String get privacyUpdated => 'Son güncelleme: 29 Aralık 2026';

  @override
  String get preferencesTitle => 'Tercihler';

  @override
  String get prefHapticFeedback => 'Dokunmatik Titreşim';

  @override
  String get prefHapticDesc => 'Zikirmatik ve düğmelerde dokunmatik titreşim';

  @override
  String get prefDailyVerse => 'Günün Ayeti';

  @override
  String get prefDailyVerseDesc => 'Ana sayfada günlük ayet gösterimi';

  @override
  String get toolsTitle => 'İslami Araçlar';

  @override
  String get tasbihTitle => 'Zikirmatik';

  @override
  String get tasbihReset => 'Sıfırla';

  @override
  String tasbihGoal(int goal) {
    return 'Hedef: $goal';
  }

  @override
  String get infoCenterTitle => 'Bilgi Merkezi';

  @override
  String get wuduGuideTitle => 'Nasıl Abdest Alınır?';

  @override
  String get wuduStep1Title => '1. Niyet ve Besmele';

  @override
  String get wuduStep1Desc =>
      'Abdest almaya niyet edilir ve \'Eûzü billahis-semî\'il-alîmi mineş-şeytânir-racîm. Bismillâhirrahmânirrahîm\' denilir.';

  @override
  String get wuduStep2Title => '2. Elleri Yıkamak';

  @override
  String get wuduStep2Desc =>
      'Eller bileklere kadar üç kere yıkanır. Parmak aralarının yıkanmasına dikkat edilir.';

  @override
  String get wuduStep3Title => '3. Ağza Su Vermek';

  @override
  String get wuduStep3Desc =>
      'Sağ el ile ağza üç kere su verilerek ağız çalkalanır.';

  @override
  String get wuduStep4Title => '4. Burna Su Vermek';

  @override
  String get wuduStep4Desc =>
      'Sağ el ile burna üç kere su çekilir ve sol el ile sümkürülerek temizlenir.';

  @override
  String get wuduStep5Title => '5. Yüzü Yıkamak';

  @override
  String get wuduStep5Desc =>
      'Alın saç bitiminden çene altına kadar yüz üç kere yıkanır.';

  @override
  String get wuduStep6Title => '6. Kolları Yıkamak';

  @override
  String get wuduStep6Desc =>
      'Önce sağ kol, sonra sol kol dirseklerle beraber üç kere yıkanır.';

  @override
  String get wuduStep7Title => '7. Başı Meshetmek';

  @override
  String get wuduStep7Desc =>
      'Islak elle baş bir defa mesh edilir. Diyanet\'in Hanefî uygulama açıklamasında başın en az dörtte birinin mesh edilmesi yeterli kabul edilir; bu miktar mezheplere göre farklılık gösterebilir.';

  @override
  String get wuduStep8Title => '8. Kulak ve Boynu Meshetmek';

  @override
  String get wuduStep8Desc =>
      'Kulakların içi ve dışı mesh edilir. Diyanet\'in yaygın anlatımında ardından ellerin arkasıyla boyun da mesh edilir. Bu adımdaki bazı ayrıntılar mezheplere göre farklılık gösterebilir.';

  @override
  String get wuduStep9Title => '9. Ayakları Yıkamak';

  @override
  String get wuduStep9Desc =>
      'Önce sağ ayak, sonra sol ayak topuklarla beraber parmak uçlarından başlanarak üç kere yıkanır.';

  @override
  String notificationMinutesBefore(int minutes) {
    return '$minutes dakika önce';
  }

  @override
  String get dailyVerseTime => 'Günün ayeti bildirim saati';

  @override
  String get notificationsUnsupportedPlatform =>
      'Yerel bildirimler bu platformda henüz desteklenmiyor.';

  @override
  String get infoCenterWelcomeTitle => 'Kendi Hızınızda Öğrenin';

  @override
  String get infoCenterWelcomeDesc =>
      'İslam\'ın temellerini ve günlük ibadetleri açık, sade ve adım adım rehberlerle keşfedin.';

  @override
  String get infoCenterLearningGuides => 'Öğrenme Rehberleri';

  @override
  String get infoCenterWorshipGuides => 'İbadet Rehberleri';

  @override
  String get newMuslimJourneyTitle => 'Yeni Müslüman Rehberi';

  @override
  String get newMuslimJourneyMenuDesc =>
      'İslam\'ın temel bilgilerini öğrenmek için sade bir başlangıç yolu.';

  @override
  String get newMuslimJourneyWelcomeTitle => 'Yolculuğunuza Hoş Geldiniz';

  @override
  String get newMuslimJourneySubtitle =>
      'Her şeyi bir anda öğrenmeniz gerekmez. Önce temel bilgilerden başlayın; bilginizi ve ibadetlerinizi adım adım geliştirin.';

  @override
  String get newMuslimJourneyStartHere => 'Buradan Başlayın';

  @override
  String get newMuslimJourneyFoundationsTitle => 'Temel Bilgileri Öğrenin';

  @override
  String get newMuslimJourneyFoundationsDesc =>
      'İslam\'ın beş şartını ve imanın altı esasını öğrenin.';

  @override
  String get newMuslimJourneyWuduTitle => 'Abdesti Öğrenin';

  @override
  String get newMuslimJourneyWuduDesc =>
      'Namaz öncesi temizliğin temel adımlarını öğrenin.';

  @override
  String get newMuslimJourneyPrayerTitle => 'Namazla Tanışın';

  @override
  String get newMuslimJourneyPrayerDesc =>
      'Günlük namaz vakitlerini inceleyin ve beş vakit namazın günlük düzenine aşina olun.';

  @override
  String get newMuslimJourneyQuranTitle => 'Kur\'an-ı Kerim Okuyun';

  @override
  String get newMuslimJourneyQuranDesc =>
      'Kur\'an-ı Kerim\'i, en iyi anladığınız dildeki meal ile birlikte okuyun.';

  @override
  String get newMuslimJourneyNoteTitle => 'Adım Adım İlerleyin';

  @override
  String get newMuslimJourneyNoteBody =>
      'IslamFull temel ve öğretici bir rehber sunar. Kişisel durumunuza özel dinî hükümler veya ayrıntılı konular için güvenilir ve yetkin bir din âlimine danışın.';

  @override
  String get islamFoundationsTitle => 'İslam\'ın Temelleri';

  @override
  String get islamFoundationsMenuDesc =>
      'İslam\'ın beş şartını ve imanın temel esaslarını öğrenin.';

  @override
  String get islamFoundationsIntro =>
      'İslam\'ın şartları temel ibadetleri, imanın esasları ise temel inançları özetler. Bu rehber konuya sade bir başlangıç sunar.';

  @override
  String get fivePillarsTitle => 'İslam\'ın Beş Şartı';

  @override
  String get fivePillarsIntro =>
      'İslam\'ın beş şartı, Müslümanın temel ibadet ve uygulama çerçevesini oluşturur.';

  @override
  String get pillarShahadaTitle => 'Kelime-i Şehadet';

  @override
  String get pillarShahadaDesc =>
      'Allah\'tan başka ibadete layık ilah olmadığına ve Hz. Muhammed\'in Allah\'ın elçisi olduğuna şahitlik etmektir.';

  @override
  String get pillarPrayerTitle => 'Namaz';

  @override
  String get pillarPrayerDesc => 'Beş vakit namazı vakitlerinde eda etmektir.';

  @override
  String get pillarZakatTitle => 'Zekât';

  @override
  String get pillarZakatDesc =>
      'Dinî şartları oluştuğunda malın belirli bir kısmını zekât olarak vermektir.';

  @override
  String get pillarFastingTitle => 'Ramazan Orucu';

  @override
  String get pillarFastingDesc =>
      'Oruçla yükümlü ve gücü yeten kimselerin Ramazan ayında imsak vaktinden güneş batımına kadar oruç tutmasıdır.';

  @override
  String get pillarHajjTitle => 'Hac';

  @override
  String get pillarHajjDesc =>
      'Gücü ve imkânı yeten Müslümanın ömründe bir kez hac ibadetini yerine getirmesidir.';

  @override
  String get articlesOfFaithTitle => 'İmanın Altı Esası';

  @override
  String get articlesOfFaithIntro =>
      'Bu altı esas, İslam inancında geleneksel olarak öğretilen temel iman konularını özetler.';

  @override
  String get faithAllahTitle => 'Allah\'a İman';

  @override
  String get faithAllahDesc =>
      'Allah\'ın varlığına, birliğine ve yalnız O\'nun ibadete layık olduğuna inanmaktır.';

  @override
  String get faithAngelsTitle => 'Meleklere İman';

  @override
  String get faithAngelsDesc =>
      'Allah\'ın yarattığı meleklere ve onlara verilen görevlere inanmaktır.';

  @override
  String get faithBooksTitle => 'Kitaplara İman';

  @override
  String get faithBooksDesc =>
      'Allah\'ın peygamberlerine vahyettiği ilahi kitaplara inanmaktır.';

  @override
  String get faithMessengersTitle => 'Peygamberlere İman';

  @override
  String get faithMessengersDesc =>
      'Allah\'ın insanlara rehber olarak gönderdiği peygamberlere ve elçilere inanmaktır.';

  @override
  String get faithLastDayTitle => 'Ahiret Gününe İman';

  @override
  String get faithLastDayDesc =>
      'Ölümden sonra dirilişe, hesaba ve ahiret hayatına inanmaktır.';

  @override
  String get faithDivineDecreeTitle => 'Kaza ve Kadere İman';

  @override
  String get faithDivineDecreeDesc =>
      'Allah\'ın her şeyi kuşatan ilmine ve takdirine inanırken insanın yaptığı tercihlerden sorumlu olduğunu kabul etmektir.';

  @override
  String get islamFoundationsDisclaimer =>
      'Bu bölüm kısa bir eğitim özeti sunar; ayrıntılı dinî eğitimin veya kişiye özel dinî danışmanlığın yerine geçmez.';

  @override
  String get wuduGuideMenuDesc =>
      'Namaz öncesinde abdestin temel adımlarını takip edin.';

  @override
  String get guidanceSourceNote =>
      'İçerik temeli: T.C. Diyanet İşleri Başkanlığı. Mezhepler arasında farklılık bulunan ayrıntılar ayrıca belirtilmiştir.';

  @override
  String get wuduGuideIntro =>
      'Abdest; namaz ve bazı ibadetlerden önce yapılan hükmî temizliktir. Aşağıdaki uygulama Diyanet\'in yaygın olarak öğrettiği sıra temel alınarak hazırlanmıştır.';

  @override
  String get wuduGuideSchoolNote =>
      'Başın ne kadarının mesh edileceği ve bazı sünnet/âdap ayrıntıları mezheplere göre farklılık gösterebilir.';

  @override
  String get prayerGuideTitle => 'Namaz Nasıl Kılınır?';

  @override
  String get prayerGuideMenuDesc =>
      'Namaza hazırlığı ve temel namaz akışını adım adım öğrenin.';

  @override
  String get prayerGuideShortcutDesc =>
      'Namazın temel hareketlerini ve sırasını öğrenin.';

  @override
  String get prayerGuideIntro =>
      'Bu rehber, namazın temel yapısını öğrenmek için iki rekâtlı namazı başlangıç modeli olarak kullanır.';

  @override
  String get prayerGuidePreparationTitle => 'Namazdan Önce';

  @override
  String get prayerGuidePreparationDesc =>
      'Namazdan önce hadesten ve necasetten temizlik, gerekli yerlerin örtülmesi, namaz vaktinin girmiş olması, kıbleye yönelme ve kılınacak namaza niyet şartlarına dikkat edilir.';

  @override
  String get prayerGuideFarzRakahsTitle => 'Beş Vakit Farz Rekâtları';

  @override
  String get prayerGuideFarzRakahsDesc =>
      'Sabah: 2 • Öğle: 4 • İkindi: 4 • Akşam: 3 • Yatsı: 4';

  @override
  String get prayerGuideTwoRakahTitle => 'Temel İki Rekât Akışı';

  @override
  String get prayerGuideStep1Title => '1. Niyet ve İftitah Tekbiri';

  @override
  String get prayerGuideStep1Desc =>
      'Kılınacak namaza kalben niyet edilir. Ardından \'Allahu ekber\' denilerek namaza başlanır.';

  @override
  String get prayerGuideStep2Title => '2. Kıyam ve Kıraat';

  @override
  String get prayerGuideStep2Desc =>
      'Ayakta kıraat yapılır. Diyanet\'in yaygın iki rekât anlatımında Sübhaneke\'den sonra eûzü-besmele, Fâtiha ve Kur\'an\'dan bir bölüm okunur.';

  @override
  String get prayerGuideStep3Title => '3. Rükû';

  @override
  String get prayerGuideStep3Desc =>
      '\'Allahu ekber\' denilerek rükûya eğilinir. Diyanet\'in yaygın uygulama anlatımında üç defa \'Sübhâne Rabbiye\'l-Azîm\' denilir.';

  @override
  String get prayerGuideStep4Title => '4. Rükûdan Doğrulma';

  @override
  String get prayerGuideStep4Desc =>
      'Rükûdan doğrulurken \'Semi\'allâhü limen hamideh\' denilerek ayağa kalkılır. Tam olarak doğrulup ayakta durulduğunda \'Rabbenâ leke\'l-hamd\' denilerek secdeye geçmeden önce kısa bir süre sükûnetle durulur.';

  @override
  String get prayerGuideStep5Title => '5. İki Secde';

  @override
  String get prayerGuideStep5Desc =>
      '\'Allahu ekber\' denilerek secdeye varılır, ardından \'Allahu ekber\' denilerek kısa bir süre oturulur ve \'Allahu ekber\' denilerek ikinci secde yapılır. Yaygın uygulamada her secdede üç defa \'Sübhâne Rabbiye\'l-A\'lâ\' denilir.';

  @override
  String get prayerGuideStep6Title => '6. İkinci Rekât';

  @override
  String get prayerGuideStep6Desc =>
      '\'Allahu ekber\' denilerek ikinci rekâta kalkılır. Fâtiha ve Kur\'an\'dan bir bölüm okunduktan sonra rükû ve iki secde tekrar edilir.';

  @override
  String get prayerGuideStep7Title => '7. Son Oturuş';

  @override
  String get prayerGuideStep7Desc =>
      'İkinci rekâtın ardından son oturuş için oturulur. Diyanet\'in yaygın öğretiminde burada Ettehiyyâtü ile Salli-Bârik duaları okunur.';

  @override
  String get prayerGuideStep8Title => '8. Selam ile Tamamlama';

  @override
  String get prayerGuideStep8Desc =>
      'Önce sağa, ardından sola dönülerek \'Esselâmü aleyküm ve rahmetullah\' denilir ve namaz tamamlanır.';

  @override
  String get prayerGuideSchoolNote =>
      'Namazın temel rükünleri ortak olmakla birlikte el bağlama yeri, bazı kıraat ve tesbih ayrıntıları ile oturuş biçimi mezheplere göre farklılık gösterebilir. Bu rehber Diyanet\'in Türkiye\'de yaygın öğretimini temel alır ve mezhebe özgü ayrıntıları evrensel hüküm olarak sunmaz.';

  @override
  String get ghuslGuideTitle => 'Gusül Abdesti Nasıl Alınır?';

  @override
  String get ghuslGuideMenuDesc =>
      'Guslün ne zaman gerektiğini ve nasıl yapıldığını adım adım öğrenin.';

  @override
  String get ghuslGuideIntro =>
      'Gusül; hükmî kirlilik hâlinden temizlenmek amacıyla bütün bedenin gerekli şekilde yıkanmasıyla yapılan boy abdestidir.';

  @override
  String get ghuslWhenRequiredTitle => 'Gusül Ne Zaman Gerekir?';

  @override
  String get ghuslWhenRequiredDesc =>
      'Gusül; cünüplük hâlinden sonra, hayızın sona ermesi ve nifasın sona ermesi gibi durumlarda gerekir.';

  @override
  String get ghuslStep1Title => '1. Niyet ve Besmele';

  @override
  String get ghuslStep1Desc =>
      'Gusül ile temizlenmeye niyet edilir ve besmele çekilir.';

  @override
  String get ghuslStep2Title => '2. Elleri ve Maddi Kirliliği Temizlemek';

  @override
  String get ghuslStep2Desc =>
      'Eller yıkanır; vücutta maddi bir kirlilik varsa temizlenir ve avret yerleri yıkanır.';

  @override
  String get ghuslStep3Title => '3. Ağza ve Burna Su Vermek';

  @override
  String get ghuslStep3Desc =>
      'Ağız iyice çalkalanır ve burun su ile temizlenir. Diyanet, bunları bütün bedenin yıkanmasıyla birlikte Hanefî mezhebine göre guslün farzları arasında belirtir.';

  @override
  String get ghuslStep4Title => '4. Namaz Abdesti Almak';

  @override
  String get ghuslStep4Desc =>
      'Namaz abdesti gibi abdest alınır. Gusledilen yerde su birikiyorsa ayaklar guslün sonunda yıkanabilir.';

  @override
  String get ghuslStep5Title => '5. Başı ve Saç Diplerini Yıkamak';

  @override
  String get ghuslStep5Desc =>
      'Başa su dökülür; suyun saç diplerine ve başın tamamına ulaşmasına dikkat edilir.';

  @override
  String get ghuslStep6Title => '6. Bütün Bedeni Yıkamak';

  @override
  String get ghuslStep6Desc =>
      'Bütün beden hiç kuru yer kalmayacak şekilde iyice yıkanır. Suyun ulaşmasının zor olabileceği bölgelere özellikle dikkat edilir.';

  @override
  String get ghuslSchoolNote =>
      'Guslün farzlarıyla ilgili bazı ayrıntılar mezheplere göre farklılık gösterir. Bu rehber Diyanet\'in Hanefî ağırlıklı yaygın anlatımını temel alır ve ortak amaç olan tam hükmî temizliği esas alır.';

  @override
  String get journeyLearningPathTitle => 'Öğrenme Yolunuz';

  @override
  String get journeyLearningPathDesc =>
      'Bu işaretleri yalnızca hangi konuları incelediğinizi ve nereden devam etmek istediğinizi hatırlamak için kullanın. Bunlar puan, ödül veya başarı göstergesi değildir.';

  @override
  String get journeyReviewed => 'İncelendi';

  @override
  String get journeyNotReviewed => 'İşaretlenmedi';

  @override
  String get journeyMarkReviewed => 'İncelendi olarak işaretle';

  @override
  String get journeyRemoveReviewed => 'İşareti kaldır';

  @override
  String get journeyContinueButton => 'Kaldığınız Yerden Devam Edin';

  @override
  String get newMuslimJourneyDuasTitle => 'Günlük Duaları Öğrenin';

  @override
  String get newMuslimJourneyDuasDesc =>
      'Günlük hayatta karşılaşılan durumlar için kaynaklandırılmış temel duaları okuyun.';

  @override
  String get duasTitle => 'Günlük Dualar';

  @override
  String get duasMenuDesc =>
      'Günlük hayatta okunabilecek kısa ve kaynaklandırılmış duaları inceleyin.';

  @override
  String get duasIntro =>
      'İslam geleneğinde yer alan dua ve zikirleri öğrenmek için sade bir başvuru alanı. Kendi hızınızda okuyabilir ve ihtiyaç duyduğunuzda yeniden dönebilirsiniz.';

  @override
  String get duasEverydaySection => 'Günlük Dualar';

  @override
  String get duasAfterPrayerSection => 'Namaz Sonrası';

  @override
  String get duasRecommendationNote =>
      'Bu dua ve zikirler öğrenme ve gönüllü uygulama amacıyla sunulur. Puan, ödül veya başarı sistemi değildir.';

  @override
  String get duaArabicLabel => 'Arapça';

  @override
  String get duaTransliterationLabel => 'Okunuş';

  @override
  String get duaMeaningLabel => 'Anlamı';

  @override
  String get duaSourceLabel => 'Kaynak';

  @override
  String get duaWakeTitle => 'Uyanınca';

  @override
  String get duaWakeWhen => 'Uykudan uyandıktan sonra.';

  @override
  String get duaWakeArabic =>
      'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ';

  @override
  String get duaWakeTransliteration =>
      'Elhamdü lillâhillezî ahyânâ ba\'de mâ emâtenâ ve ileyhi\'n-nüşûr.';

  @override
  String get duaWakeMeaning =>
      'Bizi öldürdükten sonra dirilten Allah\'a hamdolsun. Dönüş yine O\'nadır.';

  @override
  String get duaWakeSource => 'Buhârî, Deavât, 7';

  @override
  String get duaSleepTitle => 'Uyumadan Önce';

  @override
  String get duaSleepWhen => 'Yatağa girerken.';

  @override
  String get duaSleepArabic => 'بِاسْمِكَ أَمُوتُ وَأَحْيَا';

  @override
  String get duaSleepTransliteration => 'Bismike emûtü ve ahyâ.';

  @override
  String get duaSleepMeaning => 'Senin adınla ölür ve dirilirim.';

  @override
  String get duaSleepSource => 'Buhârî, Deavât, 7';

  @override
  String get duaLeavingHomeTitle => 'Evden Çıkarken';

  @override
  String get duaLeavingHomeWhen => 'Evden çıkarken.';

  @override
  String get duaLeavingHomeArabic =>
      'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ';

  @override
  String get duaLeavingHomeTransliteration =>
      'Bismillâhi tevekkeltü alellâh, lâ havle ve lâ kuvvete illâ billâh.';

  @override
  String get duaLeavingHomeMeaning =>
      'Allah\'ın adıyla. Allah\'a tevekkül ettim. Güç ve kuvvet ancak Allah\'ın yardımıyladır.';

  @override
  String get duaLeavingHomeSource => 'Ebû Dâvûd, Edeb, 102-103';

  @override
  String get duaRestroomTitle => 'Tuvalete Girmeden Önce';

  @override
  String get duaRestroomWhen => 'Tuvalete girmeden önce.';

  @override
  String get duaRestroomArabic =>
      'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْخُبُثِ وَالْخَبَائِثِ';

  @override
  String get duaRestroomTransliteration =>
      'Allâhümme innî eûzü bike mine\'l-hubsi ve\'l-habâis.';

  @override
  String get duaRestroomMeaning =>
      'Allah\'ım! Pislikten ve pis şeylerden sana sığınırım.';

  @override
  String get duaRestroomSource => 'Buhârî, Vudû, 9';

  @override
  String get duaAfterMealTitle => 'Yemekten Sonra';

  @override
  String get duaAfterMealWhen => 'Yemek yedikten veya bir şey içtikten sonra.';

  @override
  String get duaAfterMealArabic =>
      'الْحَمْدُ لِلَّهِ الَّذِي أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مِنَ الْمُسْلِمِينَ';

  @override
  String get duaAfterMealTransliteration =>
      'Elhamdü lillâhillezî et\'amenâ ve sekânâ ve cealenâ mine\'l-müslimîn.';

  @override
  String get duaAfterMealMeaning =>
      'Bizi yediren, içiren ve Müslümanlardan kılan Allah\'a hamdolsun.';

  @override
  String get duaAfterMealSource => 'Tirmizî, Deavât, 56';

  @override
  String get duaTravelTitle => 'Yolculuk';

  @override
  String get duaTravelWhen => 'Yolculuğa çıkarken.';

  @override
  String get duaTravelArabic =>
      'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنْقَلِبُونَ اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى وَمِنَ الْعَمَلِ مَا تَرْضَى اللَّهُمَّ هَوِّنْ عَلَيْنَا سَفَرَنَا هَذَا وَاطْوِ عَنَّا بُعْدَهُ اللَّهُمَّ أَنْتَ الصَّاحِبُ فِي السَّفَرِ وَالْخَلِيفَةُ فِي الْأَهْلِ اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنْ وَعْثَاءِ السَّفَرِ وَكَآبَةِ الْمَنْظَرِ وَسُوءِ الْمُنْقَلَبِ فِي الْمَالِ وَالْأَهْلِ';

  @override
  String get duaTravelTransliteration =>
      'Sübhânellezî sehhara lenâ hâzâ ve mâ kunnâ lehû mukrinîn ve innâ ilâ Rabbinâ le-münkalibûn. Allâhümme innâ nes\'elüke fî seferinâ hâze\'l-birre ve\'t-takvâ ve mine\'l-ameli mâ terdâ. Allâhümme hevvin aleynâ seferenâ hâzâ vatvi annâ bu\'dehû. Allâhümme ente\'s-sâhibü fi\'s-seferi ve\'l-halîfetü fi\'l-ehli. Allâhümme innî eûzü bike min va\'sâi\'s-seferi ve keâbeti\'l-manzari ve sûi\'l-münkalebi fi\'l-mâli ve\'l-ehli.';

  @override
  String get duaTravelMeaning =>
      'Bunu bizim hizmetimize veren Allah eksikliklerden münezzehtir. Yoksa biz ona güç yetiremezdik. Şüphesiz Rabbimize döneceğiz. Allah\'ım! Bu yolculuğumuzda senden iyilik, takva ve razı olacağın ameli isteriz. Yolculuğumuzu kolaylaştır, uzaklığı bize yakınlaştır. Yolculukta sahibimiz, ailemiz konusunda vekilimiz sensin. Yolculuğun sıkıntısından, üzücü manzaralardan ve aile ile mala kötü bir şekilde dönmekten sana sığınırım.';

  @override
  String get duaTravelSource => 'Müslim, Hac, 425';

  @override
  String get duaAfterPrayerDhikrTitle => 'Namaz Sonrası Tesbihat';

  @override
  String get duaAfterPrayerDhikrWhen =>
      'Farz namazlardan sonra yapılabilir. Bu tesbihat tavsiye edilen bir zikirdir ve namazın bir parçası değildir.';

  @override
  String get duaAfterPrayerDhikrArabic =>
      'سُبْحَانَ اللَّهِ ×٣٣\nالْحَمْدُ لِلَّهِ ×٣٣\nاللَّهُ أَكْبَرُ ×٣٣\nلَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ';

  @override
  String get duaAfterPrayerDhikrTransliteration =>
      'Sübhânallah ×33\nElhamdülillah ×33\nAllahu ekber ×33\nLâ ilâhe illallâhu vahdehû lâ şerîke leh, lehü\'l-mülkü ve lehü\'l-hamdü ve hüve alâ külli şey\'in kadîr.';

  @override
  String get duaAfterPrayerDhikrMeaning =>
      '33 defa Allah\'ı tesbih etmek, 33 defa Allah\'a hamdetmek ve 33 defa tekbir getirmek tavsiye edilmiştir. Ardından yüze tamamlamak için Allah\'ın birliğini, hükümranlığını ve kudretini ifade eden zikir okunur.';

  @override
  String get duaAfterPrayerDhikrSource => 'Müslim, Mesâcid, 146';

  @override
  String get menuWorshipRecords => 'İbadet Kayıtları';

  @override
  String get ramadanTitle => 'Ramazan';

  @override
  String get ramadanIntro =>
      'Mevcut namaz konumu ve hesaplama ayarlarınıza göre imsak ve iftar vakitlerini sade bir şekilde görüntüleyin.';

  @override
  String get ramadanTodayTimes => 'Bugünün Oruç Vakitleri';

  @override
  String get ramadanImsak => 'İmsak';

  @override
  String get ramadanIftar => 'İftar';

  @override
  String get ramadanUntilImsak => 'İmsaka Kalan';

  @override
  String get ramadanUntilIftar => 'İftara Kalan';

  @override
  String get ramadanUntilTomorrowImsak => 'Yarınki İmsaka Kalan';

  @override
  String get ramadanIftarEntered => 'İftar vakti girdi';

  @override
  String get ramadanTodayIftar => 'Bugünkü İftar';

  @override
  String get ramadanTomorrowImsak => 'Yarınki İmsak';

  @override
  String get ramadanTimesNote =>
      'İmsak ve iftar vakitleri IslamFull\'da seçili olan namaz konumu ve hesaplama yöntemine göre gösterilir.';

  @override
  String get ramadanViewPrayerTimes => 'Namaz Vakitlerini Gör';

  @override
  String get ramadanOutsideTitle => 'Şu anda Ramazan ayında değiliz';

  @override
  String get ramadanOutsideDesc =>
      'Namaz takviminizdeki mevcut Hicrî tarih Ramazan ayı dışında. İhtiyaç duyduğunuzda bu sayfaya yeniden dönebilirsiniz.';

  @override
  String get ramadanUnavailableTitle => 'Oruç vakitleri henüz kullanılamıyor';

  @override
  String get ramadanUnavailableDesc =>
      'Namaz vakti veya Hicrî tarih bilgisi henüz hazır değil. Namaz vakitlerini yenileyip tekrar deneyin.';

  @override
  String get homeDailyVerseLoadFailed => 'Günün ayeti yüklenemedi.';

  @override
  String get ramadanGuideTitle => 'Ramazan Rehberi';

  @override
  String get ramadanGuideMenuDesc =>
      'Oruç, sahur, iftar, teravih, fitre, Kadir Gecesi ve bayram hakkında temel bilgileri öğrenin.';

  @override
  String get ramadanGuideIntro =>
      'Ramazan ibadetleriyle ilgili sık ihtiyaç duyulan temel bilgiler için kısa bir başvuru rehberi. İhtiyaç duyduğunuz konuyu açıp okuyabilirsiniz; bu rehber ibadeti ölçmek veya değerlendirmek için değildir.';

  @override
  String get ramadanGuideFastingTitle => 'Ramazan Orucu';

  @override
  String get ramadanGuideFastingDesc =>
      'Ramazan ayında oruç tutmak, dinen yükümlülük şartlarını taşıyan Müslümanlara farzdır. Günlük oruç imsak yani fecr-i sâdık ile başlar ve güneşin batmasıyla sona erer. Bu süre içinde ibadet niyetiyle yeme, içme ve cinsel ilişkiden uzak durulur. Niyet orucun şartlarındandır. Niyetin zamanı ve geçerli mazeretler gibi bazı ayrıntılar durumlara ve mezheplere göre farklılık gösterebilir.';

  @override
  String get ramadanGuideFastingSource =>
      'Kaynak: Din İşleri Yüksek Kurulu — Orucun Mahiyeti, Farzları, Sünnetleri ve Adabı.';

  @override
  String get ramadanGuideSahurIftarTitle => 'Sahur ve İftar';

  @override
  String get ramadanGuideSahurIftarDesc =>
      'Sahur, imsak vaktinden önce yenilen öğündür. Hz. Peygamber sahura kalkmayı tavsiye etmiş; şüpheli vakte taşırmadan sahuru geciktirmek sünnet kabul edilmiştir. Güneşin battığı ve iftar vaktinin girdiği kesinleştikten sonra iftarın gereksiz yere geciktirilmemesi tavsiye edilir. İftar belirli bir yiyecekle açılmak zorunda değildir; hurma veya su gibi örnekler tavsiye niteliğindedir.';

  @override
  String get ramadanGuideSahurIftarSource =>
      'Kaynak: Din İşleri Yüksek Kurulu — Sahur Yemeğinin Dindeki Önemi; Diyanet Oruç İlmihali.';

  @override
  String get ramadanGuideBreaksFastTitle => 'Orucu Bozan ve Bozmayan Durumlar';

  @override
  String get ramadanGuideBreaksFastDesc =>
      'Oruç vaktinde bilerek yemek, içmek veya cinsel ilişkide bulunmak orucu bozar. Kişi gerçekten oruçlu olduğunu unutarak yer veya içerse orucu bozulmaz; hatırladığı anda bırakıp orucuna devam eder. İlaçlar, enjeksiyonlar, diş tedavileri, tıbbi işlemler ve yanlışlıkla bir şey yutma gibi konularda ise ayrıntılı hükümler bulunur. Kişisel bir sağlık veya fıkıh meselesinde yalnızca kısa bir genel listeye dayanılmamalıdır.';

  @override
  String get ramadanGuideBreaksFastSource =>
      'Kaynak: Din İşleri Yüksek Kurulu — Orucu Bozan ve Bozmayan Haller.';

  @override
  String get ramadanGuideTarawihTitle => 'Teravih Namazı';

  @override
  String get ramadanGuideTarawihDesc =>
      'Teravih, Ramazan gecelerine mahsus nafile bir namazdır. Yatsı namazının farzından sonra kılınır ve sabah namazı vakti girinceye kadar devam eden sürede eda edilebilir. Diyanet\'in yaygın öğretim çerçevesinde kadın ve erkekler için sünnet-i müekkede kabul edilir. Tek başına veya cemaatle kılınabilir.';

  @override
  String get ramadanGuideTarawihSource =>
      'Kaynak: Din İşleri Yüksek Kurulu — Teravih Namazının Hükmü ve Mahiyeti.';

  @override
  String get ramadanGuideFitraFidyaTitle => 'Fitre ve Fidye';

  @override
  String get ramadanGuideFitraFidyaDesc =>
      'Fitre yani fıtır sadakası, Ramazan Bayramı\'na ulaşmayla bağlantılı ve ihtiyaç sahiplerinin bayram sevincine katılmasına katkı sağlayan mali bir ibadettir. Fidye ise farklıdır; oruç konusunda esas olarak yaşlılık veya iyileşme ümidi olmayan hastalık gibi sebeplerle oruç tutma ve daha sonra kaza etme imkânı kalmayan durumlarla ilgilidir. Parasal miktarlar şartlara göre zamanla değişebileceği için eski bir rakama değil güncel resmî miktara bakılmalıdır.';

  @override
  String get ramadanGuideFitraFidyaSource =>
      'Kaynak: Din İşleri Yüksek Kurulu — Fıtır Sadakası ve Oruç Fidyesi açıklamaları.';

  @override
  String get ramadanGuideLaylatQadrTitle => 'Kadir Gecesi';

  @override
  String get ramadanGuideLaylatQadrDesc =>
      'Kadir Gecesi Kur\'an\'da bin aydan daha hayırlı olduğu bildirilen ve Ramazan ayı içinde bulunan mübarek bir gecedir. Hz. Peygamber bu gecenin Ramazan\'ın son on gecesinde, özellikle tek gecelerde aranmasını tavsiye etmiştir. 27. gece yaygın biçimde Kadir Gecesi olarak ihya edilse de rehber bunu kesin olarak bilinen tek tarih şeklinde sunmaz. Kur\'an okumak, namaz, zikir, tövbe ve dua bu geceleri değerlendirme yollarındandır.';

  @override
  String get ramadanGuideLaylatQadrSource =>
      'Kaynak: Kadir Suresi 97/1-5; Diyanet\'in Kadir Gecesi ve Ramazan\'ın son on gecesine ilişkin açıklamaları.';

  @override
  String get ramadanGuideEidTitle => 'Ramazan Bayramı';

  @override
  String get ramadanGuideEidDesc =>
      'Ramazan Bayramı, Ramazan ayının tamamlanmasının ardından gelir. Bayram namazı cemaatle kılınır; namazın fıkhî hükmü ve bazı uygulama ayrıntıları mezheplere göre değişebilir. Fitre bayramdan önce verilebilir ve ihtiyaç sahiplerinin bayram sevincine katılabilmesi için bayram namazından önce verilmesi tavsiye edilmiştir.';

  @override
  String get ramadanGuideEidSource =>
      'Kaynak: Din İşleri Yüksek Kurulu — Fıtır Sadakası ve bayram namazına ilişkin açıklamalar.';

  @override
  String get ramadanGuideImportantNoteTitle =>
      'Kişisel değerlendirme gereken durumlar';

  @override
  String get ramadanGuideImportantNote =>
      'Hastalık, gebelik, emzirme, yolculuk, ilaç kullanımı ve tıbbi işlemler kişiye özel değerlendirme gerektirebilir. Sağlıkla ilgili kişisel kararlar için yetkin bir sağlık uzmanına; ayrıntılı dinî hüküm için güvenilir bir dinî mercie başvurun. Bazı ayrıntılarda mezhepler arasında da farklılık bulunabilir.';

  @override
  String get ramadanGuideSourceNote =>
      'Temel dinî kaynak: Diyanet İşleri Başkanlığı ve Din İşleri Yüksek Kurulu. Bu ekran kısa bir öğrenme ve başvuru rehberidir; kişiye özel fetvanın yerine geçmez.';

  @override
  String get qurbanTitle => 'Kurban';

  @override
  String get qurbanIntro =>
      'Kurban Bayramı günlerinde yerine getirilen udhiyye kurbanıyla ilgili yükümlülük, kurbanlık hayvanlar, hisseler, kesim zamanı, vekâlet ve paylaşım gibi temel bilgileri öğrenin.';

  @override
  String get qurbanScopeNote =>
      'Bu bölüm Kurban Bayramı günlerinde kesilen udhiyye kurbanına odaklanır. Hacla ilgili hedy, adak ve diğer kurban türlerinin ayrı hükümleri bulunmaktadır.';

  @override
  String get qurbanGuideTitle => 'Kurban Rehberi';

  @override
  String get qurbanGuideMenuDesc =>
      'Udhiyye kurbanı, kurbanlık şartları, hisseler, kesim zamanı ve vekâlet hakkında temel bilgileri öğrenin.';

  @override
  String get qurbanGuideIntro =>
      'Kurban Bayramı\'nda yerine getirilen udhiyye ibadetinin ortak temel esaslarını sade biçimde açıklayan kısa bir rehberdir. Ayrıntılı hükümler mezhebe ve kişisel duruma göre farklılık gösterebilir.';

  @override
  String get qurbanGuideTopicsTitle => 'Kurban Konuları';

  @override
  String get qurbanGuideMeaningTitle => 'Kurbanın Anlamı ve Amacı';

  @override
  String get qurbanGuideMeaningDesc =>
      'Udhiyye, Allah\'a yakınlaşmak ve O\'nun rızasını kazanmak amacıyla belirli şartları taşıyan bir hayvanın Kurban Bayramı\'nın belirlenmiş günlerinde ibadet niyetiyle kesilmesidir. Temel amaç yalnızca et elde etmek değil; ibadet, şükür ve paylaşmadır.';

  @override
  String get qurbanGuideResponsibilityTitle =>
      'Kimler İçin Yükümlülük Söz Konusudur?';

  @override
  String get qurbanGuideResponsibilityDesc =>
      'Kurbanın fıkhî hükmü mezheplere göre farklılık gösterir. Hanefî mezhebinde akıl sağlığı yerinde, ergen, mukim ve temel ihtiyaçlarıyla borçları dışında nisap miktarı mala sahip Müslüman için udhiyye kurbanı vâciptir. Fakihlerin çoğunluğu ise imkânı bulunan kimseler için sünnet-i müekkede kabul eder.';

  @override
  String get qurbanGuideAnimalsTitle => 'Kurbanlık Hayvanlar ve Yaşları';

  @override
  String get qurbanGuideAnimalsDesc =>
      'Udhiyye olarak koyun, keçi, sığır, manda ve deve kurban edilebilir. Kamerî yıl esasına göre deve normal olarak beş; sığır ve manda iki; koyun ve keçi bir yaşını doldurmuş olmalıdır. Altı ayını tamamlayan koyun, bir yaşını doldurmuş gibi gelişmiş olması hâlinde kurban olabilir. Hayvanın ayrıca sağlıklı ve kurbana engel kusurlardan uzak olması gerekir.';

  @override
  String get qurbanGuideSharesTitle => 'Hisse ve Ortak Kurban';

  @override
  String get qurbanGuideSharesDesc =>
      'Koyun veya keçi bir kişi adına kurban edilir. Sığır, manda ve deve ise bir kişiden yedi kişiye kadar ortak kesilebilir; her kişinin hissesi en az yedide bir olmalıdır. Ortakların kurbana ibadet niyetiyle katılması gerekir.';

  @override
  String get qurbanGuideTimeTitle => 'Kurban Kesim Zamanı';

  @override
  String get qurbanGuideTimeDesc =>
      'Diyanet\'in yaygın Hanefî anlatımında udhiyye kurbanının kesim zamanı bayramın birinci günü bayram namazından sonra başlar ve üçüncü gün güneş batıncaya kadar devam eder. Şâfiî mezhebinde ise dördüncü gün güneş batıncaya kadar kurban kesilebilir.';

  @override
  String get qurbanGuideProxyTitle => 'Vekâlet ve Bağış';

  @override
  String get qurbanGuideProxyDesc =>
      'Kişi gerekli vekâleti vererek kurbanının satın alınması, kesilmesi ve dağıtılması işlemlerini başka bir kişiye veya kuruma yaptırabilir. Uygun bir hayvan fiilen kurban edilmeden yalnızca para bağışlamak ise udhiyye ibadetini yerine getirmiş olmaz.';

  @override
  String get qurbanGuideMeatTitle => 'Kurban Etinin Değerlendirilmesi';

  @override
  String get qurbanGuideMeatDesc =>
      'Kurban etinin ev halkı, akraba ve komşular ile ihtiyaç sahipleri arasında paylaşılması tavsiye edilmiştir. Dağıtıma ilişkin ayrıntılar mezheplere göre farklılık gösterebilir. Kurbanın eti, derisi veya başka bir kısmı kesim hizmetinin ücreti olarak verilmemelidir.';

  @override
  String get qurbanGuideMisconceptionsTitle => 'Yaygın Yanlış Bilgiler';

  @override
  String get qurbanGuideMisconceptionsDesc =>
      'Evli olmamak, şartları taşıyan bir kişinin kurban kesmesine engel değildir. Büyükbaş kurbanda ortak sayısının mutlaka üç, beş veya yedi gibi tek sayı olması gerekmez. Hayvanın yaşı güvenilir biçimde biliniyorsa ayrıca \'kapak atmış\' olması şart değildir.';

  @override
  String get qurbanGuideSchoolNote =>
      'Bu rehber ortak temel bilgileri ve kısa bir yönlendirmeyi sunar. Ayrıntılı hükümler mezhebe, kurban türüne ve kişinin durumuna göre farklılık gösterebilir.';

  @override
  String get qurbanGuideSourceNote =>
      'Dinî bilgiler öncelikle Diyanet İşleri Başkanlığı ve Din İşleri Yüksek Kurulunun yayımladığı bilgiler esas alınarak hazırlanmıştır.';

  @override
  String qurbanSeasonDhulHijjahDayTitle(int day) {
    return 'Zilhicce · $day. Gün';
  }

  @override
  String get qurbanSeasonDhulHijjahDesc =>
      'Mevcut dinî tarih Zilhicce\'nin ilk sekiz günü içindedir. Arefe 9 Zilhicce, Kurban Bayramı ise 10 Zilhicce\'de başlar.';

  @override
  String get qurbanSeasonArafahTitle => 'Arefe Günü';

  @override
  String get qurbanSeasonArafahDesc =>
      'Bugün 9 Zilhicce\'dir. Kurban Bayramı 10 Zilhicce\'de başlar.';

  @override
  String qurbanSeasonEidDayTitle(int day) {
    return 'Kurban Bayramı · $day. Gün';
  }

  @override
  String get qurbanSeasonEidDesc =>
      'Mevcut dinî tarih, Kurban Bayramı günleri olan 10–13 Zilhicce arasındadır.';

  @override
  String get qurbanGuidesTitle => 'Kurban ve Bayram Rehberleri';

  @override
  String get qurbanEidGuideTitle => 'Zilhicce ve Kurban Bayramı Rehberi';

  @override
  String get qurbanEidGuideMenuDesc =>
      'Zilhicce\'nin ilk günleri, Arefe, bayram namazı ve teşrik tekbirleri hakkında temel bilgileri öğrenin.';

  @override
  String get qurbanEidGuideIntro =>
      'Kurban Bayramı çevresindeki gün ve ibadetler hakkında kısa bir rehberdir. Mezhepler arasında farklılık gösteren uygulamalar tek ve evrensel bir yöntemmiş gibi sunulmaz.';

  @override
  String get qurbanEidGuideTopicsTitle => 'Zilhicce ve Bayram';

  @override
  String get qurbanEidFirstDaysTitle => 'Zilhicce\'nin İlk Günleri';

  @override
  String get qurbanEidFirstDaysDesc =>
      'Zilhicce\'nin ilk on günü salih ameller açısından faziletli kabul edilir. İlk dokuz günde oruç tutmak müstehaptır; isteyen bu günlerin tamamını veya bir kısmını oruçlu geçirebilir. 10 Zilhicce Kurban Bayramı\'nın birinci günüdür ve oruç günü değildir.';

  @override
  String get qurbanEidArafahTitle => 'Arefe Günü';

  @override
  String get qurbanEidArafahDesc =>
      'Arefe, Zilhicce\'nin dokuzuncu günüdür. Hac ibadetini yerine getirmeyenler için bu gün oruç tutmak özellikle teşvik edilmiştir. Arafat\'ta vakfe yapan hacıların ise hac ibadetlerini daha güçlü biçimde yerine getirebilmeleri için oruç tutmamaları daha uygun görülmüştür.';

  @override
  String get qurbanEidDaysTitle => 'Kurban Bayramı Günleri';

  @override
  String get qurbanEidDaysDesc =>
      'Kurban Bayramı 10–13 Zilhicce günlerini kapsar. Bu günler ibadet, Allah\'ı anma, yakınlarla ilgilenme ve paylaşma günleridir. Kurban Bayramı günlerinde oruç tutulmaz.';

  @override
  String get qurbanEidPrayerTitle => 'Bayram Namazı';

  @override
  String get qurbanEidPrayerDesc =>
      'Bayram namazı iki rekâttır; ezan ve kamet okunmaz, bayram hutbesi namazdan sonra okunur. Hanefî mezhebinde şartlarını taşıyanlar için vâciptir ve cemaatle kılınır. Yaygın Hanefî uygulamasında her rekâtta üç ilave tekbir bulunur. Diğer mezheplerde namazın hükmü ile ilave tekbirlerin sayısı ve yeri farklılık gösterebilir; Şâfiî mezhebinde bayram namazı sünnet-i müekkede kabul edilir.';

  @override
  String get qurbanEidTashriqTitle => 'Teşrik Tekbirleri';

  @override
  String get qurbanEidTashriqDesc =>
      'Hanefîlerde tercih edilen görüşe göre Arefe günü sabah namazından Kurban Bayramı\'nın dördüncü günü ikindi namazına kadar, ikindi de dâhil olmak üzere 23 farz namazın ardından birer defa teşrik tekbiri getirmek kadın ve erkek Müslümanlara vâciptir. Şâfiî mezhebinde ise teşrik tekbirleri sünnet kabul edilir.';

  @override
  String get qurbanEidTashriqTextTitle => 'Teşrik Tekbiri';

  @override
  String get qurbanEidTashriqText =>
      'Allâhü ekber, Allâhü ekber. Lâ ilâhe illallâhü vallâhü ekber. Allâhü ekber ve lillâhi\'l-hamd.';

  @override
  String get qurbanEidSchoolNote =>
      'Bu rehber kısa bir yönlendirme sunar. Bayram namazı, ilave tekbirler ve ilgili hükümler mezheplere göre farklılık gösterebilir. Ayrıntılı uygulamada bağlı bulunduğunuz cemaatin uygulamasını takip edebilir veya yetkin dinî kaynaklara başvurabilirsiniz.';

  @override
  String get hajjHubIntro =>
      'Haccın ortak temel kavramlarını ve umrenin temel akışını öğrenin. Ayrıntılı hükümler mezhebe, hac türüne ve kişinin durumuna göre farklılık gösterebilir.';

  @override
  String get hajjLearnTitle => 'Hac ve Umre Rehberleri';

  @override
  String get hajjOfficialInfoTitle => 'Resmî Bilgiler';

  @override
  String get hajjOfficialLinkError => 'Diyanet Hac ve Umre sayfası açılamadı.';

  @override
  String get hajjFundamentalsTitle => 'Haccın Temelleri';

  @override
  String get hajjFundamentalsMenuDesc =>
      'İhram, mikat, tavaf, sa\'y, Arafat, Müzdelife ve Mina gibi temel kavramları öğrenin.';

  @override
  String get hajjFundamentalsIntro =>
      'Bu rehber hac sırasında karşılaşılan temel mekân ve ibadetleri tanıtır. Kişiye özel fetva veya gün gün eksiksiz hac programı değildir.';

  @override
  String get hajjFundamentalsTopicsTitle => 'Temel Kavramlar';

  @override
  String get hajjFundamentalsMeaningTitle => 'Haccın Anlamı ve Yükümlülüğü';

  @override
  String get hajjFundamentalsMeaningDesc =>
      'Hac İslam\'ın beş temel esasından biridir ve dinen gerekli imkân ve şartları taşıyan Müslümana ömründe bir defa farzdır. Hac menâsiki belirlenen hac döneminde Mekke ve çevresindeki ilgili mekânlarda yerine getirilir.';

  @override
  String get hajjFundamentalsIhramTitle => 'İhram ve Mikat';

  @override
  String get hajjFundamentalsIhramDesc =>
      'İhram, kişinin hac veya umre ibadetine niyet ederek girdiği ibadet hâlidir. Mikat sınırları dışından hac veya umre amacıyla gelenler ilgili mikatı geçmeden ihrama girerler. Hanefî öğretiminde niyet ve telbiye birlikte ihramın rüknü kabul edilirken diğer mezheplerde telbiyenin fıkhî hükmü farklıdır.';

  @override
  String get hajjFundamentalsTawafTitle => 'Tavaf';

  @override
  String get hajjFundamentalsTawafDesc =>
      'Tavaf, Hacer-i Esved hizasından başlanarak Kâbe sola alınmak suretiyle Kâbe\'nin etrafında yedi defa dönmektir. Hacda farklı tavaf türleri bulunur; ziyaret veya ifâza tavafı haccın rükünlerindendir.';

  @override
  String get hajjFundamentalsSayTitle => 'Sa\'y';

  @override
  String get hajjFundamentalsSayDesc =>
      'Sa\'y, Safa ile Merve arasında Safa\'dan başlayıp Merve\'de bitecek şekilde toplam yedi şavt olarak yapılır. Sa\'yın fıkhî sınıflandırması ve bazı ayrıntılı şartları mezheplere göre farklılık gösterir.';

  @override
  String get hajjFundamentalsArafatTitle => 'Arafat';

  @override
  String get hajjFundamentalsArafatDesc =>
      'Geçerli vakti içinde Arafat\'ta vakfe yapmak haccın rüknüdür. Geçerli Arafat vakfesinin kaçırılması hâlinde o yıl hac tamamlanmış olmaz.';

  @override
  String get hajjFundamentalsMuzdalifahTitle => 'Müzdelife';

  @override
  String get hajjFundamentalsMuzdalifahDesc =>
      'Arafat\'tan sonra hac menâsikinin bir parçası olarak Müzdelife\'ye geçilir. Müzdelife vakfesinin fıkhî hükmü ve geçerli zamanının ayrıntıları, özellikle asgari süre bakımından mezheplere göre farklılık gösterir.';

  @override
  String get hajjFundamentalsMinaTitle => 'Mina ve Cemreler';

  @override
  String get hajjFundamentalsMinaDesc =>
      'Mina, hac günlerindeki birçok menâsikin merkezidir ve cemrelere taş atma burada yerine getirilir. Bu uygulamaların zamanı, sırası ve ayrıntılı hükümleri güne, hac türüne ve mezhebe göre değişebilir.';

  @override
  String get hajjFundamentalsReleaseTitle => 'Tıraş ve İhramdan Çıkış';

  @override
  String get hajjFundamentalsReleaseDesc =>
      'Haccın uygun aşamasında saçın tıraş edilmesi veya kısaltılması ihram yasaklarından çıkış sürecinin bir parçasıdır. Kurban, cemre, tıraş ve tavaf arasındaki sıra ile bu sıranın değiştirilmesinin fıkhî sonuçları mezheplere göre ayrıntıda farklılık gösterir.';

  @override
  String get hajjFundamentalsSchoolNote =>
      'Bu ekran haccın ortak temel kavramlarını tanıtır. Kesin sıra ve ayrıntılı hükümler hac türüne, mezhebe ve kişisel duruma göre değişebilir. Hac türleri ve gün gün uygulama ayrı rehberlerde ele alınmaktadır.';

  @override
  String get hajjUmrahSourceNote =>
      'Dinî bilgiler öncelikle Diyanet İşleri Başkanlığı ve Din İşleri Yüksek Kurulunun yayımladığı bilgiler esas alınarak hazırlanmıştır.';

  @override
  String get umrahGuideTitle => 'Umre Rehberi';

  @override
  String get umrahGuideMenuDesc =>
      'İhram, tavaf, sa\'y ve ihramdan çıkıştan oluşan temel umre akışını öğrenin.';

  @override
  String get umrahGuideIntro =>
      'Umre; ihram, tavaf, sa\'y ve ihramdan çıkış etrafında şekillenen kısa bir ibadet akışına sahiptir. Bu rehber, mezhebe özgü ayrıntıları evrensel hüküm gibi sunmadan ortak temel akışı açıklar.';

  @override
  String get umrahGuideStepsTitle => 'Temel Umre Sırası';

  @override
  String get umrahGuideStep1Title => '1. İhrama Girin';

  @override
  String get umrahGuideStep1Desc =>
      'İlgili mikat sınırını geçmeden önce umre için ihrama girilir. İhram yalnızca ihram kıyafetini giymek değil, niyetle girilen bir ibadet hâlidir. Telbiye ve bazı ihram hükümlerinin ayrıntıları mezheplere göre farklılık gösterir.';

  @override
  String get umrahGuideStep2Title => '2. Tavaf Yapın';

  @override
  String get umrahGuideStep2Desc =>
      'Kâbe\'nin etrafında yedi şavt umre tavafı yapılır. Tavaf, bütün mezheplere göre umrenin temel unsurlarındandır.';

  @override
  String get umrahGuideStep3Title => '3. Sa\'y Yapın';

  @override
  String get umrahGuideStep3Desc =>
      'Safa ile Merve arasında toplam yedi şavt yapılır: Safa\'dan Merve\'ye dört, Merve\'den Safa\'ya üç geçiş yapılarak Merve\'de tamamlanır. Sa\'yın ayrıntılı fıkhî hükmü mezheplere göre farklılık gösterir.';

  @override
  String get umrahGuideStep4Title => '4. Saçı Kesip İhramdan Çıkın';

  @override
  String get umrahGuideStep4Desc =>
      'Umre menâsiki tamamlandıktan sonra duruma uygun şekilde saç tıraş edilir veya kısaltılır ve ihramdan çıkılır. Kesilecek miktar ve ayrıntılı hükümler kişisel duruma ve mezhebe göre farklılık gösterebilir.';

  @override
  String get umrahGuideSchoolNote =>
      'Bu ekran temel öğrenme akışıdır; kişiye özel fetva değildir. Eksik menâsik, hastalık, hayız hâli, mikat hatası, ceza gerektiren durumlar veya diğer özel hâller daha ayrıntılı dinî değerlendirme gerektirir.';

  @override
  String get hajjTypesTitle => 'Hac Türleri';

  @override
  String get hajjTypesMenuDesc =>
      'İfrad, temettu ve kırân haccını karşılaştırarak temel farklarını öğrenin.';

  @override
  String get hajjTypesIntro =>
      'Hac; ifrad, temettu veya kırân şeklinde eda edilebilir. Temel farklar umrenin hacla birlikte yapılıp yapılmaması, iki ibadet arasında ihramdan çıkılıp çıkılmaması ve şükür kurbanı yükümlülüğü etrafında oluşur.';

  @override
  String get hajjTypesThreeTitle => 'Üç Hac Türü';

  @override
  String get hajjTypeIfradTitle => 'İfrad Haccı';

  @override
  String get hajjTypeIfradDesc =>
      'İfrad, aynı hac mevsiminin bir parçası olarak umre yapılmadan yalnız hac ibadetinin eda edilmesidir. Kişi hac niyetiyle ihrama girer ve ilgili hac menâsiki boyunca ihramını sürdürür. Yalnız ifrad haccı yapmış olması sebebiyle şükür kurbanı gerekmez.';

  @override
  String get hajjTypeTamattuTitle => 'Temettu Haccı';

  @override
  String get hajjTypeTamattuDesc =>
      'Temettu haccında kişi hac mevsiminde önce umre için ihrama girer, umresini tamamlayıp ihramdan çıkar. Arafat\'tan önce yeniden hac için ihrama girer. İlgili şartlar çerçevesinde temettu haccı yapanın şükür kurbanı kesmesi gerekir.';

  @override
  String get hajjTypeQiranTitle => 'Kırân Haccı';

  @override
  String get hajjTypeQiranDesc =>
      'Kırân haccında umre ve hacca birlikte niyet edilerek tek ihrama girilir. Umre menâsiki tamamlandıktan sonra ihramdan çıkılmadan aynı ihramla hacca devam edilir. İlgili şartlar çerçevesinde kırân haccı yapanın şükür kurbanı kesmesi gerekir.';

  @override
  String get hajjTypesNote =>
      'Üç hac türü haccın temel menâsikinde birleşmekle birlikte niyet, ihram ve umre-hac ilişkisi bakımından farklıdır. Bir hac türünden diğerine geçiş ve özel durumların hükümleri mezheplere göre ayrıntı içerir; fiilî hac uygulamanızda yetkin rehberliğe başvurun.';

  @override
  String get hajjDaysTitle => 'Hac Günleri';

  @override
  String get hajjDaysMenuDesc =>
      '8–13 Zilhicce arasındaki temel hac menâsikini kısa bir akışla öğrenin.';

  @override
  String get hajjDaysIntro =>
      'Bu ekran temel hac günlerini öğrenmek için hazırlanmış bir genel bakıştır. Canlı seyahat programı değildir; kesin hareket saatleri, ruhsatlar ve bazı menâsikin sırası mezhebe, hac türüne, sağlık durumuna, yoğunluğa ve resmî organizasyon talimatlarına göre değişebilir.';

  @override
  String get hajjDaysFlowTitle => 'Temel Hac Akışı';

  @override
  String get hajjDay8Title => '8 Zilhicce · Terviye Günü';

  @override
  String get hajjDay8Desc =>
      'Temettu haccı yapanlar henüz girmedilerse bu gün veya daha önce yeniden hac ihramına girerler. Yerleşik hac akışında hac günlerine hazırlanılır ve Arafat öncesinde Mina yönüne intikal edilir.';

  @override
  String get hajjDay9Title => '9 Zilhicce · Arefe';

  @override
  String get hajjDay9Desc =>
      'Geçerli vakti içinde Arafat\'ta vakfe yapmak haccın rüknüdür. Arafat\'tan sonra Müzdelife\'ye geçilir ve Müzdelife vakfesi hac menâsikinin bir parçası olarak yerine getirilir. Ayrıntılı zaman hükümleri mezheplere göre farklılık gösterir.';

  @override
  String get hajjDay10Title => '10 Zilhicce · Bayramın Birinci Günü';

  @override
  String get hajjDay10Desc =>
      'Yaygın akışta Akabe cemresine taş atma, temettu veya kırân yapanlar için şükür kurbanı, saçın tıraş edilmesi veya kısaltılması ve ziyaret tavafı yer alır. Bu işlemlerin sırasının fıkhî hükmü mezheplere göre farklıdır; güncel Diyanet fetva ve uygulaması her sıra değişikliğini ceza gerektiren bir ihlal olarak değerlendirmeyen görüş yönündedir.';

  @override
  String get hajjDays11And12Title => '11–12 Zilhicce · Teşrik Günleri';

  @override
  String get hajjDays11And12Desc =>
      'Bu günler Mina ve cemre görevlerinin devam ettiği günlerdir. Hac menâsikinin bir parçası olarak üç cemre taşlanır. Geçerli zamanların ayrıntıları ve özellikle izdiham, hastalık veya güç yetirememe hâllerindeki ruhsatlar farklılık gösterebilir.';

  @override
  String get hajjDay13Title => '13 Zilhicce · Son Teşrik Günü';

  @override
  String get hajjDay13Desc =>
      'Bazı hacılar Mina görevlerini daha önce tamamlamış olabilir. Mina\'da kalmaya devam edenler için bayramın dördüncü gününde de cemre görevleri söz konusu olabilir. Bu yükümlülüğün hangi andan itibaren doğduğu mezheplere göre değiştiği için uygulama kişiye özel otomatik hüküm üretmez.';

  @override
  String get hajjDaysNote =>
      'Bu ekranı eğitsel bir yol haritası olarak kullanın. Kafile görevlisinin yönlendirmesi, güncel resmî hac talimatları ve yetkin dinî rehberlik yerine geçmez. Özellikle vakitler, izdiham sebebiyle verilen ruhsatlar ve ceza gerektiren durumlar kişisel değerlendirme gerektirir.';

  @override
  String get ihramRulesTitle => 'İhram Kuralları';

  @override
  String get ihramRulesMenuDesc =>
      'İhramın ne olduğunu ve ihram süresince dikkat edilen temel yasakları öğrenin.';

  @override
  String get ihramRulesIntro =>
      'İhram yalnızca bir kıyafet değil, hac veya umre için girilen bir ibadet hâlidir. İhram süresince normalde helal olan bazı davranışlar geçici olarak yasak hâle gelir. Bir ihlalin sonucu yapılan davranışa, şartlara ve mezhebe göre değişebilir.';

  @override
  String get ihramRulesTopicsTitle => 'İhramlıyken';

  @override
  String get ihramRulesMeaningTitle => 'İhram Bir İbadet Hâlidir';

  @override
  String get ihramRulesMeaningDesc =>
      'İhram, hac veya umre için yapılan dinî niyetle başlar. Hanefî öğretiminde niyet ve telbiye birlikte ihramın rüknü kabul edilirken diğer mezheplerde telbiyenin fıkhî hükmü farklıdır. Yalnız ihram kıyafetini giymek, ihram hâlinin tamamını ifade etmez.';

  @override
  String get ihramRulesClothingTitle => 'Giyim';

  @override
  String get ihramRulesClothingDesc =>
      'İhramlıyken giyimle ilgili hükümler kadın ve erkek için farklıdır. Erkekler normal vücuda göre biçimlendirilmiş giysileri bırakıp izâr ve ridâ olarak bilinen ihram örtülerini kullanırlar. Kadınlar için özel iki parçalı ihram kıyafeti bulunmaz ve normal tesettür ölçülerine uygun kıyafetlerini sürdürürler. Özel örtünme, tıbbi destek veya zorunluluk durumları ayrıca değerlendirilmelidir.';

  @override
  String get ihramRulesHairNailsTitle => 'Saç, Tüy ve Tırnaklar';

  @override
  String get ihramRulesHairNailsDesc =>
      'Saç veya vücut tüylerini bilerek gidermek ve tırnakları kesmek ihram süresindeki yasaklar arasındadır. Kendiliğinden kopma, tıbbi zorunluluk ve yapılan işlemin miktarı hükmü etkileyebileceğinden uygulama otomatik ceza hesabı yapmaz.';

  @override
  String get ihramRulesFragranceTitle => 'Koku ve Bakım Ürünleri';

  @override
  String get ihramRulesFragranceDesc =>
      'Güzel kokulanmak amacıyla parfüm veya koku kullanmak ihramlıyken yasaktır. Süslenmek amacıyla kullanılan bazı bakım ürünleri de ihram hükümlerine konu olabilir. Gerçek bir tedavi için kullanılan ilaç, merhem ve kremler ise ayrıca değerlendirilir.';

  @override
  String get ihramRulesCleanlinessTitle => 'Banyo ve Temizlik';

  @override
  String get ihramRulesCleanlinessDesc =>
      'İhramlı olmak banyo veya gusül almaya engel değildir. Kokusuz temizlik ürünlerini tercih etmek basit bir ihtiyattır. Diyanet açıklamalarında normal temizlik amacı ile özellikle kokulanma amacı birbirinden ayrılmaktadır.';

  @override
  String get ihramRulesIntimacyTitle => 'Eşler Arasındaki Yakınlık';

  @override
  String get ihramRulesIntimacyDesc =>
      'Cinsel ilişki ihramla bağlantılı ciddi yasaklardan biridir. Hacda bazı ilgili yasaklar ilk tahallülden sonra bile farz olan ziyaret tavafı yapılıncaya kadar devam edebilir. Gerçekleşmiş bir olayın hükmü kişiye özel dinî değerlendirme gerektirir.';

  @override
  String get ihramRulesPenaltyNote =>
      'Bu ekranı kendi cezanızı belirlemek için kullanmayın. İhram yasağı ihlalinin sonucu davranışın türüne, miktarına, süresine, kasıt veya unutmaya, zorunluluğa, hac türüne ve mezhebe göre değişebilir.';

  @override
  String get hajjSpecialCasesTitle => 'Hac ve Umrede Sık Karşılaşılan Durumlar';

  @override
  String get hajjSpecialCasesMenuDesc =>
      'Sık yapılan hataları ve özel dinî değerlendirme gerektiren durumları inceleyin.';

  @override
  String get hajjSpecialCasesIntro =>
      'Bazı hac ve umre sorularına tek bir genel kuralla güvenli cevap verilemez. Bu rehber sık karşılaşılan durumları açıklar ve genel bir kontrol listesinin yeterli olmadığı noktaları gösterir.';

  @override
  String get hajjSpecialCasesTopicsTitle => 'Sık Karşılaşılan Durumlar';

  @override
  String get hajjSpecialMiqatTitle => 'Mikat İhramsız Geçildi';

  @override
  String get hajjSpecialMiqatDesc =>
      'Hac veya umre niyetiyle ilgili mikatı ihrama girmeden geçen kişinin bundan sonra ne yapacağı, sonrasında hangi işlemleri yaptığına bağlıdır. Menâsike başlamadan geçerli bir mikata dönmek hükmü etkileyebilir. Uygulamadan ceza tahmini yapmak yerine mümkünse devam etmeden önce yetkin dinî rehberliğe başvurun.';

  @override
  String get hajjSpecialMenstruationTitle => 'Âdet veya Lohusalık Hâli';

  @override
  String get hajjSpecialMenstruationDesc =>
      'Âdet veya lohusalık hâli kadının ihrama girmesine engel değildir. Ancak tavaf için ayrı taharet hükümleri bulunur ve sonuçlar mezhebe ve olayın şartlarına göre farklılaşabilir. Hac veya umrenin tamamen iptal olduğunu varsaymak yerine yetkin rehberlik alın.';

  @override
  String get hajjSpecialForgottenViolationTitle =>
      'Bir Yasak Unutarak veya Bilmeden İhlal Edildi';

  @override
  String get hajjSpecialForgottenViolationDesc =>
      'Unutmanın veya hükmü bilmemenin sonucu bütün mezheplerde aynı değildir. Hanefî, Mâlikî, Şâfiî ve Hanbelî değerlendirmeleri farklılaşabilir ve bazı mezhepler yasak türleri arasında da ayrım yapar. Ne olduğunu kaydedin; ne kesinlikle ceza yok ne de kesinlikle ceza vardır şeklinde kendi başınıza hüküm vermeyin.';

  @override
  String get hajjSpecialMedicalNeedTitle => 'Hastalık veya Tıbbi İhtiyaç';

  @override
  String get hajjSpecialMedicalNeedDesc =>
      'İhram sebebiyle gerekli tıbbi tedavi terk edilmemelidir. İlaçlar ve tedavi amacıyla kullanılan kremler, süslenme amacıyla kullanılan ürünlerden farklı değerlendirilir. Tedavi normalde yasak olan bir işlemi gerektiriyorsa önce gerekli sağlık hizmeti alınmalı, dinî sonucu ayrıca değerlendirilmelidir.';

  @override
  String get hajjSpecialCrowdingTitle =>
      'İzdiham, Yaşlılık veya Fiziksel Güçlük';

  @override
  String get hajjSpecialCrowdingDesc =>
      'Hac hükümlerinde gerçek güçlükler için ruhsatlar bulunabilir. Güncel Diyanet rehberliğinde aşırı izdiham, yaşlılık veya hastalık nedeniyle ziyaret tavafının ertelenmesi otomatik olarak ceza gerektiren bir durum sayılmamaktadır. Fiilî uygulamada resmî organizasyon talimatlarını ve yetkin dinî rehberliği takip edin.';

  @override
  String get hajjSpecialEarlyHaircutTitle => 'Saç Erken Kesildi';

  @override
  String get hajjSpecialEarlyHaircutDesc =>
      'Saçın kesilmiş olması her durumda hac veya umrenin tamamlandığı ya da geçerli biçimde ihramdan çıkıldığı anlamına gelmez. Hüküm, o ana kadar hangi menâsikin tamamlandığına ve mezhebe göre değişebilir. İbadetin bittiğini varsayarak devam etmek yerine duruma özel rehberlik alın.';

  @override
  String get hajjSpecialCasesNote =>
      'Bu rehber özellikle ceza belirlemekten kaçınır. Bir menâsik atlandıysa, sırası değiştiyse veya hastalık, âdet hâli, izdiham ya da ihram yasağı ihlali söz konusuysa güncel resmî bilgileri ve olayın tamamını değerlendirebilecek yetkin dinî rehberliği kullanın.';

  @override
  String get manualLocationTitle => 'Konumu Elle Belirle';

  @override
  String get manualLocationDescription =>
      'Cihazınız kesin bir konum sağlayamıyorsa güvendiğiniz bir haritadan enlem ve boylam bilgilerini girin.';

  @override
  String get manualLocationButton => 'Koordinatları Elle Gir';

  @override
  String get manualLatitudeLabel => 'Enlem';

  @override
  String get manualLongitudeLabel => 'Boylam';

  @override
  String get manualCoordinateRequired => 'Geçerli bir sayı girin.';

  @override
  String get manualLatitudeRange => 'Enlem -90 ile 90 arasında olmalıdır.';

  @override
  String get manualLongitudeRange => 'Boylam -180 ile 180 arasında olmalıdır.';

  @override
  String get manualLocationSave => 'Bu Konumu Kullan';

  @override
  String get manualLocationSaveFailed =>
      'Bu konum kaydedilemedi. Koordinatları kontrol edip tekrar deneyin.';

  @override
  String get locationAccuracyInsufficientMessage =>
      'Cihazınızın sağladığı konum, güvenilir namaz vakitleri için fazla yaklaşık. Tekrar deneyin veya koordinatları elle girin.';

  @override
  String get locationServiceDisabledMessage =>
      'Bu cihazda konum hizmetleri kapalı.';

  @override
  String get locationPermissionDeniedMessage =>
      'Konum izni verilmedi. Konum erişimine izin verebilir veya koordinatları elle girebilirsiniz.';

  @override
  String get locationPermissionDeniedForeverMessage =>
      'Konum erişimi sistem veya tarayıcı ayarlarında engellenmiş. İzni buradan değiştirebilir veya koordinatları elle girebilirsiniz.';

  @override
  String get locationTimeoutMessage =>
      'Yeterince kesin bir konum zamanında alınamadı. Tekrar deneyin veya koordinatları elle girin.';

  @override
  String get locationInvalidCoordinatesMessage =>
      'Konum koordinatları geçerli değil.';

  @override
  String get locationTimezoneErrorMessage =>
      'Bu konumun zaman dilimi belirlenemedi.';

  @override
  String get locationSaveFailedMessage => 'Seçilen konum kaydedilemedi.';

  @override
  String get prayerLocationUnavailableMessage =>
      'Namaz vakitlerinin hesaplanabilmesi için bir konum gereklidir. Cihaz konumunu yenileyin veya koordinatları elle girin.';

  @override
  String get privacyReligiousProgressTitle =>
      'İsteğe bağlı dinî ilerleme kayıtları';

  @override
  String get privacyReligiousProgressDesc =>
      'İsteğe bağlı yerel dinî ilerleme kaydı; İbadetim işaretlerini (özel hedefler ve günlük notlar dahil), Yeni Müslüman Yolculuğu ziyaret/inceleme bilgilerini, Kur\'an\'da son okunan ayeti, yer imlerini ve ElifBa öğrenme ilerlemesini kapsar. Rıza vermeden Kur\'an okuyabilir, ElifBa çalışabilir ve diğer özellikleri kullanabilirsiniz. Bu kayıtlar IslamFull hesabına veya analiz hizmetine gönderilmez. Rızanızı istediğiniz zaman geri çekerek kayıtları cihazınızdan silebilirsiniz. Rıza kapsamı değişirse eski izin otomatik geçerli sayılmaz; yeni izin verilmeden önce önceki yerel dinî ilerleme kayıtları silinir.';

  @override
  String get privacyReligiousProgressAllow => 'Yerel ilerleme kaydına izin ver';

  @override
  String get privacyReligiousProgressWithdraw =>
      'Rızayı geri çek ve ilerlemeyi sil';

  @override
  String get privacyReligiousProgressWithdrawConfirmTitle =>
      'Yerel dinî ilerleme kayıtları silinsin mi?';

  @override
  String get privacyReligiousProgressWithdrawConfirmDesc =>
      'Bu işlem İbadetlerim, Yeni Müslüman Yolculuğu, ElifBa öğrenme ilerlemesi, Kur\'an son okunan ayeti ve yer imlerini bu cihazdan siler; yeni yerel ilerleme kaydını durdurur ve isteğe bağlı ibadet hatırlatıcısını kapatır. Kur\'an okumaya, ElifBa derslerine, öğrenme rehberlerine ve namaz vakitlerine erişim devam eder.';

  @override
  String get privacyReligiousProgressActionFailed =>
      'Gizlilik tercihi güncellenemedi. Lütfen tekrar deneyin.';

  @override
  String get activityReligiousProgressConsentDesc =>
      'Bu bölümde günlük namaz, Kur\'an okuma, zikir, oruç, kişisel ibadet hedefleri ve notlarınızı kaydetmek için isteğe bağlı yerel ilerleme kaydına izin verin. Bu kayıtlar yalnızca bu cihazda saklanır ve IslamFull\'u kullanmak için zorunlu değildir.';

  @override
  String get journeyReligiousProgressConsentDesc =>
      'IslamFull, hangi öğrenme adımlarını ziyaret ettiğinizi veya incelendi olarak işaretlediğinizi yalnızca bu cihazda hatırlayabilir. Yeni Müslüman Yolculuğu ilerlemesinin kaydedilmesi isteğe bağlıdır; öğrenme rehberleri bu izin verilmeden de kullanılabilir.';

  @override
  String get quranLocalProgressConsentDesc =>
      'Son okuduğunuz ayeti ve yer imlerinizi cihazınızda hatırlamak için isteğe bağlı yerel ilerleme kaydına izin verebilirsiniz. İzin vermeden de Kur\'an okuyabilirsiniz.';

  @override
  String get quranBookmarkConsentRequired =>
      'Yer imi kaydetmek için Gizlilik bölümünden isteğe bağlı yerel ilerleme kaydına izin verin.';

  @override
  String get locationOpenDeviceSettings => 'Konum ayarlarını aç';

  @override
  String get locationOpenAppSettings => 'Uygulama ayarlarını aç';

  @override
  String prayerNotificationAtTime(String prayerName) {
    return '$prayerName vakti girdi.';
  }

  @override
  String get homeLocationSetupTitle => 'Konumunuzu belirleyin';

  @override
  String get homeLocationSetupDescription =>
      'Namaz vakitlerini ve kıble yönünü hesaplamak için konum bilginize ihtiyacımız var. İsterseniz koordinatları elle de girebilirsiniz.';

  @override
  String get homeUseCurrentLocation => 'Mevcut konumumu kullan';

  @override
  String get homeNotificationSetupTitle => 'Namaz vakitlerini kaçırmayın';

  @override
  String get homeNotificationSetupDescription =>
      'Namazdan önce hatırlatma ve vakit girdiğinde bildirim almak için bildirimlere izin verin. Bu tercihi daha sonra Ayarlar\'dan değiştirebilirsiniz.';

  @override
  String get homeEnableNotifications => 'Bildirimleri etkinleştir';

  @override
  String get homeNotificationLater => 'Şimdi değil';

  @override
  String get tasbihDigitalTab => 'Dijital';

  @override
  String get tasbihPhysicalTab => 'Gerçek Tesbih';

  @override
  String get tasbihResetConfirmation =>
      'Zikri sıfırlamak istediğinize emin misiniz?';

  @override
  String get tasbihTapToCount => 'Dokunarak sayacı artırın';

  @override
  String get tasbihPhysicalStart => 'Başlangıç / İmame';

  @override
  String get tasbihPhysicalStartHint => 'Boncukları aşağı kaydırarak ilerleyin';

  @override
  String get tasbihPhysicalSeparator => 'Ayraç (Nişane)';

  @override
  String get tasbihPhysicalContinue => 'Devam edin';

  @override
  String get tasbihDhikrSubhanallah => 'Sübhanallah';

  @override
  String get tasbihDhikrAlhamdulillah => 'Elhamdülillah';

  @override
  String get tasbihDhikrAllahuAkbar => 'Allahu Ekber';

  @override
  String tasbihTotalProgress(int current, int total) {
    return '$current / $total';
  }

  @override
  String tasbihSegmentProgress(String dhikr, int current) {
    return '$dhikr ($current/33)';
  }

  @override
  String get homeUpcomingReligiousDaysTitle => 'Yaklaşan Özel Günler';

  @override
  String religiousDaysCalendarFootnote(int startYear, int endYear) {
    return 'Türkiye Diyanet takvimi ($startYear–$endYear)';
  }

  @override
  String get religiousDaysCategoryKandil => 'Yaklaşan Kandil / Mübarek Gece';

  @override
  String get religiousDaysCategoryBayram => 'Yaklaşan Bayram';

  @override
  String get religiousDaysCategoryReligiousDay => 'Yaklaşan Dinî Gün';

  @override
  String get religiousDaysCountdownToday => 'Bugün';

  @override
  String get religiousDaysCountdownTonight => 'Bu akşam';

  @override
  String get religiousDaysCountdownTomorrow => 'Yarın';

  @override
  String religiousDaysCountdownInDays(int days) {
    return '$days gün kaldı';
  }

  @override
  String religiousDaysBayramOngoing(int day) {
    return 'Bayram devam ediyor · Bayramın $day. günü';
  }

  @override
  String religiousDaysEveningStart(String weekday) {
    return '$weekday akşamı';
  }

  @override
  String religiousDaysCalendarOutdated(int year) {
    return '$year sonrası için güncel Türkiye Diyanet dinî günler takvimi henüz eklenmedi.';
  }

  @override
  String religiousDaysCategoryNoUpcoming(int startYear, int endYear) {
    return 'Kayıtlı $startYear–$endYear takviminde başka tarih kalmadı';
  }

  @override
  String get religiousDaysLoadFailed => 'Dinî günler takvimi yüklenemedi.';

  @override
  String get religiousDayMiracKandili => 'Miraç Kandili';

  @override
  String get religiousDayBeratKandili => 'Berat Kandili';

  @override
  String get religiousDayRamazanBaslangici => 'Ramazan Başlangıcı';

  @override
  String get religiousDayKadirGecesi => 'Kadir Gecesi';

  @override
  String get religiousDayRamazanBayramiArefesi => 'Ramazan Bayramı Arefesi';

  @override
  String get religiousDayRamazanBayrami => 'Ramazan Bayramı';

  @override
  String get religiousDayKurbanBayramiArefesi => 'Kurban Bayramı Arefesi';

  @override
  String get religiousDayKurbanBayrami => 'Kurban Bayramı';

  @override
  String get religiousDayHicriYilbasi => 'Hicrî Yılbaşı';

  @override
  String get religiousDayAsureGunu => 'Aşure Günü';

  @override
  String get religiousDayMevlidKandili => 'Mevlid Kandili';

  @override
  String get religiousDayUcAylarinBaslangici => 'Üç Ayların Başlangıcı';

  @override
  String get religiousDayRegaibKandili => 'Regaib Kandili';

  @override
  String get quranSourcesTooltip => 'Kaynaklar ve atıflar';

  @override
  String get quranSourcesTitle => 'Kur’an kaynakları ve atıflar';

  @override
  String get quranSourcesIntro =>
      'Kur’an metni ve çeviriler için kaynak ve atıf bilgileri aşağıdadır.';

  @override
  String get quranSourcesArabicTitle => 'Arapça Kur’an metni';

  @override
  String get quranSourcesArabicDescription =>
      'Kaynak: Tanzil Projesi. Arapça metin değiştirilmeden sunulmalı ve kaynak atfı korunmalıdır.';

  @override
  String get quranSourcesArabicLicense =>
      'Lisans: Creative Commons Attribution 3.0 (CC BY 3.0).';

  @override
  String get quranSourcesTanzilLinkLabel => 'Tanzil web sitesini aç';

  @override
  String get quranSourcesTanzilLicenseLinkLabel =>
      'Tanzil lisans koşullarını aç';

  @override
  String get quranSourcesTurkishTitle => 'Türkçe meal';

  @override
  String get quranSourcesTurkishDescription =>
      'Çeviri / yayıncı: Rowad Tercüme Merkezi Ekibi (Rabwa Davet Derneği, İslami İçerik Hizmet Derneği ve IslamHouse.com işbirliğiyle). Kaynak: QuranEnc.com (Kur’an-ı Kerim Ansiklopedisi) — Sürüm V1.0.4 (28.09.2025). Meal metni değiştirilmeden, ekleme veya çıkarma yapılmadan sunulur.';

  @override
  String get quranSourcesTurkishLicense =>
      'Lisans / yeniden yayımlama: QuranEnc.com / IslamHouse yeniden yayımlama politikası kapsamında kaynak ve sürüm bilgisi (V1.0.4) korunarak çevrimdışı sunulur. Çeviriye dair notlar info@quranenc.com adresine iletilebilir.';

  @override
  String get quranSourcesTurkishLinkLabel =>
      'QuranEnc.com Türkçe meal sayfasını aç';

  @override
  String get quranSourcesEnglishTitle => 'İngilizce meal';

  @override
  String get quranSourcesEnglishDescription =>
      'Çeviri / yayıncı: Rowad Tercüme Merkezi Ekibi (Rabwa Davet Derneği, İslami İçerik Hizmet Derneği ve IslamHouse.com işbirliğiyle). Kaynak: QuranEnc.com (Kur’an-ı Kerim Ansiklopedisi) — Sürüm V1.0.22 (09.12.2026). Meal metni değiştirilmeden, ekleme veya çıkarma yapılmadan sunulur.';

  @override
  String get quranSourcesEnglishLicense =>
      'Lisans / yeniden yayımlama: QuranEnc.com / IslamHouse yeniden yayımlama politikası kapsamında kaynak ve sürüm bilgisi (V1.0.22) korunarak çevrimdışı sunulur. Çeviriye dair notlar info@quranenc.com adresine iletilebilir.';

  @override
  String get quranSourcesEnglishLinkLabel =>
      'QuranEnc.com İngilizce meal sayfasını aç';

  @override
  String get quranSourcesPolicyLinkLabel => 'Yeniden yayımlama koşullarını aç';

  @override
  String appVersionLabel(String version) {
    return 'Sürüm: $version';
  }

  @override
  String quranSurahNumber(int number) {
    return 'Sure $number';
  }

  @override
  String get activityReminderEnabled => 'Günlük İbadet Hatırlatıcısı';

  @override
  String get activityReminderTime => 'İbadet Hatırlatma Saati';

  @override
  String get activityReminderNotificationTitle => 'Günlük İbadet Kaydı';

  @override
  String get activityReminderNotificationBody =>
      'Bugünkü namaz ve ibadet kayıtlarınızı güncellemek için kısa bir an ayırın.';

  @override
  String get activityTabDaily => 'Günlük';

  @override
  String get activityTabCalendar => 'Takvim';

  @override
  String get activityTabInsights => 'Değerlendirme';

  @override
  String get activityPreviousDay => 'Önceki gün';

  @override
  String get activityNextDay => 'Sonraki gün';

  @override
  String get activityBackToToday => 'Bugüne Dön';

  @override
  String get activityDailySummaryTitle => 'Gün Özeti';

  @override
  String activityDailyRecordedProgress(int recorded, int total) {
    return '$total ibadet kaleminden $recorded tanesi kaydedildi';
  }

  @override
  String get activityDailyUnrecordedHint =>
      'Bu gün için henüz kayıt girilmedi. Kaydetmek istediğiniz ibadete dokunabilirsiniz.';

  @override
  String get activityMarkAllPrayers => 'Tümünü işaretle';

  @override
  String get activityClearDay => 'Günü temizle';

  @override
  String get activityClearDayConfirmTitle =>
      'Bu günün kayıtları temizlensin mi?';

  @override
  String get activityClearDayConfirmDesc =>
      'Seçili tarihe ait tüm ibadet kayıtları ve notlar kaldırılacak. İşlemi hemen geri alabilirsiniz.';

  @override
  String get activityDayClearedMessage => 'Günün kayıtları temizlendi.';

  @override
  String get activityUndo => 'Geri Al';

  @override
  String get activityCancel => 'Vazgeç';

  @override
  String get activityCoreWorshipSection => 'Günlük İbadetler';

  @override
  String get activityDhikr => 'Dua ve Zikir';

  @override
  String get activityFasting => 'Oruç';

  @override
  String get activityPersonalGoalsSection => 'Kişisel İbadet Hedefleri';

  @override
  String get activityManageGoals => 'Hedefleri yönet';

  @override
  String get activityAddGoal => 'Kişisel hedef ekle';

  @override
  String get activityEditGoal => 'Hedefi düzenle';

  @override
  String get activityDeleteGoal => 'Hedefi sil';

  @override
  String get activityGoalNameLabel => 'Hedef adı';

  @override
  String get activityGoalNameHint => 'Örn. Kuşluk namazı veya günlük sadaka';

  @override
  String get activityGoalIconLabel => 'Simge';

  @override
  String get activityGoalSuggestionsLabel => 'Öneriler';

  @override
  String get activityGoalDuplicateError =>
      'Bu isimde bir hedef zaten bulunuyor.';

  @override
  String get activityPersonalGoalsEmptyDesc =>
      'Kuşluk namazı, teheccüd, salavat veya sadaka gibi kendi ibadet hedeflerinizi isteğe bağlı olarak ekleyip kendi ritminizde takip edebilirsiniz.';

  @override
  String get activityPresetDuha => 'Kuşluk (Duha) Namazı';

  @override
  String get activityPresetTahajjud => 'Teheccüd Namazı';

  @override
  String get activityPresetCharity => 'Sadaka';

  @override
  String get activityPresetSalawat => 'Salavat';

  @override
  String get activityPresetAdhkar => 'Sabah-Akşam Zikirleri';

  @override
  String get activityIconSparkle => 'Zikir';

  @override
  String get activityIconSun => 'Gündüz';

  @override
  String get activityIconMoon => 'Gece';

  @override
  String get activityIconHeart => 'Kalp';

  @override
  String get activityIconBook => 'Okuma';

  @override
  String get activityIconCharity => 'Hayır';

  @override
  String get activityNoteSection => 'Kişisel Not';

  @override
  String get activityAddNoteHint =>
      'Bu gün için kendinize özel bir not veya tefekkür ekleyin...';

  @override
  String get activityEditNote => 'Günlük Not';

  @override
  String get activityNotePlaceholder =>
      'Kısa bir şükür veya tefekkür notu yazın (yalnızca bu cihazda saklanır).';

  @override
  String get activitySave => 'Kaydet';

  @override
  String get activityRemoveNote => 'Notu kaldır';

  @override
  String get activityPreviousMonth => 'Önceki ay';

  @override
  String get activityNextMonth => 'Sonraki ay';

  @override
  String get activityLegendRecorded => 'Kayıtlı gün';

  @override
  String get activityLegendUnrecorded => 'Kayıt yok';

  @override
  String get activityCalendarHonestyNote =>
      'İşaretsiz günler yalnızca kayıt girilmemiş günlerdir; ibadet yapılmamış olarak değerlendirilmez.';

  @override
  String get activityCalendarNoRecordForDay =>
      'Bu tarih için kaydedilmiş bir ibadet verisi bulunmuyor.';

  @override
  String get activityLogThisDay => 'Bu günü kaydet';

  @override
  String get activityEditThisDay => 'Bu günü düzenle';

  @override
  String activityRecordedItemsCount(int count) {
    return '$count kayıtlı ibadet';
  }

  @override
  String get activityMonthEmptyDesc =>
      'Bu ay için henüz bir kayıt bulunmuyor. Yukarıdan bugünü veya geçmiş bir tarihi seçerek kayıt ekleyebilirsiniz.';

  @override
  String get activityPeriodWeek => 'Haftalık (7 Gün)';

  @override
  String get activityPeriodMonth => 'Aylık (30 Gün)';

  @override
  String get activityInsightsEmptyTitle => 'Bu dönemde kayıtlı gün bulunmuyor';

  @override
  String get activityInsightsEmptyDesc =>
      'Değerlendirmeler yalnızca kaydettiğiniz günler üzerinden hesaplanır. Kişisel eğilimlerinizi görmek için Günlük sekmesinden kayıt oluşturabilirsiniz.';

  @override
  String get activityInsightsGoToDaily => 'Günlük Kayda Git';

  @override
  String activityInsightsRecordedScope(int recorded, int total) {
    return '$total günün $recorded gününde kayıt var';
  }

  @override
  String get activityInsightsHonestNote =>
      'Tüm ortalamalar ve dağılımlar yalnızca kayıt girilen günler üzerinden hesaplanır; kayıt bulunmayan günler eksik sayılmaz.';

  @override
  String get activityMetricRecordedDays => 'Kayıtlı Gün';

  @override
  String get activityMetricRecordedPrayers => 'Kayıtlı Namaz';

  @override
  String activityAvgPrayersPerRecordedDay(String average) {
    return 'Kayıtlı günlerde ort. $average / 5';
  }

  @override
  String activityDeltaMore(int count) {
    return 'Önceki döneme göre +$count';
  }

  @override
  String activityDeltaLess(int count) {
    return 'Önceki döneme göre -$count';
  }

  @override
  String get activityDeltaSame => 'Önceki dönemle aynı';

  @override
  String get activityTrendTitle => 'Kayıt Eğilimi';

  @override
  String activityTrendWeekLabel(int weekNumber) {
    return 'H$weekNumber';
  }

  @override
  String get activityPrayerDistributionTitle => 'Namaz Dağılımı';

  @override
  String get activityGoalsDistributionTitle => 'Kişisel Hedefler Dağılımı';

  @override
  String get activityErrorInvalidDate =>
      'Seçilen tarih kayıt için uygun değil.';

  @override
  String get activityErrorLoadFailed =>
      'İbadet kayıtlarınız şu anda yüklenemedi. Lütfen tekrar deneyin.';

  @override
  String get activityErrorSaveFailed =>
      'Değişiklikleriniz şu anda kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get activityErrorHistoryFailed =>
      'Bazı geçmiş kayıtlar şu anda yüklenemedi.';

  @override
  String get elifbaTitle => 'ElifBa';

  @override
  String get elifbaMenuDesc =>
      'Arapça harfleri, harekeleri ve Kur\'an okumaya hazırlık temellerini adım adım öğrenin.';

  @override
  String get elifbaQuranEntryTitle =>
      'Harfleri yeni mi öğreniyorsunuz? ElifBa ile başlayın';

  @override
  String get elifbaQuranEntrySubtitle =>
      'Harflerden kısa okuma alıştırmalarına adım adım başlangıç rehberi.';

  @override
  String get elifbaScopeBadge => 'Başlangıç · Kur\'an Okumaya Hazırlık';

  @override
  String get elifbaHubHeadline => 'Kur\'an Okumayı Adım Adım Öğrenin';

  @override
  String get elifbaHubSubtitle =>
      '28 Arapça harften başlayarak yazılış biçimleri, harekeler, cezm, şedde, med ve kısa okuma alıştırmalarıyla sakin ve düzenli biçimde ilerleyin.';

  @override
  String get elifbaOverallProgressTitle => 'Öğrenme İlerlemeniz';

  @override
  String elifbaLessonsProgressCount(int completed, int total) {
    return '$completed / $total ders';
  }

  @override
  String elifbaContinueFrom(String module, String lesson) {
    return 'Kaldığınız yer: $module · $lesson';
  }

  @override
  String get elifbaStartFirstLessonHint =>
      'Arapça harfleri kendi hızınızda tanımak için 1. dersten başlayabilirsiniz.';

  @override
  String get elifbaStartButton => 'Öğrenmeye Başla';

  @override
  String get elifbaContinueButton => 'Kaldığın Yerden Devam Et';

  @override
  String get elifbaModulesHeader => 'Öğrenme Bölümleri';

  @override
  String elifbaModuleNumberedTitle(int number, String title) {
    return '$number. $title';
  }

  @override
  String get elifbaOpenLessonButton => 'Dersler';

  @override
  String get elifbaPracticeButton => 'Alıştırma';

  @override
  String get elifbaScopeNoteTitle => 'Eğitim Kapsamı';

  @override
  String get elifbaScopeNoteBody =>
      'Bu modül temel ElifBa ve Kur\'an okumaya hazırlık aşamasını kapsar. İleri seviye tecvid eğitiminin veya ehil bir öğretici eşliğinde okumanın yerini almaz.';

  @override
  String get elifbaViewSourcesButton => 'Eğitim kaynakları ve kapsam';

  @override
  String get elifbaResetAction => 'İlerlemeyi sıfırla';

  @override
  String get elifbaResetConfirmTitle => 'ElifBa ilerlemesi sıfırlansın mı?';

  @override
  String get elifbaResetConfirmDesc =>
      'Bu işlem cihazınızdaki tamamlanan ElifBa dersleri ve alıştırma kayıtlarını temizler; yeniden başlayabilirsiniz.';

  @override
  String get elifbaModuleLettersTitle => 'Arapça Harfleri Tanıma';

  @override
  String get elifbaModuleLettersDesc =>
      '28 harfi, isimlerini, nokta farklarını ve temel sesletim gruplarını tanıyın.';

  @override
  String get elifbaModuleFormsTitle => 'Harflerin Yazılış Biçimleri';

  @override
  String get elifbaModuleFormsDesc =>
      'Harflerin tek başına, başta, ortada ve sondaki biçimleriyle birleşmeyen harfleri öğrenin.';

  @override
  String get elifbaModuleHarakatTitle => 'Harekeler (Üstün, Esre, Ötre)';

  @override
  String get elifbaModuleHarakatDesc =>
      'Üstün, esre ve ötre işaretleriyle harfleri seslendirin ve ilk heceleri okuyun.';

  @override
  String get elifbaModuleTanwinTitle => 'Tenvin';

  @override
  String get elifbaModuleTanwinDesc =>
      'İki üstün, iki esre ve iki ötre işaretleriyle sonuna \'n\' sesi eklenen okumaları öğrenin.';

  @override
  String get elifbaModuleSukunShaddahTitle => 'Cezm ve Şedde';

  @override
  String get elifbaModuleSukunShaddahDesc =>
      'Cezm ile sakin harfleri birleştirin, şedde ile çift okunan harfleri kavrayın.';

  @override
  String get elifbaModuleMaddTitle => 'Med Harfleri';

  @override
  String get elifbaModuleMaddDesc =>
      'Elif, vav ve yâ ile doğal uzatma mantığını ve kısa-uzun ses farkını öğrenin.';

  @override
  String get elifbaModuleReadingTitle => 'Kelime ve Kısa Okuma Alıştırmaları';

  @override
  String get elifbaModuleReadingDesc =>
      'Harfleri ve heceleri birleştirip kısa kelimeleri ve bilindik Kur\'an ifadelerini çözümleyin.';

  @override
  String elifbaLessonChipLabel(int number) {
    return 'Ders $number';
  }

  @override
  String get elifbaTapLetterHint =>
      'Ses ipucunu, dört yazılış biçimini ve harekeli okunuşunu görmek için bir harfe dokunun.';

  @override
  String get elifbaLamelifNoteTitle => 'Lâmelif (لا) Hakkında';

  @override
  String get elifbaLamelifNoteBody =>
      'Bazı ElifBa tablolarında yer alan لا müstakil 29. bir harf değil, lâm (ل) ve elif (ا) harflerinin bitişik yazım biçimidir.';

  @override
  String get elifbaLetterFormsHeader => 'Konuma Göre Yazılış Biçimleri';

  @override
  String get elifbaLetterHarakatHeader => 'Harekelerle Okunuşu';

  @override
  String get elifbaFormIsolated => 'Tek Başına';

  @override
  String get elifbaFormInitial => 'Başta';

  @override
  String get elifbaFormMedial => 'Ortada';

  @override
  String get elifbaFormFinal => 'Sonda';

  @override
  String get elifbaTraitHeavy => 'Kalın';

  @override
  String get elifbaTraitInterdental => 'Peltek';

  @override
  String get elifbaTraitThroat => 'Boğaz';

  @override
  String get elifbaTraitNonConnector => 'Sonrasıyla birleşmez';

  @override
  String get elifbaAudioPlay => 'Dinle';

  @override
  String get elifbaAudioUpcomingNote =>
      'Bu ilk sürümde ses kayıtları yer almamaktadır. Doğru mahreç ve telaffuz için yetkin bir öğretici veya güvenilir bir kıraat eşliğinde çalışmanız önerilir.';

  @override
  String get elifbaExamplesHeader => 'Okuma Örnekleri';

  @override
  String get elifbaShortSoundLabel => 'Kısa okunuş';

  @override
  String get elifbaLongSoundLabel => 'Uzatmalı (Med)';

  @override
  String get elifbaMarkLessonCompleted => 'Dersi tamamlandı işaretle';

  @override
  String get elifbaLessonCompletedBadge => 'Ders tamamlandı';

  @override
  String get elifbaPreviousLesson => 'Önceki Ders';

  @override
  String get elifbaNextLesson => 'Sonraki Ders';

  @override
  String get elifbaGoToPractice => 'Bölüm Alıştırmasına Geç';

  @override
  String get elifbaReadyForQuranDesc =>
      'Temel ElifBa yapı taşlarını tamamladınız. Hazır hissettiğinizde Fâtiha Suresi ile sakin ve dikkatli okumaya başlayabilirsiniz.';

  @override
  String get elifbaOpenQuranButton => 'Kur\'an Sayfasına Git';

  @override
  String get elifbaMarkFatha => 'Üstün (Fetha)';

  @override
  String get elifbaMarkKasra => 'Esre (Kesra)';

  @override
  String get elifbaMarkDamma => 'Ötre (Damme)';

  @override
  String get elifbaMarkFathatan => 'İki Üstün';

  @override
  String get elifbaMarkKasratan => 'İki Esre';

  @override
  String get elifbaMarkDammatan => 'İki Ötre';

  @override
  String get elifbaMarkSukun => 'Cezm (Sükûn)';

  @override
  String get elifbaMarkShaddah => 'Şedde';

  @override
  String get elifbaMarkMaddAlif => 'Med Elifi (ا)';

  @override
  String get elifbaMarkMaddWaw => 'Med Vavı (و)';

  @override
  String get elifbaMarkMaddYa => 'Med Yâsı (ي)';

  @override
  String get elifbaLessonAlphabetTitle => '28 Arapça Harf';

  @override
  String get elifbaLessonAlphabetBody =>
      'Arapça sağdan sola doğru okunur ve yazılır. Kur\'an alfabesi 28 sessiz harften oluşur. Önce her harfin şeklini ve adını sakin biçimde tanımak sonraki tüm adımların temelidir.';

  @override
  String get elifbaLessonAlphabetTip =>
      '28 harfin tamamını tek seferde ezberlemeye çalışmak yerine her oturumda 4-5 harfe odaklanın. Detayları görmek için herhangi bir harfe dokunun.';

  @override
  String get elifbaLessonSimilarTitle => 'Birbirine Benzeyen Harfler';

  @override
  String get elifbaLessonSimilarBody =>
      'Arapça harflerin çoğu aynı gövde şeklini paylaşır; birbirinden yalnızca noktalarının sayısı ve yeri (üstte, altta veya ortada) ile ayrılır.';

  @override
  String get elifbaLessonSimilarTip =>
      'Önce noktanın yerine bakın: altta mı, içinde mi, üstte mi? Kardeş harfleri yan yana incelemek okuma karışıklıklarını hızla azaltır.';

  @override
  String get elifbaLessonArticulationTitle => 'Temel Sesletim Grupları';

  @override
  String get elifbaLessonArticulationBody =>
      'Kalın harfler, peltek harfler ve boğaz harfleri olmak üzere üç temel ses grubunu baştan fark etmek, Türkçede birebir karşılığı olmayan sesleri ayırt etmeyi kolaylaştırır.';

  @override
  String get elifbaLessonArticulationTip =>
      'Bu aşamada ileri tecvid ayrıntılarıyla kendinizi yormayın. Önce hangi harfin hangi grupta olduğunu tanıyın; ince sesletimi ehil bir okuyucudan dinleyerek pekiştirin.';

  @override
  String get elifbaLessonPositionsTitle => 'Başta, Ortada ve Sonda Yazılış';

  @override
  String get elifbaLessonPositionsBody =>
      'Arapça bitişik bir yazıdır; harfler kelimenin başında, ortasında veya sonunda olmalarına göre hafifçe şekil değiştirir. Ancak harfi tanıtan noktalar hiçbir konumda kaybolmaz.';

  @override
  String get elifbaLessonPositionsTip =>
      'Her satırı sağdan sola okuyun: Tek Başına -> Başta -> Ortada -> Sonda. Harfin gövde başının ve noktalarının korunduğuna dikkat edin.';

  @override
  String get elifbaLessonNonConnectorsTitle => 'Sonrasıyla Birleşmeyen 6 Harf';

  @override
  String get elifbaLessonNonConnectorsBody =>
      'Altı harf — ا، د، ذ، ر، ز، و — kendisinden önceki (sağdaki) harfle birleşebilir; ancak kendisinden sonra (solda) gelen harfle hiçbir zaman birleşmez.';

  @override
  String get elifbaLessonNonConnectorsTip =>
      'Bir Arapça kelimenin içindeki küçük boşluk her zaman yeni kelime başladığı anlamına gelmez; boşluktan önceki harfin bu altı harften biri olup olmadığına bakın.';

  @override
  String get elifbaLessonTrickyShapesTitle => 'Şekli En Çok Değişen Harfler';

  @override
  String get elifbaLessonTrickyShapesBody =>
      'Bazı harflerin — özellikle ه، ع، غ، ك، م، ي — kelime içindeki biçimleri tek başındaki hâlinden belirgin şekilde farklı görünür. Kelime sonundaki yuvarlak te (ة / ـة) biçimini de tanıyın.';

  @override
  String get elifbaLessonTrickyShapesTip =>
      'Başlangıçta en sık duraksanan iki biçim ortadaki he (ـهـ) ve ortadaki ayn (ـعـ) şekilleridir; örnek kelimelerde bu ikisini inceleyin.';

  @override
  String get elifbaLessonFathaTitle => 'Üstün (Fetha · ◌َ)';

  @override
  String get elifbaLessonFathaBody =>
      'Üstün (fetha), harfin üzerine yazılan hafif eğik küçük çizgidir. İnce harfleri kısa \'e\' sesiyle, kalın harfleri (خ ص ض غ ط ق ظ) ise dolgun ve kısa \'a\' sesiyle okutur.';

  @override
  String get elifbaLessonFathaTip =>
      'Üstün harekeli harfleri uzatmadan, kısa ve net şekilde okuyun.';

  @override
  String get elifbaLessonKasraTitle => 'Esre (Kesra · ◌ِ)';

  @override
  String get elifbaLessonKasraBody =>
      'Esre (kesra), harfin altına yazılan küçük çizgidir. İnce harfleri net ve kısa \'i\' sesiyle, kalın harflerde ise kalınlığı koruyarak kısa \'i/ı\' tonunda okutur.';

  @override
  String get elifbaLessonKasraTip =>
      'Esre, üç temel hareke arasında harfin altına yazılan tek işarettir; gözünüz hemen ayırt edebilir.';

  @override
  String get elifbaLessonDammaTitle => 'Ötre (Damme · ◌ُ)';

  @override
  String get elifbaLessonDammaBody =>
      'Ötre (damme), harfin üzerine yazılan küçük bir vav biçimindeki işarettir. Dudakları hafifçe öne toplayarak kısa \'u / ü\' sesi verir.';

  @override
  String get elifbaLessonDammaTip =>
      'Ötre okurken dudaklarınızı kısaca toplayın ve sesi uzatmadan sonraki harfe geçin.';

  @override
  String get elifbaLessonHarakatSyllablesTitle => 'Üç Hareke ile Kelime Okuma';

  @override
  String get elifbaLessonHarakatSyllablesBody =>
      'Şimdi üstün, esre ve ötreyi birlikte içeren üç harfli kelimeleri okuyalım. Sağdan sola her harfi kendi harekesiyle okuyup ardından akıcı biçimde birleştirin.';

  @override
  String get elifbaLessonHarakatSyllablesTip =>
      'Üç harfe de eşit ve kısa ritim verin; hiçbir heceyi gereksiz yere uzatmayın.';

  @override
  String get elifbaLessonFathatanTitle => 'İki Üstün (Fethateyn · ◌ً)';

  @override
  String get elifbaLessonFathatanBody =>
      'Tenvin, kelimenin sonundaki harekenin çift yazılmasıyla okunuşa \'-n\' sesi eklenmesidir. İki üstün \'-en / -an\' sesi verir ve çoğu zaman yanında okunmayan bir destek elifi (ا) veya (ى) bulunur.';

  @override
  String get elifbaLessonFathatanTip =>
      'İki üstünün yanındaki destek elifini ayrı bir harf gibi okumayın; tenvini taşıyan harfin sonuna net bir \'-n\' sesi ekleyin.';

  @override
  String get elifbaLessonKasratanTitle => 'İki Esre (Kesrateyn · ◌ٍ)';

  @override
  String get elifbaLessonKasratanBody =>
      'İki esre, kelimenin son harfinin altına yazılan çift çizgidir ve harfin okunuşuna net bir \'-in\' sesi ekler.';

  @override
  String get elifbaLessonKasratanTip =>
      'Tek esre (بِ = bi) ile iki esre (بٍ = bin) arasındaki belirgin farkı sesli tekrar ederek hissedin.';

  @override
  String get elifbaLessonDammatanTitle => 'İki Ötre (Dammeteyn · ◌ٌ)';

  @override
  String get elifbaLessonDammatanBody =>
      'İki ötre, kelimenin son harfinin üzerine yazılır ve harfin okunuşuna \'-un / -ün\' sesi kazandırır.';

  @override
  String get elifbaLessonDammatanTip =>
      'Farklı mushaf baskılarında iki ötre bazen iki küçük vav, bazen kıvrık kuyruklu tek işaret gibi görünebilir; ikisi de aynı tenvindir.';

  @override
  String get elifbaLessonSukunTitle => 'Cezm / Sükûn (◌ْ)';

  @override
  String get elifbaLessonSukunBody =>
      'Cezm (sükûn), üzerinde bulunduğu harfin harekesiz (sakin) olduğunu gösterir. Cezmli harf tek başına okunmaz; kendisinden önceki harekeli harfle birleşerek kapalı bir hece oluşturur.';

  @override
  String get elifbaLessonSukunTip =>
      'Cezmli harfte dururken sonuna yanlışlıkla ekstra bir ünlü eklemeyin (örneğin \'min\', \'mine\' değil).';

  @override
  String get elifbaLessonShaddahTitle => 'Şedde (◌ّ)';

  @override
  String get elifbaLessonShaddahBody =>
      'Şedde, harfin üzerine yazılan küçük \'w\' benzeri işarettir ve o harfin peş peşe iki kez okunacağını gösterir: önce önceki harfe cezmle bağlanır, ardından kendi harekesiyle okunur.';

  @override
  String get elifbaLessonShaddahTip =>
      'رَبَّ kelimesini رَبْ + بَ (rab-be) şeklinde düşünün. Esrenin bazen doğrudan şeddenin hemen altına yazılabildiğini unutmayın.';

  @override
  String get elifbaLessonSukunShaddahComboTitle => 'Cezm ve Şedde Birlikte';

  @override
  String get elifbaLessonSukunShaddahComboBody =>
      'Kur\'an\'da sık geçen pek çok kelimede cezm ve şedde bir arada bulunur. Her kelimeyi önce kapalı hecelerine ayırıp sonra birleştirerek okuyun.';

  @override
  String get elifbaLessonSukunShaddahComboTip =>
      'Kelime başlarındaki الْـ (el-) takısının tek bir kapalı hece oluşturduğunu fark edin: الْـ + حَقْ + قُ.';

  @override
  String get elifbaLessonMaddAlifTitle => 'Elif ile Uzatma (Med Elifi)';

  @override
  String get elifbaLessonMaddAlifBody =>
      'Üstün harekeli bir harften sonra harekesiz elif (ا) geldiğinde önceki harf doğal olarak bir elif miktarı uzatılarak okunur. رَحْمٰنِ örneğindeki küçük dik çizgi (âsar · ◌ٰ) de aynı uzatmayı gösterir.';

  @override
  String get elifbaLessonMaddAlifTip =>
      'Kuralı hatırlayın: Med elifinin üzerinde hareke yoktur ve kendisinden önceki harf üstünlüdür.';

  @override
  String get elifbaLessonMaddWawYaTitle => 'Vav ve Yâ ile Uzatma';

  @override
  String get elifbaLessonMaddWawYaBody =>
      'Ötreden sonra gelen harekesiz vav (و) sesi \'û\' şeklinde uzatır (نُورٌ gibi). Esreden sonra gelen harekesiz yâ (ي) ise sesi \'î\' şeklinde uzatır (كَرِيمٌ gibi).';

  @override
  String get elifbaLessonMaddWawYaTip =>
      'Üç eşleşmeyi birlikte düşünün: Üstün -> ا, Ötre -> و, Esre -> ي.';

  @override
  String get elifbaLessonMaddContrastTitle => 'Kısa ve Uzun Okunuş Farkı';

  @override
  String get elifbaLessonMaddContrastBody =>
      'Arapçada bir sesi uzatmak veya kısa okumak kelimenin anlamını değiştirebilir. Aşağıdaki çiftleri karşılaştırarak kısa hareke ile med farkını netleştirin.';

  @override
  String get elifbaLessonMaddContrastTip =>
      'Bu derste temel (tabiî) uzatma işlenir. Daha uzun uzatma kuralları (medd-i muttasıl, lâzım vb.) ElifBa sonrası tecvid derslerinin konusudur.';

  @override
  String get elifbaLessonWordBuildingTitle =>
      'Heceleri Birleştirerek Kelime Okuma';

  @override
  String get elifbaLessonWordBuildingBody =>
      'Artık Arapça kelimeleri çözümlemek için gereken tüm temel işaretleri tanıyorsunuz: harfler, biçimler, harekeler, tenvin, cezm, şedde ve med. Önce heceleri, sonra tam kelimeyi okuyun.';

  @override
  String get elifbaLessonWordBuildingTip =>
      'Yavaş ve sesli okuyun. Kur\'an okumaya hazırlanırken doğruluk her zaman hızdan önce gelir.';

  @override
  String get elifbaLessonShortPhrasesTitle =>
      'Kısa İfadeler ve Kur\'an\'a Hazırlık';

  @override
  String get elifbaLessonShortPhrasesBody =>
      'Öğrendiğiniz tüm temelleri yakından tanıdığınız kısa ifadeler ve ayetler üzerinde uygulayın. Parçaların mushaf sayfasında nasıl birleştiğini görün.';

  @override
  String get elifbaLessonShortPhrasesTip =>
      'Bundan sonraki adımda Fâtiha ve İhlâs gibi kısa surelerle başlayabilir, zamanla bir hoca eşliğinde tecvid bilginizi geliştirebilirsiniz.';

  @override
  String get elifbaLetterAlif => 'Elif';

  @override
  String get elifbaLetterBa => 'Be';

  @override
  String get elifbaLetterTa => 'Te';

  @override
  String get elifbaLetterTha => 'Se (Peltek)';

  @override
  String get elifbaLetterJim => 'Cîm';

  @override
  String get elifbaLetterHa => 'Hâ';

  @override
  String get elifbaLetterKha => 'Hı';

  @override
  String get elifbaLetterDal => 'Dâl';

  @override
  String get elifbaLetterDhal => 'Zel (Peltek)';

  @override
  String get elifbaLetterRa => 'Râ';

  @override
  String get elifbaLetterZay => 'Ze';

  @override
  String get elifbaLetterSin => 'Sîn';

  @override
  String get elifbaLetterShin => 'Şîn';

  @override
  String get elifbaLetterSad => 'Sâd';

  @override
  String get elifbaLetterDad => 'Dâd';

  @override
  String get elifbaLetterTta => 'Tı';

  @override
  String get elifbaLetterZza => 'Zı';

  @override
  String get elifbaLetterAyn => 'Ayn';

  @override
  String get elifbaLetterGhayn => 'Gayn';

  @override
  String get elifbaLetterFa => 'Fe';

  @override
  String get elifbaLetterQaf => 'Kâf (Kalın)';

  @override
  String get elifbaLetterKaf => 'Kef (İnce)';

  @override
  String get elifbaLetterLam => 'Lâm';

  @override
  String get elifbaLetterMim => 'Mîm';

  @override
  String get elifbaLetterNun => 'Nûn';

  @override
  String get elifbaLetterHah => 'He';

  @override
  String get elifbaLetterWaw => 'Vav';

  @override
  String get elifbaLetterYa => 'Yâ';

  @override
  String get elifbaSoundAlif =>
      'Uzatma taşıyıcısıdır; hemze/hareke aldığında \'e, i, u\' sesiyle başlar.';

  @override
  String get elifbaSoundBa => 'İki dudağın kapanmasıyla çıkan net \'b\' sesi.';

  @override
  String get elifbaSoundTa =>
      'Dil ucunun üst diş köküne dokunmasıyla çıkan ince \'t\' sesi.';

  @override
  String get elifbaSoundTha =>
      'Dil ucu üst dişlerin ucuna hafifçe değerek çıkan peltek \'s\' sesi.';

  @override
  String get elifbaSoundJim => 'Dil ortasından çıkan net \'c\' sesi.';

  @override
  String get elifbaSoundHa =>
      'Boğazın ortasından hırıltısız, temiz ve güçlü nefesle çıkan \'h\' sesi.';

  @override
  String get elifbaSoundKha =>
      'Boğazın üst kısmından hafif hırıltılı ve kalın çıkan \'h\' sesi.';

  @override
  String get elifbaSoundDal =>
      'Dil ucunun üst diş köküne değmesiyle çıkan ince \'d\' sesi.';

  @override
  String get elifbaSoundDhal =>
      'Dil ucu ön dişlerin ucuna hafifçe değerek çıkan peltek \'z\' sesi.';

  @override
  String get elifbaSoundRa =>
      'Net \'r\' sesi; üstün ve ötrede dolgun, esrede daha ince duyulur.';

  @override
  String get elifbaSoundZay => 'Keskin ve net \'z\' sesi.';

  @override
  String get elifbaSoundSin => 'İnce ve keskin \'s\' sesi.';

  @override
  String get elifbaSoundShin => 'Yumuşak ve yaygın \'ş\' sesi.';

  @override
  String get elifbaSoundSad => 'Ağız dolusu, kalın ve keskin \'s\' sesi.';

  @override
  String get elifbaSoundDad =>
      'Dil yan kenarının üst azı dişlerine yaslanmasıyla çıkan kalın \'d\' sesi.';

  @override
  String get elifbaSoundTta => 'Ağız dolusu ve kalın çıkan \'t\' sesi.';

  @override
  String get elifbaSoundZza =>
      'Dil ucu üst dişlerin ucuna değerek çıkan kalın ve peltek \'z\' sesi.';

  @override
  String get elifbaSoundAyn =>
      'Boğazın ortasından hafif sıkılarak çıkan kendine özgü boğaz sesi.';

  @override
  String get elifbaSoundGhayn =>
      'Boğazın üstünden yumuşak gırtlak titreşimiyle çıkan kalın \'ğ\' sesi.';

  @override
  String get elifbaSoundFa =>
      'Üst ön dişlerin alt dudağa dokunmasıyla çıkan net \'f\' sesi.';

  @override
  String get elifbaSoundQaf =>
      'Dilin en arka kısmından çıkan kalın ve tok \'k\' sesi.';

  @override
  String get elifbaSoundKaf =>
      'Kâf harfinden daha önden çıkan ince \'k\' sesi.';

  @override
  String get elifbaSoundLam =>
      'Dilin ön kenarının üst damağa değmesiyle çıkan net \'l\' sesi.';

  @override
  String get elifbaSoundMim =>
      'İki dudağın birleşmesiyle çıkan net \'m\' sesi.';

  @override
  String get elifbaSoundNun =>
      'Dil ucunun üst diş etine dokunmasıyla çıkan net \'n\' sesi.';

  @override
  String get elifbaSoundHah =>
      'Göğse yakın alt boğazdan yumuşak ve rahatça çıkan \'h\' sesi.';

  @override
  String get elifbaSoundWaw =>
      'Dudakları öne doğru yuvarlayarak çıkan yumuşak \'v/w\' sesi.';

  @override
  String get elifbaSoundYa => 'Dil ortasından çıkan ince \'y\' sesi.';

  @override
  String get elifbaGroupBaTaTha => 'Be · Te · Se (ب ت ث)';

  @override
  String get elifbaGroupBaTaThaDesc =>
      'Aynı tekne gövdesi: altta 1 nokta (ب), üstte 2 nokta (ت), üstte 3 nokta (ث).';

  @override
  String get elifbaGroupJimHaKha => 'Cîm · Hâ · Hı (ج ح خ)';

  @override
  String get elifbaGroupJimHaKhaDesc =>
      'Aynı kıvrımlı gövde: içinde 1 nokta (ج), noktasız (ح), üstte 1 nokta (خ).';

  @override
  String get elifbaGroupDalDhal => 'Dâl · Zel (د ذ)';

  @override
  String get elifbaGroupDalDhalDesc =>
      'Noktasız olan Dâl (د), üstte 1 noktalı olan peltek Zel\'dir (ذ).';

  @override
  String get elifbaGroupRaZay => 'Râ · Ze (ر ز)';

  @override
  String get elifbaGroupRaZayDesc =>
      'Aşağı uzanan kavisli biçim: noktasız Râ (ر), üstte 1 noktalı Ze (ز).';

  @override
  String get elifbaGroupSinShin => 'Sîn · Şîn (س ش)';

  @override
  String get elifbaGroupSinShinDesc =>
      'Üç dişli gövde: noktasız Sîn (س), üstte 3 noktalı Şîn (ش).';

  @override
  String get elifbaGroupSadDad => 'Sâd · Dâd (ص ض)';

  @override
  String get elifbaGroupSadDadDesc =>
      'Kapalı oval baş ve çanak: noktasız Sâd (ص), üstte 1 noktalı Dâd (ض).';

  @override
  String get elifbaGroupTtaZza => 'Tı · Zı (ط ظ)';

  @override
  String get elifbaGroupTtaZzaDesc =>
      'Dik çizgili gövde: noktasız Tı (ط), 1 noktalı peltek ve kalın Zı (ظ).';

  @override
  String get elifbaGroupAynGhayn => 'Ayn · Gayn (ع غ)';

  @override
  String get elifbaGroupAynGhaynDesc =>
      'Üstü açık kavis: noktasız Ayn (ع), üstte 1 noktalı Gayn (غ).';

  @override
  String get elifbaGroupFaQaf => 'Fe · Kâf (ف ق)';

  @override
  String get elifbaGroupFaQafDesc =>
      'Yayvan gövdede 1 nokta Fe (ف), daha derin çanakta 2 nokta kalın Kâf\'tır (ق).';

  @override
  String get elifbaArticulationHeavyTitle => 'Kalın Okunan Harfler (7 Harf)';

  @override
  String get elifbaArticulationHeavyDesc =>
      'Bu 7 harf (خ ص ض غ ط ق ظ) ağız dolusu ve kalın bir ses tonuyla okunur; üstün harekeyle \'a\' sesine yakın duyulur.';

  @override
  String get elifbaArticulationInterdentalTitle => 'Peltek Harfler (3 Harf)';

  @override
  String get elifbaArticulationInterdentalDesc =>
      'ث، ذ ve ظ harflerinde dil ucu üst ön dişlerin ucuna hafifçe dokunur; keskin س، ز ve ص seslerinden ayrılır.';

  @override
  String get elifbaArticulationThroatTitle => 'Boğaz Harfleri';

  @override
  String get elifbaArticulationThroatDesc =>
      'ح، ع، ه، خ ve غ harfleri boğazın farklı derinliklerinden çıkar; özellikle yumuşak ه, temiz ح ve kalın خ seslerini birbirinden ayırmaya özen gösterin.';

  @override
  String elifbaPracticeScreenTitle(String module) {
    return '$module · Alıştırma';
  }

  @override
  String elifbaPracticeStepCount(int current, int total) {
    return 'Soru $current / $total';
  }

  @override
  String elifbaPracticePromptByName(String letter) {
    return '\'$letter\' harfi aşağıdakilerden hangisidir?';
  }

  @override
  String elifbaPracticePromptBySound(String sound) {
    return 'Şu sesletim ipucuna hangi harf karşılık gelir: $sound';
  }

  @override
  String elifbaPracticePromptFromForm(String position) {
    return '$position konumdaki bu yazılış hangi harfe aittir?';
  }

  @override
  String get elifbaPracticePromptNonConnector =>
      'Aşağıdaki harflerden hangisi kendisinden sonraki harfle birleşmez?';

  @override
  String get elifbaPracticePromptReadArabic =>
      'Bu Arapça hece veya kelime nasıl okunur?';

  @override
  String get elifbaPracticePromptIdentifyMark =>
      'Bu kelimede aşağıdaki işaret veya med harflerinden hangisi öne çıkıyor?';

  @override
  String get elifbaPracticePromptBuildWord =>
      'Bu heceler birleştirildiğinde hangi kelime oluşur?';

  @override
  String get elifbaPracticeCorrectFeedback =>
      'Tebrikler! Doğru seçimi buldunuz.';

  @override
  String get elifbaPracticeTryAgainFeedback =>
      'Henüz değil — noktalara veya hareke işaretine sakinçe tekrar bakıp başka bir seçeneği deneyin.';

  @override
  String get elifbaPracticeNextQuestion => 'Sonraki';

  @override
  String get elifbaPracticeFinishButton => 'Alıştırmayı Tamamla';

  @override
  String get elifbaPracticeCompleteTitle => 'Alıştırma Tamamlandı';

  @override
  String elifbaPracticeCompleteDesc(int correct, int total) {
    return '$total sorunun $correct tanesini ilk denemede doğru yanıtladınız. Her tekrar okuma akıcılığınızı güçlendirir; dilediğiniz zaman yeniden pratik yapabilirsiniz.';
  }

  @override
  String get elifbaPracticeRetryButton => 'Tekrar Pratik Yap';

  @override
  String get elifbaNextModuleButton => 'Sonraki Bölüme Geç';

  @override
  String get elifbaSourcesTitle => 'ElifBa Kaynakları ve Kapsamı';

  @override
  String get elifbaSourcesIntro =>
      'IslamFull ElifBa modülü, Arapça harfleri hiç bilmeyen kullanıcıları temel Kur\'an okumaya hazırlamak için sade ve aşamalı bir başlangıç rehberi olarak hazırlanmıştır.';

  @override
  String get elifbaSourcesOriginalTitle => 'Özgün İçerik ve Kapsam';

  @override
  String get elifbaSourcesOriginalDesc =>
      'Bu modüldeki tüm ders anlatımları, etkileşimli alıştırmalar, arayüz tasarımı ve başlık görseli IslamFull için özgün olarak hazırlanmıştır; harici yayınlardan metin, görsel veya ses kopyalanmamıştır. İleri düzey tecvid kuralları bu başlangıç modülünün kapsamı dışındadır.';

  @override
  String get elifbaSourcesReferenceTitle => 'Başvurulan Eğitim Kaynakları';

  @override
  String get elifbaSourcesReferenceDesc =>
      'Aşamalı müfredat sırası (28 harf, Lâmelif açıklaması, harf biçimleri, harekeler, tenvin, cezm, şedde, tabiî med ve kelime okuma) T.C. Diyanet İşleri Başkanlığının kamuya açık Kur\'an öğretim materyalleri esas alınarak pedagojik doğruluk yönünden kontrol edilmiştir.';

  @override
  String get elifbaSourcesDiyanetPortalLink =>
      'Diyanet Kur\'an Portalı — Elif-Bâ';

  @override
  String get elifbaSourcesDiyanetPdfLink =>
      'Diyanet — Elif-Bâ Kur\'an Öğreniyorum (PDF)';

  @override
  String get elifbaSourcesDiyanetDigitalLink =>
      'Diyanet Dijital — Tecvidli Kur\'an-ı Kerim Elif-Bâ\'sı';

  @override
  String get elifbaSourcesAudioTitle => 'Ses Desteği Yaklaşımı';

  @override
  String get elifbaSourcesAudioDesc =>
      'Telaffuz doğruluğunu ve telif kurallarını korumak amacıyla ilk sürümde sentetik seslendirme veya kaynağı doğrulanmamış ses kayıtları kullanılmamıştır. Veri modeli, ileride lisanslı ve doğrulanmış stüdyo kayıtlarının eklenebilmesi için hazır yapıdadır.';

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingNext => 'Devam Et';

  @override
  String get onboardingBack => 'Geri';

  @override
  String get onboardingStart => 'Uygulamaya Başla';

  @override
  String onboardingStepProgress(int current, int total) {
    return 'Adım $current / $total';
  }

  @override
  String get onboardingWelcomeTitle => 'IslamFull\'a Hoş Geldiniz';

  @override
  String get onboardingWelcomeSubtitle =>
      'Namaz vakitleri, Kur\'an-ı Kerim, kıble, ibadet takibi ve ElifBa — sade, reklamsız ve çevrimdışı öncelikli.';

  @override
  String get onboardingLanguagePrompt => 'Uygulama dilinizi seçin';

  @override
  String get onboardingLocationTitle => 'Namaz Konumunuzu Belirleyin';

  @override
  String get onboardingLocationDesc =>
      'Doğru namaz vakitleri ve kıble yönü için cihazınızda yerel olarak kullanılır. GPS kullanabilir, çevrimdışı bir şehir seçebilir veya koordinatları elle girebilirsiniz.';

  @override
  String get onboardingUseDeviceLocation => 'Cihaz Konumunu Kullan';

  @override
  String get onboardingQuickCitiesLabel => 'Veya çevrimdışı bir şehir seçin';

  @override
  String onboardingLocationSelected(String location) {
    return 'Seçilen konum: $location';
  }

  @override
  String get onboardingCityIstanbul => 'İstanbul';

  @override
  String get onboardingCityAnkara => 'Ankara';

  @override
  String get onboardingCityIzmir => 'İzmir';

  @override
  String get onboardingCityMakkah => 'Mekke';

  @override
  String get onboardingCityMadinah => 'Medine';

  @override
  String get onboardingCityLondon => 'Londra';

  @override
  String get onboardingPrivacyTitle => 'Gizliliğiniz Önceliğimizdir';

  @override
  String get onboardingPrivacyDesc =>
      'IslamFull hesap gerektirmez, reklam veya takipçi içermez ve kayıtlarınızı cihazınızda tutar. İsterseniz ibadet takibi, Kur\'an yer imleri, son okunan ayet ve ElifBa ilerlemesi için yerel kayda izin verebilirsiniz.';

  @override
  String get onboardingPrivacyAllow => 'İsteğe Bağlı Yerel Kayda İzin Ver';

  @override
  String get onboardingPrivacyAllowed => 'Yerel ilerleme kaydı etkinleştirildi';

  @override
  String get onboardingPrivacySkipNote =>
      'Bunu atlayarak da Kur\'an okuyabilir, ElifBa çalışabilir, kıbleyi ve namaz vakitlerini kullanabilirsiniz.';

  @override
  String get onboardingNotificationsTitle => 'Nazik Yerel Hatırlatıcılar';

  @override
  String get onboardingNotificationsDesc =>
      'Namaz vakitleri ve Günün Ayeti için cihazınızda isteğe bağlı yerel bildirimleri açabilirsiniz. Ayarlar\'dan dilediğiniz zaman özelleştirebilir veya kapatabilirsiniz.';

  @override
  String get onboardingEnableNotifications => 'Yerel Bildirimleri Aç';

  @override
  String get onboardingNotificationsEnabled =>
      'Yerel bildirimler etkinleştirildi';

  @override
  String get quranSearchTabSurahs => 'Sureler';

  @override
  String get quranSearchTabVerses => 'Ayetler';

  @override
  String get quranSearchVersesMinChars =>
      '6.236 ayetin tamamında aramak için en az 2 karakter yazın veya 2:255 gibi bir ayet referansı girin.';

  @override
  String get quranSearchNoVersesFound => 'Eşleşen ayet bulunamadı.';

  @override
  String quranSearchJumpToReference(
      String surahName, int surahNumber, int ayahNumber) {
    return '$surahName suresine git ($surahNumber:$ayahNumber)';
  }

  @override
  String quranSearchResultsCount(int count) {
    return '$count eşleşen ayet';
  }

  @override
  String quranSearchShowingTop(int shown, int total) {
    return 'Toplam $total sonuçtan ilk $shown tanesi gösteriliyor';
  }

  @override
  String get quranClearSearch => 'Aramayı temizle';

  @override
  String get quranCopyAyah => 'Ayeti kopyala';

  @override
  String get quranAyahCopied => 'Ayet panoya kopyalandı';

  @override
  String get quranJumpToAyah => 'Ayete Git';

  @override
  String quranJumpToAyahHint(int maxAyah) {
    return 'Ayet numarası girin (1–$maxAyah)';
  }

  @override
  String quranJumpToAyahInvalid(int maxAyah) {
    return 'Lütfen 1 ile $maxAyah arasında bir sayı girin.';
  }

  @override
  String get quranJumpGo => 'Git';

  @override
  String get quranPreviousSurah => 'Önceki Sure';

  @override
  String get quranNextSurah => 'Sonraki Sure';

  @override
  String get quranTranslationTextSize => 'Meal Boyutu';

  @override
  String get duasSearchHint => 'Dua başlığı veya anlamına göre ara...';

  @override
  String get duasCategoryAll => 'Tümü';

  @override
  String get duasQuranicSection => 'Kur\'an Duaları (Rabbenâ)';

  @override
  String get duasNoResults => 'Eşleşen dua bulunamadı.';

  @override
  String get duaCopyAction => 'Duayı kopyala';

  @override
  String get duaCopied => 'Dua panoya kopyalandı';

  @override
  String get duaRabbanaGoodnessTitle => 'Dünya ve Ahiret İyiliği';

  @override
  String get duaRabbanaGoodnessWhen =>
      'Dünya ve ahiret iyiliği ile ateşten korunma için Kur\'an\'da geçen kapsamlı dua.';

  @override
  String get duaRabbanaGoodnessArabic =>
      'رَبَّنَآ ءَاتِنَا فِى ٱلدُّنْيَا حَسَنَةًۭ وَفِى ٱلْءَاخِرَةِ حَسَنَةًۭ وَقِنَا عَذَابَ ٱلنَّارِ';

  @override
  String get duaRabbanaGoodnessTransliteration =>
      'Rabbenâ âtinâ fi\'d-dünyâ haseneten ve fi\'l-âhireti haseneten ve kınâ azâbe\'n-nâr.';

  @override
  String get duaRabbanaGoodnessMeaning =>
      'Rabbimiz! Bize bu dünyada da iyilik ver, ahirette de iyilik ver ve bizi ateşin azabından koru!';

  @override
  String get duaRabbanaGoodnessSource => 'Kur\'an-ı Kerim, Bakara 2:201';

  @override
  String get duaRabbanaSteadfastTitle => 'Kalbin Hidayet Üzere Sabit Kalması';

  @override
  String get duaRabbanaSteadfastWhen =>
      'Doğru yola iletildikten sonra kalbin sapmaması ve rahmet için okunan dua.';

  @override
  String get duaRabbanaSteadfastArabic =>
      'رَبَّنَا لَا تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً ۚ إِنَّكَ أَنتَ ٱلْوَهَّابُ';

  @override
  String get duaRabbanaSteadfastTransliteration =>
      'Rabbenâ lâ tüziğ kulûbenâ ba\'de iz hedeytenâ ve heb lenâ min ledünke rahmeh, inneke ente\'l-Vehhâb.';

  @override
  String get duaRabbanaSteadfastMeaning =>
      'Rabbimiz! Bizi doğru yola ilettikten sonra, kalplerimizi eğriltme. Bize katından rahmet bahşet! Şüphesiz sen, bol bol bahşedensin.';

  @override
  String get duaRabbanaSteadfastSource => 'Kur\'an-ı Kerim, Âl-i İmrân 3:8';

  @override
  String get duaRabbanaPrayerTitle => 'Namazda Devamlılık Duası';

  @override
  String get duaRabbanaPrayerWhen =>
      'Hz. İbrahim\'in kendisi ve nesli için namazı dosdoğru kılma duası.';

  @override
  String get duaRabbanaPrayerArabic =>
      'رَبِّ ٱجْعَلْنِى مُقِيمَ ٱلصَّلَوٰةِ وَمِن ذُرِّيَّتِى ۚ رَبَّنَا وَتَقَبَّلْ دُعَآءِ';

  @override
  String get duaRabbanaPrayerTransliteration =>
      'Rabbic\'alnî mukîme\'s-salâti ve min zürriyyetî, rabbenâ ve tekabbel duâ.';

  @override
  String get duaRabbanaPrayerMeaning =>
      'Rabbim! Beni ve soyumu namazı ikame edenlerden eyle. Rabbimiz! Duamı kabul buyur.';

  @override
  String get duaRabbanaPrayerSource => 'Kur\'an-ı Kerim, İbrâhîm 14:40';

  @override
  String get duaRabbanaKnowledgeTitle => 'İlim ve Anlayış İsteme Duası';

  @override
  String get duaRabbanaKnowledgeWhen =>
      'Kur\'an okurken, ders çalışırken veya faydalı ilim öğrenmeden önce.';

  @override
  String get duaRabbanaKnowledgeArabic => 'رَّبِّ زِدْنِى عِلْمًۭا';

  @override
  String get duaRabbanaKnowledgeTransliteration => 'Rabbi zidnî ilmâ.';

  @override
  String get duaRabbanaKnowledgeMeaning => 'Rabbim! İlmimi artır.';

  @override
  String get duaRabbanaKnowledgeSource => 'Kur\'an-ı Kerim, Tâhâ 20:114';

  @override
  String get duaRabbanaFamilyTitle => 'Aile ve Nesil İçin Dua';

  @override
  String get duaRabbanaFamilyWhen =>
      'Eş, çocuklar ve ailenin huzur ve takva üzere olması için okunan dua.';

  @override
  String get duaRabbanaFamilyArabic =>
      'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَٰجِنَا وَذُرِّيَّٰتِنَا قُرَّةَ أَعْيُنٍۢ وَٱجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا';

  @override
  String get duaRabbanaFamilyTransliteration =>
      'Rabbenâ heb lenâ min ezvâcinâ ve zürriyyâtinâ kurrate a\'yünin vec\'alnâ li\'l-müttekîne imâmâ.';

  @override
  String get duaRabbanaFamilyMeaning =>
      'Ey Rabbimiz! Eşlerimizi ve çocuklarımızı bize göz aydınlığı kıl ve bizi Allah\'a karşı gelmekten sakınanlara önder eyle!';

  @override
  String get duaRabbanaFamilySource => 'Kur\'an-ı Kerim, Furkân 25:74';

  @override
  String get religiousDaysCalendarTitle => 'Dinî Günler Takvimi';

  @override
  String get religiousDaysViewFullCalendar => 'Tüm takvim';

  @override
  String get religiousDaysMenuDesc =>
      '2027–2028 Türkiye Diyanet kandil, bayram ve özel günler takvimi';

  @override
  String get religiousDaysFilterAll => 'Tümü';

  @override
  String get religiousDaysStatusPassed => 'Geçti';

  @override
  String get religiousDaysNoMatchingEvents =>
      'Seçilen filtreye uygun kayıt bulunamadı.';

  @override
  String get prayerWeeklyScheduleTitle => '7 Günlük Namaz Vakitleri';

  @override
  String get prayerWeeklyScheduleDesc =>
      'Seçili konum ve hesaplama yöntemiyle çevrimdışı hesaplanan önümüzdeki 7 günün vakitleri.';

  @override
  String get prayerTodayLabel => 'Bugün';

  @override
  String get tasbihPresetFree => 'Serbest Zikir';

  @override
  String get tasbihPresetSubhanallah => 'Sübhanallah';

  @override
  String get tasbihPresetAlhamdulillah => 'Elhamdülillah';

  @override
  String get tasbihPresetAllahuAkbar => 'Allahu Ekber';

  @override
  String get tasbihPresetTahlil => 'Lâ ilâhe illallah';

  @override
  String get tasbihPresetIstighfar => 'Estağfirullah';

  @override
  String get tasbihTargetLabel => 'Hedef';

  @override
  String tasbihRoundsCompleted(int count) {
    return '$count tur tamamlandı';
  }

  @override
  String tasbihTotalCount(int count) {
    return 'Toplam: $count';
  }

  @override
  String get tasbihDecrementTooltip => '1 azalt';

  @override
  String get privacyBackupTitle => 'Yerel Yedekleme ve Geri Yükleme';

  @override
  String get privacyBackupDesc =>
      'Cihazınızda saklanan ibadet kayıtlarını, Kur\'an yer imlerini, okuma konumunu, ElifBa ve rehber ilerlemesini çevrimdışı JSON olarak kopyalayabilir veya daha önce aldığınız bir yedeği geri yükleyebilirsiniz. Veriler hiçbir sunucuya gönderilmez.';

  @override
  String get privacyBackupExportButton => 'Yedeği Dışa Aktar';

  @override
  String get privacyBackupImportButton => 'Yedekten Geri Yükle';

  @override
  String get privacyBackupExportDialogTitle => 'Yerel JSON Yedeği';

  @override
  String get privacyBackupSensitiveNotice =>
      'Bu metin kişisel ibadet ve okuma kayıtlarınızı içerir. Yalnızca güvendiğiniz bir yerde saklayın.';

  @override
  String get privacyBackupCopyJson => 'JSON\'u Kopyala';

  @override
  String get privacyBackupCopied => 'Yedek JSON panoya kopyalandı.';

  @override
  String get privacyBackupExportEmpty =>
      'Dışa aktarılacak kayıtlı ilerleme verisi henüz bulunmuyor.';

  @override
  String get privacyBackupImportDialogTitle => 'Yedekten Geri Yükle';

  @override
  String get privacyBackupImportHint =>
      'Daha önce dışa aktardığınız IslamFull JSON yedeğini buraya yapıştırın.';

  @override
  String get privacyBackupImportConfirm => 'Geri Yükle';

  @override
  String privacyBackupImportSuccess(int count) {
    return '$count veri kategorisi başarıyla geri yüklendi.';
  }

  @override
  String get privacyBackupImportInvalid =>
      'Geçerli bir IslamFull JSON yedeği bulunamadı. Lütfen metni kontrol edin.';

  @override
  String get privacyBackupRequiresConsent =>
      'Yedekleme ve geri yükleme için önce yerel ilerleme saklama iznini açmalısınız.';

  @override
  String get prefReplayOnboarding => 'İlk Kurulum Rehberini Aç';

  @override
  String get prefReplayOnboardingDesc =>
      'Dil, konum, gizlilik ve bildirim adımlarını yeniden gözden geçirin';

  @override
  String get cityPickerButton => 'Şehir / İlçe Seç';

  @override
  String get cityPickerTitle => 'Şehir veya İlçe Seçin';

  @override
  String get cityPickerSearchHint =>
      'İl, ilçe veya ülke ara (örn. Muş, Malazgirt, İstanbul)...';

  @override
  String get cityPickerNoResults =>
      'Aramanızla eşleşen şehir veya ilçe bulunamadı.';

  @override
  String get cityPickerTurkeySection => 'Türkiye (İl ve İlçeler)';

  @override
  String get cityPickerWorldSection => 'Dünya Şehirleri';

  @override
  String get locationWebBrowserNote =>
      'Masaüstü tarayıcı konumu GPS yerine Wi-Fi ve IP verilerini kullandığından bulunduğunuz yerden farklı bir koordinat verebilir. Hatalı konum görürseniz Şehir / İlçe Seç veya Elle Konum Gir seçeneklerini kullanın.';

  @override
  String locationSavedCityFeedback(String location) {
    return 'Konum güncellendi: $location';
  }

  @override
  String get quranBookmarksSearchHint => 'Yer imlerinde sure ara...';

  @override
  String get quranBookmarksNoResults =>
      'Aramanızla eşleşen yer imi bulunamadı.';

  @override
  String get quranBookmarkRemoved => 'Yer imi kaldırıldı.';

  @override
  String get quranBookmarkUndo => 'Geri Al';

  @override
  String prayerCurrentLabel(String prayer) {
    return 'Şu an: $prayer';
  }

  @override
  String get cityPickerProvinceCenter => 'İl Merkezi';

  @override
  String get cityPickerDistrictsSection => 'İlçeler';

  @override
  String cityPickerDistrictCount(int count) {
    return '$count ilçe';
  }

  @override
  String cityPickerDistrictSearchHint(String province) {
    return '$province içinde ilçe ara...';
  }

  @override
  String get cityPickerBackToProvinces => 'İllere dön';

  @override
  String get zakatGrossAssets => 'Toplam Zekâta Tâbi Varlık:';

  @override
  String get zakatGoldValueRow => 'Altın Değeri';

  @override
  String get zakatDeductedDebts => 'Düşülen Borçlar:';

  @override
  String get zakatAppliedRate => 'Uygulanan Oran (%2,5 / 1/40)';

  @override
  String zakatNisabShortfall(String amount) {
    return 'Nisap sınırının $amount altında';
  }

  @override
  String get zakatResetButton => 'Temizle';

  @override
  String get zakatBreakdownTitle => 'Hesaplama Dökümü';

  @override
  String zakatNisabLiveHint(String amount) {
    return 'Hesaplanan nisap (80,18 g): $amount';
  }

  @override
  String get tasbihModeDhikr => 'Zikir Sayacı';

  @override
  String get tasbihModeSalavat => 'Salavat Sayacı';

  @override
  String get salavatSessionLabel => 'Mevcut Oturum';

  @override
  String get salavatLifetimeLabel => 'Kalıcı Toplam Salavat';

  @override
  String get salavatLifetimeProtectedNote =>
      'Her zaman korunur — oturum sıfırlamalarından etkilenmez';

  @override
  String get salavatTapToCount => 'Salavat getirmek için dokunun';

  @override
  String get salavatTargetReached => 'Oturum hedefine ulaşıldı';

  @override
  String get salavatResetSessionButton => 'Oturumu Sıfırla';

  @override
  String get salavatResetSessionConfirm =>
      'Yalnızca mevcut Salavat oturum sayacı 0\'a sıfırlanacak. Kalıcı toplam salavat sayınız korunmaya devam edecektir.';

  @override
  String get salavatSettingsTitle => 'Salavat Ayarları';

  @override
  String get salavatCustomTargetLabel => 'Özel Hedef';

  @override
  String get salavatCustomTargetHint => 'Sayı girin (1 - 1.000.000)';

  @override
  String get salavatCustomTargetError =>
      '1 ile 1.000.000 arasında geçerli bir pozitif sayı girin.';

  @override
  String get salavatTargetHapticLabel =>
      'Oturum hedefine ulaşıldığında titreşim ver';

  @override
  String get salavatTargetHapticDesc =>
      'Oturumunuzu veya kalıcı toplamınızı sıfırlamadan hedefe ulaşıldığını bildirir.';

  @override
  String get salavatApplyTarget => 'Uygula';

  @override
  String get tasbihPhysicalTapHint =>
      'İlerlemek için boncukları kaydırın veya dokunun';

  @override
  String get tasbihShortcutDesc =>
      'Dijital zikirmatik, Salavat sayacı ve gerçek tesbihe geçin';
}
