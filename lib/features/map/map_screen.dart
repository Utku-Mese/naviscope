import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../domain/models/location_sample.dart';
import '../../domain/models/telemetry_frame.dart';
import '../../l10n/extensions/direction_l10n.dart';
import '../../shared/age_text.dart';
import '../../shared/fix_status.dart';
import '../../shared/open_link.dart';
import '../../shared/widgets/smooth_rotation.dart';
import '../../shared/widgets/state_view.dart';
import '../../state/providers.dart';
import '../sessions/widgets/recording_button.dart';
import '../settings/settings_notifier.dart';
import '../tools/geo/coordinate_format.dart';

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  static const _tileRetryInterval = Duration(seconds: 20);
  static const _defaultZoom = 16.0;

  final _mapController = MapController();
  final _reloadTiles = StreamController<void>.broadcast();
  Timer? _tileRetryTimer;
  bool _isMapReady = false;
  bool _isFollowing = true;
  bool _tilesFailed = false;

  @override
  void dispose() {
    _tileRetryTimer?.cancel();
    _reloadTiles.close();
    _mapController.dispose();
    super.dispose();
  }

  /// The tab stays alive in the background. It must not keep following, and
  /// so requesting map images, while the user is on another tab.
  bool get _isVisible => TickerMode.valuesOf(context).enabled;

  void _moveTo(LocationSample location, {double? zoom}) {
    if (!_isMapReady) return;
    _mapController.move(
      LatLng(location.latitude, location.longitude),
      zoom ?? _mapController.camera.zoom,
    );
  }

  void _recentre(LocationSample location) {
    setState(() => _isFollowing = true);
    if (!_isMapReady) return;
    // Keep the zoom unless the user is looking at a whole region.
    final zoom = _mapController.camera.zoom;
    _moveTo(location, zoom: zoom < 13 ? _defaultZoom : zoom);
  }

  void _onTileError() {
    // Reported while tiles are being laid out, so wait for the frame to end.
    scheduleMicrotask(() {
      if (!mounted || _tilesFailed) return;
      setState(() => _tilesFailed = true);
      _tileRetryTimer = Timer(_tileRetryInterval, _retryTiles);
    });
  }

  void _retryTiles() {
    _tileRetryTimer?.cancel();
    if (!mounted) return;
    if (!_isVisible) {
      _tileRetryTimer = Timer(_tileRetryInterval, _retryTiles);
      return;
    }
    setState(() => _tilesFailed = false);
    _reloadTiles.add(null);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final frameAsync = ref.watch(telemetryStreamProvider);
    final frame = frameAsync.valueOrNull;

    ref.listen(telemetryStreamProvider, (_, next) {
      final location = next.valueOrNull?.location;
      if (location != null && _isFollowing && _isVisible) _moveTo(location);
    });

    if (frame == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.mapTitle)),
        body: frameAsync.hasError
            ? StateView.error(
                context,
                onRetry: () => ref.invalidate(telemetryStreamProvider),
              )
            : StateView.searching(context),
      );
    }

    final location = frame.location;
    final insets = MediaQuery.paddingOf(context);

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            // Images and gestures mean nothing to a screen reader, which gets
            // the same position from the card above the map.
            child: Semantics(
              image: true,
              label: l10n.mapTitle,
              excludeSemantics: true,
              child: _map(location),
            ),
          ),
          Positioned(
            top: insets.top + 8,
            left: insets.left + 12,
            right: insets.right + 12,
            child: Column(
              children: [
                SizedBox(width: 560, child: _MapHud(frame: frame)),
                if (_tilesFailed) ...[
                  const SizedBox(height: 8),
                  _TilesFailedNotice(onRetry: _retryTiles),
                ],
              ],
            ),
          ),
          Positioned(
            left: insets.left,
            bottom: insets.bottom,
            child: const _Attribution(),
          ),
          Positioned(
            right: insets.right + 12,
            bottom: insets.bottom + 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Material(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.all(Radius.circular(28)),
                  child: RecordingButton(),
                ),
                const SizedBox(height: 12),
                _FollowButton(
                  isFollowing: _isFollowing,
                  onTap: () => _recentre(location),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _map(LocationSample location) {
    final isStale = ref.watch(fixStatusProvider.select((s) => s.isStale));
    final color = isStale ? AppColors.textTertiary : AppColors.accentCyan;
    final point = LatLng(location.latitude, location.longitude);

    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: point,
        initialZoom: _defaultZoom,
        minZoom: 2,
        maxZoom: 19,
        // Shown between and instead of tiles.
        backgroundColor: AppColors.surface,
        // North stays up, so the marker's direction can be read directly.
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onMapReady: () => _isMapReady = true,
        onPositionChanged: (_, hasGesture) {
          if (hasGesture && _isFollowing) {
            setState(() => _isFollowing = false);
          }
        },
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          // Sent as the User-Agent, as the OpenStreetMap tile policy requires.
          userAgentPackageName: 'com.naviscope.naviscope',
          maxNativeZoom: 19,
          tileBuilder: _darkTileBuilder,
          reset: _reloadTiles.stream,
          evictErrorTileStrategy: EvictErrorTileStrategy.notVisible,
          errorTileCallback: (_, __, ___) => _onTileError(),
        ),
        if (location.horizontalAccuracy != null)
          CircleLayer(
            circles: [
              CircleMarker(
                point: point,
                radius: location.horizontalAccuracy!,
                useRadiusInMeter: true,
                color: color.withValues(alpha: 0.08),
                borderColor: color.withValues(alpha: 0.4),
                borderStrokeWidth: 1.5,
              ),
            ],
          ),
        MarkerLayer(
          markers: [
            Marker(
              point: point,
              width: 48,
              height: 48,
              child: _PositionMarker(location: location, color: color),
            ),
          ],
        ),
      ],
    );
  }

  /// Inverts the light map images to match the dark interface.
  Widget _darkTileBuilder(
      BuildContext context, Widget tileWidget, TileImage tile) {
    return ColorFiltered(
      colorFilter: const ColorFilter.matrix([
        -0.2126, -0.7152, -0.0722, 0, 255, //
        -0.2126, -0.7152, -0.0722, 0, 255, //
        -0.2126, -0.7152, -0.0722, 0, 255, //
        0, 0, 0, 1, 0,
      ]),
      child: tileWidget,
    );
  }
}

