import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../data/mock/mock_data.dart';
import '../../domain/providers/app_providers.dart';
import '../widgets/tega_text_field.dart';

class LocationSelectionScreen extends ConsumerStatefulWidget {
  final bool isPickup;

  const LocationSelectionScreen({
    super.key,
    this.isPickup = false,
  });

  @override
  ConsumerState<LocationSelectionScreen> createState() => _LocationSelectionScreenState();
}

class _LocationSelectionScreenState extends ConsumerState<LocationSelectionScreen> {
  final _searchController = TextEditingController();
  List<dynamic> _suggestions = [];

  @override
  void initState() {
    super.initState();
    _suggestions = MockData.recentDestinations;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.close),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.cardGrey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    widget.isPickup ? 'Set Pickup' : 'Where to?',
                    style: AppTypography.titleLarge,
                  ),
                ],
              ),
            ),

            // Search Box
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.circle, size: 12, color: AppColors.primary),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            'My Current Location (Kigali)',
                            style: AppTypography.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 5, top: 4, bottom: 4),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(':', style: TextStyle(color: AppColors.textTertiary)),
                      ),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 16, color: AppColors.error),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            autofocus: true,
                            decoration: InputDecoration(
                              hintText: 'Enter destination',
                              hintStyle: AppTypography.bodyMedium.copyWith(
                                color: AppColors.textTertiary,
                              ),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            onChanged: (val) {
                              setState(() {
                                _suggestions = MockData.recentDestinations
                                    .where((d) => d.name.toLowerCase().contains(val.toLowerCase()))
                                    .toList();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Suggestions List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _suggestions.length,
                itemBuilder: (context, index) {
                  final suggestion = _suggestions[index];
                  return ListTile(
                    onTap: () {
                      if (widget.isPickup) {
                        ref.read(pickupLocationProvider.notifier).state = suggestion;
                      } else {
                        ref.read(destinationLocationProvider.notifier).state = suggestion;
                        // For demo, if destination set, go to preview
                        context.push(AppRoutes.clientBookingPreview);
                      }
                    },
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.primarySurface,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.location_on, color: AppColors.primary, size: 20),
                    ),
                    title: Text(suggestion.name, style: AppTypography.titleMedium),
                    subtitle: Text('Kigali, Rwanda', style: AppTypography.bodySmall),
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
