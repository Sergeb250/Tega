import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

import '../../data/models/models.dart';
import 'tega_avatar.dart';
import 'rating_stars.dart';
import 'status_chip.dart';

/// Full driver profile card used across multiple screens
class DriverCard extends StatelessWidget {
  final Driver driver;
  final VoidCallback? onTap;
  final VoidCallback? onBookStandard;
  final VoidCallback? onBidJourney;
  final VoidCallback? onFavourite;
  final bool isFavourite;
  final bool showActions;
  final bool compact;

  const DriverCard({
    super.key,
    required this.driver,
    this.onTap,
    this.onBookStandard,
    this.onBidJourney,
    this.onFavourite,
    this.isFavourite = false,
    this.showActions = true,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (compact) return _buildCompact(context);
    return _buildFull(context);
  }

  Widget _buildFull(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header row
          Row(
            children: [
              TegaAvatar(
                name: driver.name,
                size: 56,
                showVerifiedBadge: driver.verified,
                isOnline: driver.online,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(driver.name, style: AppTypography.titleLarge),
                    const SizedBox(height: 4),
                    RatingStars(rating: driver.rating, size: 16),
                    const SizedBox(height: 4),
                    Text(
                      '${driver.trips} trips completed',
                      style: AppTypography.bodySmall,
                    ),
                  ],
                ),
              ),
              if (onFavourite != null)
                IconButton(
                  onPressed: onFavourite,
                  icon: Icon(
                    isFavourite ? Icons.favorite : Icons.favorite_border,
                    color: isFavourite ? AppColors.error : AppColors.textTertiary,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),

          // Vehicle info
          Row(
            children: [
              Icon(
                driver.role == 'moto' ? Icons.two_wheeler : Icons.directions_car,
                size: 20,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(driver.vehicle, style: AppTypography.bodyMedium),
              if (driver.vehicleColor != null) ...[
                const SizedBox(width: 8),
                Text('• ${driver.vehicleColor}', style: AppTypography.bodySmall),
              ],
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.cardGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  driver.plate,
                  style: AppTypography.labelMedium.copyWith(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Service types chips
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: driver.serviceTypes.map((type) {
              return StatusChip.info(
                type == 'ride' ? 'Rides' : type == 'delivery' ? 'Delivery' : 'Errands',
                icon: type == 'ride'
                    ? Icons.two_wheeler
                    : type == 'delivery'
                        ? Icons.inventory_2_outlined
                        : Icons.shopping_bag_outlined,
              );
            }).toList(),
          ),

          const SizedBox(height: 12),

          // Stats row
          Row(
            children: [
              _StatItem(
                icon: Icons.check_circle_outline,
                label: 'Acceptance',
                value: '${(driver.acceptanceRate * 100).toInt()}%',
              ),
              const SizedBox(width: 16),
              _StatItem(
                icon: Icons.timer_outlined,
                label: 'Avg. Response',
                value: '${driver.avgResponseTime}s',
              ),
            ],
          ),

          // Action buttons
          if (showActions) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: OutlinedButton(
                      onPressed: onBidJourney,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: const BorderSide(color: AppColors.primary, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Bid a Journey',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      onPressed: onBookStandard,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.textOnPrimary,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('Book Standard',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCompact(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Row(
          children: [
            TegaAvatar(
              name: driver.name,
              size: 44,
              showVerifiedBadge: driver.verified,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(driver.name, style: AppTypography.titleSmall),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      RatingStars(rating: driver.rating, size: 12),
                      const SizedBox(width: 8),
                      Text('${driver.trips} trips', style: AppTypography.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  driver.vehicle,
                  style: AppTypography.labelSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  driver.plate,
                  style: AppTypography.labelSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.textTertiary),
        const SizedBox(width: 4),
        Text(
          '$label: ',
          style: AppTypography.bodySmall,
        ),
        Text(
          value,
          style: AppTypography.labelMedium.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
