import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../theme/app_colors.dart';

class MapUtils {
  MapUtils._();

  /// Create a custom marker with icon and label
  static Future<BitmapDescriptor> createCustomMarkerBitmap({
    required IconData icon,
    required Color color,
    required String label,
    bool isUser = false,
  }) async {
    const double width = 180;
    const double height = 180;
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(pictureRecorder);

    // Draw shadow
    final Paint shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    canvas.drawCircle(const Offset(width / 2, height / 2 + 55), 15, shadowPaint);

    // Draw main circle background
    final Paint bgPaint = Paint()..color = Colors.white;
    canvas.drawCircle(const Offset(width / 2, height / 2 + 50), 32, bgPaint);

    // Draw inner circle with color
    final Paint iconBgPaint = Paint()..color = color;
    canvas.drawCircle(const Offset(width / 2, height / 2 + 50), 28, iconBgPaint);

    // Draw icon
    final TextPainter textPainter = TextPainter(textDirection: TextDirection.ltr);
    textPainter.text = TextSpan(
      text: String.fromCharCode(icon.codePoint),
      style: TextStyle(
        fontSize: 34,
        fontFamily: icon.fontFamily,
        package: icon.fontPackage,
        color: Colors.white,
      ),
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(width / 2 - textPainter.width / 2, height / 2 + 50 - textPainter.height / 2),
    );

    // Draw label background if not user
    if (!isUser && label.isNotEmpty) {
      final Paint labelBgPaint = Paint()..color = AppColors.primary;
      final RRect labelRRect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: const Offset(width / 2, height / 2),
          width: 100,
          height: 32,
        ),
        const Radius.circular(8),
      );
      canvas.drawRRect(labelRRect, labelBgPaint);

      // Draw label text
      final TextPainter labelPainter = TextPainter(
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );
      labelPainter.text = TextSpan(
        text: label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
      labelPainter.layout(maxWidth: 90);
      labelPainter.paint(
        canvas,
        Offset(width / 2 - labelPainter.width / 2, height / 2 - labelPainter.height / 2),
      );
    }

    // Convert to image
    final ui.Image image = await pictureRecorder.endRecording().toImage(
      width.toInt(),
      height.toInt(),
    );
    final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return BitmapDescriptor.bytes(byteData!.buffer.asUint8List());
  }

  /// Create a pulsing user location marker
  static Future<BitmapDescriptor> createUserLocationMarker() async {
    return createCustomMarkerBitmap(
      icon: Icons.person,
      color: AppColors.primary,
      label: 'You',
      isUser: true,
    );
  }
}
