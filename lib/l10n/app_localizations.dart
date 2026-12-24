import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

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
/// import 'l10n/app_localizations.dart';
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
    Locale('en'),
    Locale('tr')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Naviscope'**
  String get appTitle;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navSatellites.
  ///
  /// In en, this message translates to:
  /// **'Satellites'**
  String get navSatellites;

  /// No description provided for @navSky.
  ///
  /// In en, this message translates to:
  /// **'Sky'**
  String get navSky;

  /// No description provided for @navMap.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @navDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get navDevice;

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTurkish.
  ///
  /// In en, this message translates to:
  /// **'Turkish'**
  String get languageTurkish;

  /// No description provided for @brandNaviscope.
  ///
  /// In en, this message translates to:
  /// **'NAVISCOPE'**
  String get brandNaviscope;

  /// No description provided for @stateLoading.
  ///
  /// In en, this message translates to:
  /// **'LOADING'**
  String get stateLoading;

  /// No description provided for @stateError.
  ///
  /// In en, this message translates to:
  /// **'ERROR'**
  String get stateError;

  /// No description provided for @positionLabel.
  ///
  /// In en, this message translates to:
  /// **'POSITION'**
  String get positionLabel;

  /// No description provided for @latLabel.
  ///
  /// In en, this message translates to:
  /// **'LAT'**
  String get latLabel;

  /// No description provided for @lonLabel.
  ///
  /// In en, this message translates to:
  /// **'LON'**
  String get lonLabel;

  /// No description provided for @dashAltitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude'**
  String get dashAltitude;

  /// No description provided for @dashSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get dashSpeed;

  /// No description provided for @dashHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get dashHeading;

  /// No description provided for @dashAccuracy.
  ///
  /// In en, this message translates to:
  /// **'H. Accuracy'**
  String get dashAccuracy;

  /// No description provided for @dashAltUnitMsl.
  ///
  /// In en, this message translates to:
  /// **'m MSL'**
  String get dashAltUnitMsl;

  /// No description provided for @dashAltSublabel.
  ///
  /// In en, this message translates to:
  /// **'{feet} ft · V±{vacc} m'**
  String dashAltSublabel(String feet, String vacc);

  /// No description provided for @dashVertAccLine.
  ///
  /// In en, this message translates to:
  /// **'V: {v} m'**
  String dashVertAccLine(String v);

  /// No description provided for @dashSparkAccuracy.
  ///
  /// In en, this message translates to:
  /// **'H. ACCURACY'**
  String get dashSparkAccuracy;

  /// No description provided for @dashSparkSpeed.
  ///
  /// In en, this message translates to:
  /// **'SPEED'**
  String get dashSparkSpeed;

  /// No description provided for @dashSparkCn0.
  ///
  /// In en, this message translates to:
  /// **'AVG CN0'**
  String get dashSparkCn0;

  /// No description provided for @iosSatelliteNote.
  ///
  /// In en, this message translates to:
  /// **'Satellite telemetry is not available on iOS. See the Satellites tab for details.'**
  String get iosSatelliteNote;

  /// No description provided for @timestampUtcSuffix.
  ///
  /// In en, this message translates to:
  /// **' UTC'**
  String get timestampUtcSuffix;

  /// No description provided for @locationUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Unavailable'**
  String get locationUnavailableTitle;

  /// No description provided for @satellitesSection.
  ///
  /// In en, this message translates to:
  /// **'SATELLITES'**
  String get satellitesSection;

  /// No description provided for @countVisible.
  ///
  /// In en, this message translates to:
  /// **'visible'**
  String get countVisible;

  /// No description provided for @countUsed.
  ///
  /// In en, this message translates to:
  /// **'used'**
  String get countUsed;

  /// No description provided for @satellitesTitle.
  ///
  /// In en, this message translates to:
  /// **'SATELLITES'**
  String get satellitesTitle;

  /// No description provided for @noGnssData.
  ///
  /// In en, this message translates to:
  /// **'No GNSS data'**
  String get noGnssData;

  /// No description provided for @signalStrength.
  ///
  /// In en, this message translates to:
  /// **'SIGNAL STRENGTH'**
  String get signalStrength;

  /// No description provided for @scaleZero.
  ///
  /// In en, this message translates to:
  /// **'0'**
  String get scaleZero;

  /// No description provided for @scaleDash.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get scaleDash;

  /// No description provided for @scaleFiftyDbHz.
  ///
  /// In en, this message translates to:
  /// **'50 dBHz'**
  String get scaleFiftyDbHz;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterUsed.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get filterUsed;

  /// No description provided for @cn0Unit.
  ///
  /// In en, this message translates to:
  /// **'dBHz'**
  String get cn0Unit;

  /// No description provided for @azimuthShort.
  ///
  /// In en, this message translates to:
  /// **'Az'**
  String get azimuthShort;

  /// No description provided for @elevationShort.
  ///
  /// In en, this message translates to:
  /// **'El'**
  String get elevationShort;

  /// No description provided for @skyViewTitle.
  ///
  /// In en, this message translates to:
  /// **'SKY VIEW'**
  String get skyViewTitle;

  /// No description provided for @skyVisibleCount.
  ///
  /// In en, this message translates to:
  /// **'{count} visible'**
  String skyVisibleCount(int count);

  /// No description provided for @skyViewUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Sky View Unavailable'**
  String get skyViewUnavailableTitle;

  /// No description provided for @skyViewUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'The skyplot requires satellite azimuth and elevation data, which iOS does not provide through public APIs.'**
  String get skyViewUnavailableBody;

  /// No description provided for @skyViewUnavailableNote.
  ///
  /// In en, this message translates to:
  /// **'Full sky view with satellite positions is available on Android (API 24+).'**
  String get skyViewUnavailableNote;

  /// No description provided for @acquiringSatellites.
  ///
  /// In en, this message translates to:
  /// **'Acquiring satellites...'**
  String get acquiringSatellites;

  /// No description provided for @elevationMask.
  ///
  /// In en, this message translates to:
  /// **'ELEVATION MASK'**
  String get elevationMask;

  /// No description provided for @legend.
  ///
  /// In en, this message translates to:
  /// **'LEGEND'**
  String get legend;

  /// No description provided for @legendUsedInFix.
  ///
  /// In en, this message translates to:
  /// **'Used in fix'**
  String get legendUsedInFix;

  /// No description provided for @legendNotInFix.
  ///
  /// In en, this message translates to:
  /// **'Not in fix'**
  String get legendNotInFix;

  /// No description provided for @cardinalNorth.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get cardinalNorth;

  /// No description provided for @cardinalEast.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get cardinalEast;

  /// No description provided for @cardinalSouth.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get cardinalSouth;

  /// No description provided for @cardinalWest.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get cardinalWest;

  /// No description provided for @skyplotRing30.
  ///
  /// In en, this message translates to:
  /// **'30°'**
  String get skyplotRing30;

  /// No description provided for @skyplotRing60.
  ///
  /// In en, this message translates to:
  /// **'60°'**
  String get skyplotRing60;

  /// No description provided for @mapHudAltPrefix.
  ///
  /// In en, this message translates to:
  /// **'Alt '**
  String get mapHudAltPrefix;

  /// No description provided for @mapHudAccSep.
  ///
  /// In en, this message translates to:
  /// **'  '**
  String get mapHudAccSep;

  /// No description provided for @mapHudAccPlusMinus.
  ///
  /// In en, this message translates to:
  /// **'±'**
  String get mapHudAccPlusMinus;

  /// No description provided for @mapHudMetersSuffix.
  ///
  /// In en, this message translates to:
  /// **' m'**
  String get mapHudMetersSuffix;

  /// No description provided for @deviceTitle.
  ///
  /// In en, this message translates to:
  /// **'DEVICE'**
  String get deviceTitle;

  /// No description provided for @platformSection.
  ///
  /// In en, this message translates to:
  /// **'PLATFORM'**
  String get platformSection;

  /// No description provided for @rowPlatform.
  ///
  /// In en, this message translates to:
  /// **'Platform'**
  String get rowPlatform;

  /// No description provided for @rowOsVersion.
  ///
  /// In en, this message translates to:
  /// **'OS Version'**
  String get rowOsVersion;

  /// No description provided for @rowDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get rowDevice;

  /// No description provided for @valueAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android'**
  String get valueAndroid;

  /// No description provided for @valueIos.
  ///
  /// In en, this message translates to:
  /// **'iOS'**
  String get valueIos;

  /// No description provided for @capLevelFull.
  ///
  /// In en, this message translates to:
  /// **'FULL GNSS'**
  String get capLevelFull;

  /// No description provided for @capLevelPartial.
  ///
  /// In en, this message translates to:
  /// **'PARTIAL'**
  String get capLevelPartial;

  /// No description provided for @capLevelIosLimited.
  ///
  /// In en, this message translates to:
  /// **'IOS LIMITED'**
  String get capLevelIosLimited;

  /// No description provided for @capLevelNoPermission.
  ///
  /// In en, this message translates to:
  /// **'NO PERMISSION'**
  String get capLevelNoPermission;

  /// No description provided for @capLevelUnavailable.
  ///
  /// In en, this message translates to:
  /// **'UNAVAILABLE'**
  String get capLevelUnavailable;

  /// No description provided for @platformLimitationsTitle.
  ///
  /// In en, this message translates to:
  /// **'PLATFORM LIMITATIONS'**
  String get platformLimitationsTitle;

  /// No description provided for @capabilitiesSection.
  ///
  /// In en, this message translates to:
  /// **'CAPABILITIES'**
  String get capabilitiesSection;

  /// No description provided for @capGnssHardware.
  ///
  /// In en, this message translates to:
  /// **'GNSS Hardware'**
  String get capGnssHardware;

  /// No description provided for @capGnssStatusApi.
  ///
  /// In en, this message translates to:
  /// **'GnssStatus API'**
  String get capGnssStatusApi;

  /// No description provided for @capSatelliteTelemetry.
  ///
  /// In en, this message translates to:
  /// **'Satellite Telemetry'**
  String get capSatelliteTelemetry;

  /// No description provided for @capCarrierFrequency.
  ///
  /// In en, this message translates to:
  /// **'Carrier Frequency'**
  String get capCarrierFrequency;

  /// No description provided for @capRawMeasurements.
  ///
  /// In en, this message translates to:
  /// **'Raw GNSS Measurements'**
  String get capRawMeasurements;

  /// No description provided for @capVerticalAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Vertical Accuracy'**
  String get capVerticalAccuracy;

  /// No description provided for @capSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get capSpeed;

  /// No description provided for @capHeading.
  ///
  /// In en, this message translates to:
  /// **'Heading / Course'**
  String get capHeading;

  /// No description provided for @capNoteIosNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'iOS: not available'**
  String get capNoteIosNotAvailable;

  /// No description provided for @capNoteAndroidApi24.
  ///
  /// In en, this message translates to:
  /// **'Android API 24+'**
  String get capNoteAndroidApi24;

  /// No description provided for @capNoteIosNotExposed.
  ///
  /// In en, this message translates to:
  /// **'iOS: not exposed'**
  String get capNoteIosNotExposed;

  /// No description provided for @capNoteAndroidApi26.
  ///
  /// In en, this message translates to:
  /// **'Android API 26+'**
  String get capNoteAndroidApi26;

  /// No description provided for @capNoteIos10.
  ///
  /// In en, this message translates to:
  /// **'iOS 10+'**
  String get capNoteIos10;

  /// No description provided for @deviceYes.
  ///
  /// In en, this message translates to:
  /// **'YES'**
  String get deviceYes;

  /// No description provided for @deviceNo.
  ///
  /// In en, this message translates to:
  /// **'NO'**
  String get deviceNo;

  /// No description provided for @locationPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'LOCATION PERMISSION'**
  String get locationPermissionTitle;

  /// No description provided for @locationGrantedPrecise.
  ///
  /// In en, this message translates to:
  /// **'Precise location access granted'**
  String get locationGrantedPrecise;

  /// No description provided for @locationRequired.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required'**
  String get locationRequired;

  /// No description provided for @grantButton.
  ///
  /// In en, this message translates to:
  /// **'Grant'**
  String get grantButton;

  /// No description provided for @permScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Access Required'**
  String get permScreenTitle;

  /// No description provided for @permScreenBody.
  ///
  /// In en, this message translates to:
  /// **'Naviscope needs precise location access to display live GNSS telemetry, satellite signal data, and your position on the map.'**
  String get permScreenBody;

  /// No description provided for @permFeatureSatellite.
  ///
  /// In en, this message translates to:
  /// **'GPS satellite data'**
  String get permFeatureSatellite;

  /// No description provided for @permFeaturePosition.
  ///
  /// In en, this message translates to:
  /// **'Real-time position & altitude'**
  String get permFeaturePosition;

  /// No description provided for @permFeatureMotion.
  ///
  /// In en, this message translates to:
  /// **'Speed, heading & accuracy'**
  String get permFeatureMotion;

  /// No description provided for @permFeatureMap.
  ///
  /// In en, this message translates to:
  /// **'Map with accuracy visualization'**
  String get permFeatureMap;

  /// No description provided for @permGrantButton.
  ///
  /// In en, this message translates to:
  /// **'Grant Location Access'**
  String get permGrantButton;

  /// No description provided for @permFooterPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your location is processed on-device and never stored remotely.'**
  String get permFooterPrivacy;

  /// No description provided for @platformLimitIosSatTitle.
  ///
  /// In en, this message translates to:
  /// **'Satellite Data Unavailable'**
  String get platformLimitIosSatTitle;

  /// No description provided for @platformLimitIosSatBody.
  ///
  /// In en, this message translates to:
  /// **'iOS does not expose satellite-level GNSS telemetry through public APIs. Apple\'s CoreLocation framework provides position, altitude, speed, and heading — but individual satellite identifiers, signal strength, azimuth, elevation, and constellation data are not accessible.'**
  String get platformLimitIosSatBody;

  /// No description provided for @platformLimitIosSatNote.
  ///
  /// In en, this message translates to:
  /// **'This is an iOS platform limitation, not a Naviscope limitation.\nFull satellite telemetry is available on Android (API 24+).'**
  String get platformLimitIosSatNote;

  /// No description provided for @platformLimitAndroidApiTitle.
  ///
  /// In en, this message translates to:
  /// **'GNSS API Not Available'**
  String get platformLimitAndroidApiTitle;

  /// No description provided for @platformLimitAndroidApiBody.
  ///
  /// In en, this message translates to:
  /// **'This feature requires Android API level 24 (Android 7.0 Nougat) or higher. Your device is running an older Android version that does not support the GnssStatus API.'**
  String get platformLimitAndroidApiBody;

  /// No description provided for @platformLimitAndroidApiNote.
  ///
  /// In en, this message translates to:
  /// **'Update your device to Android 7.0+ for full GNSS telemetry.'**
  String get platformLimitAndroidApiNote;

  /// No description provided for @statusGnssLock.
  ///
  /// In en, this message translates to:
  /// **'GNSS LOCK'**
  String get statusGnssLock;

  /// No description provided for @statusAcquiring.
  ///
  /// In en, this message translates to:
  /// **'ACQUIRING SIGNAL'**
  String get statusAcquiring;

  /// No description provided for @statusPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'PERMISSION REQUIRED'**
  String get statusPermissionRequired;

  /// No description provided for @statusGnssError.
  ///
  /// In en, this message translates to:
  /// **'GNSS ERROR'**
  String get statusGnssError;

  /// No description provided for @statusNotSupported.
  ///
  /// In en, this message translates to:
  /// **'NOT SUPPORTED'**
  String get statusNotSupported;

  /// No description provided for @liveLabel.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get liveLabel;

  /// No description provided for @offlineLabel.
  ///
  /// In en, this message translates to:
  /// **'OFFLINE'**
  String get offlineLabel;

  /// No description provided for @noSatellites.
  ///
  /// In en, this message translates to:
  /// **'No satellites'**
  String get noSatellites;

  /// No description provided for @satelliteTooltipCn0.
  ///
  /// In en, this message translates to:
  /// **'{label}\nCN0: {cn0} dBHz'**
  String satelliteTooltipCn0(String label, String cn0);

  /// No description provided for @constellationsTitle.
  ///
  /// In en, this message translates to:
  /// **'CONSTELLATIONS'**
  String get constellationsTitle;

  /// No description provided for @satCenterLabel.
  ///
  /// In en, this message translates to:
  /// **'SAT'**
  String get satCenterLabel;

  /// No description provided for @fixTypeNone.
  ///
  /// In en, this message translates to:
  /// **'No Fix'**
  String get fixTypeNone;

  /// No description provided for @fixTypeSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get fixTypeSearching;

  /// No description provided for @fixType2D.
  ///
  /// In en, this message translates to:
  /// **'2D Fix'**
  String get fixType2D;

  /// No description provided for @fixType3D.
  ///
  /// In en, this message translates to:
  /// **'3D Fix'**
  String get fixType3D;

  /// No description provided for @locationSourceGnss.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get locationSourceGnss;

  /// No description provided for @locationSourceNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get locationSourceNetwork;

  /// No description provided for @locationSourceFused.
  ///
  /// In en, this message translates to:
  /// **'Fused'**
  String get locationSourceFused;

  /// No description provided for @locationSourceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get locationSourceUnknown;

  /// No description provided for @capLimitFull.
  ///
  /// In en, this message translates to:
  /// **'Full GNSS telemetry available.'**
  String get capLimitFull;

  /// No description provided for @capLimitPartialAndroid.
  ///
  /// In en, this message translates to:
  /// **'This device runs Android API < 24. Satellite-level data is unavailable; only basic location is provided.'**
  String get capLimitPartialAndroid;

  /// No description provided for @capLimitIos.
  ///
  /// In en, this message translates to:
  /// **'iOS does not expose satellite-level GNSS data via public APIs. Position, speed, heading, and accuracy are available.'**
  String get capLimitIos;

  /// No description provided for @capLimitPermission.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to access GNSS data. Grant permission in Settings.'**
  String get capLimitPermission;

  /// No description provided for @capLimitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No GNSS hardware detected on this device.'**
  String get capLimitUnavailable;

  /// No description provided for @constellationGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get constellationGps;

  /// No description provided for @constellationGlonass.
  ///
  /// In en, this message translates to:
  /// **'GLONASS'**
  String get constellationGlonass;

  /// No description provided for @constellationGalileo.
  ///
  /// In en, this message translates to:
  /// **'Galileo'**
  String get constellationGalileo;

  /// No description provided for @constellationBeidou.
  ///
  /// In en, this message translates to:
  /// **'BeiDou'**
  String get constellationBeidou;

  /// No description provided for @constellationQzss.
  ///
  /// In en, this message translates to:
  /// **'QZSS'**
  String get constellationQzss;

  /// No description provided for @constellationSbas.
  ///
  /// In en, this message translates to:
  /// **'SBAS'**
  String get constellationSbas;

  /// No description provided for @constellationUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get constellationUnknown;

  /// No description provided for @headingN.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get headingN;

  /// No description provided for @headingNE.
  ///
  /// In en, this message translates to:
  /// **'NE'**
  String get headingNE;

  /// No description provided for @headingE.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get headingE;

  /// No description provided for @headingSE.
  ///
  /// In en, this message translates to:
  /// **'SE'**
  String get headingSE;

  /// No description provided for @headingS.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get headingS;

  /// No description provided for @headingSW.
  ///
  /// In en, this message translates to:
  /// **'SW'**
  String get headingSW;

  /// No description provided for @headingW.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get headingW;

  /// No description provided for @headingNW.
  ///
  /// In en, this message translates to:
  /// **'NW'**
  String get headingNW;

  /// No description provided for @qualityScoreLabel.
  ///
  /// In en, this message translates to:
  /// **'SCORE'**
  String get qualityScoreLabel;

  /// No description provided for @qualityScoreTooltip.
  ///
  /// In en, this message translates to:
  /// **'GNSS quality score (0–100)'**
  String get qualityScoreTooltip;

  /// No description provided for @qualityScoreSuffix.
  ///
  /// In en, this message translates to:
  /// **'/100'**
  String get qualityScoreSuffix;

  /// No description provided for @unitMeters.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get unitMeters;

  /// No description provided for @unitKmh.
  ///
  /// In en, this message translates to:
  /// **'km/h'**
  String get unitKmh;

  /// No description provided for @unitKnots.
  ///
  /// In en, this message translates to:
  /// **'kn'**
  String get unitKnots;

  /// No description provided for @unitDegrees.
  ///
  /// In en, this message translates to:
  /// **'°'**
  String get unitDegrees;

  /// No description provided for @emDash.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get emDash;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingGetStarted;

  /// No description provided for @onboardingSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Your live GNSS cockpit'**
  String get onboardingSlide1Title;

  /// No description provided for @onboardingSlide1Body.
  ///
  /// In en, this message translates to:
  /// **'Naviscope streams position, altitude, speed, accuracy, and — on supported Android devices — satellite sky plots and signal strength in one instrument-style dashboard.'**
  String get onboardingSlide1Body;

  /// No description provided for @onboardingSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Sky view & map'**
  String get onboardingSlide2Title;

  /// No description provided for @onboardingSlide2Body.
  ///
  /// In en, this message translates to:
  /// **'Browse constellations, CN0 bars, and a live map. Telemetry stays on your device; nothing is uploaded to our servers.'**
  String get onboardingSlide2Body;

  /// No description provided for @onboardingSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Location access'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Body.
  ///
  /// In en, this message translates to:
  /// **'Grant location permission when asked. On Android, choose precise location if you want full satellite data. You can change this anytime in system settings.'**
  String get onboardingSlide3Body;

  /// No description provided for @learnScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'GNSS & positioning'**
  String get learnScreenTitle;

  /// No description provided for @learnHubCardTitle.
  ///
  /// In en, this message translates to:
  /// **'GNSS & positioning guide'**
  String get learnHubCardTitle;

  /// No description provided for @learnHubCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What GNSS and GPS are, how a fix is computed, accuracy and signals, and how Naviscope maps that to your phone.'**
  String get learnHubCardSubtitle;

  /// No description provided for @learnIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'How to read this guide'**
  String get learnIntroTitle;

  /// No description provided for @learnIntroBody.
  ///
  /// In en, this message translates to:
  /// **'The sections below are independent topics you can open in any order. They summarize how satellite navigation works at a practical level — useful context when you read live numbers in Naviscope. This is educational material, not a substitute for certified avionics or survey equipment.'**
  String get learnIntroBody;

  /// No description provided for @learnSec1Title.
  ///
  /// In en, this message translates to:
  /// **'What is GNSS?'**
  String get learnSec1Title;

  /// No description provided for @learnSec1Body.
  ///
  /// In en, this message translates to:
  /// **'GNSS means Global Navigation Satellite System: the family of satellite navigation services that broadcast ranging signals from medium Earth orbit (about 20,000 km) toward users on the ground, at sea, and in the air.\n\nEach constellation is operated by a government or agency: the U.S. GPS, European Galileo, Russian GLONASS, Chinese BeiDou, Japanese QZSS, Indian NavIC (IRNSS), plus regional augmentation systems (SBAS) such as WAAS, EGNOS, or MSAS that improve integrity and accuracy over wide areas.\n\nA GNSS receiver does not “connect to the internet” for a basic fix; it listens to radio signals, decodes navigation data, measures ranges to multiple satellites, and solves a positioning equation on your device.'**
  String get learnSec1Body;

  /// No description provided for @learnSec2Title.
  ///
  /// In en, this message translates to:
  /// **'GPS versus GNSS'**
  String get learnSec2Title;

  /// No description provided for @learnSec2Body.
  ///
  /// In en, this message translates to:
  /// **'GPS (officially NAVSTAR GPS) is the United States Space Force–operated constellation. People often say “GPS” when they mean any satellite navigation — technically GPS is only one GNSS.\n\nModern smartphones are multi-GNSS: the chip tracks several constellations at once for more satellites in view, better geometry, and improved availability in urban canyons or under tree cover.\n\nEach satellite transmits on L-band carriers (for example near 1575 MHz for the civil “L1”-class signals). Receivers measure code delay and sometimes carrier phase; Naviscope shows simplified metrics such as CN0 (signal strength) and which satellites are used in the navigation solution where the OS exposes them.'**
  String get learnSec2Body;

  /// No description provided for @learnSec3Title.
  ///
  /// In en, this message translates to:
  /// **'How position is computed'**
  String get learnSec3Title;

  /// No description provided for @learnSec3Body.
  ///
  /// In en, this message translates to:
  /// **'Satellites carry very stable atomic clocks. Each navigation message includes the satellite’s orbit (ephemeris), clock corrections, and time stamps. Your receiver compares the received signal time with its own clock to estimate a pseudorange — a distance plus an unknown clock bias shared across all satellites.\n\nWith four or more good pseudoranges, the receiver can solve for latitude, longitude, altitude, and the clock offset (four unknowns). With fewer satellites you may get a 2D fix (if altitude is assumed) or no fix.\n\nGeometry matters: if all visible satellites sit in one part of the sky, dilution of precision (DOP) is poor and horizontal error grows even with strong signals. Spread satellites lower DOP and usually tighten the fix.'**
  String get learnSec3Body;

  /// No description provided for @learnSec4Title.
  ///
  /// In en, this message translates to:
  /// **'Accuracy, CN0, and “used in fix”'**
  String get learnSec4Title;

  /// No description provided for @learnSec4Body.
  ///
  /// In en, this message translates to:
  /// **'Horizontal accuracy reported by the OS is a statistical uncertainty (often ~68% confidence for Android’s horizontal accuracy field) — not a hard guarantee. It blends signal quality, geometry, multipath, and internal filtering.\n\nCN0 (carrier-to-noise density ratio, in dBHz) describes how strong the signal is relative to noise. Higher CN0 generally means more robust tracking, but a high CN0 alone does not guarantee a small position error if multipath is present.\n\nMultipath happens when reflections (buildings, vehicles, water) make the same satellite arrive from multiple paths; the receiver may lock the wrong delay. Urban canyons worsen both multipath and geometry.\n\n“Used in fix” marks satellites the navigation filter currently weights in the position solution (when the platform exposes this). Manufacturers may differ in how quickly satellites enter or leave that set.'**
  String get learnSec4Body;

  /// No description provided for @learnSec5Title.
  ///
  /// In en, this message translates to:
  /// **'Altitude, speed, and heading'**
  String get learnSec5Title;

  /// No description provided for @learnSec5Body.
  ///
  /// In en, this message translates to:
  /// **'Altitude from GNSS is typically height above a reference ellipsoid (for example WGS84), not necessarily height above mean sea level shown on aviation charts. Geoid separation maps convert between ellipsoid and orthometric heights when you need sea-level-related elevation.\n\nSpeed may come from Doppler on the carrier, from time-differencing consecutive positions, or from fused sensors — different layers on Android and iOS may show slightly different behavior at low speed.\n\nHeading/Course-over-ground is well-defined when you move; when stationary many receivers do not output a meaningful course because direction of travel is undefined. That is why a dashboard may show “—” for heading until you move.'**
  String get learnSec5Body;

  /// No description provided for @learnSec6Title.
  ///
  /// In en, this message translates to:
  /// **'What Naviscope shows on your device'**
  String get learnSec6Title;

  /// No description provided for @learnSec6Body.
  ///
  /// In en, this message translates to:
  /// **'Naviscope reads live location and, on supported Android versions, satellite status from the operating system. The exact fields (accuracy, CN0, azimuth/elevation, used-in-fix) depend on your phone model, Android version, chip firmware, and granted permissions.\n\nOn Android, precise (fine) location permission is typically required for rich satellite telemetry. Approximate-only location may still yield a map position while limiting or disabling detailed GNSS views.\n\nApple’s public iOS APIs expose position, altitude, speed, and course through CoreLocation, but not the same per-satellite sky plot data Android’s GnssStatus API provides. That is a platform policy and API limitation, not something individual apps can bypass.'**
  String get learnSec6Body;

  /// No description provided for @learnDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Educational summary only. Do not use Naviscope for safety-of-life navigation decisions.'**
  String get learnDisclaimer;

  /// No description provided for @sessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recorded sessions'**
  String get sessionsTitle;

  /// No description provided for @sessionEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get sessionEmptyTitle;

  /// No description provided for @sessionEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Record a session to keep your track together with speed, altitude and signal data. Recordings are stored on this device.'**
  String get sessionEmptyBody;

  /// No description provided for @sessionLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'The session could not be loaded.'**
  String get sessionLoadFailed;

  /// No description provided for @sessionListLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'The sessions could not be loaded.'**
  String get sessionListLoadFailed;

  /// No description provided for @sessionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get sessionRetry;

  /// No description provided for @sessionInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Interrupted'**
  String get sessionInterrupted;

  /// No description provided for @sessionActions.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get sessionActions;

  /// No description provided for @sessionRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get sessionRename;

  /// No description provided for @sessionRenameTitle.
  ///
  /// In en, this message translates to:
  /// **'Rename session'**
  String get sessionRenameTitle;

  /// No description provided for @sessionNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Session name'**
  String get sessionNameLabel;

  /// No description provided for @sessionNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the date'**
  String get sessionNameHelper;

  /// No description provided for @sessionSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get sessionSave;

  /// No description provided for @sessionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sessionCancel;

  /// No description provided for @sessionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get sessionDelete;

  /// No description provided for @sessionDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this session?'**
  String get sessionDeleteTitle;

  /// No description provided for @sessionActionFailed.
  ///
  /// In en, this message translates to:
  /// **'The change could not be saved.'**
  String get sessionActionFailed;

  /// No description provided for @sessionExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get sessionExport;

  /// No description provided for @sessionExportGpx.
  ///
  /// In en, this message translates to:
  /// **'Export as GPX'**
  String get sessionExportGpx;

  /// No description provided for @sessionExportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export as CSV'**
  String get sessionExportCsv;

  /// No description provided for @sessionExportFailed.
  ///
  /// In en, this message translates to:
  /// **'The session could not be exported.'**
  String get sessionExportFailed;

  /// No description provided for @sessionDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get sessionDistance;

  /// No description provided for @sessionDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get sessionDuration;

  /// No description provided for @sessionPoints.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get sessionPoints;

  /// No description provided for @sessionAvgSpeed.
  ///
  /// In en, this message translates to:
  /// **'Avg. speed'**
  String get sessionAvgSpeed;

  /// No description provided for @sessionMaxSpeed.
  ///
  /// In en, this message translates to:
  /// **'Max. speed'**
  String get sessionMaxSpeed;

  /// No description provided for @sessionMinAltitude.
  ///
  /// In en, this message translates to:
  /// **'Min. altitude'**
  String get sessionMinAltitude;

  /// No description provided for @sessionMaxAltitude.
  ///
  /// In en, this message translates to:
  /// **'Max. altitude'**
  String get sessionMaxAltitude;

  /// No description provided for @sessionAvgAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Avg. accuracy'**
  String get sessionAvgAccuracy;

  /// No description provided for @sessionBestAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Best accuracy'**
  String get sessionBestAccuracy;

  /// No description provided for @sessionAvgCn0.
  ///
  /// In en, this message translates to:
  /// **'Avg. CN0'**
  String get sessionAvgCn0;

  /// No description provided for @sessionAvgSatellites.
  ///
  /// In en, this message translates to:
  /// **'Avg. satellites used'**
  String get sessionAvgSatellites;

  /// No description provided for @sessionAltitudeMsl.
  ///
  /// In en, this message translates to:
  /// **'Altitude is measured from mean sea level.'**
  String get sessionAltitudeMsl;

  /// No description provided for @sessionAltitudeEllipsoid.
  ///
  /// In en, this message translates to:
  /// **'Altitude is measured from the WGS84 ellipsoid, not from sea level.'**
  String get sessionAltitudeEllipsoid;

  /// No description provided for @sessionChartSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed (km/h)'**
  String get sessionChartSpeed;

  /// No description provided for @sessionChartAltitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude (m)'**
  String get sessionChartAltitude;

  /// No description provided for @sessionChartAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Horizontal accuracy (m)'**
  String get sessionChartAccuracy;

  /// No description provided for @sessionChartNoData.
  ///
  /// In en, this message translates to:
  /// **'Not enough data for a chart'**
  String get sessionChartNoData;

  /// No description provided for @sessionMapExpand.
  ///
  /// In en, this message translates to:
  /// **'Open full map'**
  String get sessionMapExpand;

  /// No description provided for @sessionUnitKm.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get sessionUnitKm;

  /// No description provided for @sessionUnitDbHz.
  ///
  /// In en, this message translates to:
  /// **'dB-Hz'**
  String get sessionUnitDbHz;

  /// No description provided for @recordStart.
  ///
  /// In en, this message translates to:
  /// **'Start recording'**
  String get recordStart;

  /// No description provided for @recordStop.
  ///
  /// In en, this message translates to:
  /// **'Stop recording'**
  String get recordStop;

  /// No description provided for @recordInProgress.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get recordInProgress;

  /// No description provided for @recordWaitingForPosition.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a valid position'**
  String get recordWaitingForPosition;

  /// No description provided for @recordForegroundNote.
  ///
  /// In en, this message translates to:
  /// **'Recording pauses while the app is in the background.'**
  String get recordForegroundNote;

  /// No description provided for @recordStarted.
  ///
  /// In en, this message translates to:
  /// **'Recording started. It pauses while the app is in the background.'**
  String get recordStarted;

  /// No description provided for @recordSaved.
  ///
  /// In en, this message translates to:
  /// **'Session saved'**
  String get recordSaved;

  /// No description provided for @recordNothingRecorded.
  ///
  /// In en, this message translates to:
  /// **'No valid position was received, so nothing was saved.'**
  String get recordNothingRecorded;

  /// No description provided for @recordStartFailed.
  ///
  /// In en, this message translates to:
  /// **'Recording could not start. Check the free storage space.'**
  String get recordStartFailed;

  /// No description provided for @recordWriteFailed.
  ///
  /// In en, this message translates to:
  /// **'Recording stopped because the storage could not be written.'**
  String get recordWriteFailed;

  /// No description provided for @sessionDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'“{name}” will be permanently removed from this device.'**
  String sessionDeleteBody(String name);

  /// No description provided for @sessionPointCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 point} other{{count} points}}'**
  String sessionPointCount(int count);

  /// No description provided for @recordElapsedSemantics.
  ///
  /// In en, this message translates to:
  /// **'Stop recording, {elapsed} elapsed'**
  String recordElapsedSemantics(String elapsed);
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
      <String>['en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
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
