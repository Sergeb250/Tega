import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/app_utils.dart';

/// Circular avatar with verified badge overlay
class TegaAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final double size;
  final bool showVerifiedBadge;
  final bool isOnline;

  const TegaAvatar({
    super.key,
    this.imageUrl,
    required this.name,
    this.size = 48,
    this.showVerifiedBadge = false,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + (showVerifiedBadge ? 4 : 0),
      height: size + (showVerifiedBadge ? 4 : 0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Avatar
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primarySurface,
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
                width: 2,
              ),
              image: imageUrl != null
                  ? DecorationImage(
                      image: NetworkImage(imageUrl!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: imageUrl == null
                ? Center(
                    child: Text(
                      AppUtils.getInitials(name),
                      style: AppTypography.titleLarge.copyWith(
                        color: AppColors.primary,
                        fontSize: size * 0.35,
                      ),
                    ),
                  )
                : null,
          ),

          // Verified Badge
          if (showVerifiedBadge)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: size * 0.35,
                height: size * 0.35,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child: Icon(
                  Icons.check,
                  color: AppColors.textOnPrimary,
                  size: size * 0.2,
                ),
              ),
            ),

          // Online indicator
          if (isOnline)
            Positioned(
              top: 0,
              right: showVerifiedBadge ? 4 : 0,
              child: Container(
                width: size * 0.25,
                height: size * 0.25,
                decoration: BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
