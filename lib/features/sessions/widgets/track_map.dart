import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../domain/geo_math.dart';
import '../../../domain/models/track_point.dart';

/// Recorded track on the same dark OpenStreetMap tiles as the live map.
class TrackMap extends StatelessWidget {
  final List<List<TrackPoint>> segments;
  final bool interactive;

  const TrackMap({
    super.key,
    required this.segments,
    this.interactive = true,
  });

  /// Replaces the network tiles in widget tests.
  @visibleForTesting
  static TileProvider? debugTileProvider;

  static LatLng _latLng(TrackPoint p) => LatLng(p.latitude, p.longitude);

  @override
  Widget build(BuildContext context) {
    final lines = [
      for (final segment in segments) segment.map(_latLng).toList(),
    ];
    final all = lines.expand((l) => l).toList();
    if (all.isEmpty) return const ColoredBox(color: AppColors.surface);

    final bounds = LatLngBounds.fromPoints(all);
    final diagonal = groundDistanceMeters(
        bounds.south, bounds.west, bounds.north, bounds.east);

    return Stack(
      children: [
        FlutterMap(
          options: MapOptions(
            backgroundColor: AppColors.surface,
            initialCenter: bounds.center,
            initialZoom: 17,
            // Bounds without an extent cannot be fitted.
            initialCameraFit: diagonal < 5
                ? null
                : CameraFit.bounds(
                    bounds: bounds,
                    padding: const EdgeInsets.all(36),
                    maxZoom: 18,
                  ),
            maxZoom: 19,
            interactionOptions: InteractionOptions(
              flags: interactive
                  ? InteractiveFlag.all & ~InteractiveFlag.rotate
                  : InteractiveFlag.none,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.naviscope.naviscope',
              maxNativeZoom: 19,
              tileProvider: debugTileProvider,
              tileBuilder: _darkTileBuilder,
            ),
            PolylineLayer(
              simplificationTolerance: 0.1,
              polylines: [
                for (final line in lines)
                  if (line.length > 1)
                    Polyline(
                      points: line,
                      color: AppColors.accentCyan,
                      strokeWidth: 4,
                      borderColor: AppColors.background,
                      borderStrokeWidth: 1.5,
                    ),
              ],
            ),
            CircleLayer(
              circles: [
                _endpoint(all.last, AppColors.errorRed),
                _endpoint(all.first, AppColors.accentGreen),
              ],
            ),
          ],
        ),
        const Positioned(right: 0, bottom: 0, child: OsmAttribution()),
      ],
    );
  }

  static CircleMarker _endpoint(LatLng point, Color color) => CircleMarker(
        point: point,
        radius: 7,
        color: color,
        borderColor: AppColors.background,
        borderStrokeWidth: 2.5,
      );

  static Widget _darkTileBuilder(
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

/// Credit required by the OpenStreetMap licence; opens the copyright page.
class OsmAttribution extends StatelessWidget {
  const OsmAttribution({super.key});

  static final _copyright = Uri.parse('https://www.openstreetmap.org/copyright');

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          try {
            await launchUrl(_copyright, mode: LaunchMode.externalApplication);
          } catch (_) {
            // No browser installed.
          }
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Align(
            alignment: Alignment.bottomRight,
            widthFactor: 1,
            heightFactor: 1,
            child: Container(
              color: AppColors.background.withValues(alpha: 0.8),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              child: Text(
                '© OpenStreetMap contributors',
                style: AppTypography.caption
                    .copyWith(fontSize: 11, color: AppColors.textPrimary),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
