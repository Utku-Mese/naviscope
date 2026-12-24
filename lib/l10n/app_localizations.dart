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

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTurkish.
  ///
  /// In en, this message translates to:
  /// **'Türkçe'**
  String get languageTurkish;

  /// No description provided for @brandNaviscope.
  ///
  /// In en, this message translates to:
  /// **'NAVISCOPE'**
  String get brandNaviscope;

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
  /// **'Horizontal acc.'**
  String get dashAccuracy;

  /// No description provided for @dashSparkAccuracy.
  ///
  /// In en, this message translates to:
  /// **'HORIZONTAL ACCURACY'**
  String get dashSparkAccuracy;

  /// No description provided for @dashSparkSpeed.
  ///
  /// In en, this message translates to:
  /// **'SPEED'**
  String get dashSparkSpeed;

  /// No description provided for @dashSparkCn0.
  ///
  /// In en, this message translates to:
  /// **'AVERAGE C/N0'**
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

  /// No description provided for @signalStrength.
  ///
  /// In en, this message translates to:
  /// **'SIGNAL STRENGTH'**
  String get signalStrength;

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
  /// **'dB-Hz'**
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
  /// **'Used in the position'**
  String get legendUsedInFix;

  /// No description provided for @legendNotInFix.
  ///
  /// In en, this message translates to:
  /// **'Not used'**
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
  /// **'OS version'**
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
  /// **'iOS LIMITED'**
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
  /// **'LOCATION ACCESS'**
  String get locationPermissionTitle;

  /// No description provided for @locationGrantedPrecise.
  ///
  /// In en, this message translates to:
  /// **'Precise location allowed'**
  String get locationGrantedPrecise;

  /// No description provided for @locationRequired.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get locationRequired;

  /// No description provided for @permScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Naviscope needs your location'**
  String get permScreenTitle;

  /// No description provided for @permScreenBody.
  ///
  /// In en, this message translates to:
  /// **'Your location is used to show satellites, position, speed and the map. Choose “Precise” in the next step to see satellite data.'**
  String get permScreenBody;

  /// No description provided for @permFeatureSatellite.
  ///
  /// In en, this message translates to:
  /// **'Live satellite data'**
  String get permFeatureSatellite;

  /// No description provided for @permFeaturePosition.
  ///
  /// In en, this message translates to:
  /// **'Position and altitude'**
  String get permFeaturePosition;

  /// No description provided for @permFeatureMotion.
  ///
  /// In en, this message translates to:
  /// **'Speed, heading and accuracy'**
  String get permFeatureMotion;

  /// No description provided for @permFeatureMap.
  ///
  /// In en, this message translates to:
  /// **'Your position on the map'**
  String get permFeatureMap;

  /// No description provided for @permGrantButton.
  ///
  /// In en, this message translates to:
  /// **'Allow location access'**
  String get permGrantButton;

  /// No description provided for @permFooterPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your location stays on this device. Only the map downloads images from OpenStreetMap for the area you view.'**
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
  /// **'{label}\nCN0: {cn0} dB-Hz'**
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
  /// **'No fix'**
  String get fixTypeNone;

  /// No description provided for @fixTypeSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get fixTypeSearching;

  /// No description provided for @fixType2D.
  ///
  /// In en, this message translates to:
  /// **'2D fix'**
  String get fixType2D;

  /// No description provided for @fixType3D.
  ///
  /// In en, this message translates to:
  /// **'3D fix'**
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
  /// **'This device runs a version of Android older than 7.0. Satellite details are unavailable; only basic location is provided.'**
  String get capLimitPartialAndroid;

  /// No description provided for @capLimitIos.
  ///
  /// In en, this message translates to:
  /// **'iOS does not expose satellite-level GNSS data via public APIs. Position, speed, heading, and accuracy are available.'**
  String get capLimitIos;

  /// No description provided for @capLimitPermission.
  ///
  /// In en, this message translates to:
  /// **'Allow precise location to see satellite data.'**
  String get capLimitPermission;

  /// No description provided for @capLimitUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No GNSS receiver was found on this device.'**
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
  /// **'Signal quality from 0 to 100, based on fix type, satellites used and signal strength'**
  String get qualityScoreTooltip;

  /// No description provided for @qualityScoreSuffix.
  ///
  /// In en, this message translates to:
  /// **'/100'**
  String get qualityScoreSuffix;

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
  /// **'See position, altitude, speed and accuracy as your phone measures them, together with every satellite it hears.'**
  String get onboardingSlide1Body;

  /// No description provided for @onboardingSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Sky view, map and tools'**
  String get onboardingSlide2Title;

  /// No description provided for @onboardingSlide2Body.
  ///
  /// In en, this message translates to:
  /// **'Watch satellites move across the sky, follow yourself on the map, and use the compass, speedometer and coordinate tools. Your data stays on this device.'**
  String get onboardingSlide2Body;

  /// No description provided for @onboardingSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Location access'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Body.
  ///
  /// In en, this message translates to:
  /// **'Naviscope will ask for your location next. Choose “Precise” to see satellite data. You can change this at any time in the system settings.'**
  String get onboardingSlide3Body;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// No description provided for @actionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get actionOpenSettings;

  /// No description provided for @actionCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get actionCopy;

  /// No description provided for @actionShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get actionShare;

  /// No description provided for @actionReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get actionReset;

  /// No description provided for @copiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Copied to the clipboard'**
  String get copiedMessage;

  /// No description provided for @shareFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Sharing is not available right now.'**
  String get shareFailedMessage;

  /// No description provided for @linkFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'No browser could open this address: {url}'**
  String linkFailedMessage(String url);

  /// No description provided for @statusNetworkOnly.
  ///
  /// In en, this message translates to:
  /// **'NETWORK LOCATION'**
  String get statusNetworkOnly;

  /// No description provided for @statusStale.
  ///
  /// In en, this message translates to:
  /// **'LAST KNOWN POSITION'**
  String get statusStale;

  /// No description provided for @staleLabel.
  ///
  /// In en, this message translates to:
  /// **'WAITING'**
  String get staleLabel;

  /// No description provided for @stateSearchingTitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the first fix'**
  String get stateSearchingTitle;

  /// No description provided for @stateSearchingBody.
  ///
  /// In en, this message translates to:
  /// **'Go outside and keep a clear view of the sky. The first fix usually takes less than a minute. After a long break or a long trip it can take a few minutes.'**
  String get stateSearchingBody;

  /// No description provided for @stateSearchingAction.
  ///
  /// In en, this message translates to:
  /// **'Tips for a better fix'**
  String get stateSearchingAction;

  /// No description provided for @stateErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'No location data'**
  String get stateErrorTitle;

  /// No description provided for @stateErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Naviscope could not read location data from the phone. Try again. If it keeps happening, restart the phone.'**
  String get stateErrorBody;

  /// No description provided for @stateServicesOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off'**
  String get stateServicesOffTitle;

  /// No description provided for @stateServicesOffBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on Location in the phone settings to see live data. Naviscope continues by itself once it is on.'**
  String get stateServicesOffBody;

  /// No description provided for @stateServicesOffAction.
  ///
  /// In en, this message translates to:
  /// **'Turn on Location'**
  String get stateServicesOffAction;

  /// No description provided for @stateNoGnssTitle.
  ///
  /// In en, this message translates to:
  /// **'No satellite receiver'**
  String get stateNoGnssTitle;

  /// No description provided for @stateNoGnssBody.
  ///
  /// In en, this message translates to:
  /// **'This device has no GNSS receiver, so there are no satellites to show. Position still comes from Wi-Fi and mobile networks, with lower accuracy.'**
  String get stateNoGnssBody;

  /// No description provided for @stateNoGnssAction.
  ///
  /// In en, this message translates to:
  /// **'Device details'**
  String get stateNoGnssAction;

  /// No description provided for @statePreciseTitle.
  ///
  /// In en, this message translates to:
  /// **'Precise location is off'**
  String get statePreciseTitle;

  /// No description provided for @statePreciseBody.
  ///
  /// In en, this message translates to:
  /// **'Android shares satellite data only with apps that may use your precise location. With approximate location, position is rough and the satellite screens stay empty.'**
  String get statePreciseBody;

  /// No description provided for @statePreciseAction.
  ///
  /// In en, this message translates to:
  /// **'Allow precise location'**
  String get statePreciseAction;

  /// No description provided for @stateNoSatellitesTitle.
  ///
  /// In en, this message translates to:
  /// **'Looking for satellites'**
  String get stateNoSatellitesTitle;

  /// No description provided for @stateNoSatellitesBody.
  ///
  /// In en, this message translates to:
  /// **'No satellite signal yet. Roofs, walls and metal block the signal, so a spot outdoors works best.'**
  String get stateNoSatellitesBody;

  /// No description provided for @permBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Location access is blocked'**
  String get permBlockedTitle;

  /// No description provided for @permBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Android no longer asks for this permission. Open the settings, go to Permissions, then Location, and allow access while using the app.'**
  String get permBlockedBody;

  /// No description provided for @dashZoneLabel.
  ///
  /// In en, this message translates to:
  /// **'ZONE'**
  String get dashZoneLabel;

  /// No description provided for @dashEastingLabel.
  ///
  /// In en, this message translates to:
  /// **'EAST'**
  String get dashEastingLabel;

  /// No description provided for @dashNorthingLabel.
  ///
  /// In en, this message translates to:
  /// **'NORTH'**
  String get dashNorthingLabel;

  /// No description provided for @dashVerticalAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Vertical acc.'**
  String get dashVerticalAccuracy;

  /// No description provided for @dashAltitudeNote.
  ///
  /// In en, this message translates to:
  /// **'WGS84: above the ellipsoid, not sea level'**
  String get dashAltitudeNote;

  /// No description provided for @dashSource.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String dashSource(String source);

  /// No description provided for @dashRadius68.
  ///
  /// In en, this message translates to:
  /// **'68% radius'**
  String get dashRadius68;

  /// No description provided for @dashRange68.
  ///
  /// In en, this message translates to:
  /// **'68% range'**
  String get dashRange68;

  /// No description provided for @dashLocalTime.
  ///
  /// In en, this message translates to:
  /// **'{time} local time ({offset})'**
  String dashLocalTime(String time, String offset);

  /// No description provided for @dashLastFixAge.
  ///
  /// In en, this message translates to:
  /// **'Last fix {age} ago'**
  String dashLastFixAge(String age);

  /// No description provided for @ageSeconds.
  ///
  /// In en, this message translates to:
  /// **'{n} s'**
  String ageSeconds(int n);

  /// No description provided for @ageMinutes.
  ///
  /// In en, this message translates to:
  /// **'{n} min'**
  String ageMinutes(int n);

  /// No description provided for @ageHours.
  ///
  /// In en, this message translates to:
  /// **'{n} h'**
  String ageHours(int n);

  /// No description provided for @ageDays.
  ///
  /// In en, this message translates to:
  /// **'{n} d'**
  String ageDays(int n);

  /// No description provided for @satFilterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No satellites match this filter.'**
  String get satFilterEmpty;

  /// No description provided for @satUsed.
  ///
  /// In en, this message translates to:
  /// **'Used in the position'**
  String get satUsed;

  /// No description provided for @satNotUsed.
  ///
  /// In en, this message translates to:
  /// **'Not used in the position'**
  String get satNotUsed;

  /// No description provided for @satellitesUsedOfVisible.
  ///
  /// In en, this message translates to:
  /// **'{used} of {visible} satellites used'**
  String satellitesUsedOfVisible(int used, int visible);

  /// No description provided for @skyMaskHint.
  ///
  /// In en, this message translates to:
  /// **'Satellites below this angle are dimmed.'**
  String get skyMaskHint;

  /// No description provided for @mapTitle.
  ///
  /// In en, this message translates to:
  /// **'MAP'**
  String get mapTitle;

  /// No description provided for @mapHudAltitude.
  ///
  /// In en, this message translates to:
  /// **'Alt {value}'**
  String mapHudAltitude(String value);

  /// No description provided for @mapOfflineMessage.
  ///
  /// In en, this message translates to:
  /// **'Map images could not be loaded. Your position is still shown.'**
  String get mapOfflineMessage;

  /// No description provided for @mapRecentre.
  ///
  /// In en, this message translates to:
  /// **'Centre on my position'**
  String get mapRecentre;

  /// No description provided for @mapFollowing.
  ///
  /// In en, this message translates to:
  /// **'Following your position'**
  String get mapFollowing;

  /// No description provided for @deviceErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Device details unavailable'**
  String get deviceErrorTitle;

  /// No description provided for @deviceErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Naviscope could not read what this device supports.'**
  String get deviceErrorBody;

  /// No description provided for @locationGrantedApproximate.
  ///
  /// In en, this message translates to:
  /// **'Approximate location only'**
  String get locationGrantedApproximate;

  /// No description provided for @headingUnknown.
  ///
  /// In en, this message translates to:
  /// **'No direction'**
  String get headingUnknown;

  /// No description provided for @directionN.
  ///
  /// In en, this message translates to:
  /// **'North'**
  String get directionN;

  /// No description provided for @directionNE.
  ///
  /// In en, this message translates to:
  /// **'Northeast'**
  String get directionNE;

  /// No description provided for @directionE.
  ///
  /// In en, this message translates to:
  /// **'East'**
  String get directionE;

  /// No description provided for @directionSE.
  ///
  /// In en, this message translates to:
  /// **'Southeast'**
  String get directionSE;

  /// No description provided for @directionS.
  ///
  /// In en, this message translates to:
  /// **'South'**
  String get directionS;

  /// No description provided for @directionSW.
  ///
  /// In en, this message translates to:
  /// **'Southwest'**
  String get directionSW;

  /// No description provided for @directionW.
  ///
  /// In en, this message translates to:
  /// **'West'**
  String get directionW;

  /// No description provided for @directionNW.
  ///
  /// In en, this message translates to:
  /// **'Northwest'**
  String get directionNW;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'MORE'**
  String get moreTitle;

  /// No description provided for @moreSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get moreSessionsTitle;

  /// No description provided for @moreSessionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your recorded sessions'**
  String get moreSessionsSubtitle;

  /// No description provided for @moreToolsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get moreToolsTitle;

  /// No description provided for @moreToolsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Compass, speedometer, coordinates'**
  String get moreToolsSubtitle;

  /// No description provided for @moreLearnTitle.
  ///
  /// In en, this message translates to:
  /// **'Learn'**
  String get moreLearnTitle;

  /// No description provided for @moreLearnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How satellite positioning works'**
  String get moreLearnSubtitle;

  /// No description provided for @moreDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Device & capabilities'**
  String get moreDeviceTitle;

  /// No description provided for @moreDeviceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What your phone’s receiver supports'**
  String get moreDeviceSubtitle;

  /// No description provided for @moreSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get moreSettingsTitle;

  /// No description provided for @moreSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Units, coordinates, screen, language'**
  String get moreSettingsSubtitle;

  /// No description provided for @moreAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get moreAboutTitle;

  /// No description provided for @moreAboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Version, privacy, licences'**
  String get moreAboutSubtitle;

  /// No description provided for @compassTitle.
  ///
  /// In en, this message translates to:
  /// **'Compass'**
  String get compassTitle;

  /// No description provided for @compassSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Magnetic heading'**
  String get compassSubtitle;

  /// No description provided for @compassHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the phone flat, away from metal, magnets and speakers. If the direction looks wrong, move the phone in a figure eight a few times.'**
  String get compassHint;

  /// No description provided for @compassNorthNote.
  ///
  /// In en, this message translates to:
  /// **'The compass points to magnetic north. True north can differ by several degrees, depending on where you are.'**
  String get compassNorthNote;

  /// No description provided for @compassWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the compass sensor'**
  String get compassWaiting;

  /// No description provided for @compassUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'No compass reading'**
  String get compassUnavailableTitle;

  /// No description provided for @compassUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'This device may not have a magnetometer, or the sensor is not responding. While you are moving, the dashboard shows your direction of travel from GNSS.'**
  String get compassUnavailableBody;

  /// No description provided for @compassSemantics.
  ///
  /// In en, this message translates to:
  /// **'{degrees} degrees, {direction}'**
  String compassSemantics(String degrees, String direction);

  /// No description provided for @speedometerTitle.
  ///
  /// In en, this message translates to:
  /// **'Speedometer'**
  String get speedometerTitle;

  /// No description provided for @speedometerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Current, maximum and average speed'**
  String get speedometerSubtitle;

  /// No description provided for @speedMaximum.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get speedMaximum;

  /// No description provided for @speedAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get speedAverage;

  /// No description provided for @speedNote.
  ///
  /// In en, this message translates to:
  /// **'Since you opened this screen or last reset it. The average includes stops.'**
  String get speedNote;

  /// No description provided for @speedNoData.
  ///
  /// In en, this message translates to:
  /// **'The phone is not reporting speed yet'**
  String get speedNoData;

  /// No description provided for @coordinatesTitle.
  ///
  /// In en, this message translates to:
  /// **'Coordinates'**
  String get coordinatesTitle;

  /// No description provided for @coordinatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Decimal, DMS, UTM and MGRS'**
  String get coordinatesSubtitle;

  /// No description provided for @coordinatesSourceCurrent.
  ///
  /// In en, this message translates to:
  /// **'My position'**
  String get coordinatesSourceCurrent;

  /// No description provided for @coordinatesSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get coordinatesSourceManual;

  /// No description provided for @coordinatesDecimal.
  ///
  /// In en, this message translates to:
  /// **'Decimal degrees'**
  String get coordinatesDecimal;

  /// No description provided for @coordinatesDms.
  ///
  /// In en, this message translates to:
  /// **'Degrees, minutes, seconds'**
  String get coordinatesDms;

  /// No description provided for @coordinatesUtm.
  ///
  /// In en, this message translates to:
  /// **'UTM'**
  String get coordinatesUtm;

  /// No description provided for @coordinatesMgrs.
  ///
  /// In en, this message translates to:
  /// **'MGRS'**
  String get coordinatesMgrs;

  /// No description provided for @coordinatesLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get coordinatesLatitude;

  /// No description provided for @coordinatesLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get coordinatesLongitude;

  /// No description provided for @coordinatesLatitudeError.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from −90 to 90'**
  String get coordinatesLatitudeError;

  /// No description provided for @coordinatesLongitudeError.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from −180 to 180'**
  String get coordinatesLongitudeError;

  /// No description provided for @coordinatesOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Not defined this close to the poles'**
  String get coordinatesOutOfRange;

  /// No description provided for @coordinatesManualPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter a latitude and longitude in decimal degrees. Use a minus sign for south and west.'**
  String get coordinatesManualPrompt;

  /// No description provided for @coordinatesShareAll.
  ///
  /// In en, this message translates to:
  /// **'Share all formats'**
  String get coordinatesShareAll;

  /// No description provided for @coordinatesDatumNote.
  ///
  /// In en, this message translates to:
  /// **'All values use the WGS84 datum.'**
  String get coordinatesDatumNote;

  /// No description provided for @settingsUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get settingsUnits;

  /// No description provided for @unitsMetric.
  ///
  /// In en, this message translates to:
  /// **'Metric'**
  String get unitsMetric;

  /// No description provided for @unitsImperial.
  ///
  /// In en, this message translates to:
  /// **'Imperial'**
  String get unitsImperial;

  /// No description provided for @unitsNautical.
  ///
  /// In en, this message translates to:
  /// **'Nautical'**
  String get unitsNautical;

  /// No description provided for @settingsCoordinates.
  ///
  /// In en, this message translates to:
  /// **'Coordinates on the dashboard'**
  String get settingsCoordinates;

  /// No description provided for @settingsScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get settingsScreen;

  /// No description provided for @settingsKeepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on'**
  String get settingsKeepScreenOn;

  /// No description provided for @settingsKeepScreenOnNote.
  ///
  /// In en, this message translates to:
  /// **'While Naviscope is open. Uses more battery.'**
  String get settingsKeepScreenOnNote;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as the phone'**
  String get languageSystem;

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String aboutVersion(String version);

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'Naviscope turns your phone’s satellite receiver into a readable instrument: position, speed, accuracy and every satellite in view, live.'**
  String get aboutDescription;

  /// No description provided for @aboutPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your location stays on this device'**
  String get aboutPrivacyTitle;

  /// No description provided for @aboutPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Naviscope has no accounts, ads or analytics. Your location, satellite data and recordings are processed and stored only on this device, unless you share them yourself.\n\nThere is one exception. The map downloads its images from OpenStreetMap, so when you open the map, OpenStreetMap’s servers receive your IP address and the map area you are viewing. Downloaded images are kept in the app’s cache for a while, so that they are not requested again.'**
  String get aboutPrivacyBody;

  /// No description provided for @aboutPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get aboutPrivacyPolicy;

  /// No description provided for @aboutMapData.
  ///
  /// In en, this message translates to:
  /// **'Map data © OpenStreetMap contributors'**
  String get aboutMapData;

  /// No description provided for @aboutLicences.
  ///
  /// In en, this message translates to:
  /// **'Open source licences'**
  String get aboutLicences;

  /// No description provided for @scaleZeroToFifty.
  ///
  /// In en, this message translates to:
  /// **'0–50 dB-Hz'**
  String get scaleZeroToFifty;

  /// No description provided for @compassMagneticLabel.
  ///
  /// In en, this message translates to:
  /// **'MAGNETIC HEADING'**
  String get compassMagneticLabel;

  /// No description provided for @dashAltitudeMslNote.
  ///
  /// In en, this message translates to:
  /// **'MSL: above mean sea level'**
  String get dashAltitudeMslNote;

  /// No description provided for @stateNoProviderTitle.
  ///
  /// In en, this message translates to:
  /// **'No location source'**
  String get stateNoProviderTitle;

  /// No description provided for @stateNoProviderBody.
  ///
  /// In en, this message translates to:
  /// **'This device offers no satellite, Wi-Fi or mobile network positioning, so there is no live data to show.'**
  String get stateNoProviderBody;

  /// No description provided for @dopTitle.
  ///
  /// In en, this message translates to:
  /// **'SATELLITE GEOMETRY (DOP)'**
  String get dopTitle;

  /// No description provided for @dopHorizontal.
  ///
  /// In en, this message translates to:
  /// **'Horizontal'**
  String get dopHorizontal;

  /// No description provided for @dopVertical.
  ///
  /// In en, this message translates to:
  /// **'Vertical'**
  String get dopVertical;

  /// No description provided for @dopPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get dopPosition;

  /// No description provided for @dopExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get dopExcellent;

  /// No description provided for @dopGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get dopGood;

  /// No description provided for @dopModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get dopModerate;

  /// No description provided for @dopPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get dopPoor;

  /// No description provided for @dopHint.
  ///
  /// In en, this message translates to:
  /// **'Lower is better. Satellites spread over the whole sky give low values.'**
  String get dopHint;

  /// No description provided for @dopUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Needs at least four satellites in use.'**
  String get dopUnavailable;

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
  /// **'Speed ({unit})'**
  String sessionChartSpeed(String unit);

  /// No description provided for @sessionChartAltitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude ({unit})'**
  String sessionChartAltitude(String unit);

  /// No description provided for @sessionChartAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Horizontal accuracy ({unit})'**
  String sessionChartAccuracy(String unit);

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

  /// No description provided for @learnScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'GNSS guide'**
  String get learnScreenTitle;

  /// No description provided for @learnIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'A short guide to satellite positioning'**
  String get learnIntroTitle;

  /// No description provided for @learnIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Each section explains something you see in Naviscope. Open them in any order.'**
  String get learnIntroBody;

  /// No description provided for @learnHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How GNSS works'**
  String get learnHowTitle;

  /// No description provided for @learnHowBody.
  ///
  /// In en, this message translates to:
  /// **'GNSS stands for Global Navigation Satellite System. Each satellite carries atomic clocks and constantly transmits the time and its own orbit. Your phone only listens. It sends nothing to the satellites and needs no internet connection.\n\nThe receiver compares when a signal was sent with when it arrived. That delay, multiplied by the speed of light, gives the distance to the satellite. It is called a pseudorange because the phone’s own clock is not exact, and a clock error of one microsecond already equals 300 metres.\n\nThis leaves four unknowns: latitude, longitude, height and the phone’s clock error. That is why at least four satellites are needed. Each extra satellite makes the result more reliable.'**
  String get learnHowBody;

  /// No description provided for @learnSystemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Constellations'**
  String get learnSystemsTitle;

  /// No description provided for @learnSystemsBody.
  ///
  /// In en, this message translates to:
  /// **'GPS is only one of several systems. Modern phones combine them, so there are more satellites to choose from.\n\n• GPS: United States, about 20,200 km above the Earth\n• GLONASS (GLO): Russia, about 19,100 km\n• Galileo (GAL): European Union, about 23,200 km\n• BeiDou (BDS): China, about 21,500 km, with extra satellites in higher orbits over Asia and the Pacific\n• QZSS: Japan, improves coverage in East Asia and Oceania\n• SBAS: geostationary satellites such as EGNOS in Europe and WAAS in North America, which broadcast corrections\n\nNot every phone supports every system. If one never appears in your list, that is normal.'**
  String get learnSystemsBody;

  /// No description provided for @learnFixTitle.
  ///
  /// In en, this message translates to:
  /// **'Fix types'**
  String get learnFixTitle;

  /// No description provided for @learnFixBody.
  ///
  /// In en, this message translates to:
  /// **'A “fix” is a position calculated from satellites.\n\n• Searching: satellites may be visible, but not enough of them can be used yet.\n• 2D fix: three satellites are used. The height has to be assumed, so do not rely on the altitude.\n• 3D fix: four or more satellites are used. Position and altitude are both calculated.\n\nBefore a satellite can be used, the phone needs its precise orbit data, the ephemeris. Receiving it from the satellite takes about 30 seconds of steady signal. With an internet connection the phone can download this data in advance, which shortens the first fix.\n\nAndroid does not report the fix type directly. Naviscope derives it from the number of satellites in use.'**
  String get learnFixBody;

  /// No description provided for @learnCn0Title.
  ///
  /// In en, this message translates to:
  /// **'Signal strength (C/N0)'**
  String get learnCn0Title;

  /// No description provided for @learnCn0Body.
  ///
  /// In en, this message translates to:
  /// **'C/N0, also written CN0, shows how far a satellite’s signal stands out from the background noise. The unit is dB-Hz. As a rule of thumb for phones:\n\n• Below 20: very weak, often unusable\n• 20 to 30: weak but usable\n• 30 to 40: good\n• Above 40: very strong, typical under an open sky\n\nThe scale is logarithmic: 3 dB more means twice the signal power. Satellites near the horizon are usually weaker, because their signal travels further through the atmosphere and past more obstacles.\n\nA strong signal alone does not guarantee an accurate position. Geometry and reflections matter too.'**
  String get learnCn0Body;

  /// No description provided for @learnDopTitle.
  ///
  /// In en, this message translates to:
  /// **'Geometry and DOP'**
  String get learnDopTitle;

  /// No description provided for @learnDopBody.
  ///
  /// In en, this message translates to:
  /// **'DOP means dilution of precision. It describes how the arrangement of satellites in the sky magnifies measurement errors. Lower is better.\n\n• Below 2: excellent\n• 2 to 5: good\n• 5 to 10: moderate\n• Above 10: poor\n\nIf ranging errors are 3 metres and the DOP is 2, expect a position error of roughly 6 metres. HDOP covers the horizontal position, VDOP the height and PDOP both together.\n\nSatellites spread over the whole sky give a low DOP. Satellites bunched in one direction, for example above a narrow street, give a high one. Altitude is usually less accurate than position, because all usable satellites are above you and none below.\n\nNaviscope calculates these values from the satellites used in the fix and shows them on the Satellites screen. It needs at least four of them.'**
  String get learnDopBody;

  /// No description provided for @learnMultipathTitle.
  ///
  /// In en, this message translates to:
  /// **'Multipath: reflected signals'**
  String get learnMultipathTitle;

  /// No description provided for @learnMultipathBody.
  ///
  /// In en, this message translates to:
  /// **'Signals bounce off buildings, vehicles, water and rock faces. A reflected signal travels further than the direct one, so the satellite seems to be farther away than it is. This is called multipath.\n\nIt is the main reason why positions jump across the street between tall buildings, even when many satellites show strong signals. Sometimes the direct path is blocked and the phone hears only the reflection.\n\nMoving a few metres, stepping away from walls or crossing to the more open side of the street often helps. While you are moving, reflections change quickly and are easier for the phone to filter out.'**
  String get learnMultipathBody;

  /// No description provided for @learnDualTitle.
  ///
  /// In en, this message translates to:
  /// **'Dual frequency'**
  String get learnDualTitle;

  /// No description provided for @learnDualBody.
  ///
  /// In en, this message translates to:
  /// **'Many newer phones receive two signals from the same satellite: L1 (called E1 for Galileo) near 1575 MHz and L5 (E5a for Galileo) near 1176 MHz.\n\nThis helps in two ways:\n\n• The upper atmosphere, the ionosphere, delays signals. The delay depends on the frequency, so comparing two frequencies removes most of it.\n• L5 signals are designed so that reflections are easier to tell apart from the direct signal, which helps in cities.\n\nIf your phone reports the frequency, the satellite list shows the band next to each satellite. A satellite can then appear twice, once per band.'**
  String get learnDualBody;

  /// No description provided for @learnNumbersTitle.
  ///
  /// In en, this message translates to:
  /// **'Accuracy, altitude, speed and heading'**
  String get learnNumbersTitle;

  /// No description provided for @learnNumbersBody.
  ///
  /// In en, this message translates to:
  /// **'• Horizontal accuracy is a radius. The phone estimates a 68% chance that you are inside that circle, so about one time in three you are outside it.\n• Altitude marked MSL is the height above mean sea level, as on maps. Satellites actually measure the height above the WGS84 ellipsoid, a smooth model of the Earth. If the phone cannot convert it, Naviscope shows that height marked WGS84. The two can differ by up to about 100 metres. In Türkiye the WGS84 value is typically some 20 to 40 metres higher.\n• Speed usually comes from the Doppler shift of the signals. It is often more precise than the position itself.\n• Heading is the direction in which you are travelling. When you stand still there is no such direction, so it may be missing or taken from the compass.'**
  String get learnNumbersBody;

  /// No description provided for @learnTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tips for a better fix'**
  String get learnTipsTitle;

  /// No description provided for @learnTipsBody.
  ///
  /// In en, this message translates to:
  /// **'• Go outside, away from tall buildings and dense trees.\n• Give the phone a minute or two without moving when you start.\n• Hold it so that its top edge or screen faces the sky, and do not cover the edges with your hand.\n• Remove metal or magnetic cases.\n• In a car, place the phone near the windscreen. Some heat-reflecting windscreens block the signal.\n• Turn off battery saver, which can limit location updates.\n• Allow precise location for Naviscope.\n• Connect to the internet once before a trip so the phone can fetch fresh satellite data.'**
  String get learnTipsBody;

  /// No description provided for @learnIndoorTitle.
  ///
  /// In en, this message translates to:
  /// **'Indoors and Wi-Fi-only devices'**
  String get learnIndoorTitle;

  /// No description provided for @learnIndoorBody.
  ///
  /// In en, this message translates to:
  /// **'Satellite signals are extremely weak when they reach the ground, weaker than the background radio noise. Roofs, concrete, metal and coated glass block them almost completely.\n\nIndoors, the phone therefore estimates its position from nearby Wi-Fi networks and mobile phone masts. Wi-Fi is typically accurate to tens of metres, masts to hundreds of metres or even kilometres. There are no satellites to show, and altitude and speed are often missing.\n\nSome tablets have no satellite receiver at all and always work this way. The “Device & capabilities” screen shows what yours supports.'**
  String get learnIndoorBody;

  /// No description provided for @learnDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'For information only. Do not rely on Naviscope for safety-critical navigation.'**
  String get learnDisclaimer;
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
