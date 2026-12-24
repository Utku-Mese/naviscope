// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Naviscope';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navSatellites => 'Satellites';

  @override
  String get navSky => 'Sky';

  @override
  String get navMap => 'Map';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get brandNaviscope => 'NAVISCOPE';

  @override
  String get positionLabel => 'POSITION';

  @override
  String get latLabel => 'LAT';

  @override
  String get lonLabel => 'LON';

  @override
  String get dashAltitude => 'Altitude';

  @override
  String get dashSpeed => 'Speed';

  @override
  String get dashHeading => 'Heading';

  @override
  String get dashAccuracy => 'Horizontal acc.';

  @override
  String get dashSparkAccuracy => 'HORIZONTAL ACCURACY';

  @override
  String get dashSparkSpeed => 'SPEED';

  @override
  String get dashSparkCn0 => 'AVERAGE C/N0';

  @override
  String get iosSatelliteNote =>
      'Satellite telemetry is not available on iOS. See the Satellites tab for details.';

  @override
  String get timestampUtcSuffix => ' UTC';

  @override
  String get satellitesSection => 'SATELLITES';

  @override
  String get countVisible => 'visible';

  @override
  String get countUsed => 'used';

  @override
  String get satellitesTitle => 'SATELLITES';

  @override
  String get signalStrength => 'SIGNAL STRENGTH';

  @override
  String get filterAll => 'All';

  @override
  String get filterUsed => 'Used';

  @override
  String get cn0Unit => 'dB-Hz';

  @override
  String get azimuthShort => 'Az';

  @override
  String get elevationShort => 'El';

  @override
  String get skyViewTitle => 'SKY VIEW';

  @override
  String skyVisibleCount(int count) {
    return '$count visible';
  }

  @override
  String get elevationMask => 'ELEVATION MASK';

  @override
  String get legend => 'LEGEND';

  @override
  String get legendUsedInFix => 'Used in the position';

  @override
  String get legendNotInFix => 'Not used';

  @override
  String get cardinalNorth => 'N';

  @override
  String get cardinalEast => 'E';

  @override
  String get cardinalSouth => 'S';

  @override
  String get cardinalWest => 'W';

  @override
  String get skyplotRing30 => '30°';

  @override
  String get skyplotRing60 => '60°';

  @override
  String get platformSection => 'PLATFORM';

  @override
  String get rowPlatform => 'Platform';

  @override
  String get rowOsVersion => 'OS version';

  @override
  String get rowDevice => 'Device';

  @override
  String get valueAndroid => 'Android';

  @override
  String get valueIos => 'iOS';

  @override
  String get capLevelFull => 'FULL GNSS';

  @override
  String get capLevelPartial => 'PARTIAL';

  @override
  String get capLevelIosLimited => 'iOS LIMITED';

  @override
  String get capLevelNoPermission => 'NO PERMISSION';

  @override
  String get capLevelUnavailable => 'UNAVAILABLE';

  @override
  String get platformLimitationsTitle => 'PLATFORM LIMITATIONS';

  @override
  String get capabilitiesSection => 'CAPABILITIES';

  @override
  String get capGnssHardware => 'GNSS Hardware';

  @override
  String get capGnssStatusApi => 'GnssStatus API';

  @override
  String get capSatelliteTelemetry => 'Satellite Telemetry';

  @override
  String get capCarrierFrequency => 'Carrier Frequency';

  @override
  String get capRawMeasurements => 'Raw GNSS Measurements';

  @override
  String get capVerticalAccuracy => 'Vertical Accuracy';

  @override
  String get capSpeed => 'Speed';

  @override
  String get capHeading => 'Heading / Course';

  @override
  String get capNoteIosNotAvailable => 'iOS: not available';

  @override
  String get capNoteAndroidApi24 => 'Android API 24+';

  @override
  String get capNoteIosNotExposed => 'iOS: not exposed';

  @override
  String get capNoteAndroidApi26 => 'Android API 26+';

  @override
  String get capNoteIos10 => 'iOS 10+';

  @override
  String get deviceYes => 'YES';

  @override
  String get deviceNo => 'NO';

  @override
  String get locationPermissionTitle => 'LOCATION ACCESS';

  @override
  String get locationGrantedPrecise => 'Precise location allowed';

  @override
  String get locationRequired => 'Not allowed';

  @override
  String get permScreenTitle => 'Naviscope needs your location';

  @override
  String get permScreenBody =>
      'Your location is used to show satellites, position, speed and the map. Choose “Precise” in the next step to see satellite data.';

  @override
  String get permFeatureSatellite => 'Live satellite data';

  @override
  String get permFeaturePosition => 'Position and altitude';

  @override
  String get permFeatureMotion => 'Speed, heading and accuracy';

  @override
  String get permFeatureMap => 'Your position on the map';

  @override
  String get permGrantButton => 'Allow location access';

  @override
  String get permFooterPrivacy =>
      'Your location stays on this device. Only the map downloads images from OpenStreetMap for the area you view.';

  @override
  String get platformLimitIosSatTitle => 'Satellite Data Unavailable';

  @override
  String get platformLimitIosSatBody =>
      'iOS does not expose satellite-level GNSS telemetry through public APIs. Apple\'s CoreLocation framework provides position, altitude, speed, and heading — but individual satellite identifiers, signal strength, azimuth, elevation, and constellation data are not accessible.';

  @override
  String get platformLimitIosSatNote =>
      'This is an iOS platform limitation, not a Naviscope limitation.\nFull satellite telemetry is available on Android (API 24+).';

  @override
  String get platformLimitAndroidApiTitle => 'GNSS API Not Available';

  @override
  String get platformLimitAndroidApiBody =>
      'This feature requires Android API level 24 (Android 7.0 Nougat) or higher. Your device is running an older Android version that does not support the GnssStatus API.';

  @override
  String get platformLimitAndroidApiNote =>
      'Update your device to Android 7.0+ for full GNSS telemetry.';

  @override
  String get statusGnssLock => 'GNSS LOCK';

  @override
  String get statusAcquiring => 'ACQUIRING SIGNAL';

  @override
  String get statusPermissionRequired => 'PERMISSION REQUIRED';

  @override
  String get statusGnssError => 'GNSS ERROR';

  @override
  String get statusNotSupported => 'NOT SUPPORTED';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get offlineLabel => 'OFFLINE';

  @override
  String get noSatellites => 'No satellites';

  @override
  String satelliteTooltipCn0(String label, String cn0) {
    return '$label\nCN0: $cn0 dB-Hz';
  }

  @override
  String get constellationsTitle => 'CONSTELLATIONS';

  @override
  String get satCenterLabel => 'SAT';

  @override
  String get fixTypeNone => 'No fix';

  @override
  String get fixTypeSearching => 'Searching';

  @override
  String get fixType2D => '2D fix';

  @override
  String get fixType3D => '3D fix';

  @override
  String get locationSourceGnss => 'GPS';

  @override
  String get locationSourceNetwork => 'Network';

  @override
  String get locationSourceFused => 'Fused';

  @override
  String get locationSourceUnknown => 'Unknown';

  @override
  String get capLimitFull => 'Full GNSS telemetry available.';

  @override
  String get capLimitPartialAndroid =>
      'This device runs a version of Android older than 7.0. Satellite details are unavailable; only basic location is provided.';

  @override
  String get capLimitIos =>
      'iOS does not expose satellite-level GNSS data via public APIs. Position, speed, heading, and accuracy are available.';

  @override
  String get capLimitPermission =>
      'Allow precise location to see satellite data.';

  @override
  String get capLimitUnavailable =>
      'No GNSS receiver was found on this device.';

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
  String get constellationUnknown => 'Unknown';

  @override
  String get headingN => 'N';

  @override
  String get headingNE => 'NE';

  @override
  String get headingE => 'E';

  @override
  String get headingSE => 'SE';

  @override
  String get headingS => 'S';

  @override
  String get headingSW => 'SW';

  @override
  String get headingW => 'W';

  @override
  String get headingNW => 'NW';

  @override
  String get qualityScoreLabel => 'SCORE';

  @override
  String get qualityScoreTooltip =>
      'Signal quality from 0 to 100, based on fix type, satellites used and signal strength';

  @override
  String get qualityScoreSuffix => '/100';

  @override
  String get unitDegrees => '°';

  @override
  String get emDash => '—';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get onboardingSlide1Title => 'Your live GNSS cockpit';

  @override
  String get onboardingSlide1Body =>
      'See position, altitude, speed and accuracy as your phone measures them, together with every satellite it hears.';

  @override
  String get onboardingSlide2Title => 'Sky view, map and tools';

  @override
  String get onboardingSlide2Body =>
      'Watch satellites move across the sky, follow yourself on the map, and use the compass, speedometer and coordinate tools. Your data stays on this device.';

  @override
  String get onboardingSlide3Title => 'Location access';

  @override
  String get onboardingSlide3Body =>
      'Naviscope will ask for your location next. Choose “Precise” to see satellite data. You can change this at any time in the system settings.';

  @override
  String get navMore => 'More';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionOpenSettings => 'Open settings';

  @override
  String get actionCopy => 'Copy';

  @override
  String get actionShare => 'Share';

  @override
  String get actionReset => 'Reset';

  @override
  String get copiedMessage => 'Copied to the clipboard';

  @override
  String get shareFailedMessage => 'Sharing is not available right now.';

  @override
  String linkFailedMessage(String url) {
    return 'No browser could open this address: $url';
  }

  @override
  String get statusNetworkOnly => 'NETWORK LOCATION';

  @override
  String get statusStale => 'LAST KNOWN POSITION';

  @override
  String get staleLabel => 'WAITING';

  @override
  String get stateSearchingTitle => 'Waiting for the first fix';

  @override
  String get stateSearchingBody =>
      'Go outside and keep a clear view of the sky. The first fix usually takes less than a minute. After a long break or a long trip it can take a few minutes.';

  @override
  String get stateSearchingAction => 'Tips for a better fix';

  @override
  String get stateErrorTitle => 'No location data';

  @override
  String get stateErrorBody =>
      'Naviscope could not read location data from the phone. Try again. If it keeps happening, restart the phone.';

  @override
  String get stateServicesOffTitle => 'Location is turned off';

  @override
  String get stateServicesOffBody =>
      'Turn on Location in the phone settings to see live data. Naviscope continues by itself once it is on.';

  @override
  String get stateServicesOffAction => 'Turn on Location';

  @override
  String get stateNoGnssTitle => 'No satellite receiver';

  @override
  String get stateNoGnssBody =>
      'This device has no GNSS receiver, so there are no satellites to show. Position still comes from Wi-Fi and mobile networks, with lower accuracy.';

  @override
  String get stateNoGnssAction => 'Device details';

  @override
  String get statePreciseTitle => 'Precise location is off';

  @override
  String get statePreciseBody =>
      'Android shares satellite data only with apps that may use your precise location. With approximate location, position is rough and the satellite screens stay empty.';

  @override
  String get statePreciseAction => 'Allow precise location';

  @override
  String get stateNoSatellitesTitle => 'Looking for satellites';

  @override
  String get stateNoSatellitesBody =>
      'No satellite signal yet. Roofs, walls and metal block the signal, so a spot outdoors works best.';

  @override
  String get permBlockedTitle => 'Location access is blocked';

  @override
  String get permBlockedBody =>
      'Android no longer asks for this permission. Open the settings, go to Permissions, then Location, and allow access while using the app.';

  @override
  String get dashZoneLabel => 'ZONE';

  @override
  String get dashEastingLabel => 'EAST';

  @override
  String get dashNorthingLabel => 'NORTH';

  @override
  String get dashVerticalAccuracy => 'Vertical acc.';

  @override
  String get dashAltitudeNote => 'WGS84: above the ellipsoid, not sea level';

  @override
  String dashSource(String source) {
    return 'Source: $source';
  }

  @override
  String get dashRadius68 => '68% radius';

  @override
  String get dashRange68 => '68% range';

  @override
  String dashLocalTime(String time, String offset) {
    return '$time local time ($offset)';
  }

  @override
  String dashLastFixAge(String age) {
    return 'Last fix $age ago';
  }

  @override
  String ageSeconds(int n) {
    return '$n s';
  }

  @override
  String ageMinutes(int n) {
    return '$n min';
  }

  @override
  String ageHours(int n) {
    return '$n h';
  }

  @override
  String ageDays(int n) {
    return '$n d';
  }

  @override
  String get satFilterEmpty => 'No satellites match this filter.';

  @override
  String get satUsed => 'Used in the position';

  @override
  String get satNotUsed => 'Not used in the position';

  @override
  String satellitesUsedOfVisible(int used, int visible) {
    return '$used of $visible satellites used';
  }

  @override
  String get skyMaskHint => 'Satellites below this angle are dimmed.';

  @override
  String get mapTitle => 'MAP';

  @override
  String mapHudAltitude(String value) {
    return 'Alt $value';
  }

  @override
  String get mapOfflineMessage =>
      'Map images could not be loaded. Your position is still shown.';

  @override
  String get mapRecentre => 'Centre on my position';

  @override
  String get mapFollowing => 'Following your position';

  @override
  String get deviceErrorTitle => 'Device details unavailable';

  @override
  String get deviceErrorBody =>
      'Naviscope could not read what this device supports.';

  @override
  String get locationGrantedApproximate => 'Approximate location only';

  @override
  String get headingUnknown => 'No direction';

  @override
  String get directionN => 'North';

  @override
  String get directionNE => 'Northeast';

  @override
  String get directionE => 'East';

  @override
  String get directionSE => 'Southeast';

  @override
  String get directionS => 'South';

  @override
  String get directionSW => 'Southwest';

  @override
  String get directionW => 'West';

  @override
  String get directionNW => 'Northwest';

  @override
  String get onboardingBack => 'Back';

  @override
  String get moreTitle => 'MORE';

  @override
  String get moreSessionsTitle => 'Sessions';

  @override
  String get moreSessionsSubtitle => 'Your recorded sessions';

  @override
  String get moreToolsTitle => 'Tools';

  @override
  String get moreToolsSubtitle => 'Compass, speedometer, coordinates';

  @override
  String get moreLearnTitle => 'Learn';

  @override
  String get moreLearnSubtitle => 'How satellite positioning works';

  @override
  String get moreDeviceTitle => 'Device & capabilities';

  @override
  String get moreDeviceSubtitle => 'What your phone’s receiver supports';

  @override
  String get moreSettingsTitle => 'Settings';

  @override
  String get moreSettingsSubtitle => 'Units, coordinates, screen, language';

  @override
  String get moreAboutTitle => 'About';

  @override
  String get moreAboutSubtitle => 'Version, privacy, licences';

  @override
  String get compassTitle => 'Compass';

  @override
  String get compassSubtitle => 'Magnetic heading';

  @override
  String get compassHint =>
      'Hold the phone flat, away from metal, magnets and speakers. If the direction looks wrong, move the phone in a figure eight a few times.';

  @override
  String get compassNorthNote =>
      'The compass points to magnetic north. True north can differ by several degrees, depending on where you are.';

  @override
  String get compassWaiting => 'Waiting for the compass sensor';

  @override
  String get compassUnavailableTitle => 'No compass reading';

  @override
  String get compassUnavailableBody =>
      'This device may not have a magnetometer, or the sensor is not responding. While you are moving, the dashboard shows your direction of travel from GNSS.';

  @override
  String compassSemantics(String degrees, String direction) {
    return '$degrees degrees, $direction';
  }

  @override
  String get speedometerTitle => 'Speedometer';

  @override
  String get speedometerSubtitle => 'Current, maximum and average speed';

  @override
  String get speedMaximum => 'Maximum';

  @override
  String get speedAverage => 'Average';

  @override
  String get speedNote =>
      'Since you opened this screen or last reset it. The average includes stops.';

  @override
  String get speedNoData => 'The phone is not reporting speed yet';

  @override
  String get coordinatesTitle => 'Coordinates';

  @override
  String get coordinatesSubtitle => 'Decimal, DMS, UTM and MGRS';

  @override
  String get coordinatesSourceCurrent => 'My position';

  @override
  String get coordinatesSourceManual => 'Enter';

  @override
  String get coordinatesDecimal => 'Decimal degrees';

  @override
  String get coordinatesDms => 'Degrees, minutes, seconds';

  @override
  String get coordinatesUtm => 'UTM';

  @override
  String get coordinatesMgrs => 'MGRS';

  @override
  String get coordinatesLatitude => 'Latitude';

  @override
  String get coordinatesLongitude => 'Longitude';

  @override
  String get coordinatesLatitudeError => 'Enter a number from −90 to 90';

  @override
  String get coordinatesLongitudeError => 'Enter a number from −180 to 180';

  @override
  String get coordinatesOutOfRange => 'Not defined this close to the poles';

  @override
  String get coordinatesManualPrompt =>
      'Enter a latitude and longitude in decimal degrees. Use a minus sign for south and west.';

  @override
  String get coordinatesShareAll => 'Share all formats';

  @override
  String get coordinatesDatumNote => 'All values use the WGS84 datum.';

  @override
  String get settingsUnits => 'Units';

  @override
  String get unitsMetric => 'Metric';

  @override
  String get unitsImperial => 'Imperial';

  @override
  String get unitsNautical => 'Nautical';

  @override
  String get settingsCoordinates => 'Coordinates on the dashboard';

  @override
  String get settingsScreen => 'Screen';

  @override
  String get settingsKeepScreenOn => 'Keep the screen on';

  @override
  String get settingsKeepScreenOnNote =>
      'While Naviscope is open. Uses more battery.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'Same as the phone';

  @override
  String aboutVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutDescription =>
      'Naviscope turns your phone’s satellite receiver into a readable instrument: position, speed, accuracy and every satellite in view, live.';

  @override
  String get aboutPrivacyTitle => 'Your location stays on this device';

  @override
  String get aboutPrivacyBody =>
      'Naviscope has no accounts, ads or analytics. Your location, satellite data and recordings are processed and stored only on this device, unless you share them yourself.\n\nThere is one exception. The map downloads its images from OpenStreetMap, so when you open the map, OpenStreetMap’s servers receive your IP address and the map area you are viewing. Downloaded images are kept in the app’s cache for a while, so that they are not requested again.';

  @override
  String get aboutPrivacyPolicy => 'Privacy policy';

  @override
  String get aboutMapData => 'Map data © OpenStreetMap contributors';

  @override
  String get aboutLicences => 'Open source licences';

  @override
  String get scaleZeroToFifty => '0–50 dB-Hz';

  @override
  String get compassMagneticLabel => 'MAGNETIC HEADING';

  @override
  String get dashAltitudeMslNote => 'MSL: above mean sea level';

  @override
  String get stateNoProviderTitle => 'No location source';

  @override
  String get stateNoProviderBody =>
      'This device offers no satellite, Wi-Fi or mobile network positioning, so there is no live data to show.';

  @override
  String get dopTitle => 'SATELLITE GEOMETRY (DOP)';

  @override
  String get dopHorizontal => 'Horizontal';

  @override
  String get dopVertical => 'Vertical';

  @override
  String get dopPosition => 'Position';

  @override
  String get dopExcellent => 'Excellent';

  @override
  String get dopGood => 'Good';

  @override
  String get dopModerate => 'Moderate';

  @override
  String get dopPoor => 'Poor';

  @override
  String get dopHint =>
      'Lower is better. Satellites spread over the whole sky give low values.';

  @override
  String get dopUnavailable => 'Needs at least four satellites in use.';

  @override
  String get sessionsTitle => 'Recorded sessions';

  @override
  String get sessionEmptyTitle => 'No sessions yet';

  @override
  String get sessionEmptyBody =>
      'Record a session to keep your track together with speed, altitude and signal data. Recordings are stored on this device.';

  @override
  String get sessionLoadFailed => 'The session could not be loaded.';

  @override
  String get sessionListLoadFailed => 'The sessions could not be loaded.';

  @override
  String get sessionRetry => 'Try again';

  @override
  String get sessionInterrupted => 'Interrupted';

  @override
  String get sessionActions => 'More actions';

  @override
  String get sessionRename => 'Rename';

  @override
  String get sessionRenameTitle => 'Rename session';

  @override
  String get sessionNameLabel => 'Session name';

  @override
  String get sessionNameHelper => 'Leave empty to use the date';

  @override
  String get sessionSave => 'Save';

  @override
  String get sessionCancel => 'Cancel';

  @override
  String get sessionDelete => 'Delete';

  @override
  String get sessionDeleteTitle => 'Delete this session?';

  @override
  String get sessionActionFailed => 'The change could not be saved.';

  @override
  String get sessionExportGpx => 'Export as GPX';

  @override
  String get sessionExportCsv => 'Export as CSV';

  @override
  String get sessionExportFailed => 'The session could not be exported.';

  @override
  String get sessionDistance => 'Distance';

  @override
  String get sessionDuration => 'Duration';

  @override
  String get sessionPoints => 'Points';

  @override
  String get sessionAvgSpeed => 'Avg. speed';

  @override
  String get sessionMaxSpeed => 'Max. speed';

  @override
  String get sessionMinAltitude => 'Min. altitude';

  @override
  String get sessionMaxAltitude => 'Max. altitude';

  @override
  String get sessionAvgAccuracy => 'Avg. accuracy';

  @override
  String get sessionBestAccuracy => 'Best accuracy';

  @override
  String get sessionAvgCn0 => 'Avg. CN0';

  @override
  String get sessionAvgSatellites => 'Avg. satellites used';

  @override
  String get sessionAltitudeMsl => 'Altitude is measured from mean sea level.';

  @override
  String get sessionAltitudeEllipsoid =>
      'Altitude is measured from the WGS84 ellipsoid, not from sea level.';

  @override
  String sessionChartSpeed(String unit) {
    return 'Speed ($unit)';
  }

  @override
  String sessionChartAltitude(String unit) {
    return 'Altitude ($unit)';
  }

  @override
  String sessionChartAccuracy(String unit) {
    return 'Horizontal accuracy ($unit)';
  }

  @override
  String get sessionChartNoData => 'Not enough data for a chart';

  @override
  String get sessionMapExpand => 'Open full map';

  @override
  String get recordStart => 'Start recording';

  @override
  String get recordStop => 'Stop recording';

  @override
  String get recordInProgress => 'Recording';

  @override
  String get recordWaitingForPosition => 'Waiting for a valid position';

  @override
  String get recordForegroundNote =>
      'Recording pauses while the app is in the background.';

  @override
  String get recordStarted =>
      'Recording started. It pauses while the app is in the background.';

  @override
  String get recordSaved => 'Session saved';

  @override
  String get recordNothingRecorded =>
      'No valid position was received, so nothing was saved.';

  @override
  String get recordStartFailed =>
      'Recording could not start. Check the free storage space.';

  @override
  String get recordWriteFailed =>
      'Recording stopped because the storage could not be written.';

  @override
  String sessionDeleteBody(String name) {
    return '“$name” will be permanently removed from this device.';
  }

  @override
  String sessionPointCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return '$_temp0';
  }

  @override
  String recordElapsedSemantics(String elapsed) {
    return 'Stop recording, $elapsed elapsed';
  }

  @override
  String get learnScreenTitle => 'GNSS guide';

  @override
  String get learnIntroTitle => 'A short guide to satellite positioning';

  @override
  String get learnIntroBody =>
      'Each section explains something you see in Naviscope. Open them in any order.';

  @override
  String get learnHowTitle => 'How GNSS works';

  @override
  String get learnHowBody =>
      'GNSS stands for Global Navigation Satellite System. Each satellite carries atomic clocks and constantly transmits the time and its own orbit. Your phone only listens. It sends nothing to the satellites and needs no internet connection.\n\nThe receiver compares when a signal was sent with when it arrived. That delay, multiplied by the speed of light, gives the distance to the satellite. It is called a pseudorange because the phone’s own clock is not exact, and a clock error of one microsecond already equals 300 metres.\n\nThis leaves four unknowns: latitude, longitude, height and the phone’s clock error. That is why at least four satellites are needed. Each extra satellite makes the result more reliable.';

  @override
  String get learnSystemsTitle => 'Constellations';

  @override
  String get learnSystemsBody =>
      'GPS is only one of several systems. Modern phones combine them, so there are more satellites to choose from.\n\n• GPS: United States, about 20,200 km above the Earth\n• GLONASS (GLO): Russia, about 19,100 km\n• Galileo (GAL): European Union, about 23,200 km\n• BeiDou (BDS): China, about 21,500 km, with extra satellites in higher orbits over Asia and the Pacific\n• QZSS: Japan, improves coverage in East Asia and Oceania\n• SBAS: geostationary satellites such as EGNOS in Europe and WAAS in North America, which broadcast corrections\n\nNot every phone supports every system. If one never appears in your list, that is normal.';

  @override
  String get learnFixTitle => 'Fix types';

  @override
  String get learnFixBody =>
      'A “fix” is a position calculated from satellites.\n\n• Searching: satellites may be visible, but not enough of them can be used yet.\n• 2D fix: three satellites are used. The height has to be assumed, so do not rely on the altitude.\n• 3D fix: four or more satellites are used. Position and altitude are both calculated.\n\nBefore a satellite can be used, the phone needs its precise orbit data, the ephemeris. Receiving it from the satellite takes about 30 seconds of steady signal. With an internet connection the phone can download this data in advance, which shortens the first fix.\n\nAndroid does not report the fix type directly. Naviscope derives it from the number of satellites in use.';

  @override
  String get learnCn0Title => 'Signal strength (C/N0)';

  @override
  String get learnCn0Body =>
      'C/N0, also written CN0, shows how far a satellite’s signal stands out from the background noise. The unit is dB-Hz. As a rule of thumb for phones:\n\n• Below 20: very weak, often unusable\n• 20 to 30: weak but usable\n• 30 to 40: good\n• Above 40: very strong, typical under an open sky\n\nThe scale is logarithmic: 3 dB more means twice the signal power. Satellites near the horizon are usually weaker, because their signal travels further through the atmosphere and past more obstacles.\n\nA strong signal alone does not guarantee an accurate position. Geometry and reflections matter too.';

  @override
  String get learnDopTitle => 'Geometry and DOP';

  @override
  String get learnDopBody =>
      'DOP means dilution of precision. It describes how the arrangement of satellites in the sky magnifies measurement errors. Lower is better.\n\n• Below 2: excellent\n• 2 to 5: good\n• 5 to 10: moderate\n• Above 10: poor\n\nIf ranging errors are 3 metres and the DOP is 2, expect a position error of roughly 6 metres. HDOP covers the horizontal position, VDOP the height and PDOP both together.\n\nSatellites spread over the whole sky give a low DOP. Satellites bunched in one direction, for example above a narrow street, give a high one. Altitude is usually less accurate than position, because all usable satellites are above you and none below.\n\nNaviscope calculates these values from the satellites used in the fix and shows them on the Satellites screen. It needs at least four of them.';

  @override
  String get learnMultipathTitle => 'Multipath: reflected signals';

  @override
  String get learnMultipathBody =>
      'Signals bounce off buildings, vehicles, water and rock faces. A reflected signal travels further than the direct one, so the satellite seems to be farther away than it is. This is called multipath.\n\nIt is the main reason why positions jump across the street between tall buildings, even when many satellites show strong signals. Sometimes the direct path is blocked and the phone hears only the reflection.\n\nMoving a few metres, stepping away from walls or crossing to the more open side of the street often helps. While you are moving, reflections change quickly and are easier for the phone to filter out.';

  @override
  String get learnDualTitle => 'Dual frequency';

  @override
  String get learnDualBody =>
      'Many newer phones receive two signals from the same satellite: L1 (called E1 for Galileo) near 1575 MHz and L5 (E5a for Galileo) near 1176 MHz.\n\nThis helps in two ways:\n\n• The upper atmosphere, the ionosphere, delays signals. The delay depends on the frequency, so comparing two frequencies removes most of it.\n• L5 signals are designed so that reflections are easier to tell apart from the direct signal, which helps in cities.\n\nIf your phone reports the frequency, the satellite list shows the band next to each satellite. A satellite can then appear twice, once per band.';

  @override
  String get learnNumbersTitle => 'Accuracy, altitude, speed and heading';

  @override
  String get learnNumbersBody =>
      '• Horizontal accuracy is a radius. The phone estimates a 68% chance that you are inside that circle, so about one time in three you are outside it.\n• Altitude marked MSL is the height above mean sea level, as on maps. Satellites actually measure the height above the WGS84 ellipsoid, a smooth model of the Earth. If the phone cannot convert it, Naviscope shows that height marked WGS84. The two can differ by up to about 100 metres. In Türkiye the WGS84 value is typically some 20 to 40 metres higher.\n• Speed usually comes from the Doppler shift of the signals. It is often more precise than the position itself.\n• Heading is the direction in which you are travelling. When you stand still there is no such direction, so it may be missing or taken from the compass.';

  @override
  String get learnTipsTitle => 'Tips for a better fix';

  @override
  String get learnTipsBody =>
      '• Go outside, away from tall buildings and dense trees.\n• Give the phone a minute or two without moving when you start.\n• Hold it so that its top edge or screen faces the sky, and do not cover the edges with your hand.\n• Remove metal or magnetic cases.\n• In a car, place the phone near the windscreen. Some heat-reflecting windscreens block the signal.\n• Turn off battery saver, which can limit location updates.\n• Allow precise location for Naviscope.\n• Connect to the internet once before a trip so the phone can fetch fresh satellite data.';

  @override
  String get learnIndoorTitle => 'Indoors and Wi-Fi-only devices';

  @override
  String get learnIndoorBody =>
      'Satellite signals are extremely weak when they reach the ground, weaker than the background radio noise. Roofs, concrete, metal and coated glass block them almost completely.\n\nIndoors, the phone therefore estimates its position from nearby Wi-Fi networks and mobile phone masts. Wi-Fi is typically accurate to tens of metres, masts to hundreds of metres or even kilometres. There are no satellites to show, and altitude and speed are often missing.\n\nSome tablets have no satellite receiver at all and always work this way. The “Device & capabilities” screen shows what yours supports.';

  @override
  String get learnDisclaimer =>
      'For information only. Do not rely on Naviscope for safety-critical navigation.';
}
