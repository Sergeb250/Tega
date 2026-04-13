import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../data/mock/mock_data.dart';
import '../widgets/widgets.dart';

class TrackingScreen extends ConsumerStatefulWidget {
  const TrackingScreen({super.key});

  @override
  ConsumerState<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends ConsumerState<TrackingScreen> {
  String _status = 'En Route'; // 'En Route', 'Arrived', 'Completed'
  double _progress = 0.0;
  Timer? _timer;
  
  @override
  void initState() {
    super.initState();
    // Simulate ride progress
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _progress += 0.05;
          if (_progress >= 1.0) {
            _progress = 1.0;
            _status = 'Completed';
            timer.cancel();
            _showPaymentSuccess();
          } else if (_progress >= 0.8) {
             _status = 'Arrived';
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _showPaymentSuccess() {
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        context.pushReplacement('/client/payment');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final driver = MockData.motoRiders[0];
    
    return Scaffold(
      body: Stack(
        children: [
          // 1. Map
          const Positioned.fill(
            child: TegaMap(interactive: true),
          ),

          // 2. Status Bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 10),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.navigation, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_status, style: AppTypography.titleMedium),
                        Text('Arriving in ${((1 - _progress) * 10).toInt()} mins', style: AppTypography.bodySmall),
                      ],
                    ),
                    const Spacer(),
                    TegaButton(
                      label: 'SOS',
                      variant: TegaButtonVariant.secondary,
                      onPressed: () {},
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 3. Driver Info Sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, -5)),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      TegaAvatar(name: driver.name, size: 50),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(driver.name, style: AppTypography.titleLarge),
                            Text('${driver.vehicle} • ${driver.plate}', style: AppTypography.bodySmall),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.primarySurface,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.call, color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: AppColors.border,
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _ActionButton(icon: Icons.chat_bubble_outline, label: 'Chat'),
                      _ActionButton(icon: Icons.share_location, label: 'Share Status'),
                      _ActionButton(icon: Icons.cancel_outlined, label: 'Cancel', isDestructive: true),
                    ],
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

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDestructive;

  const _ActionButton({required this.icon, required this.label, this.isDestructive = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDestructive ? AppColors.error.withValues(alpha: 0.1) : AppColors.cardGrey,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: isDestructive ? AppColors.error : AppColors.textPrimary, size: 24),
        ),
        const SizedBox(height: 8),
        Text(label, style: AppTypography.labelSmall),
      ],
    );
  }
}
