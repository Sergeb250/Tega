import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../domain/providers/auth_providers.dart';
import '../widgets/tega_button.dart';

/// Role selection screen — Client vs Moto Rider vs Cab Driver
class RoleSelectScreen extends ConsumerWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regState = ref.watch(registrationProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.cardGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 32),

              Text('How will you use\nTegaMoto?', style: AppTypography.displayMedium),
              const SizedBox(height: 8),
              Text(
                'Select your role to get started.',
                style: AppTypography.bodyLarge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 36),

              // Role cards
              _RoleCard(
                icon: Icons.person_outline,
                title: 'Client',
                subtitle: 'Book rides, deliveries & errands',
                description: 'Find nearby moto riders and cab drivers instantly.',
                isSelected: regState.selectedRole == 'client',
                onTap: () {
                  HapticFeedback.selectionClick();
                  ref.read(registrationProvider.notifier).selectRole('client');
                },
              ),
              const SizedBox(height: 14),
              _RoleCard(
                icon: Icons.two_wheeler,
                title: 'Moto Rider',
                subtitle: 'Earn money riding your motorcycle',
                description: 'Accept rides and deliveries on your own schedule.',
                isSelected: regState.selectedRole == 'moto',
                onTap: () {
                  HapticFeedback.selectionClick();
                  ref.read(registrationProvider.notifier).selectRole('moto');
                },
              ),
              const SizedBox(height: 14),
              _RoleCard(
                icon: Icons.directions_car,
                title: 'Cab Driver',
                subtitle: 'Drive passengers in your car',
                description: 'Premium rides with higher earnings per trip.',
                isSelected: regState.selectedRole == 'cab',
                onTap: () {
                  HapticFeedback.selectionClick();
                  ref.read(registrationProvider.notifier).selectRole('cab');
                },
              ),

              const Spacer(),

              TegaButton(
                label: 'Continue',
                icon: Icons.arrow_forward_rounded,
                onPressed: () {
                  final role = regState.selectedRole;
                  if (role == 'client') {
                    context.go('/client-register');
                  } else {
                    ref.read(registrationProvider.notifier).goToStep(1);
                    context.go('/rider-register/step1');
                  }
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primarySurface : AppColors.background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 0.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            // Icon
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.cardGrey,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                size: 24,
                color: isSelected ? Colors.white : AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 16),
            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.titleLarge.copyWith(
                      color: isSelected ? AppColors.primary : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTypography.bodySmall.copyWith(
                      color: isSelected
                          ? AppColors.primary.withValues(alpha: 0.7)
                          : AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            // Check
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.primary : AppColors.cardGrey,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                  width: isSelected ? 0 : 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
