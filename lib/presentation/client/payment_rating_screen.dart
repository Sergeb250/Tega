import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../widgets/widgets.dart';

class PaymentRatingScreen extends StatefulWidget {
  const PaymentRatingScreen({super.key});

  @override
  State<PaymentRatingScreen> createState() => _PaymentRatingScreenState();
}

class _PaymentRatingScreenState extends State<PaymentRatingScreen> {
  int _rating = 0;
  final List<String> _tags = ['On Time', 'Polite', 'Safe Driving', 'Good Vehicle'];
  final Set<String> _selectedTags = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              
              // Success Icon
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 48),
              ),
              const SizedBox(height: 32),
              
              Text('Arrived Safely!', style: AppTypography.displayMedium),
              const SizedBox(height: 8),
              Text(
                '1,200 RWF has been deducted from your wallet.',
                textAlign: TextAlign.center,
                style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
              ),
              
              const SizedBox(height: 48),
              
              // Rating
              Text('Rate your ride with Eric', style: AppTypography.titleLarge),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: () => setState(() => _rating = index + 1),
                    icon: Icon(
                      index < _rating ? Icons.star : Icons.star_border,
                      color: index < _rating ? Colors.amber : AppColors.textTertiary,
                      size: 40,
                    ),
                  );
                }),
              ),
              
              const SizedBox(height: 24),
              
              // Tags
              if (_rating > 0) ...[
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: _tags.map((tag) {
                    final isSelected = _selectedTags.contains(tag);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSelected) _selectedTags.remove(tag);
                          else _selectedTags.add(tag);
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.primary : AppColors.cardGrey,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          tag,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
              
              const Spacer(),
              
              TegaButton(
                label: 'Finish',
                onPressed: () {
                  context.go('/client/home');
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
