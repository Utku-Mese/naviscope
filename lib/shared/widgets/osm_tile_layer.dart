import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Creates the source of map images for one map. Replaced in tests.
///
/// Images are cached on the device, as the OpenStreetMap tile policy asks, for
/// as long as the server's own headers allow. They live in the app's cache
/// folder, which Android leaves out of backups and may clear at any time.
final tileProviderFactoryProvider = Provider<TileProvider Function()>(
  (ref) => () => NetworkTileProvider(
        cachingProvider: BuiltInMapCachingProvider.getOrCreateInstance(
          maxCacheSize: 200 * 1000 * 1000,
        ),
      ),
);

/// OpenStreetMap images, inverted to match the dark interface.
///
/// Every map that uses this must also show `OsmAttribution`.
class OsmTileLayer extends ConsumerStatefulWidget {
  /// Loads all visible images again.
  final Stream<void>? reset;
  final VoidCallback? onError;

  const OsmTileLayer({super.key, this.reset, this.onError});

  @override
  ConsumerState<OsmTileLayer> createState() => _OsmTileLayerState();
}

class _OsmTileLayerState extends ConsumerState<OsmTileLayer> {
  // Kept across rebuilds, since it owns an HTTP client. TileLayer closes it.
  late final _tileProvider = ref.read(tileProviderFactoryProvider)();

  @override
  Widget build(BuildContext context) {
    return TileLayer(
      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      // Sent in the User-Agent, as the tile policy requires.
      userAgentPackageName: 'com.naviscope.naviscope',
      maxNativeZoom: 19,
      tileProvider: _tileProvider,
      tileBuilder: _darkTileBuilder,
      reset: widget.reset,
      evictErrorTileStrategy: EvictErrorTileStrategy.notVisible,
      errorTileCallback: (_, __, ___) => widget.onError?.call(),
    );
  }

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
