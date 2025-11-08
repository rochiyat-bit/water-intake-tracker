import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../constants/colors.dart';

/// Animated water wave widget
class WaterWaveWidget extends StatefulWidget {
  final double progress; // 0.0 to 1.0
  final double height;
  final Color? waterColor;

  const WaterWaveWidget({
    super.key,
    required this.progress,
    required this.height,
    this.waterColor,
  });

  @override
  State<WaterWaveWidget> createState() => _WaterWaveWidgetState();
}

class _WaterWaveWidgetState extends State<WaterWaveWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: widget.height,
        decoration: BoxDecoration(
          color: AppColors.grey100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return CustomPaint(
              painter: _WaterWavePainter(
                progress: widget.progress.clamp(0.0, 1.0),
                waveAnimation: _animationController.value,
                waterColor: widget.waterColor ?? AppColors.primaryWaterBlue,
              ),
              size: Size(double.infinity, widget.height),
            );
          },
        ),
      ),
    );
  }
}

class _WaterWavePainter extends CustomPainter {
  final double progress;
  final double waveAnimation;
  final Color waterColor;

  _WaterWavePainter({
    required this.progress,
    required this.waveAnimation,
    required this.waterColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;

    final waterLevel = size.height * (1 - progress);
    final wavePaint = Paint()
      ..color = waterColor.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    final wavePath = Path();
    wavePath.moveTo(0, waterLevel);

    // Create wave effect
    const waveAmplitude = 5.0;
    const waveFrequency = 2.0;

    for (double x = 0; x <= size.width; x++) {
      final y = waterLevel +
          math.sin((x / size.width * waveFrequency + waveAnimation) *
                  2 *
                  math.pi) *
              waveAmplitude;
      wavePath.lineTo(x, y);
    }

    wavePath.lineTo(size.width, size.height);
    wavePath.lineTo(0, size.height);
    wavePath.close();

    canvas.drawPath(wavePath, wavePaint);

    // Draw second wave with different frequency
    final wave2Paint = Paint()
      ..color = waterColor.withOpacity(0.4)
      ..style = PaintingStyle.fill;

    final wave2Path = Path();
    wave2Path.moveTo(0, waterLevel);

    for (double x = 0; x <= size.width; x++) {
      final y = waterLevel +
          math.sin((x / size.width * waveFrequency * 1.5 -
                      waveAnimation) *
                  2 *
                  math.pi) *
              waveAmplitude *
              0.7;
      wave2Path.lineTo(x, y);
    }

    wave2Path.lineTo(size.width, size.height);
    wave2Path.lineTo(0, size.height);
    wave2Path.close();

    canvas.drawPath(wave2Path, wave2Paint);
  }

  @override
  bool shouldRepaint(_WaterWavePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.waveAnimation != waveAnimation;
  }
}
