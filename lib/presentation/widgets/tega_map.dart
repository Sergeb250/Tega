import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../domain/providers/map_providers.dart';
import '../../core/theme/app_colors.dart';

class TegaMap extends ConsumerStatefulWidget {
  final double height;
  final bool interactive;

  const TegaMap({
    super.key,
    this.height = 300,
    this.interactive = true,
  });

  @override
  ConsumerState<TegaMap> createState() => _TegaMapState();
}

class _TegaMapState extends ConsumerState<TegaMap> {
  static const CameraPosition _initialPosition = CameraPosition(
    target: LatLng(-1.9441, 30.0619),
    zoom: 14.5,
  );

  @override
  void initState() {
    super.initState();
    // Initialize markers
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(mapProvider.notifier).initMap();
    });
  }

  @override
  Widget build(BuildContext context) {
    final mapState = ref.watch(mapProvider);

    return Container(
      height: widget.height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardGrey,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: _initialPosition,
            onMapCreated: ref.read(mapProvider.notifier).onMapCreated,
            markers: mapState.markers,
            myLocationEnabled: false,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            compassEnabled: false,
            padding: const EdgeInsets.only(bottom: 20),
            scrollGesturesEnabled: widget.interactive,
            zoomGesturesEnabled: widget.interactive,
            tiltGesturesEnabled: widget.interactive,
            rotateGesturesEnabled: widget.interactive,
            style: _mapStyle, // Premium darkish/clean style
          ),
          
          if (mapState.isLoading)
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),

          // Custom Zoom Controls
          if (widget.interactive && !mapState.isLoading)
            Positioned(
              right: 16,
              bottom: 16,
              child: Column(
                children: [
                  _MapControlButton(
                    icon: Icons.add,
                    onPressed: () {
                      mapState.controller?.animateCamera(CameraUpdate.zoomIn());
                    },
                  ),
                  const SizedBox(height: 8),
                  _MapControlButton(
                    icon: Icons.remove,
                    onPressed: () {
                      mapState.controller?.animateCamera(CameraUpdate.zoomOut());
                    },
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // Simplified clean map style (Standard JSON style for Google Maps)
  final String _mapStyle = '''
  [
    {
      "featureType": "administrative",
      "elementType": "geometry",
      "stylers": [
        { "visibility": "off" }
      ]
    },
    {
      "featureType": "poi",
      "stylers": [
        { "visibility": "off" }
      ]
    },
    {
      "featureType": "road",
      "elementType": "labels.icon",
      "stylers": [
        { "visibility": "off" }
      ]
    },
    {
      "featureType": "transit",
      "stylers": [
        { "visibility": "off" }
      ]
    }
  ]
  ''';
}

class _MapControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _MapControlButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed,
          child: Icon(icon, color: AppColors.textPrimary, size: 20),
        ),
      ),
    );
  }
}
