import 'package:flutter/material.dart';

/// TegaMoto Design System — Color Palette
/// Pulled from Stitch MCP "tega bike" project
class AppColors {
  AppColors._();

  // ─── Primary ───────────────────────────────────────────
  static const Color primary = Color(0xFF1565C0);
  static const Color primaryLight = Color(0xFF1E88E5);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color primarySurface = Color(0xFFE3F2FD);

  // ─── Background & Surface ─────────────────────────────
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF5F5F5);
  static const Color cardGrey = Color(0xFFF5F5F5);
  static const Color scaffoldBackground = Color(0xFFF8F9FA);

  // ─── Accent ────────────────────────────────────────────
  static const Color amber = Color(0xFFFFA726);
  static const Color amberLight = Color(0xFFFFCC80);
  static const Color amberSurface = Color(0xFFFFF3E0);

  // ─── Semantic ──────────────────────────────────────────
  static const Color success = Color(0xFF43A047);
  static const Color successLight = Color(0xFFC8E6C9);
  static const Color successSurface = Color(0xFFE8F5E9);
  static const Color error = Color(0xFFE53935);
  static const Color errorLight = Color(0xFFEF9A9A);
  static const Color errorSurface = Color(0xFFFFEBEE);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF29B6F6);

  // ─── Text ──────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textTertiary = Color(0xFF9E9E9E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnDark = Color(0xFFFFFFFF);

  // ─── Border & Divider ─────────────────────────────────
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);

  // ─── Overlay ───────────────────────────────────────────
  static const Color overlay = Color(0x80000000);
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  // ─── Star Rating ───────────────────────────────────────
  static const Color starFilled = Color(0xFFFFA726);
  static const Color starEmpty = Color(0xFFBDBDBD);

  // ─── Map Markers ───────────────────────────────────────
  static const Color markerMoto = Color(0xFF1565C0);
  static const Color markerCab = Color(0xFF0D47A1);
  static const Color markerPickup = Color(0xFF43A047);
  static const Color markerDrop = Color(0xFFE53935);

  // ─── Gradient ──────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1565C0), Color(0xFF1E88E5)],
  );

  static const LinearGradient walletGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0D47A1), Color(0xFF1565C0), Color(0xFF1E88E5)],
  );

  static const LinearGradient earningsGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1565C0), Color(0xFF42A5F5)],
  );
}
