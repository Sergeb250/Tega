import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/models.dart';
import '../../data/mock/mock_data.dart';

/// ─── AUTH STATE ──────────────────────────────────────────
enum AuthStatus { initial, loading, otpSent, verifying, authenticated, error }

class AuthState {
  final AuthStatus status;
  final String phoneNumber;
  final String otpCode;
  final String? errorMessage;
  final String? userId;
  final bool isNewUser;

  const AuthState({
    this.status = AuthStatus.initial,
    this.phoneNumber = '',
    this.otpCode = '',
    this.errorMessage,
    this.userId,
    this.isNewUser = false,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? phoneNumber,
    String? otpCode,
    String? errorMessage,
    String? userId,
    bool? isNewUser,
  }) {
    return AuthState(
      status: status ?? this.status,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      otpCode: otpCode ?? this.otpCode,
      errorMessage: errorMessage,
      userId: userId ?? this.userId,
      isNewUser: isNewUser ?? this.isNewUser,
    );
  }
}

/// ─── AUTH NOTIFIER ──────────────────────────────────────
class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  /// Send OTP to phone number (simulated)
  Future<void> sendOtp(String phone) async {
    state = state.copyWith(
      status: AuthStatus.loading,
      phoneNumber: phone,
    );

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    state = state.copyWith(status: AuthStatus.otpSent);
  }

  /// Verify OTP code (simulated — always succeeds)
  Future<bool> verifyOtp(String code) async {
    state = state.copyWith(
      status: AuthStatus.verifying,
      otpCode: code,
    );

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1200));

    // Check if this phone number is already registered
    final existingUser = MockData.clients.where(
      (c) => c.phone == state.phoneNumber,
    );

    if (existingUser.isNotEmpty) {
      // Existing user — go to dashboard
      state = state.copyWith(
        status: AuthStatus.authenticated,
        userId: existingUser.first.id,
        isNewUser: false,
      );
      return false; // not new
    } else {
      // New user — go to registration
      state = state.copyWith(
        status: AuthStatus.authenticated,
        userId: 'new_${DateTime.now().millisecondsSinceEpoch}',
        isNewUser: true,
      );
      return true; // is new
    }
  }

  /// Resend OTP
  Future<void> resendOtp() async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future.delayed(const Duration(seconds: 1));
    state = state.copyWith(status: AuthStatus.otpSent);
  }

  /// Reset auth state
  void reset() {
    state = const AuthState();
  }
}

/// ─── REGISTRATION STATE ─────────────────────────────────
class RegistrationState {
  final String selectedRole; // 'client', 'moto', 'cab'
  final int currentStep; // 1-4 for rider, single step for client

  // Client fields
  final String fullName;
  final String email;

  // Rider Step 1: Personal Info
  final String riderName;
  final String riderPhone;
  final String nationalId;
  final String dateOfBirth;

  // Rider Step 2: Vehicle Info
  final String vehicleType; // 'moto' or 'cab'
  final String vehicleMake;
  final String vehicleModel;
  final String plateNumber;
  final String vehicleColor;
  final String vehicleYear;

  // Rider Step 3: Documents
  final bool nationalIdUploaded;
  final bool drivingLicenseUploaded;
  final bool insuranceUploaded;
  final bool vehiclePhotoUploaded;

  // State
  final bool isSubmitting;
  final bool isComplete;

  const RegistrationState({
    this.selectedRole = 'client',
    this.currentStep = 1,
    this.fullName = '',
    this.email = '',
    this.riderName = '',
    this.riderPhone = '',
    this.nationalId = '',
    this.dateOfBirth = '',
    this.vehicleType = 'moto',
    this.vehicleMake = '',
    this.vehicleModel = '',
    this.plateNumber = '',
    this.vehicleColor = '',
    this.vehicleYear = '',
    this.nationalIdUploaded = false,
    this.drivingLicenseUploaded = false,
    this.insuranceUploaded = false,
    this.vehiclePhotoUploaded = false,
    this.isSubmitting = false,
    this.isComplete = false,
  });