class _PositionMarker extends ConsumerWidget {
  final LocationSample location;
  final Color color;

  const _PositionMarker({required this.location, required this.color});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // While moving, the direction of travel is better than the compass.
    // Watched here so that fast compass updates rebuild only the marker.
    final isMoving = (location.speed ?? 0) >= 1.0 && location.heading != null;
    final heading = isMoving
        ? location.heading
        : ref.watch(compassHeadingStreamProvider).valueOrNull;

    return SmoothRotation(
      degrees: heading ?? 0,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.5),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ],
              border: Border.all(color: AppColors.background, width: 2.5),
            ),
          ),
          if (heading != null)
            Positioned(
              top: 4,
              child: Container(
                width: 4,
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MapHud extends ConsumerWidget {
  final TelemetryFrame frame;

  const _MapHud({required this.frame});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(unitFormatterProvider);
    final format =
        ref.watch(settingsProvider.select((s) => s.coordinateFormat));
    final status = ref.watch(fixStatusProvider);
    final location = frame.location;
    final heading = location.heading;

    final position =
        formatCoordinate(location.latitude, location.longitude, format) ??
            formatCoordinate(location.latitude, location.longitude,
                CoordinateFormat.decimal)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(position, style: AppTypography.denseValue),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 14,
            runSpacing: 2,
            children: [
              Text(
                '${formatter.speed(location.speed)}',
                style: AppTypography.monoSmall
                    .copyWith(color: AppColors.accentCyan),
              ),
              if (heading != null)
                Text(
                  '${formatter.number(heading % 360)}° '
                  '${l10n.directionShort(heading)}',
                  style: AppTypography.monoSmall,
                ),
              Text(
                l10n.mapHudAltitude('${formatter.altitude(location.altitude)}'),
                style: AppTypography.monoSmall,
              ),
              Text(
                '±${formatter.accuracy(location.horizontalAccuracy)}',
                style: AppTypography.monoSmall,
              ),
            ],
          ),
          if (status.isStale)
            Text(
              l10n.dashLastFixAge(ageText(l10n, status.age)),
              style:
                  AppTypography.caption.copyWith(color: AppColors.warningAmber),
            ),
        ],
      ),
    );
  }
}

class _TilesFailedNotice extends StatelessWidget {
  final VoidCallback onRetry;

  const _TilesFailedNotice({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      constraints: const BoxConstraints(maxWidth: 560),
      padding: const EdgeInsets.fromLTRB(14, 4, 4, 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
        border:
            Border.all(color: AppColors.warningAmber.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_off_outlined, color: AppColors.warningAmber),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              l10n.mapOfflineMessage,
              style:
                  AppTypography.caption.copyWith(color: AppColors.textPrimary),
            ),
          ),
          IconButton(
            onPressed: onRetry,
            tooltip: l10n.actionRetry,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}

/// Credit required by the OpenStreetMap licence, linked to its terms.
class _Attribution extends ConsumerWidget {
  const _Attribution();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      link: true,
      child: InkWell(
        onTap: () => openLink(context, ref, osmCopyrightUrl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Align(
            alignment: Alignment.bottomLeft,
            widthFactor: 1,
            heightFactor: 1,
            child: ColoredBox(
              color: AppColors.background.withValues(alpha: 0.8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(
                  l10n.mapAttribution,
                  style: AppTypography.caption.copyWith(
                    color: AppColors.textPrimary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FollowButton extends StatelessWidget {
  final bool isFollowing;
  final VoidCallback onTap;

  const _FollowButton({required this.isFollowing, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return IconButton.filled(
      onPressed: onTap,
      tooltip: isFollowing ? l10n.mapFollowing : l10n.mapRecentre,
      style: IconButton.styleFrom(
        minimumSize: const Size.square(52),
        backgroundColor:
            isFollowing ? AppColors.accentCyan : AppColors.surfaceElevated,
        foregroundColor:
            isFollowing ? AppColors.textOnAccent : AppColors.textPrimary,
      ),
      icon: Icon(isFollowing ? Icons.gps_fixed : Icons.gps_not_fixed),
    );
  }
}
