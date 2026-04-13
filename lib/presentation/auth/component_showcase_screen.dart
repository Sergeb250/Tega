import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../data/mock/mock_data.dart';
import '../widgets/widgets.dart';

/// Component showcase screen for design verification
class ComponentShowcaseScreen extends StatelessWidget {
  const ComponentShowcaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Design System'),
        actions: [
          IconButton(
            icon: const Icon(Icons.palette),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Colors ────────────────────────
            Text('Color Palette', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _ColorSwatch('Primary', AppColors.primary),
                _ColorSwatch('Primary Light', AppColors.primaryLight),
                _ColorSwatch('Amber', AppColors.amber),
                _ColorSwatch('Success', AppColors.success),
                _ColorSwatch('Error', AppColors.error),
                _ColorSwatch('Text', AppColors.textPrimary),
                _ColorSwatch('Card Grey', AppColors.cardGrey),
              ],
            ),

            const SizedBox(height: 32),

            // ─── Typography ────────────────────
            Text('Typography', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            Text('Display Large', style: AppTypography.displayLarge),
            Text('Display Medium', style: AppTypography.displayMedium),
            Text('Headline Large', style: AppTypography.headlineLarge),
            Text('Headline Medium', style: AppTypography.headlineMedium),
            Text('Title Large', style: AppTypography.titleLarge),
            Text('Title Medium', style: AppTypography.titleMedium),
            Text('Body Large', style: AppTypography.bodyLarge),
            Text('Body Medium', style: AppTypography.bodyMedium),
            Text('Body Small', style: AppTypography.bodySmall),
            Text('Label Large', style: AppTypography.labelLarge),
            Text('Label Medium', style: AppTypography.labelMedium),
            Text('Label Small', style: AppTypography.labelSmall),
            Text('15,000 RWF', style: AppTypography.priceLarge),

            const SizedBox(height: 32),

            // ─── Buttons ───────────────────────
            Text('Buttons', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            TegaButton(label: 'Primary Button', onPressed: () {}),
            const SizedBox(height: 10),
            TegaButton(label: 'Outlined Button', isOutlined: true, onPressed: () {}),
            const SizedBox(height: 10),
            TegaButton.success(label: 'Accept Ride', icon: Icons.check, onPressed: () {}),
            const SizedBox(height: 10),
            TegaButton.danger(label: 'Decline', icon: Icons.close, onPressed: () {}),
            const SizedBox(height: 10),
            TegaButton.amber(label: 'Counter Offer', icon: Icons.price_change, onPressed: () {}),
            const SizedBox(height: 10),
            TegaButton(label: 'Loading...', isLoading: true),
            const SizedBox(height: 10),
            TegaButton(label: 'Disabled', onPressed: null),

            const SizedBox(height: 32),

            // ─── Text Fields ───────────────────
            Text('Text Fields', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            const TegaTextField(
              label: 'Phone Number',
              hint: '+250 7XX XXX XXX',
              prefixIcon: Icons.phone,
            ),
            const SizedBox(height: 16),
            const TegaTextField(
              label: 'Destination',
              hint: 'Where do you want to go?',
              prefixIcon: Icons.location_on_outlined,
            ),

            const SizedBox(height: 32),

            // ─── Avatars ───────────────────────
            Text('Avatars', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            Row(
              children: [
                TegaAvatar(name: 'Amina Uwase', size: 36),
                const SizedBox(width: 12),
                TegaAvatar(name: 'Eric Nshimiyimana', size: 48, showVerifiedBadge: true),
                const SizedBox(width: 12),
                TegaAvatar(name: 'Patrick Mugisha', size: 64, showVerifiedBadge: true, isOnline: true),
                const SizedBox(width: 12),
                TegaAvatar(name: 'Sandrine M', size: 80, showVerifiedBadge: true, isOnline: true),
              ],
            ),

            const SizedBox(height: 32),

            // ─── Rating Stars ──────────────────
            Text('Rating Stars', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            const RatingStars(rating: 4.8, size: 24),
            const SizedBox(height: 8),
            const RatingStars(rating: 3.5, size: 20),
            const SizedBox(height: 8),
            const RatingStars(rating: 2.0, size: 16),

            const SizedBox(height: 32),

            // ─── Status Chips ──────────────────
            Text('Status Chips', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                StatusChip.success('Verified', icon: Icons.verified),
                StatusChip.warning('Counter Offer', icon: Icons.price_change),
                StatusChip.error('Cancelled', icon: Icons.cancel),
                StatusChip.info('In Transit', icon: Icons.route),
                StatusChip.neutral('Offline', icon: Icons.power_settings_new),
              ],
            ),

            const SizedBox(height: 32),

            // ─── Cards ────────────────────────
            Text('Cards', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            TegaCard(
              child: Row(
                children: [
                  const TegaAvatar(name: 'Amina Uwase', size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Amina Uwase', style: AppTypography.titleMedium),
                        Text('+250 788 123 456', style: AppTypography.bodySmall),
                      ],
                    ),
                  ),
                  Text('15,000 RWF', style: AppTypography.priceSmall),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ─── Driver Cards ──────────────────
            Text('Driver Card (Full)', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            DriverCard(
              driver: MockData.motoRiders[0],
              onBookStandard: () {},
              onBidJourney: () {},
              onFavourite: () {},
            ),
            const SizedBox(height: 16),

            Text('Driver Card (Compact)', style: AppTypography.headlineLarge),
            const SizedBox(height: 12),
            DriverCard(
              driver: MockData.cabDrivers[0],
              compact: true,
              onTap: () {},
            ),
            const SizedBox(height: 8),
            DriverCard(
              driver: MockData.motoRiders[1],
              compact: true,
              onTap: () {},
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  final String name;
  final Color color;

  const _ColorSwatch(this.name, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          style: AppTypography.caption,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
