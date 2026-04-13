import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../domain/providers/app_providers.dart';
import '../widgets/widgets.dart';

class BookingPreviewScreen extends ConsumerStatefulWidget {
  const BookingPreviewScreen({super.key});

  @override
  ConsumerState<BookingPreviewScreen> createState() => _BookingPreviewScreenState();
}

class _BookingPreviewScreenState extends ConsumerState<BookingPreviewScreen> {
  String _selectedVehicle = 'moto';
  
  @override
  Widget build(BuildContext context) {
    final destination = ref.watch(destinationLocationProvider);
    final pickup = const LatLng(-1.9441, 30.0619); // Default Kigali center
    
    if (destination == null) {
      return const Scaffold(body: Center(child: Text('No destination selected')));
    }

    final destLatLng = LatLng(destination.lat, destination.lng);
    
    // Mock price calculation
    final distance = 4.5; // Fixed for demo
    final motoPrice = (distance * 300).toInt();
    final cabPrice = (800 + distance * 500).toInt();
    final currentPrice = _selectedVehicle == 'moto' ? motoPrice : cabPrice;

    return Scaffold(
      body: Stack(
        children: [
          // 1. Map with Polyline
          Positioned.fill(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(
                  (pickup.latitude + destLatLng.latitude) / 2,
                  (pickup.longitude + destLatLng.longitude) / 2,
                ),
                zoom: 13,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('pickup'),
                  position: pickup,
                  icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
                  infoWindow: const InfoWindow(title: 'Pickup'),
                ),
                Marker(
                  markerId: const MarkerId('destination'),
                  position: destLatLng,
                  icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
                  infoWindow: InfoWindow(title: destination.name),
                ),
              },
              polylines: {
                Polyline(
                  polylineId: const PolylineId('route'),
                  points: [pickup, destLatLng],
                  color: AppColors.primary,
                  width: 5,
                  jointType: JointType.round,
                ),
              },
              zoomControlsEnabled: false,
              myLocationButtonEnabled: false,
            ),
          ),

          // 2. Back Button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: _CircularBackButton(onPressed: () => context.pop()),
            ),
          ),

          // 3. Selection Sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 20,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Pickup & Dest Summary
                  _LocationSummaryRow(
                    icon: Icons.circle,
                    iconColor: AppColors.primary,
                    title: 'Current Location',
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 11, top: 4, bottom: 4),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(':', style: TextStyle(color: AppColors.border, height: 0.5)),
                    ),
                  ),
                  _LocationSummaryRow(
                    icon: Icons.location_on,
                    iconColor: AppColors.error,
                    title: destination.name,
                  ),
                  
                  const SizedBox(height: 28),
                  
                  // Vehicle Options
                  Row(
                    children: [
                      _VehicleOption(
                        type: 'moto',
                        label: 'Moto',
                        icon: Icons.two_wheeler,
                        price: motoPrice,
                        isSelected: _selectedVehicle == 'moto',
                        onTap: () => setState(() => _selectedVehicle = 'moto'),
                      ),
                      const SizedBox(width: 16),
                      _VehicleOption(
                        type: 'cab',
                        label: 'Cab',
                        icon: Icons.directions_car,
                        price: cabPrice,
                        isSelected: _selectedVehicle == 'cab',
                        onTap: () => setState(() => _selectedVehicle = 'cab'),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Payment & Total
                  Row(
                    children: [
                      const Icon(Icons.wallet, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text('Wallet Balance', style: AppTypography.bodySmall),
                      const Spacer(),
                      Text('$currentPrice RWF', style: AppTypography.titleLarge.copyWith(color: AppColors.primary)),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  TegaButton(
                    label: 'Confirm Booking',
                    onPressed: () {
                      // Move to broadcast phase
                      context.push(AppRoutes.clientBroadcast);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircularBackButton extends StatelessWidget {
  final VoidCallback onPressed;
  const _CircularBackButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: onPressed,
      ),
    );
  }
}

class _LocationSummaryRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;

  const _LocationSummaryRow({
    required this.icon,
    required this.iconColor,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            title,
            style: AppTypography.bodyLarge,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _VehicleOption extends StatelessWidget {
  final String type;
  final String label;
  final IconData icon;
  final int price;
  final bool isSelected;
  final VoidCallback onTap;

  const _VehicleOption({
    required this.type,
    required this.label,
    required this.icon,
    required this.price,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primarySurface : AppColors.cardGrey,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 32,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
              const SizedBox(height: 8),
              Text(label, style: TextStyle(
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              )),
              Text('$price RWF', style: AppTypography.bodySmall.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              )),
            ],
          ),
        ),
      ),
    );
  }
}