  RegistrationState copyWith({
    String? selectedRole,
    int? currentStep,
    String? fullName,
    String? email,
    String? riderName,
    String? riderPhone,
    String? nationalId,
    String? dateOfBirth,
    String? vehicleType,
    String? vehicleMake,
    String? vehicleModel,
    String? plateNumber,
    String? vehicleColor,
    String? vehicleYear,
    bool? nationalIdUploaded,
    bool? drivingLicenseUploaded,
    bool? insuranceUploaded,
    bool? vehiclePhotoUploaded,
    bool? isSubmitting,
    bool? isComplete,
  }) {
    return RegistrationState(
      selectedRole: selectedRole ?? this.selectedRole,
      currentStep: currentStep ?? this.currentStep,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      riderName: riderName ?? this.riderName,
      riderPhone: riderPhone ?? this.riderPhone,
      nationalId: nationalId ?? this.nationalId,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleMake: vehicleMake ?? this.vehicleMake,
      vehicleModel: vehicleModel ?? this.vehicleModel,
      plateNumber: plateNumber ?? this.plateNumber,
      vehicleColor: vehicleColor ?? this.vehicleColor,
      vehicleYear: vehicleYear ?? this.vehicleYear,
      nationalIdUploaded: nationalIdUploaded ?? this.nationalIdUploaded,
      drivingLicenseUploaded: drivingLicenseUploaded ?? this.drivingLicenseUploaded,
      insuranceUploaded: insuranceUploaded ?? this.insuranceUploaded,
      vehiclePhotoUploaded: vehiclePhotoUploaded ?? this.vehiclePhotoUploaded,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isComplete: isComplete ?? this.isComplete,
    );
  }
}

/// ─── REGISTRATION NOTIFIER ──────────────────────────────
class RegistrationNotifier extends StateNotifier<RegistrationState> {
  RegistrationNotifier() : super(const RegistrationState());

  void selectRole(String role) {
    state = state.copyWith(selectedRole: role);
  }

  void updateClientInfo({String? fullName, String? email}) {
    state = state.copyWith(fullName: fullName, email: email);
  }

  void updateRiderPersonalInfo({
    String? name,
    String? phone,
    String? nationalId,
    String? dob,
  }) {
    state = state.copyWith(
      riderName: name,
      riderPhone: phone,
      nationalId: nationalId,
      dateOfBirth: dob,
    );
  }

  void updateVehicleInfo({
    String? type,
    String? make,
    String? model,
    String? plate,
    String? color,
    String? year,
  }) {
    state = state.copyWith(
      vehicleType: type,
      vehicleMake: make,
      vehicleModel: model,
      plateNumber: plate,
      vehicleColor: color,
      vehicleYear: year,
    );
  }

  void markDocumentUploaded(String docType) {
    switch (docType) {
      case 'national_id':
        state = state.copyWith(nationalIdUploaded: true);
      case 'driving_license':
        state = state.copyWith(drivingLicenseUploaded: true);
      case 'insurance':
        state = state.copyWith(insuranceUploaded: true);
      case 'vehicle_photo':
        state = state.copyWith(vehiclePhotoUploaded: true);
    }
  }

  void goToStep(int step) {
    state = state.copyWith(currentStep: step);
  }

  void nextStep() {
    state = state.copyWith(currentStep: state.currentStep + 1);
  }

  void previousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  /// Submit registration — auto-approve as per requirements
  Future<AppUser> submitRegistration(String phone) async {
    state = state.copyWith(isSubmitting: true);

    // Simulate submission delay
    await Future.delayed(const Duration(seconds: 2));

    final role = state.selectedRole;
    final name = role == 'client' ? state.fullName : state.riderName;

    // Create verified user immediately (no admin review)
    final user = AppUser(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name.isNotEmpty ? name : 'TegaMoto User',
      phone: phone,
      role: role,
      verificationStatus: 'approved', // auto-approved!
      rating: 5.0,
      walletBalance: role == 'client' ? 5000 : 0,
    );

    state = state.copyWith(isSubmitting: false, isComplete: true);
    return user;
  }

  void reset() {
    state = const RegistrationState();
  }
}

/// ─── PROVIDERS ──────────────────────────────────────────
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);

final registrationProvider =
    StateNotifierProvider<RegistrationNotifier, RegistrationState>(
  (ref) => RegistrationNotifier(),
);
