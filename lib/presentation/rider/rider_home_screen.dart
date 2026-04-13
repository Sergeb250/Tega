import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../data/mock/mock_data.dart';
import '../../data/models/models.dart';
import '../../domain/providers/app_providers.dart';
import '../widgets/widgets.dart';

class RiderHomeScreen extends ConsumerWidget {
  const RiderHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isOnline = ref.watch(riderOnlineProvider);
    final dynamic user = ref.watch(currentUserProvider) ?? MockData.motoRiders[0];
    
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Map
          Positioned.fill(
            child: Opacity(
              opacity: isOnline ? 1.0 : 0.6,
              child: const TegaMap(interactive: true),
            ),
          ),

          // 2. Top bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  TegaAvatar(name: user.name, size: 48),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(user.name, style: AppTypography.titleLarge),
                      Text(isOnline ? 'Online' : 'Offline', style: AppTypography.bodySmall.copyWith(
                        color: isOnline ? AppColors.success : AppColors.textTertiary,
                        fontWeight: FontWeight.bold,
                      )),
                    ],
                  ),
                  const Spacer(),
                  // Online/Offline Toggle
                  _StatusToggle(
                    isOnline: isOnline,
                    onChanged: (val) => ref.read(riderOnlineProvider.notifier).state = val,
                  ),
                ],
              ),
            ),
          ),

          // 3. Earnings Card (Floating)
          if (!isOnline)
            Positioned(
              top: 100,
              left: 20,
              right: 20,
              child: TegaCard(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text('Today\'s Earnings', style: AppTypography.labelSmall),
                      const SizedBox(height: 4),
                      Text('12,500 RWF', style: AppTypography.displaySmall.copyWith(color: AppColors.primary)),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _StatItem(label: 'Trips', value: '14'),
                          _StatItem(label: 'Hours', value: '6.5'),
                          _StatItem(label: 'Rating', value: '4.9'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // 4. Job Sheet (only if online)
          if (isOnline)
            DraggableScrollableSheet(
              initialChildSize: 0.3,
              minChildSize: 0.3,
              maxChildSize: 0.9,
              builder: (context, scrollController) {
                return Container(
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                  ),
                  child: ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    itemCount: 5, // Mock jobs
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 20, top: 8),
                          child: Center(
                            child: Container(
                              width: 40,
                              height: 5,
                              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2.5)),
                            ),
                          ),
                        );
                      }
                      return _IncomingJobCard();
                    },
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _StatusToggle extends StatelessWidget {
  final bool isOnline;
  final ValueChanged<bool> onChanged;

  const _StatusToggle({required this.isOnline, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isOnline),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isOnline ? AppColors.success : AppColors.cardGrey,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(isOnline ? Icons.power_settings_new : Icons.power_off, color: Colors.white, size: 18),
            const SizedBox(width: 8),
            Text(
              isOnline ? 'Go Offline' : 'Go Online',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: AppTypography.titleLarge),
        Text(label, style: AppTypography.labelSmall.copyWith(color: AppColors.textTertiary)),
      ],
    );
  }
}

class _IncomingJobCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.person, color: AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Alice M.', style: AppTypography.titleMedium),
                    Text('2.5 km away', style: AppTypography.bodySmall),
                  ],
                ),
              ),
              Text('800 RWF', style: AppTypography.titleLarge.copyWith(color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.circle, size: 10, color: AppColors.primary),
              const SizedBox(width: 12),
              Text('Kigali Heights', style: AppTypography.bodyMedium),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on, size: 12, color: AppColors.error),
              const SizedBox(width: 12),
              Text('Kimironko Market', style: AppTypography.bodyMedium),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: TegaButton(
                  label: 'Accept',
                  onPressed: () {},
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TegaButton(
                  label: 'Decline',
                  variant: TegaButtonVariant.secondary,
                  onPressed: () {},
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
