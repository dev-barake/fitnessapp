import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class ActivityRingsPainter extends CustomPainter {
  final double stepsProgress;
  final double minutesProgress;
  final double caloriesProgress;
  final double distanceProgress;

  ActivityRingsPainter({
    required this.stepsProgress,
    required this.minutesProgress,
    required this.caloriesProgress,
    required this.distanceProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final rings = [
      _Ring(122, AppTheme.primary, stepsProgress),
      _Ring(101, AppTheme.green, minutesProgress),
      _Ring(80, AppTheme.orange, caloriesProgress),
      _Ring(59, AppTheme.purple, distanceProgress),
    ];

    for (final ring in rings) {
      final trackPaint = Paint()
        ..color = ring.color.withValues(alpha: 0.14)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round;

      final progressPaint = Paint()
        ..color = ring.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round;

      canvas.drawCircle(center, ring.radius, trackPaint);

      final rect = Rect.fromCircle(center: center, radius: ring.radius);
      final sweep = 2 * math.pi * ring.progress.clamp(0.0, 1.0);

      canvas.drawArc(rect, -math.pi / 2, sweep, false, progressPaint);
    }
  }

  @override
  bool shouldRepaint(covariant ActivityRingsPainter oldDelegate) {
    return oldDelegate.stepsProgress != stepsProgress ||
        oldDelegate.minutesProgress != minutesProgress ||
        oldDelegate.caloriesProgress != caloriesProgress ||
        oldDelegate.distanceProgress != distanceProgress;
  }
}

class _Ring {
  final double radius;
  final Color color;
  final double progress;

  const _Ring(this.radius, this.color, this.progress);
}

// --------------------------------------------------
// WEEKLY ACTIVITY CHART
