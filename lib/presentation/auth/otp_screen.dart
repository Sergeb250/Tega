import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/app_utils.dart';
import '../../domain/providers/auth_providers.dart';
import '../../domain/providers/app_providers.dart';
import '../widgets/tega_button.dart';

/// OTP verification screen matching Stitch MCP design
/// "We sent a 4-digit code to +250 788 ••• •••"
class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen>
    with SingleTickerProviderStateMixin {
  final List<TextEditingController> _otpControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  late AnimationController _animController;
  late Animation<double> _fadeIn;
  Timer? _resendTimer;
  int _resendCountdown = 30;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();

    _fadeIn = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOut,
    );

    _startResendTimer();
  }

  void _startResendTimer() {
    _resendCountdown = 30;
    _canResend = false;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _resendCountdown--;
          if (_resendCountdown <= 0) {
            _canResend = true;
            timer.cancel();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    _animController.dispose();
    super.dispose();
  }

  String get _otpCode => _otpControllers.map((c) => c.text).join();

  void _onOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    // Auto-submit when all 4 digits entered
    if (_otpCode.length == 4) {
      _verifyOtp();
    }
  }

  Future<void> _verifyOtp() async {
    final isNew = await ref.read(authProvider.notifier).verifyOtp(_otpCode);
    if (!mounted) return;

    if (isNew) {
      // New user → role selection
      context.go('/role-select');
    } else {
      // Existing user → set user and go to dashboard
      final authState = ref.read(authProvider);
      final role = ref.read(currentRoleProvider) ?? 'client';

      // Set mock user
      ref.read(currentUserProvider.notifier).state =
          ref.read(authProvider).phoneNumber.contains('788')
              ? ref.read(currentUserProvider)
              : null;

      if (role == 'client') {
        context.go('/client/home');
      } else {
        context.go('/rider/home');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final maskedPhone = AppUtils.maskPhone(authState.phoneNumber);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: FadeTransition(
            opacity: _fadeIn,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                // Back button
                IconButton(
                  onPressed: () {
                    ref.read(authProvider.notifier).reset();
                    context.pop();
                  },
                  icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.cardGrey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const Spacer(flex: 1),

                // Lock icon
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.primarySurface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.sms_outlined,
                    size: 32,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 28),

                // Title
                Text('Verification', style: AppTypography.displayMedium),
                const SizedBox(height: 10),
                Text.rich(
                  TextSpan(
                    text: 'We sent a 4-digit code to ',
                    style: AppTypography.bodyLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    children: [
                      TextSpan(
                        text: maskedPhone,
                        style: AppTypography.bodyLarge.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // OTP Input Boxes
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (index) {
                    return Container(
                      width: 64,
                      height: 64,
                      margin: EdgeInsets.only(right: index < 3 ? 16 : 0),
                      child: TextFormField(
                        controller: _otpControllers[index],
                        focusNode: _focusNodes[index],
                        onChanged: (val) => _onOtpChanged(index, val),
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1,
                        style: AppTypography.displaySmall.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: _otpControllers[index].text.isNotEmpty
                              ? AppColors.primarySurface
                              : AppColors.cardGrey,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: _otpControllers[index].text.isNotEmpty
                                  ? AppColors.primary
                                  : AppColors.border,
                              width: _otpControllers[index].text.isNotEmpty
                                  ? 1.5
                                  : 0.5,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(
                              color: _otpControllers[index].text.isNotEmpty
                                  ? AppColors.primary
                                  : AppColors.border,
                              width: _otpControllers[index].text.isNotEmpty
                                  ? 1.5
                                  : 0.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: const BorderSide(
                              color: AppColors.primary,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 32),

                // Resend code
                Center(
                  child: _canResend
                      ? TextButton(
                          onPressed: () {
                            ref.read(authProvider.notifier).resendOtp();
                            _startResendTimer();
                          },
                          child: Text(
                            'Resend Code',
                            style: AppTypography.labelLarge.copyWith(
                              color: AppColors.primary,
                            ),
                          ),
                        )
                      : Text(
                          'Didn\'t receive the code? Resend in ${_resendCountdown}s',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                ),

                const Spacer(flex: 2),

                // Verify button
                TegaButton(
                  label: 'Verify',
                  icon: Icons.check_rounded,
                  isLoading: authState.status == AuthStatus.verifying,
                  onPressed: _otpCode.length == 4 ? _verifyOtp : null,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
