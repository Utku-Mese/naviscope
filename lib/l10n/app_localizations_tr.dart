// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Naviscope';

  @override
  String get navDashboard => 'Panel';

  @override
  String get navSatellites => 'Uydular';

  @override
  String get navSky => 'Gökyüzü';

  @override
  String get navMap => 'Harita';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get brandNaviscope => 'NAVISCOPE';

  @override
  String get positionLabel => 'KONUM';

  @override
  String get latLabel => 'ENLEM';

  @override
  String get lonLabel => 'BOYLAM';

  @override
  String get dashAltitude => 'İrtifa';

  @override
  String get dashSpeed => 'Hız';

  @override
  String get dashHeading => 'Yön';

  @override
  String get dashAccuracy => 'Yatay doğruluk';

  @override
  String get dashSparkAccuracy => 'YATAY DOĞRULUK';

  @override
  String get dashSparkSpeed => 'HIZ';

  @override
  String get dashSparkCn0 => 'ORTALAMA C/N0';

  @override
  String get iosSatelliteNote =>
      'iOS\'ta uydu telemetrisi kullanılamaz. Ayrıntılar için Uydular sekmesine bakın.';

  @override
  String get timestampUtcSuffix => ' UTC';

  @override
  String get satellitesSection => 'UYDULAR';

  @override
  String get countVisible => 'görünür';

  @override
  String get countUsed => 'kullanılan';

  @override
  String get satellitesTitle => 'UYDULAR';

  @override
  String get signalStrength => 'SİNYAL GÜCÜ';

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterUsed => 'Kullanılan';

  @override
  String get cn0Unit => 'dB-Hz';

  @override
  String get azimuthShort => 'Az';

  @override
  String get elevationShort => 'El';

  @override
  String get skyViewTitle => 'GÖKYÜZÜ';

  @override
  String skyVisibleCount(int count) {
    return '$count görünür';
  }

  @override
  String get elevationMask => 'YÜKSEKLİK MASKESİ';

  @override
  String get legend => 'AÇIKLAMA';

  @override
  String get legendUsedInFix => 'Konumda kullanılan';

  @override
  String get legendNotInFix => 'Kullanılmayan';

  @override
  String get cardinalNorth => 'K';

  @override
  String get cardinalEast => 'D';

  @override
  String get cardinalSouth => 'G';

  @override
  String get cardinalWest => 'B';

  @override
  String get skyplotRing30 => '30°';

  @override
  String get skyplotRing60 => '60°';

  @override
  String get platformSection => 'PLATFORM';

  @override
  String get rowPlatform => 'Platform';

  @override
  String get rowOsVersion => 'Sistem sürümü';

  @override
  String get rowDevice => 'Cihaz';

  @override
  String get valueAndroid => 'Android';

  @override
  String get valueIos => 'iOS';

  @override
  String get capLevelFull => 'TAM GNSS';

  @override
  String get capLevelPartial => 'KISMI';

  @override
  String get capLevelIosLimited => 'iOS KISITLI';

  @override
  String get capLevelNoPermission => 'İZİN YOK';

  @override
  String get capLevelUnavailable => 'KULLANILAMIYOR';

  @override
  String get platformLimitationsTitle => 'PLATFORM KISITLAMALARI';

  @override
  String get capabilitiesSection => 'ÖZELLİKLER';

  @override
  String get capGnssHardware => 'GNSS Donanımı';

  @override
  String get capGnssStatusApi => 'GnssStatus API';

  @override
  String get capSatelliteTelemetry => 'Uydu Telemetrisi';

  @override
  String get capCarrierFrequency => 'Taşıyıcı Frekansı';

  @override
  String get capRawMeasurements => 'Ham GNSS Ölçümleri';

  @override
  String get capVerticalAccuracy => 'Dikey Doğruluk';

  @override
  String get capSpeed => 'Hız';

  @override
  String get capHeading => 'Yön / Rota';

  @override
  String get capNoteIosNotAvailable => 'iOS: kullanılamaz';

  @override
  String get capNoteAndroidApi24 => 'Android API 24+';

  @override
  String get capNoteIosNotExposed => 'iOS: sunulmaz';

  @override
  String get capNoteAndroidApi26 => 'Android API 26+';

  @override
  String get capNoteIos10 => 'iOS 10+';

  @override
  String get deviceYes => 'EVET';

  @override
  String get deviceNo => 'HAYIR';

  @override
  String get locationPermissionTitle => 'KONUM ERİŞİMİ';

  @override
  String get locationGrantedPrecise => 'Kesin konuma izin verildi';

  @override
  String get locationRequired => 'İzin verilmedi';

  @override
  String get permScreenTitle => 'Naviscope konum iznine ihtiyaç duyar';

  @override
  String get permScreenBody =>
      'Konumunuz; uyduları, konum ve hız bilgisini ve haritayı göstermek için kullanılır. Uydu verilerini görmek için bir sonraki adımda “Kesin” seçeneğini belirleyin.';

  @override
  String get permFeatureSatellite => 'Canlı uydu verileri';

  @override
  String get permFeaturePosition => 'Konum ve irtifa';

  @override
  String get permFeatureMotion => 'Hız, yön ve doğruluk';

  @override
  String get permFeatureMap => 'Haritada konumunuz';

  @override
  String get permGrantButton => 'Konum erişimine izin ver';

  @override
  String get permFooterPrivacy =>
      'Konumunuz bu cihazda kalır. Yalnızca harita, baktığınız bölgenin görüntülerini OpenStreetMap’ten indirir.';

  @override
  String get platformLimitIosSatTitle => 'Uydu Verisi Kullanılamıyor';

  @override
  String get platformLimitIosSatBody =>
      'iOS, Apple\'ın CoreLocation çerçevesi üzerinden konum, irtifa, hız ve yön sağlasa da, herkese açık API\'ler aracılığıyla uydu düzeyinde GNSS telemetrisini (uydu kimliği, sinyal gücü, azimut, yükseliş, takımyıldızı) sunmaz.';

  @override
  String get platformLimitIosSatNote =>
      'Bu bir iOS platform kısıtıdır; Naviscope kısıtı değildir.\nTam uydu telemetrisi Android\'de (API 24+) kullanılabilir.';

  @override
  String get platformLimitAndroidApiTitle => 'GNSS API Kullanılamıyor';

  @override
  String get platformLimitAndroidApiBody =>
      'Bu özellik Android API 24 (Android 7.0 Nougat) veya üstünü gerektirir. Cihazınız GnssStatus API\'sini desteklemeyen daha eski bir Android sürümü çalıştırıyor.';

  @override
  String get platformLimitAndroidApiNote =>
      'Tam GNSS telemetrisi için cihazınızı Android 7.0 veya üzerine güncelleyin.';

  @override
  String get statusGnssLock => 'GNSS KİLİTLENDİ';

  @override
  String get statusAcquiring => 'SİNYAL ARANIYOR';

  @override
  String get statusPermissionRequired => 'İZİN GEREKLİ';

  @override
  String get statusGnssError => 'GNSS HATASI';

  @override
  String get statusNotSupported => 'DESTEKLENMİYOR';

  @override
  String get liveLabel => 'CANLI';

  @override
  String get offlineLabel => 'ÇEVRİMDIŞI';

  @override
  String get noSatellites => 'Uydu yok';

  @override
  String satelliteTooltipCn0(String label, String cn0) {
    return '$label\nCN0: $cn0 dB-Hz';
  }

  @override
  String get constellationsTitle => 'UYDU SİSTEMLERİ';

  @override
  String get satCenterLabel => 'UYD';

  @override
  String get fixTypeNone => 'Konum yok';

  @override
  String get fixTypeSearching => 'Aranıyor';

  @override
  String get fixType2D => '2B konum';

  @override
  String get fixType3D => '3B konum';

  @override
  String get locationSourceGnss => 'GPS';

  @override
  String get locationSourceNetwork => 'Ağ';

  @override
  String get locationSourceFused => 'Birleşik';

  @override
  String get locationSourceUnknown => 'Bilinmiyor';

  @override
  String get capLimitFull => 'Tam GNSS telemetrisi kullanılabilir.';

  @override
  String get capLimitPartialAndroid =>
      'Bu cihazda Android 7.0’dan eski bir sürüm çalışıyor. Uydu ayrıntıları kullanılamaz, yalnızca temel konum bilgisi sağlanır.';

  @override
  String get capLimitIos =>
      'iOS, herkese açık API\'ler aracılığıyla uydu düzeyinde GNSS verisi sunmaz. Konum, hız, yön ve doğruluk kullanılabilir.';

  @override
  String get capLimitPermission =>
      'Uydu verilerini görmek için kesin konuma izin verin.';

  @override
  String get capLimitUnavailable => 'Bu cihazda GNSS alıcısı bulunamadı.';

  @override
  String get constellationGps => 'GPS';

  @override
  String get constellationGlonass => 'GLONASS';

  @override
  String get constellationGalileo => 'Galileo';

  @override
  String get constellationBeidou => 'BeiDou';

  @override
  String get constellationQzss => 'QZSS';

  @override
  String get constellationSbas => 'SBAS';

  @override
  String get constellationUnknown => 'Bilinmiyor';

  @override
  String get headingN => 'K';

  @override
  String get headingNE => 'KD';

  @override
  String get headingE => 'D';

  @override
  String get headingSE => 'GD';

  @override
  String get headingS => 'G';

  @override
  String get headingSW => 'GB';

  @override
  String get headingW => 'B';

  @override
  String get headingNW => 'KB';

  @override
  String get qualityScoreLabel => 'PUAN';

  @override
  String get qualityScoreTooltip =>
      'Konum türü, kullanılan uydu sayısı ve sinyal gücüne göre 0 ile 100 arası sinyal kalitesi';

  @override
  String get qualityScoreSuffix => '/100';

  @override
  String get unitDegrees => '°';

  @override
  String get emDash => '—';

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get onboardingGetStarted => 'Başla';

  @override
  String get onboardingSlide1Title => 'Canlı GNSS göstergeniz';

  @override
  String get onboardingSlide1Body =>
      'Telefonunuzun ölçtüğü konum, irtifa, hız ve doğruluk bilgilerini, sinyalini aldığı tüm uydularla birlikte görün.';

  @override
  String get onboardingSlide2Title => 'Gökyüzü, harita ve araçlar';

  @override
  String get onboardingSlide2Body =>
      'Uyduların gökyüzündeki yerini izleyin, haritada kendinizi takip edin; pusula, hız göstergesi ve koordinat araçlarını kullanın. Verileriniz bu cihazda kalır.';

  @override
  String get onboardingSlide3Title => 'Konum erişimi';

  @override
  String get onboardingSlide3Body =>
      'Naviscope birazdan konum izninizi isteyecek. Uydu verilerini görmek için “Kesin” seçeneğini belirleyin. Bunu sistem ayarlarından istediğiniz zaman değiştirebilirsiniz.';

  @override
  String get navMore => 'Daha fazla';

  @override
  String get actionRetry => 'Tekrar dene';

  @override
  String get actionOpenSettings => 'Ayarları aç';

  @override
  String get actionCopy => 'Kopyala';

  @override
  String get actionShare => 'Paylaş';

  @override
  String get actionReset => 'Sıfırla';

  @override
  String get copiedMessage => 'Panoya kopyalandı';

  @override
  String get shareFailedMessage => 'Şu anda paylaşım yapılamıyor.';

  @override
  String linkFailedMessage(String url) {
    return 'Bu adresi açacak bir tarayıcı bulunamadı: $url';
  }

  @override
  String get statusNetworkOnly => 'AĞ KONUMU';

  @override
  String get statusStale => 'SON BİLİNEN KONUM';

  @override
  String get staleLabel => 'BEKLENİYOR';

  @override
  String get stateSearchingTitle => 'İlk konum bekleniyor';

  @override
  String get stateSearchingBody =>
      'Açık havaya çıkın ve gökyüzünü iyi gören bir yerde bekleyin. İlk konum genellikle bir dakikadan kısa sürede bulunur. Telefon uzun süre kullanılmadıysa veya uzun bir yolculuktan sonra birkaç dakika sürebilir.';

  @override
  String get stateSearchingAction => 'Daha iyi konum için ipuçları';

  @override
  String get stateErrorTitle => 'Konum verisi alınamıyor';

  @override
  String get stateErrorBody =>
      'Naviscope, telefondan konum verisini okuyamadı. Tekrar deneyin. Sorun sürerse telefonu yeniden başlatın.';

  @override
  String get stateServicesOffTitle => 'Konum kapalı';

  @override
  String get stateServicesOffBody =>
      'Canlı verileri görmek için telefon ayarlarından konumu açın. Açtığınızda Naviscope kendiliğinden devam eder.';

  @override
  String get stateServicesOffAction => 'Konumu aç';

  @override
  String get stateNoGnssTitle => 'Uydu alıcısı yok';

  @override
  String get stateNoGnssBody =>
      'Bu cihazda GNSS alıcısı olmadığı için gösterilecek uydu yok. Konum, daha düşük doğrulukla Wi-Fi ve mobil ağlardan alınır.';

  @override
  String get stateNoGnssAction => 'Cihaz ayrıntıları';

  @override
  String get statePreciseTitle => 'Kesin konum kapalı';

  @override
  String get statePreciseBody =>
      'Android, uydu verilerini yalnızca kesin konum izni olan uygulamalarla paylaşır. Yaklaşık konumla konumunuz kabaca gösterilir ve uydu ekranları boş kalır.';

  @override
  String get statePreciseAction => 'Kesin konuma izin ver';

  @override
  String get stateNoSatellitesTitle => 'Uydular aranıyor';

  @override
  String get stateNoSatellitesBody =>
      'Henüz uydu sinyali yok. Çatı, duvar ve metal yüzeyler sinyali engeller. En iyi sonucu açık havada alırsınız.';

  @override
  String get permBlockedTitle => 'Konum erişimi engellendi';

  @override
  String get permBlockedBody =>
      'Android bu izni artık sormuyor. Ayarları açın, İzinler bölümünden Konum’a girin ve uygulamayı kullanırken erişime izin verin.';

  @override
  String get dashZoneLabel => 'DİLİM';

  @override
  String get dashEastingLabel => 'DOĞU';

  @override
  String get dashNorthingLabel => 'KUZEY';

  @override
  String get dashVerticalAccuracy => 'Dikey doğruluk';

  @override
  String get dashAltitudeNote =>
      'WGS84: deniz seviyesine değil, elipsoide göre';

  @override
  String dashSource(String source) {
    return 'Kaynak: $source';
  }

  @override
  String get dashRadius68 => '%68 yarıçapı';

  @override
  String get dashRange68 => '%68 aralığı';

  @override
  String dashLocalTime(String time, String offset) {
    return '$time yerel saat ($offset)';
  }

  @override
  String dashLastFixAge(String age) {
    return 'Son konum $age önce';
  }

  @override
  String ageSeconds(int n) {
    return '$n sn';
  }

  @override
  String ageMinutes(int n) {
    return '$n dk';
  }

  @override
  String ageHours(int n) {
    return '$n sa';
  }

  @override
  String ageDays(int n) {
    return '$n gün';
  }

  @override
  String get satFilterEmpty => 'Bu filtreye uyan uydu yok.';

  @override
  String get satUsed => 'Konum hesabında kullanılıyor';

  @override
  String get satNotUsed => 'Konum hesabında kullanılmıyor';

  @override
  String satellitesUsedOfVisible(int used, int visible) {
    return '$visible uydudan $used tanesi kullanılıyor';
  }

  @override
  String get skyMaskHint => 'Bu açının altındaki uydular soluk gösterilir.';

  @override
  String get mapTitle => 'HARİTA';

  @override
  String mapHudAltitude(String value) {
    return 'İrt $value';
  }

  @override
  String get mapOfflineMessage =>
      'Harita görüntüleri yüklenemedi. Konumunuz gösterilmeye devam ediyor.';

  @override
  String get mapRecentre => 'Konumuma ortala';

  @override
  String get mapFollowing => 'Konumunuz takip ediliyor';

  @override
  String get deviceErrorTitle => 'Cihaz ayrıntıları alınamadı';

  @override
  String get deviceErrorBody =>
      'Naviscope, bu cihazın neleri desteklediğini okuyamadı.';

  @override
  String get locationGrantedApproximate => 'Yalnızca yaklaşık konum';

  @override
  String get headingUnknown => 'Yön yok';

  @override
  String get directionN => 'Kuzey';

  @override
  String get directionNE => 'Kuzeydoğu';

  @override
  String get directionE => 'Doğu';

  @override
  String get directionSE => 'Güneydoğu';

  @override
  String get directionS => 'Güney';

  @override
  String get directionSW => 'Güneybatı';

  @override
  String get directionW => 'Batı';

  @override
  String get directionNW => 'Kuzeybatı';

  @override
  String get onboardingBack => 'Geri';

  @override
  String get moreTitle => 'DAHA FAZLA';

  @override
  String get moreSessionsTitle => 'Kayıtlar';

  @override
  String get moreSessionsSubtitle => 'Kaydettiğiniz oturumlar';

  @override
  String get moreToolsTitle => 'Araçlar';

  @override
  String get moreToolsSubtitle => 'Pusula, hız göstergesi, koordinatlar';

  @override
  String get moreLearnTitle => 'Öğren';

  @override
  String get moreLearnSubtitle => 'Uydularla konum bulma nasıl çalışır?';

  @override
  String get moreDeviceTitle => 'Cihaz ve özellikler';

  @override
  String get moreDeviceSubtitle => 'Telefonunuzun alıcısı neleri destekliyor?';

  @override
  String get moreSettingsTitle => 'Ayarlar';

  @override
  String get moreSettingsSubtitle => 'Birimler, koordinatlar, ekran, dil';

  @override
  String get moreAboutTitle => 'Hakkında';

  @override
  String get moreAboutSubtitle => 'Sürüm, gizlilik, lisanslar';

  @override
  String get compassTitle => 'Pusula';

  @override
  String get compassSubtitle => 'Manyetik yön';

  @override
  String get compassHint =>
      'Telefonu yatay tutun; metal, mıknatıs ve hoparlörlerden uzak durun. Yön yanlış görünüyorsa telefonu havada birkaç kez sekiz çizer gibi hareket ettirin.';

  @override
  String get compassNorthNote =>
      'Pusula manyetik kuzeyi gösterir. Gerçek kuzey, bulunduğunuz yere göre birkaç derece farklı olabilir.';

  @override
  String get compassWaiting => 'Pusula sensörü bekleniyor';

  @override
  String get compassUnavailableTitle => 'Pusula verisi yok';

  @override
  String get compassUnavailableBody =>
      'Bu cihazda manyetometre olmayabilir veya sensör yanıt vermiyor. Hareket ederken gittiğiniz yönü, GNSS verisiyle panelde görebilirsiniz.';

  @override
  String compassSemantics(String degrees, String direction) {
    return '$degrees derece, $direction';
  }

  @override
  String get speedometerTitle => 'Hız göstergesi';

  @override
  String get speedometerSubtitle => 'Anlık, en yüksek ve ortalama hız';

  @override
  String get speedMaximum => 'En yüksek';

  @override
  String get speedAverage => 'Ortalama';

  @override
  String get speedNote =>
      'Bu ekranı açtığınızdan veya son sıfırlamadan beri. Ortalamaya duraklamalar da dahildir.';

  @override
  String get speedNoData => 'Telefon henüz hız bilgisi vermiyor';

  @override
  String get coordinatesTitle => 'Koordinatlar';

  @override
  String get coordinatesSubtitle => 'Ondalık, DMS, UTM ve MGRS';

  @override
  String get coordinatesSourceCurrent => 'Konumum';

  @override
  String get coordinatesSourceManual => 'Elle gir';

  @override
  String get coordinatesDecimal => 'Ondalık derece';

  @override
  String get coordinatesDms => 'Derece, dakika, saniye';

  @override
  String get coordinatesUtm => 'UTM';

  @override
  String get coordinatesMgrs => 'MGRS';

  @override
  String get coordinatesLatitude => 'Enlem';

  @override
  String get coordinatesLongitude => 'Boylam';

  @override
  String get coordinatesLatitudeError => '−90 ile 90 arasında bir sayı girin';

  @override
  String get coordinatesLongitudeError =>
      '−180 ile 180 arasında bir sayı girin';

  @override
  String get coordinatesOutOfRange =>
      'Kutuplara bu kadar yakın yerlerde tanımlı değildir';

  @override
  String get coordinatesManualPrompt =>
      'Enlem ve boylamı ondalık derece olarak girin. Güney ve batı için eksi işareti kullanın.';

  @override
  String get coordinatesShareAll => 'Tüm biçimleri paylaş';

  @override
  String get coordinatesDatumNote => 'Tüm değerler WGS84 datumuna göredir.';

  @override
  String get settingsUnits => 'Birimler';

  @override
  String get unitsMetric => 'Metrik';

  @override
  String get unitsImperial => 'İngiliz birimleri';

  @override
  String get unitsNautical => 'Denizcilik';

  @override
  String get settingsCoordinates => 'Paneldeki koordinat biçimi';

  @override
  String get settingsScreen => 'Ekran';

  @override
  String get settingsKeepScreenOn => 'Ekranı açık tut';

  @override
  String get settingsKeepScreenOnNote =>
      'Naviscope açıkken ekran kapanmaz. Pil tüketimi artar.';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get languageSystem => 'Telefonla aynı';

  @override
  String aboutVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get aboutDescription =>
      'Naviscope, telefonunuzun uydu alıcısını okunaklı bir göstergeye dönüştürür: konum, hız, doğruluk ve görünen tüm uydular, canlı olarak.';

  @override
  String get aboutPrivacyTitle => 'Konumunuz bu cihazda kalır';

  @override
  String get aboutPrivacyBody =>
      'Naviscope’ta hesap, reklam ve analiz aracı yoktur. Konumunuz, uydu verileri ve kayıtlarınız, siz paylaşmadıkça yalnızca bu cihazda işlenir ve saklanır.\n\nTek bir istisna var: Harita, görüntülerini OpenStreetMap’ten indirir. Bu nedenle haritayı açtığınızda OpenStreetMap sunucularına IP adresiniz ve baktığınız harita bölgesi iletilir. İndirilen görüntüler, yeniden istenmemesi için bir süre uygulamanın önbelleğinde tutulur.';

  @override
  String get aboutPrivacyPolicy => 'Gizlilik politikası';

  @override
  String get aboutMapData => 'Harita verileri © OpenStreetMap contributors';

  @override
  String get aboutLicences => 'Açık kaynak lisansları';

  @override
  String get scaleZeroToFifty => '0–50 dB-Hz';

  @override
  String get compassMagneticLabel => 'MANYETİK YÖN';

  @override
  String get dashAltitudeMslNote => 'MSL: ortalama deniz seviyesine göre';

  @override
  String get stateNoProviderTitle => 'Konum kaynağı yok';

  @override
  String get stateNoProviderBody =>
      'Bu cihaz uydu, Wi-Fi veya mobil ağ ile konum bulmayı desteklemiyor. Bu yüzden gösterilecek canlı veri yok.';

  @override
  String get dopTitle => 'UYDU DAĞILIMI (DOP)';

  @override
  String get dopHorizontal => 'Yatay';

  @override
  String get dopVertical => 'Dikey';

  @override
  String get dopPosition => 'Konum';

  @override
  String get dopExcellent => 'Mükemmel';

  @override
  String get dopGood => 'İyi';

  @override
  String get dopModerate => 'Orta';

  @override
  String get dopPoor => 'Zayıf';

  @override
  String get dopHint =>
      'Düşük değer daha iyidir. Gökyüzüne yayılmış uydular değeri düşürür.';

  @override
  String get dopUnavailable => 'En az dört uydunun kullanılması gerekir.';

  @override
  String get sessionsTitle => 'Kayıtlı oturumlar';

  @override
  String get sessionEmptyTitle => 'Henüz oturum yok';

  @override
  String get sessionEmptyBody =>
      'Rotanızı hız, irtifa ve sinyal verileriyle birlikte saklamak için bir oturum kaydedin. Kayıtlar bu cihazda tutulur.';

  @override
  String get sessionLoadFailed => 'Oturum yüklenemedi.';

  @override
  String get sessionListLoadFailed => 'Oturumlar yüklenemedi.';

  @override
  String get sessionRetry => 'Tekrar dene';

  @override
  String get sessionInterrupted => 'Yarıda kesildi';

  @override
  String get sessionActions => 'Diğer işlemler';

  @override
  String get sessionRename => 'Yeniden adlandır';

  @override
  String get sessionRenameTitle => 'Oturumu yeniden adlandır';

  @override
  String get sessionNameLabel => 'Oturum adı';

  @override
  String get sessionNameHelper => 'Tarihi kullanmak için boş bırakın';

  @override
  String get sessionSave => 'Kaydet';

  @override
  String get sessionCancel => 'İptal';

  @override
  String get sessionDelete => 'Sil';

  @override
  String get sessionDeleteTitle => 'Bu oturum silinsin mi?';

  @override
  String get sessionActionFailed => 'Değişiklik kaydedilemedi.';

  @override
  String get sessionExportGpx => 'GPX olarak dışa aktar';

  @override
  String get sessionExportCsv => 'CSV olarak dışa aktar';

  @override
  String get sessionExportFailed => 'Oturum dışa aktarılamadı.';

  @override
  String get sessionDistance => 'Mesafe';

  @override
  String get sessionDuration => 'Süre';

  @override
  String get sessionPoints => 'Nokta';

  @override
  String get sessionAvgSpeed => 'Ort. hız';

  @override
  String get sessionMaxSpeed => 'En yüksek hız';

  @override
  String get sessionMinAltitude => 'En düşük irtifa';

  @override
  String get sessionMaxAltitude => 'En yüksek irtifa';

  @override
  String get sessionAvgAccuracy => 'Ort. doğruluk';

  @override
  String get sessionBestAccuracy => 'En iyi doğruluk';

  @override
  String get sessionAvgCn0 => 'Ort. CN0';

  @override
  String get sessionAvgSatellites => 'Ort. kullanılan uydu';

  @override
  String get sessionAltitudeMsl => 'İrtifa, ortalama deniz seviyesine göredir.';

  @override
  String get sessionAltitudeEllipsoid =>
      'İrtifa, deniz seviyesine değil WGS84 elipsoidine göredir.';

  @override
  String sessionChartSpeed(String unit) {
    return 'Hız ($unit)';
  }

  @override
  String sessionChartAltitude(String unit) {
    return 'İrtifa ($unit)';
  }

  @override
  String sessionChartAccuracy(String unit) {
    return 'Yatay doğruluk ($unit)';
  }

  @override
  String get sessionChartNoData => 'Grafik için yeterli veri yok';

  @override
  String get sessionMapExpand => 'Haritayı tam ekran aç';

  @override
  String get recordStart => 'Kaydı başlat';

  @override
  String get recordStop => 'Kaydı durdur';

  @override
  String get recordInProgress => 'Kayıt sürüyor';

  @override
  String get recordWaitingForPosition => 'Geçerli konum bekleniyor';

  @override
  String get recordForegroundNote => 'Uygulama arka plandayken kayıt duraklar.';

  @override
  String get recordStarted =>
      'Kayıt başladı. Uygulama arka plandayken duraklar.';

  @override
  String get recordSaved => 'Oturum kaydedildi';

  @override
  String get recordNothingRecorded =>
      'Geçerli konum alınamadığı için oturum kaydedilmedi.';

  @override
  String get recordStartFailed =>
      'Kayıt başlatılamadı. Boş depolama alanını kontrol edin.';

  @override
  String get recordWriteFailed =>
      'Depolama alanına yazılamadığı için kayıt durdu.';

  @override
  String sessionDeleteBody(String name) {
    return '“$name” bu cihazdan kalıcı olarak silinecek.';
  }

  @override
  String sessionPointCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nokta',
    );
    return '$_temp0';
  }

  @override
  String recordElapsedSemantics(String elapsed) {
    return 'Kaydı durdur, geçen süre $elapsed';
  }

  @override
  String get learnScreenTitle => 'GNSS rehberi';

  @override
  String get learnIntroTitle => 'Uydularla konum bulma: kısa rehber';

  @override
  String get learnIntroBody =>
      'Her bölüm, Naviscope’ta gördüğünüz bir bilgiyi açıklar. İstediğiniz sırayla açabilirsiniz.';

  @override
  String get learnHowTitle => 'GNSS nasıl çalışır?';

  @override
  String get learnHowBody =>
      'GNSS, küresel uydu konumlama sistemlerinin genel adıdır (Global Navigation Satellite System). Her uydu atom saatleri taşır ve saat bilgisini kendi yörüngesiyle birlikte sürekli yayınlar. Telefonunuz yalnızca dinler: Uydulara hiçbir şey göndermez ve internete ihtiyaç duymaz.\n\nAlıcı, sinyalin gönderildiği an ile ulaştığı anı karşılaştırır. Aradaki gecikme ışık hızıyla çarpılınca uyduya olan uzaklık bulunur. Telefonun saati kusursuz olmadığı için buna “sözde uzaklık” (pseudorange) denir. Saatteki mikrosaniyelik bir hata bile 300 metreye karşılık gelir.\n\nGeriye dört bilinmeyen kalır: enlem, boylam, yükseklik ve telefonun saat hatası. En az dört uydu gerekmesinin nedeni budur. Eklenen her uydu sonucu daha güvenilir yapar.';

  @override
  String get learnSystemsTitle => 'Uydu sistemleri';

  @override
  String get learnSystemsBody =>
      'GPS, mevcut sistemlerden yalnızca biridir. Günümüz telefonları birden fazla sistemi birlikte kullanır. Böylece seçilebilecek uydu sayısı artar.\n\n• GPS: ABD, yaklaşık 20.200 km yükseklikte\n• GLONASS (GLO): Rusya, yaklaşık 19.100 km\n• Galileo (GAL): Avrupa Birliği, yaklaşık 23.200 km\n• BeiDou (BDS): Çin, yaklaşık 21.500 km; ayrıca Asya ve Pasifik üzerinde daha yüksek yörüngelerde uyduları vardır\n• QZSS: Japonya, Doğu Asya ve Okyanusya’da kapsamayı güçlendirir\n• SBAS: Avrupa’da EGNOS, Kuzey Amerika’da WAAS gibi, düzeltme bilgisi yayınlayan yer sabit uydular\n\nHer telefon her sistemi desteklemez. Bir sistemin listenizde hiç görünmemesi normaldir.';

  @override
  String get learnFixTitle => 'Konum türleri';

  @override
  String get learnFixBody =>
      '“Fix”, uydulardan hesaplanan konum demektir.\n\n• Aranıyor: Uydular görünüyor olabilir ama henüz yeterli sayıda uydu kullanılamıyor.\n• 2B konum: Üç uydu kullanılıyor. Yükseklik varsayıldığı için irtifa değerine güvenmeyin.\n• 3B konum: Dört veya daha fazla uydu kullanılıyor. Hem konum hem irtifa hesaplanıyor.\n\nBir uydunun kullanılabilmesi için telefonun o uydunun hassas yörünge verisini (efemeris) alması gerekir. Bu veriyi uydudan almak, kesintisiz sinyalle yaklaşık 30 saniye sürer. İnternet bağlantısı varsa telefon bu veriyi önceden indirebilir ve ilk konum daha çabuk bulunur.\n\nAndroid konum türünü doğrudan bildirmez. Naviscope bunu, kullanılan uydu sayısından çıkarır.';

  @override
  String get learnCn0Title => 'Sinyal gücü (C/N0)';

  @override
  String get learnCn0Body =>
      'C/N0 (CN0 olarak da yazılır), uydu sinyalinin arka plan gürültüsünden ne kadar ayrıştığını gösterir. Birimi dB-Hz’dir. Telefonlar için kabaca şöyle okuyabilirsiniz:\n\n• 20’nin altı: çok zayıf, çoğu zaman kullanılamaz\n• 20–30: zayıf ama kullanılabilir\n• 30–40: iyi\n• 40’ın üstü: çok güçlü, açık gökyüzünde görülür\n\nÖlçek logaritmiktir: 3 dB’lik artış, sinyal gücünün iki katına çıkması demektir. Ufka yakın uyduların sinyali genellikle daha zayıftır, çünkü atmosferde daha uzun yol alır ve daha çok engelle karşılaşır.\n\nGüçlü sinyal tek başına doğru konum anlamına gelmez. Uyduların dağılımı ve yansımalar da önemlidir.';

  @override
  String get learnDopTitle => 'Uydu dağılımı ve DOP';

  @override
  String get learnDopBody =>
      'DOP (dilution of precision), uyduların gökyüzündeki dağılımının ölçüm hatalarını ne kadar büyüttüğünü gösterir. Düşük değer daha iyidir.\n\n• 2’nin altı: mükemmel\n• 2–5: iyi\n• 5–10: orta\n• 10’un üstü: zayıf\n\nUzaklık ölçümlerindeki hata 3 metre, DOP 2 ise konumda yaklaşık 6 metre hata beklenir. HDOP yatay konumu, VDOP yüksekliği, PDOP ise ikisini birlikte ifade eder.\n\nGökyüzüne yayılmış uydular düşük DOP sağlar. Örneğin dar bir sokakta olduğu gibi tek yönde toplanmış uydular DOP’u yükseltir. İrtifa genellikle yatay konumdan daha az doğrudur, çünkü kullanılabilen uyduların tümü üstünüzdedir, altınızda hiç uydu yoktur.\n\nNaviscope bu değerleri konumda kullanılan uydulardan hesaplar ve Uydular ekranında gösterir. Bunun için en az dört uydu gerekir.';

  @override
  String get learnMultipathTitle => 'Çok yollu yayılım: yansıyan sinyaller';

  @override
  String get learnMultipathBody =>
      'Sinyaller binalardan, araçlardan, sudan ve kayalıklardan yansır. Yansıyan sinyal doğrudan gelenden daha uzun yol aldığı için uydu olduğundan daha uzakta görünür. Buna çok yollu yayılım (multipath) denir.\n\nYüksek binaların arasında, birçok uydunun sinyali güçlü olsa bile konumun sokağın karşısına sıçramasının başlıca nedeni budur. Bazen doğrudan yol tamamen kapanır ve telefon yalnızca yansımayı alır.\n\nBirkaç metre yer değiştirmek, duvarlardan uzaklaşmak veya sokağın daha açık tarafına geçmek çoğu zaman işe yarar. Hareket hâlindeyken yansımalar hızla değişir ve telefon bunları daha kolay ayıklar.';

  @override
  String get learnDualTitle => 'Çift frekans';

  @override
  String get learnDualBody =>
      'Yeni telefonların birçoğu aynı uydudan iki sinyal alabilir: 1575 MHz civarındaki L1 (Galileo’da E1) ve 1176 MHz civarındaki L5 (Galileo’da E5a).\n\nBunun iki yararı vardır:\n\n• Atmosferin üst katmanı olan iyonosfer sinyalleri geciktirir. Gecikme frekansa bağlı olduğundan iki frekans karşılaştırılarak büyük ölçüde giderilir.\n• L5 sinyallerinde yansımalar doğrudan sinyalden daha kolay ayırt edilir. Bu, özellikle şehirlerde fark yaratır.\n\nTelefonunuz frekans bilgisini bildiriyorsa uydu listesinde her uydunun yanında bandı görünür. Bu durumda aynı uydu, her bant için bir kez olmak üzere listede iki kez yer alabilir.';

  @override
  String get learnNumbersTitle => 'Doğruluk, irtifa, hız ve yön';

  @override
  String get learnNumbersBody =>
      '• Yatay doğruluk bir yarıçaptır. Telefon, %68 olasılıkla bu çemberin içinde olduğunuzu tahmin eder. Yani yaklaşık üç ölçümden birinde çemberin dışında olabilirsiniz.\n• MSL etiketli irtifa, haritalardaki gibi ortalama deniz seviyesinden yüksekliktir. Uydular ise aslında Dünya’nın düzgün bir modeli olan WGS84 elipsoidinden yüksekliği ölçer. Telefon bu değeri çeviremezse Naviscope onu WGS84 etiketiyle gösterir. İkisi arasındaki fark 100 metreyi bulabilir. Türkiye’de WGS84 değeri genellikle 20–40 metre daha yüksektir.\n• Hız çoğunlukla sinyallerdeki Doppler kaymasından hesaplanır ve çoğu zaman konumun kendisinden daha hassastır.\n• Yön, hareket ettiğiniz doğrultudur. Dururken böyle bir doğrultu olmadığı için boş görünebilir veya pusuladan alınabilir.';

  @override
  String get learnTipsTitle => 'Daha iyi konum için ipuçları';

  @override
  String get learnTipsBody =>
      '• Açık havaya çıkın; yüksek binalardan ve sık ağaçlardan uzaklaşın.\n• Başlangıçta telefonu bir iki dakika hareket ettirmeden bekletin.\n• Telefonu üst kenarı veya ekranı gökyüzüne bakacak şekilde tutun, kenarlarını elinizle kapatmayın.\n• Metal veya mıknatıslı kılıfları çıkarın.\n• Araçta telefonu ön cama yakın yerleştirin. Isı yansıtan bazı camlar sinyali engeller.\n• Konum güncellemelerini kısıtlayabildiği için pil tasarrufunu kapatın.\n• Naviscope’a kesin konum izni verin.\n• Yola çıkmadan önce bir kez internete bağlanın; telefon güncel uydu verilerini indirebilsin.';

  @override
  String get learnIndoorTitle => 'Kapalı alanlar ve yalnızca Wi-Fi’lı cihazlar';

  @override
  String get learnIndoorBody =>
      'Uydu sinyalleri yere ulaştığında son derece zayıftır, arka plandaki radyo gürültüsünden bile zayıf. Çatı, beton, metal ve kaplamalı camlar bu sinyalleri neredeyse tamamen engeller.\n\nBu yüzden telefon, kapalı alanlarda konumunu çevredeki Wi-Fi ağlarından ve baz istasyonlarından tahmin eder. Wi-Fi ile doğruluk genellikle onlarca metre, baz istasyonlarıyla yüzlerce metre, hatta kilometrelerce olabilir. Gösterilecek uydu olmaz; irtifa ve hız bilgisi de çoğu zaman gelmez.\n\nBazı tabletlerde uydu alıcısı hiç yoktur ve konum her zaman bu yolla bulunur. Cihazınızın neleri desteklediğini “Cihaz ve özellikler” ekranında görebilirsiniz.';

  @override
  String get learnDisclaimer =>
      'Yalnızca bilgi amaçlıdır. Can güvenliğini ilgilendiren durumlarda yön bulmak için Naviscope’a güvenmeyin.';
}
