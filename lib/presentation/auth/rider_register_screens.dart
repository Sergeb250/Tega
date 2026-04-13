import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../domain/providers/auth_providers.dart';
import '../../domain/providers/app_providers.dart';
import '../widgets/tega_button.dart';
import '../widgets/tega_text_field.dart';

/// Rider Registration Step 1: Personal Information
class RiderRegisterStep1Screen extends ConsumerStatefulWidget {
  const RiderRegisterStep1Screen({super.key});

  @override
  ConsumerState<RiderRegisterStep1Screen> createState() =>
      _RiderRegisterStep1ScreenState();
}

class _RiderRegisterStep1ScreenState
    extends ConsumerState<RiderRegisterStep1Screen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _dobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final regState = ref.watch(registrationProvider);
    final phone = ref.watch(authProvider).phoneNumber;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _StepHeader(
              currentStep: 1,
              totalSteps: 4,
              title: 'Personal Information',
              subtitle: 'Tell us about yourself',
              onBack: () => context.pop(),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),

                      // Profile photo
                      Center(
                        child: Stack(
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: AppColors.primarySurface,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.primary.withValues(alpha: 0.2),
                                  width: 3,
                                ),
                              ),
                              child: const Icon(
                                Icons.person,
                                size: 36,
                                color: AppColors.primary,
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.background,
                                    width: 2,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  size: 14,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      Text('Full Name *', style: AppTypography.labelLarge),
                      const SizedBox(height: 8),
                      TegaTextField(
                        controller: _nameController,
                        hintText: 'Enter your full name',
                        prefixIcon: Icons.person_outline,
                        validator: (val) {
                          if (val == null || val.trim().length < 2) {
                            return 'Please enter your full name';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      Text('Phone Number', style: AppTypography.labelLarge),
                      const SizedBox(height: 8),
                      _ReadOnlyField(
                        icon: Icons.phone_outlined,
                        value: phone.isNotEmpty ? phone : '+250 788 •••',
                      ),

                      const SizedBox(height: 20),

                      Text('National ID Number *', style: AppTypography.labelLarge),
                      const SizedBox(height: 8),
                      TegaTextField(
                        controller: _idController,
                        hintText: '1 1990 8 000 000 0 00',
                        prefixIcon: Icons.badge_outlined,
                        keyboardType: TextInputType.number,
                        validator: (val) {
                          if (val == null || val.trim().length < 10) {
                            return 'Enter a valid National ID number';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 20),

                      Text('Date of Birth *', style: AppTypography.labelLarge),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2000, 1, 1),
                            firstDate: DateTime(1960),
                            lastDate: DateTime(2006),
                          );
                          if (date != null) {
                            _dobController.text =
                                '${date.day}/${date.month}/${date.year}';
                          }
                        },
                        child: AbsorbPointer(
                          child: TegaTextField(
                            controller: _dobController,
                            hintText: 'DD/MM/YYYY',
                            prefixIcon: Icons.calendar_today_outlined,
                            validator: (val) {
                              if (val == null || val.isEmpty) {
                                return 'Please select your date of birth';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: TegaButton(
                label: 'Next: Vehicle Details',
                icon: Icons.arrow_forward_rounded,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ref.read(registrationProvider.notifier).updateRiderPersonalInfo(
                          name: _nameController.text.trim(),
                          phone: phone,
                          nationalId: _idController.text.trim(),
                          dob: _dobController.text.trim(),
                        );
                    ref.read(registrationProvider.notifier).nextStep();
                    context.go('/rider-register/step2');
                  }
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

/// Rider Registration Step 2: Vehicle Details
class RiderRegisterStep2Screen extends ConsumerStatefulWidget {
  const RiderRegisterStep2Screen({super.key});

  @override
  ConsumerState<RiderRegisterStep2Screen> createState() =>
      _RiderRegisterStep2ScreenState();
}

class _RiderRegisterStep2ScreenState
    extends ConsumerState<RiderRegisterStep2Screen> {
  final _formKey = GlobalKey<FormState>();
  final _makeController = TextEditingController();
  final _modelController = TextEditingController();
  final _plateController = TextEditingController();
  final _colorController = TextEditingController();
  final _yearController = TextEditingController();

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _plateController.dispose();
    _colorController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final regState = ref.watch(registrationProvider);
    final isMoto = regState.selectedRole == 'moto';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _StepHeader(
              currentStep: 2,
              totalSteps: 4,
              title: isMoto ? 'Motorcycle Details' : 'Vehicle Details',
              subtitle: 'Tell us about your ${isMoto ? 'bike' : 'car'}',
              onBack: () {
                ref.read(registrationProvider.notifier).previousStep();
                context.go('/rider-register/step1');
              },
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),

                      // Vehicle type display
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.primarySurface,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isMoto ? Icons.two_wheeler : Icons.directions_car,
                              color: AppColors.primary,
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isMoto ? 'Motorcycle' : 'Car / Cab',
                                  style: AppTypography.titleMedium.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                Text(
                                  'Vehicle registration required',
                                  style: AppTypography.bodySmall.copyWith(
                                    color: AppColors.primary.withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text('Vehicle Make *', style: AppTypography.labelLarge),
                      const SizedBox(height: 8),
                      TegaTextField(
                        controller: _makeController,
                        hintText: isMoto ? 'e.g. Honda, Bajaj, Yamaha' : 'e.g. Toyota, Honda',
                        prefixIcon: Icons.build_outlined,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ),

                      const SizedBox(height: 20),

                      Text('Model *', style: AppTypography.labelLarge),
                      const SizedBox(height: 8),
                      TegaTextField(
                        controller: _modelController,
                        hintText: isMoto ? 'e.g. CB125, Boxer' : 'e.g. Corolla, Fit',
                        prefixIcon: Icons.directions_car_outlined,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ),

                      const SizedBox(height: 20),

                      Text('Plate Number *', style: AppTypography.labelLarge),
                      const SizedBox(height: 8),
                      TegaTextField(
                        controller: _plateController,
                        hintText: 'RAC 234 B',
                        prefixIcon: Icons.pin_outlined,
                        textCapitalization: TextCapitalization.characters,
                        validator: (val) => val?.isEmpty ?? true ? 'Required' : null,
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Color', style: AppTypography.labelLarge),
                                const SizedBox(height: 8),
                                TegaTextField(
                                  controller: _colorController,
                                  hintText: 'Black',
                                  prefixIcon: Icons.palette_outlined,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Year', style: AppTypography.labelLarge),
                                const SizedBox(height: 8),
                                TegaTextField(
                                  controller: _yearController,
                                  hintText: '2022',
                                  prefixIcon: Icons.date_range_outlined,
                                  keyboardType: TextInputType.number,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Row(
                children: [
                  Expanded(
                    child: TegaButton(
                      label: 'Back',
                      isOutlined: true,
                      onPressed: () {
                        ref.read(registrationProvider.notifier).previousStep();
                        context.go('/rider-register/step1');
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TegaButton(
                      label: 'Next: Documents',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ref.read(registrationProvider.notifier).updateVehicleInfo(
                                make: _makeController.text.trim(),
                                model: _modelController.text.trim(),
                                plate: _plateController.text.trim(),
                                color: _colorController.text.trim(),
                                year: _yearController.text.trim(),
                              );
                          ref.read(registrationProvider.notifier).nextStep();
                          context.go('/rider-register/step3');
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

/// Rider Registration Step 3: Document Upload
class RiderRegisterStep3Screen extends ConsumerWidget {
  const RiderRegisterStep3Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regState = ref.watch(registrationProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _StepHeader(
              currentStep: 3,
              totalSteps: 4,
              title: 'Document Upload',
              subtitle: 'Upload your verification documents',
              onBack: () {
                ref.read(registrationProvider.notifier).previousStep();
                context.go('/rider-register/step2');
              },
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Info banner
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.amberSurface,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline,
                            color: AppColors.amber,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Ensure all text is readable and photos are clear.',
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // National ID
                    _DocumentUploadCard(
                      icon: Icons.badge_outlined,
                      title: 'National ID',
                      subtitle: 'Both sides required',
                      isUploaded: regState.nationalIdUploaded,
                      onUpload: () {
                        ref.read(registrationProvider.notifier)
                            .markDocumentUploaded('national_id');
                      },
                    ),
                    const SizedBox(height: 14),

                    // Driving License
                    _DocumentUploadCard(
                      icon: Icons.card_membership_outlined,
                      title: 'Driving License',
                      subtitle: 'Class A or B validity',
                      isUploaded: regState.drivingLicenseUploaded,
                      onUpload: () {
                        ref.read(registrationProvider.notifier)
                            .markDocumentUploaded('driving_license');
                      },
                    ),
                    const SizedBox(height: 14),

                    // Insurance
                    _DocumentUploadCard(
                      icon: Icons.shield_outlined,
                      title: regState.selectedRole == 'moto'
                          ? 'Bike Insurance'
                          : 'Vehicle Insurance',
                      subtitle: 'Proof of active coverage',
                      isUploaded: regState.insuranceUploaded,
                      onUpload: () {
                        ref.read(registrationProvider.notifier)
                            .markDocumentUploaded('insurance');
                      },
                    ),
                    const SizedBox(height: 14),

                    // Vehicle photo
                    _DocumentUploadCard(
                      icon: regState.selectedRole == 'moto'
                          ? Icons.two_wheeler
                          : Icons.directions_car,
                      title: 'Vehicle Photo',
                      subtitle: 'Clear photo showing plate number',
                      isUploaded: regState.vehiclePhotoUploaded,
                      onUpload: () {
                        ref.read(registrationProvider.notifier)
                            .markDocumentUploaded('vehicle_photo');
                      },
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'By submitting, you agree to TegaMoto Data Privacy Terms.',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textTertiary,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Row(
                children: [
                  Expanded(
                    child: TegaButton(
                      label: 'Back',
                      isOutlined: true,
                      onPressed: () {
                        ref.read(registrationProvider.notifier).previousStep();
                        context.go('/rider-register/step2');
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TegaButton(
                      label: 'Next: Review',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () {
                        ref.read(registrationProvider.notifier).nextStep();
                        context.go('/rider-register/step4');
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

/// Rider Registration Step 4: Review & Submit
class RiderRegisterStep4Screen extends ConsumerWidget {
  const RiderRegisterStep4Screen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regState = ref.watch(registrationProvider);
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _StepHeader(
              currentStep: 4,
              totalSteps: 4,
              title: 'Review & Submit',
              subtitle: 'Verify your information',
              onBack: () {
                ref.read(registrationProvider.notifier).previousStep();
                context.go('/rider-register/step3');
              },
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // Personal info review
                    _ReviewSection(
                      title: 'Personal Information',
                      icon: Icons.person_outline,
                      items: {
                        'Name': regState.riderName,
                        'Phone': authState.phoneNumber,
                        'National ID': regState.nationalId,
                        'Date of Birth': regState.dateOfBirth,
                      },
                    ),

                    const SizedBox(height: 16),

                    // Vehicle info review
                    _ReviewSection(
                      title: 'Vehicle Details',
                      icon: regState.selectedRole == 'moto'
                          ? Icons.two_wheeler
                          : Icons.directions_car,
                      items: {
                        'Type': regState.selectedRole == 'moto' ? 'Motorcycle' : 'Car',
                        'Make': regState.vehicleMake,
                        'Model': regState.vehicleModel,
                        'Plate': regState.plateNumber,
                        if (regState.vehicleColor.isNotEmpty)
                          'Color': regState.vehicleColor,
                        if (regState.vehicleYear.isNotEmpty)
                          'Year': regState.vehicleYear,
                      },
                    ),

                    const SizedBox(height: 16),

                    // Documents review
                    _ReviewSection(
                      title: 'Documents',
                      icon: Icons.folder_outlined,
                      items: {
                        'National ID': regState.nationalIdUploaded ? '✅ Uploaded' : '⚠️ Missing',
                        'Driving License': regState.drivingLicenseUploaded ? '✅ Uploaded' : '⚠️ Missing',
                        'Insurance': regState.insuranceUploaded ? '✅ Uploaded' : '⚠️ Missing',
                        'Vehicle Photo': regState.vehiclePhotoUploaded ? '✅ Uploaded' : '⚠️ Missing',
                      },
                    ),

                    const SizedBox(height: 24),

                    // Auto-approval notice
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.successSurface,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.verified,
                            color: AppColors.success,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Your account will be verified instantly upon submission.',
                              style: AppTypography.bodySmall.copyWith(
                                color: AppColors.success,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Row(
                children: [
                  Expanded(
                    child: TegaButton(
                      label: 'Back',
                      isOutlined: true,
                      onPressed: () {
                        ref.read(registrationProvider.notifier).previousStep();
                        context.go('/rider-register/step3');
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TegaButton.success(
                      label: 'Submit & Verify',
                      icon: Icons.check_circle_outline,
                      isLoading: regState.isSubmitting,
                      onPressed: () async {
                        final user = await ref
                            .read(registrationProvider.notifier)
                            .submitRegistration(authState.phoneNumber);

                        if (!context.mounted) return;

                        // Set user state — auto approved
                        ref.read(currentUserProvider.notifier).state = user;
                        ref.read(currentRoleProvider.notifier).state =
                            regState.selectedRole;

                        // Go directly to rider dashboard
                        context.go('/rider/home');
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════
// SHARED WIDGETS
// ═══════════════════════════════════════════════════════════

/// Step progress header
class _StepHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String subtitle;
  final VoidCallback onBack;

  const _StepHeader({
    required this.currentStep,
    required this.totalSteps,
    required this.title,
    required this.subtitle,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.cardGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Step $currentStep of $totalSteps',
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Progress bar
          Row(
            children: List.generate(totalSteps, (index) {
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(right: index < totalSteps - 1 ? 6 : 0),
                  decoration: BoxDecoration(
                    color: index < currentStep
                        ? AppColors.primary
                        : AppColors.cardGrey,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),

          const SizedBox(height: 20),
          Text(title, style: AppTypography.headlineLarge),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Read-only field display
class _ReadOnlyField extends StatelessWidget {
  final IconData icon;
  final String value;

  const _ReadOnlyField({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.cardGrey,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textTertiary),
          const SizedBox(width: 12),
          Text(
            value,
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const Spacer(),
          const Icon(Icons.check_circle, size: 18, color: AppColors.success),
        ],
      ),
    );
  }
}

/// Document upload card
class _DocumentUploadCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isUploaded;
  final VoidCallback onUpload;

  const _DocumentUploadCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isUploaded,
    required this.onUpload,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isUploaded ? null : onUpload,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: isUploaded ? AppColors.successSurface : AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isUploaded ? AppColors.success : AppColors.border,
            width: isUploaded ? 1.5 : 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isUploaded
                    ? AppColors.success.withValues(alpha: 0.1)
                    : AppColors.cardGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 24,
                color: isUploaded ? AppColors.success : AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.titleSmall),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTypography.bodySmall),
                ],
              ),
            ),
            isUploaded
                ? const Icon(Icons.check_circle, color: AppColors.success, size: 24)
                : Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primarySurface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Upload',
                      style: AppTypography.labelMedium.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}

/// Review section card
class _ReviewSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Map<String, String> items;

  const _ReviewSection({
    required this.title,
    required this.icon,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTypography.titleMedium.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...items.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    entry.key,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                  Flexible(
                    child: Text(
                      entry.value.isNotEmpty ? entry.value : '—',
                      style: AppTypography.bodyMedium.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
