import 'package:intl/intl.dart';

/// Utility helpers and formatters
class AppUtils {
  AppUtils._();

  /// Format price in RWF with thousands separator
  static String formatRWF(int amount) {
    final formatter = NumberFormat('#,###', 'en');
    return '${formatter.format(amount)} RWF';
  }

  /// Format price without currency label
  static String formatNumber(int amount) {
    final formatter = NumberFormat('#,###', 'en');
    return formatter.format(amount);
  }

  /// Format distance in km
  static String formatDistance(double km) {
    return '${km.toStringAsFixed(1)} km';
  }

  /// Format duration in minutes
  static String formatDuration(int minutes) {
    if (minutes < 60) return '$minutes min';
    final hours = minutes ~/ 60;
    final mins = minutes % 60;
    return '${hours}h ${mins}min';
  }

  /// Format phone number with country code
  static String formatPhone(String phone) {
    if (phone.startsWith('+250')) return phone;
    return '+250$phone';
  }

  /// Calculate moto price
  static int calculateMotoPrice(double distanceKm) {
    return 400 + (130 * distanceKm).round();
  }

  /// Calculate cab price
  static int calculateCabPrice(double distanceKm) {
    return 1000 + (300 * distanceKm).round();
  }

  /// Format date for display
  static String formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  /// Format time for display
  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  /// Format date and time
  static String formatDateTime(DateTime date) {
    return DateFormat('MMM dd, yyyy HH:mm').format(date);
  }

  /// Get greeting based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  /// Get greeting in Kinyarwanda
  static String getGreetingKiny() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Mwaramutse';
    if (hour < 17) return 'Mwiriwe';
    return 'Mwiriwe';
  }

  /// Generate initials from name
  static String getInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  /// Mask phone number for display
  static String maskPhone(String phone) {
    if (phone.length < 6) return phone;
    return '${phone.substring(0, 4)}****${phone.substring(phone.length - 3)}';
  }
}
