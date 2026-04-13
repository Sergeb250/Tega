import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../widgets/tega_button.dart';

class QrPairingScreen extends StatelessWidget {
  const QrPairingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark background for camera feel
      body: Stack(
        children: [
          // 1. Mock Camera View
          Positioned.fill(
            child: Container(
              color: Colors.black.withValues(alpha: 0.8),
              child: const Center(
                child: Icon(
                  Icons.qr_code_scanner,
                  color: Colors.white24,
                  size: 200,
                ),
              ),
            ),
          ),

          // 2. Scanner Frame
          Center(
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.primary, width: 2),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Stack(
                children: [
                   // Corner accents
                   _Corner(top: 0, left: 0, rotation: 0),
                   _Corner(top: 0, right: 0, rotation: 1.57),
                   _Corner(bottom: 0, left: 0, rotation: -1.57),
                   _Corner(bottom: 0, right: 0, rotation: 3.14),
                ],
              ),
            ),
          ),

          // 3. UI
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Scan to Ride',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.flashlight_on, color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                const Text(
                  'Center the QR code on the\nRider\'s Helmet or Car Window',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 40),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: TegaButton(
                    label: 'Simulate Successful Scan',
                    onPressed: () {
                      // Success logic — move to tracking or active job
                      context.pushReplacement('/client/tracking');
                    },
                  ),
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Corner extends StatelessWidget {
  final double? top, bottom, left, right;
  final double rotation;

  const _Corner({this.top, this.bottom, this.left, this.right, required this.rotation});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Transform.rotate(
        angle: rotation,
        child: Container(
          width: 30,
          height: 30,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: Colors.white, width: 4),
              left: BorderSide(color: Colors.white, width: 4),
            ),
          ),
        ),
      ),
    );
  }
}
