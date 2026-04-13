// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'TegaMoto';

  @override
  String get welcome => 'Welcome';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get getStarted => 'Get Started';

  @override
  String get verifyPhone => 'Verify Phone';

  @override
  String get enterOtp => 'Enter OTP code';

  @override
  String get whereTo => 'Where to?';

  @override
  String get searching => 'Searching for nearby drivers...';

  @override
  String get qrPair => 'Scan to Ride';

  @override
  String get tracking => 'Live Tracking';

  @override
  String get payment => 'Payment';
}
