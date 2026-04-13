/// TegaMoto App Constants
class AppConstants {
  AppConstants._();

  // ─── App Info ──────────────────────────────────────────
  static const String appName = 'TegaMoto';
  static const String appTagline = 'Your Ride, Your Way';
  static const String appTaglineKiny = 'Urugendo rwawe, Uburyo bwawe';

  // ─── Map ───────────────────────────────────────────────
  static const double kigaliLat = -1.9441;
  static const double kigaliLng = 30.0619;
  static const double defaultZoom = 15.0;

  // ─── Pricing (RWF) ────────────────────────────────────
  static const int motoBaseFare = 400;
  static const int motoPricePerKm = 130;
  static const int cabBaseFare = 1000;
  static const int cabPricePerKm = 300;

  // ─── Timeouts ──────────────────────────────────────────
  static const int broadcastTimeoutSeconds = 60;
  static const int directBidTimeoutSeconds = 45;
  static const int qrTimeoutSeconds = 300;

  // ─── OTP ───────────────────────────────────────────────
  static const int otpLength = 6;
  static const String rwandaCountryCode = '+250';

  // ─── Roles ─────────────────────────────────────────────
  static const String roleClient = 'client';
  static const String roleMoto = 'moto';
  static const String roleCab = 'cab';

  // ─── Service Types ─────────────────────────────────────
  static const String serviceRide = 'ride';
  static const String serviceDelivery = 'delivery';
  static const String serviceErrand = 'errand';

  // ─── Payment Methods ──────────────────────────────────
  static const String paymentWallet = 'wallet';
  static const String paymentMtnMomo = 'MTN MoMo';
  static const String paymentAirtel = 'Airtel Money';
  static const String paymentCash = 'Cash';

  // ─── Job Statuses ─────────────────────────────────────
  static const String statusPending = 'pending';
  static const String statusAccepted = 'accepted';
  static const String statusEnRoute = 'en_route';
  static const String statusArrived = 'arrived';
  static const String statusInTransit = 'in_transit';
  static const String statusCompleted = 'completed';
  static const String statusCancelled = 'cancelled';

  // ─── Verification ──────────────────────────────────────
  static const String verificationPending = 'pending';
  static const String verificationApproved = 'approved';
  static const String verificationRejected = 'rejected';

  // ─── Layout ────────────────────────────────────────────
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 14.0;
  static const double borderRadiusLarge = 20.0;
  static const double borderRadiusXLarge = 24.0;

  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;

  static const double avatarSizeSmall = 36.0;
  static const double avatarSizeMedium = 48.0;
  static const double avatarSizeLarge = 64.0;
  static const double avatarSizeXLarge = 80.0;
}
