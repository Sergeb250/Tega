/// Route path constants for GoRouter
class AppRoutes {
  AppRoutes._();

  // ─── Auth ──────────────────────────────────────────────
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String phoneLogin = '/phone-login';
  static const String otp = '/otp';
  static const String clientRegister = '/client-register';
  static const String roleSelect = '/role-select';

  // ─── Rider Registration ────────────────────────────────
  static const String riderRegisterStep1 = '/rider-register/step1';
  static const String riderRegisterStep2 = '/rider-register/step2';
  static const String riderRegisterStep3 = '/rider-register/step3';
  static const String riderRegisterStep4 = '/rider-register/step4';
  static const String riderPending = '/rider-pending';

  // ─── Client ────────────────────────────────────────────
  static const String clientHome = '/client/home';
  static const String clientBookingPickup = '/client/booking/pickup';
  static const String clientBookingDestination = '/client/booking/destination';
  static const String clientBookingPreview = '/client/booking/preview';
  static const String clientBroadcast = '/client/broadcast';
  static const String clientWaiting = '/client/waiting';
  static const String clientQrPair = '/client/qr-pair';
  static const String clientTracking = '/client/tracking';
  static const String clientPayment = '/client/payment';
  static const String clientRating = '/client/rating';
  static const String clientRidesHistory = '/client/rides-history';
  static const String clientWallet = '/client/wallet';
  static const String clientFavourites = '/client/favourites';
  static const String clientProfile = '/client/profile';

  // ─── Rider ─────────────────────────────────────────────
  static const String riderHome = '/rider/home';
  static const String riderJobCard = '/rider/job-card';
  static const String riderActiveJob = '/rider/active-job';
  static const String riderJobComplete = '/rider/job-complete';
  static const String riderRating = '/rider/rating';
  static const String riderEarnings = '/rider/earnings';
  static const String riderHistory = '/rider/history';
  static const String riderProfile = '/rider/profile';

  // ─── AI ────────────────────────────────────────────────
  static const String aiAssistant = '/ai-assistant';

  // ─── Component Showcase (Dev) ──────────────────────────
  static const String componentShowcase = '/dev/components';
}
