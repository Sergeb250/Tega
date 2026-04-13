import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

enum TegaButtonVariant { primary, secondary, success, danger, amber }

/// Primary and outlined buttons matching TegaMoto design
class TegaButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final TegaButtonVariant variant;
  final bool isOutlined;
  final bool isLoading;
  final IconData? icon;
  final Color? color;
  final Color? textColor;
  final double? width;
  final double height;
  final double borderRadius;
  final EdgeInsets? padding;

  const TegaButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = TegaButtonVariant.primary,
    this.isOutlined = false,
    this.isLoading = false,
    this.icon,
    this.color,
    this.textColor,
    this.width,
    this.height = 56,
    this.borderRadius = 14,
    this.padding,
  });

  /// Success variant
  factory TegaButton.success({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    IconData? icon,
  }) {
    return TegaButton(
      label: label,
      onPressed: onPressed,
      isLoading: isLoading,
      icon: icon,
      color: AppColors.success,
    );
  }

  /// Danger variant
  factory TegaButton.danger({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    IconData? icon,
  }) {
    return TegaButton(
      label: label,
      onPressed: onPressed,
      isLoading: isLoading,
      icon: icon,
      color: AppColors.error,
    );
  }

  /// Amber variant
  factory TegaButton.amber({
    required String label,
    VoidCallback? onPressed,
    bool isLoading = false,
    IconData? icon,
  }) {
    return TegaButton(
      label: label,
      onPressed: onPressed,
      isLoading: isLoading,
      icon: icon,
      color: AppColors.amber,
      textColor: AppColors.textPrimary,
    );
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor = color ?? AppColors.primary;
    bool effectiveOutlined = isOutlined || variant == TegaButtonVariant.secondary;
    
    switch (variant) {
      case TegaButtonVariant.success:
        bgColor = AppColors.success;
        break;
      case TegaButtonVariant.danger:
        bgColor = AppColors.error;
        break;
      case TegaButtonVariant.amber:
        bgColor = AppColors.amber;
        break;
      case TegaButtonVariant.secondary:
        bgColor = AppColors.primary;
        break;
      default:
        break;
    }

    final fgColor = textColor ?? (effectiveOutlined ? bgColor : AppColors.textOnPrimary);

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: effectiveOutlined
          ? OutlinedButton(
              onPressed: isLoading ? null : () {
                HapticFeedback.lightImpact();
                onPressed?.call();
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: fgColor,
                side: BorderSide(color: damping(bgColor), width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(borderRadius),
                ),
                padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
              ),
              child: _buildChild(fgColor),
            )
          : ElevatedButton(
              onPressed: isLoading ? null : () {
                HapticFeedback.lightImpact();
                onPressed?.call();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: bgColor,
                foregroundColor: fgColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(borderRadius),
                ),
                padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
              ),
              child: _buildChild(fgColor),
            ),
    );
  }

  Color damping(Color c) => c == AppColors.primary && variant == TegaButtonVariant.secondary 
      ? AppColors.textSecondary.withValues(alpha: 0.3) 
      : c;

  Widget _buildChild(Color fgColor) {
    if (isLoading) {
      return SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(fgColor),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Text(label, style: AppTypography.buttonLarge.copyWith(color: fgColor)),
        ],
      );
    }

    return Text(label, style: AppTypography.buttonLarge.copyWith(color: fgColor));
  }
}
