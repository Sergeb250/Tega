import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Star rating display widget
class RatingStars extends StatelessWidget {
  final double rating;
  final double size;
  final bool showValue;
  final bool interactive;
  final ValueChanged<int>? onRatingChanged;
  final int maxStars;

  const RatingStars({
    super.key,
    required this.rating,
    this.size = 16,
    this.showValue = true,
    this.interactive = false,
    this.onRatingChanged,
    this.maxStars = 5,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(maxStars, (index) {
          final starValue = index + 1;
          IconData icon;
          Color color;

          if (rating >= starValue) {
            icon = Icons.star_rounded;
            color = AppColors.starFilled;
          } else if (rating >= starValue - 0.5) {
            icon = Icons.star_half_rounded;
            color = AppColors.starFilled;
          } else {
            icon = Icons.star_rounded;
            color = AppColors.starEmpty;
          }

          return GestureDetector(
            onTap: interactive
                ? () => onRatingChanged?.call(starValue)
                : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: Icon(icon, color: color, size: size),
            ),
          );
        }),
        if (showValue) ...[
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontFamily: 'Outfit',
              fontSize: size * 0.75,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ],
    );
  }
}
