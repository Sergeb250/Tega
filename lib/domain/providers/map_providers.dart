import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../data/mock/mock_data.dart';
import '../../core/utils/map_utils.dart';
import '../../core/theme/app_colors.dart';
import 'app_providers.dart';

/// ─── MAP STATE ──────────────────────────────────────────
class MapState {
  final Set<Marker> markers;
  final bool isLoading;
  final LatLng? userLocation;
  final GoogleMapController? controller;

  const MapState({
    this.markers = const {},
    this.isLoading = true,
    this.userLocation,
    this.controller,
  });

  MapState copyWith({
    Set<Marker>? markers,
    bool? isLoading,
    LatLng? userLocation,
    GoogleMapController? controller,
  }) {
    return MapState(
      markers: markers ?? this.markers,
      isLoading: isLoading ?? this.isLoading,
      userLocation: userLocation ?? this.userLocation,
      controller: controller ?? this.controller,
    );
  }
}

/// ─── MAP NOTIFIER ──────────────────────────────────────
class MapNotifier extends StateNotifier<MapState> {
  final Ref ref;
  MapNotifier(this.ref) : super(const MapState());

  static const LatLng _kigaliCenter = LatLng(-1.9441, 30.0619);

  /// Initialize map with kigali center and mock drivers
  Future<void> initMap() async {
    state = state.copyWith(isLoading: true, userLocation: _kigaliCenter);

    final Set<Marker> markers = {};

    // 1. User Location Marker
    final userIcon = await MapUtils.createCustomMarkerBitmap(
      icon: Icons.my_location,
      color: AppColors.primary,
      label: 'You',
      isUser: true,
    );
    markers.add(
      Marker(
        markerId: const MarkerId('user_loc'),
        position: _kigaliCenter,
        icon: userIcon,
        zIndex: 10,
      ),
    );

    // 2. Mock Drivers Markers
    for (final driver in MockData.allDrivers) {
      if (driver.lat == null || driver.lng == null) continue;

      final isMoto = driver.role == 'moto';
      final driverIcon = await MapUtils.createCustomMarkerBitmap(
        icon: isMoto ? Icons.two_wheeler : Icons.directions_car,
        color: AppColors.primary,
        label: driver.name.split(' ').first,
      );

      markers.add(
        Marker(
          markerId: MarkerId(driver.id),
          position: LatLng(driver.lat!, driver.lng!),
          icon: driverIcon,
          onTap: () {
            ref.read(selectedDriverProvider.notifier).state = driver;
          },
        ),
      );
    }

    state = state.copyWith(markers: markers, isLoading: false);
  }

  void onMapCreated(GoogleMapController controller) {
    state = state.copyWith(controller: controller);
    // Apply custom style if needed
  }
}

/// ─── PROVIDER ──────────────────────────────────────────
final mapProvider = StateNotifierProvider<MapNotifier, MapState>(
  (ref) => MapNotifier(ref),
);
