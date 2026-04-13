import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

/// Colored status label chip
class StatusChip extends StatelessWidget {
  final String label;
  final StatusChipType type;
  final IconData? icon;

  const StatusChip({
    super.key,
    required this.label,
    this.type = StatusChipType.info,
    this.icon,
  });

  factory StatusChip.success(String label, {IconData? icon}) =>
      StatusChip(label: label, type: StatusChipType.success, icon: icon);

  factory StatusChip.warning(String label, {IconData? icon}) =>
      StatusChip(label: label, type: StatusChipType.warning, icon: icon);

  factory StatusChip.error(String label, {IconData? icon}) =>
      StatusChip(label: label, type: StatusChipType.error, icon: icon);

  factory StatusChip.info(String label, {IconData? icon}) =>
      StatusChip(label: label, type: StatusChipType.info, icon: icon);

  factory StatusChip.neutral(String label, {IconData? icon}) =>
      StatusChip(label: label, type: StatusChipType.neutral, icon: icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: _textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: AppTypography.labelSmall.copyWith(
              color: _textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Color get _backgroundColor {
    switch (type) {
      case StatusChipType.success:
        return AppColors.successSurface;
      case StatusChipType.warning:
        return AppColors.amberSurface;
      case StatusChipType.error:
        return AppColors.errorSurface;
      case StatusChipType.info:
        return AppColors.primarySurface;
      case StatusChipType.neutral:
        return AppColors.cardGrey;
    }
  }

  Color get _textColor {
    switch (type) {
      case StatusChipType.success:
        return AppColors.success;
      case StatusChipType.warning:
        return const Color(0xFFE65100);
      case StatusChipType.error:
        return AppColors.error;
      case StatusChipType.info:
        return AppColors.primary;
      case StatusChipType.neutral:
        return AppColors.textSecondary;
    }
  }
}

enum StatusChipType { success, warning, error, info, neutral }
