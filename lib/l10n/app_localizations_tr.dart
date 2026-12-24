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
  String get navDashboard => 'Gösterge';

  @override
  String get navSatellites => 'Uydular';

  @override
  String get navSky => 'Gökyüzü';

  @override
  String get navMap => 'Harita';

  @override
  String get navDevice => 'Cihaz';

  @override
  String get languageSection => 'Dil';

  @override
  String get languageEnglish => 'İngilizce';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get brandNaviscope => 'NAVISCOPE';

  @override
  String get stateLoading => 'YÜKLENİYOR';

  @override
  String get stateError => 'HATA';

  @override
  String get positionLabel => 'KONUM';

  @override
  String get latLabel => 'EN';

  @override
  String get lonLabel => 'BOY';

  @override
  String get dashAltitude => 'İrtifa';

  @override
  String get dashSpeed => 'Hız';

  @override
  String get dashHeading => 'Yön';

  @override
  String get dashAccuracy => 'Y. Doğruluk';

  @override
  String get dashAltUnitMsl => 'm MSL';

  @override
  String dashAltSublabel(String feet, String vacc) {
    return '$feet ft · Dikey ±$vacc m';
  }

  @override
  String dashVertAccLine(String v) {
    return 'D: $v m';
  }

  @override
  String get dashSparkAccuracy => 'YATAY DOĞRULUK';

  @override
  String get dashSparkSpeed => 'HIZ';

  @override
  String get dashSparkCn0 => 'ORT. CN0';

  @override
  String get iosSatelliteNote =>
      'iOS\'ta uydu telemetrisi kullanılamaz. Ayrıntılar için Uydular sekmesine bakın.';

  @override
  String get timestampUtcSuffix => ' UTC';

  @override
  String get locationUnavailableTitle => 'Konum Kullanılamıyor';

  @override
  String get satellitesSection => 'UYDULAR';

  @override
  String get countVisible => 'görünür';

  @override
  String get countUsed => 'kullanılan';

  @override
  String get satellitesTitle => 'UYDULAR';

  @override
  String get noGnssData => 'GNSS verisi yok';

  @override
  String get signalStrength => 'SİNYAL GÜCÜ';

  @override
  String get scaleZero => '0';

  @override
  String get scaleDash => '—';

  @override
  String get scaleFiftyDbHz => '50 dBHz';

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterUsed => 'Kullanılan';

  @override
  String get cn0Unit => 'dBHz';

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
  String get skyViewUnavailableTitle => 'Gökyüzü Görünümü Kullanılamıyor';

  @override
  String get skyViewUnavailableBody =>
      'Gökyüzü grafiği, iOS\'un herkese açık API\'leri üzerinden sunulmayan uydu azimut ve yükseliş verilerini gerektirir.';

  @override
  String get skyViewUnavailableNote =>
      'Uydu konumlarının tam gökyüzü görünümü Android\'de (API 24+) kullanılabilir.';

  @override
  String get acquiringSatellites => 'Uydular aranıyor...';

  @override
  String get elevationMask => 'YÜKSEKLİK MASKESİ';

  @override
  String get legend => 'GÖSTERGE';

  @override
  String get legendUsedInFix => 'Sabitlemede kullanılan';

  @override
  String get legendNotInFix => 'Sabitlemede kullanılmayan';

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
  String get mapHudAltPrefix => 'İrt ';

  @override
  String get mapHudAccSep => '  ';

  @override
  String get mapHudAccPlusMinus => '±';

  @override
  String get mapHudMetersSuffix => ' m';

  @override
  String get deviceTitle => 'CİHAZ';

  @override
  String get platformSection => 'PLATFORM';

  @override
  String get rowPlatform => 'Platform';

  @override
  String get rowOsVersion => 'İS Sürümü';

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
  String get locationPermissionTitle => 'KONUM İZNİ';

  @override
  String get locationGrantedPrecise => 'Tam konum erişimi verildi';

  @override
  String get locationRequired => 'Konum izni gerekli';

  @override
  String get grantButton => 'Ver';

  @override
  String get permScreenTitle => 'Konum Erişimi Gerekli';

  @override
  String get permScreenBody =>
      'Naviscope\'un canlı GNSS telemetrisi, uydu sinyal verileri ve haritadaki konumunuzu gösterebilmesi için tam konum erişimine ihtiyacı vardır.';

  @override
  String get permFeatureSatellite => 'GPS uydu verileri';

  @override
  String get permFeaturePosition => 'Anlık konum ve irtifa';

  @override
  String get permFeatureMotion => 'Hız, yön ve doğruluk';

  @override
  String get permFeatureMap => 'Doğruluk görselleştirmeli harita';

  @override
  String get permGrantButton => 'Konum Erişimine İzin Ver';

  @override
  String get permFooterPrivacy =>
      'Konumunuz yalnızca cihazda işlenir; uzak sunucuya kaydedilmez.';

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
  String get statusAcquiring => 'SİNYAL ALINIYOR';

  @override
  String get statusPermissionRequired => 'İZİN GEREKLİ';

  @override
  String get statusGnssError => 'GNSS HATASI';

  @override
  String get statusNotSupported => 'DESTEKLENMİYOR';

  @override
  String get liveLabel => 'CANLI';

  @override
  String get offlineLabel => 'ÇEVRIMDIŞI';

  @override
  String get noSatellites => 'Uydu yok';

  @override
  String satelliteTooltipCn0(String label, String cn0) {
    return '$label\nCN0: $cn0 dBHz';
  }

  @override
  String get constellationsTitle => 'TAKIMYILDIZLARI';

  @override
  String get satCenterLabel => 'UYD';

  @override
  String get fixTypeNone => 'Sinyal Yok';

  @override
  String get fixTypeSearching => 'Aranıyor';

  @override
  String get fixType2D => '2B Sabitlendi';

  @override
  String get fixType3D => '3B Sabitlendi';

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
      'Bu cihaz Android API < 24 çalıştırıyor. Uydu düzeyinde veri yok; yalnızca temel konum sağlanır.';

  @override
  String get capLimitIos =>
      'iOS, herkese açık API\'ler aracılığıyla uydu düzeyinde GNSS verisi sunmaz. Konum, hız, yön ve doğruluk kullanılabilir.';

  @override
  String get capLimitPermission =>
      'GNSS verisine erişmek için konum izni gerekir. Ayarlar\'dan izin verin.';

  @override
  String get capLimitUnavailable => 'Bu cihazda GNSS donanımı algılanmadı.';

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
  String get qualityScoreLabel => 'SKOR';

  @override
  String get qualityScoreTooltip => 'GNSS kalite skoru (0–100)';

  @override
  String get qualityScoreSuffix => '/100';

  @override
  String get unitMeters => 'm';

  @override
  String get unitKmh => 'km/h';

  @override
  String get unitKnots => 'kn';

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
  String get onboardingSlide1Title => 'Canlı GNSS kokpiti';

  @override
  String get onboardingSlide1Body =>
      'Naviscope; konum, irtifa, hız, doğruluk ve desteklenen Android cihazlarda uydu gökyüzü ile sinyal gücünü tek bir enstrüman tarzı gösterge panelinde akıtır.';

  @override
  String get onboardingSlide2Title => 'Gökyüzü ve harita';

  @override
  String get onboardingSlide2Body =>
      'Takımyıldızları, CN0 çubukları ve canlı haritayı inceleyin. Telemetri yalnızca cihazınızda kalır; sunucularımıza yüklenmez.';

  @override
  String get onboardingSlide3Title => 'Konum erişimi';

  @override
  String get onboardingSlide3Body =>
      'İstenildiğinde konum iznini verin. Android\'de tam uydu verisi için mümkünse tam konumu seçin. Bunu istediğiniz zaman sistem ayarlarından değiştirebilirsiniz.';

  @override
  String get learnScreenTitle => 'GNSS ve konum';

  @override
  String get learnHubCardTitle => 'GNSS ve konum rehberi';

  @override
  String get learnHubCardSubtitle =>
      'GNSS ve GPS nedir, sabitleme nasıl hesaplanır, doğruluk ve sinyaller, Naviscope’un telefonda ne gösterdiği.';

  @override
  String get learnIntroTitle => 'Bu rehberi nasıl kullanmalısınız';

  @override
  String get learnIntroBody =>
      'Aşağıdaki bölümler birbirinden bağımsız konulardır; istediğiniz sırayla açabilirsiniz. Uydu tabanlı konumlandırmanın pratik düzeyde nasıl işlediğini özetler — Naviscope’taki canlı sayıları okurken bağlam sağlar. Bu içerik eğitim amaçlıdır; sertifikalı avyonik veya ölçüm ekipmanının yerine geçmez.';

  @override
  String get learnSec1Title => 'GNSS nedir?';

  @override
  String get learnSec1Body =>
      'GNSS, Global Navigation Satellite System (Küresel Uydu Navigasyon Sistemi) kısaltmasıdır: orta Dünya yörüngesinden (yaklaşık 20.000 km) yere, denize ve havaya yön bulma sinyalleri yayınlayan uydu ailelerinin genel adıdır.\n\nHer takımyıldız bir devlet veya kurum tarafından işletilir: ABD GPS’i, Avrupa Galileo, Rusya GLONASS, Çin BeiDou, Japonya QZSS, Hindistan NavIC (IRNSS); ayrıca WAAS, EGNOS, MSAS gibi bölgesel iyileştirme (SBAS) sistemleri bütünlük ve doğruluğu artırır.\n\nTemel bir GNSS sabitlemesi için internete bağlanmak şart değildir; alıcı radyo sinyallerini dinler, navigasyon verisini çözer, birden çok uyduya olan uzaklıkları ölçer ve konum denklemini cihazınızda çözer.';

  @override
  String get learnSec2Title => 'GPS ile GNSS farkı';

  @override
  String get learnSec2Body =>
      'GPS (resmi adıyla NAVSTAR GPS), ABD’nin işlettiği takımyıldızdır. Günlük dilde “GPS” denildiğinde çoğu zaman her tür uydu navigasyonu kastedilir; teknik olarak GPS yalnızca bir GNSS’tir.\n\nGünümüz akıllı telefonları çoklu GNSS alıcıdır: aynı anda birden fazla takımyıldızı izleyerek gökyüzünde daha çok uydu, daha iyi geometri ve şehir içi veya ağaç altında daha iyi kullanılabilirlik sağlar.\n\nHer uydu L-bandı taşıyıcılarında (örneğin sivil “L1” sınıfına yakın 1575 MHz çevresinde) sinyal yayınlar. Alıcılar kod gecikmesini ve gerektiğinde taşıyıcı fazını ölçür; Naviscope işletim sisteminin sunduğu ölçütlere göre CN0 (sinyal gücü) ve sabitlemede kullanılan uydular gibi sadeleştirilmiş göstergeleri sunar.';

  @override
  String get learnSec3Title => 'Konum nasıl hesaplanır?';

  @override
  String get learnSec3Body =>
      'Uydularda çok stabil atom saatleri bulunur. Navigasyon mesajı; yörünge (efemeris), saat düzeltmeleri ve zaman damgalarını içerir. Alıcınız, gelen sinyal zamanını kendi saatiyle karşılaştırarak sözde menzil (pseudorange) — gerçek uzaklığa eklenen ortak bir saat hatası — tahmin eder.\n\nDört veya daha fazla iyi pseudorange ile alıcı genişlik, boylam, irtifa ve saat ofsetini (dört bilinmeyen) çözebilir. Daha az uyduyla 2B sabitleme (irtifa varsayılarak) veya sabitleme olmayabilir.\n\nGeometri kritiktir: görünür uydular gökyüzünün tek bir diliminde toplanmışsa DOP (precision/dilution) kötüleşir ve yatay hata güçlü sinyallere rağmen büyür. Gökyüzüne yayılmış uydular DOP’u düşürür ve genelde hatayı sıkıştırır.';

  @override
  String get learnSec4Title => 'Doğruluk, CN0 ve “sabitlemede kullanılan”';

  @override
  String get learnSec4Body =>
      'İşletim sisteminin raporladığı yatay doğruluk istatistiksel bir belirsizliktir (Android’deki yatay doğruluk alanı çoğu zaman yaklaşık %68 güven aralığı düşünülerek üretilir) — sert bir garanti değildir; sinyal kalitesi, geometri, çokyolluluk ve dahili filtreleme bir araya gelir.\n\nCN0 (dBHz), taşıyıcı-gürültü oranını ifade eder; gürültüye göre sinyalin ne kadar “güçlü” göründüğünü ölçer. Yüksek CN0 genelde daha sağlam izleme demektir; ancak çokyolluluk varsa yüksek CN0 tek başına küçük konum hatası anlamına gelmeyebilir.\n\nÇokyolluluk; bina, araç, su gibi yüzeylerden yansıyarak aynı uydunun birden fazla yolla gelmesidir; alıcı bazen yanlış gecikmeyi kilitler. Şehir koridorları hem çokyolluluğu hem geometriyi zorlaştırır.\n\n“Sabitlemede kullanılan”, filtre o uyduyu anlık konum çözümüne dahil ettiğinde (platform bunu açtığında) işaretlenir. Üreticiye göre bu kümenin güncellenme hızı farklıdır.';

  @override
  String get learnSec5Title => 'İrtifa, hız ve yön';

  @override
  String get learnSec5Body =>
      'GNSS irtifası çoğu zaman bir referans elipsoidine göre yüksekliktir (örneğin WGS84), havacılık haritalarındaki deniz seviyesine göre yükseklikle doğrudan aynı olmayabilir. Ortometrik yükseklik gerekiyorsa jeoit ayrımı modelleri kullanılır.\n\nHız; taşıyüzer Doppler ile, ardışık konumların zamana bölünmesiyle veya birleşik sensörlerle türetilebilir; düşük hızda Android ve iOS katmanları arasında davranış farkı görülebilir.\n\nYön / rotanın anlamlı olması için genelde hareket gerekir; durağanken birçok alıcı anlamlı bir rotayı raporlamaz. Bu yüzden gösterge panelinde yön alanı hareket edene kadar “—” görünebilir.';

  @override
  String get learnSec6Title => 'Naviscope cihazınızda ne gösterir?';

  @override
  String get learnSec6Body =>
      'Naviscope canlı konumu ve desteklenen Android sürümlerinde işletim sisteminden uydu durumunu okur. Doğruluk, CN0, azimut/yükseliş, sabitlemede kullanım gibi alanlar telefon modelinize, Android sürümünüze, yonga üreticisi yazılımına ve verilen izinlere bağlıdır.\n\nAndroid’de genellikle zengin uydu telemetrisi için tam (hassas) konum izni gerekir. Yalnızca yaklaşık konum verildiğinde haritada konum gelmeye devam edebilirken uydu görünümleri kısıtlanabilir veya devre dışı kalabilir.\n\nApple’ın herkese açık iOS API’leri CoreLocation üzerinden konum, irtifa, hız ve rota sağlar; Android’deki GnssStatus ile aynı düzeyde uydudan uydya gökyüzü grafiği sunmaz. Bu bir platform politikası ve API sınırlamasıdır; tek bir uygulama bunu aşamaz.';

  @override
  String get learnDisclaimer =>
      'Yalnızca eğitim özeti. Hayat güvenliği için navigasyon kararlarında Naviscope kullanmayın.';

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
  String get sessionExport => 'Dışa aktar';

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
  String get sessionChartSpeed => 'Hız (km/sa)';

  @override
  String get sessionChartAltitude => 'İrtifa (m)';

  @override
  String get sessionChartAccuracy => 'Yatay doğruluk (m)';

  @override
  String get sessionChartNoData => 'Grafik için yeterli veri yok';

  @override
  String get sessionMapExpand => 'Haritayı tam ekran aç';

  @override
  String get sessionUnitKm => 'km';

  @override
  String get sessionUnitDbHz => 'dB-Hz';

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
}
