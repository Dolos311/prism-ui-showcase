import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/widgets.dart';
import '../state/showcase_state.dart';

/// Renders either the user-selected gallery wallpaper or a crisp,
/// high-contrast procedural wallpaper behind the Prism UI foreground
/// so Liquid Glass refraction and dispersion are clearly visible.
class WallpaperLayer extends StatelessWidget {
  const WallpaperLayer({
    super.key,
    required this.state,
    required this.child,
  });

  final ShowcaseState state;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final Widget bg = state.customWallpaper != null
        ? Image.file(
            state.customWallpaper!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          )
        : CustomPaint(
            painter: _PresetWallpaperPainter(state.preset),
            size: Size.infinite,
          );

    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(child: bg),
        if (state.wallpaperBlur > 0.1)
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: state.wallpaperBlur,
                sigmaY: state.wallpaperBlur,
              ),
              child: const SizedBox.expand(),
            ),
          ),
        if (state.wallpaperDim > 0)
          Positioned.fill(
            child: ColoredBox(
              color: const Color(0xFF000000).withValues(alpha: state.wallpaperDim),
            ),
          ),
        child,
      ],
    );
  }
}

class _PresetWallpaperPainter extends CustomPainter {
  const _PresetWallpaperPainter(this.preset);
  final PresetWallpaper preset;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    switch (preset) {
      case PresetWallpaper.auroraMesh:
        _paintAurora(canvas, rect, size);
      case PresetWallpaper.sunsetPrism:
        _paintSunset(canvas, rect, size);
      case PresetWallpaper.cyberGrid:
        _paintCyberGrid(canvas, rect, size);
      case PresetWallpaper.deepOcean:
        _paintDeepOcean(canvas, rect, size);
      case PresetWallpaper.monoWaves:
        _paintMonoWaves(canvas, rect, size);
    }
  }

  void _paintAurora(Canvas canvas, Rect rect, Size size) {
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D1321), Color(0xFF1D2D44), Color(0xFF0B090A)],
        ).createShader(rect),
    );
    _drawGlowBlob(canvas, Offset(size.width * 0.2, size.height * 0.22),
        size.width * 0.65, const Color(0xFF00F5D4));
    _drawGlowBlob(canvas, Offset(size.width * 0.85, size.height * 0.42),
        size.width * 0.7, const Color(0xFF9B5DE5));
    _drawGlowBlob(canvas, Offset(size.width * 0.35, size.height * 0.78),
        size.width * 0.65, const Color(0xFFF15BB5));
    _drawGlowBlob(canvas, Offset(size.width * 0.75, size.height * 0.88),
        size.width * 0.5, const Color(0xFF00BBF9));
  }

  void _paintSunset(Canvas canvas, Rect rect, Size size) {
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFF5E62), Color(0xFFFF9966), Color(0xFF3A1C71)],
        ).createShader(rect),
    );
    _drawGlowBlob(canvas, Offset(size.width * 0.5, size.height * 0.3),
        size.width * 0.6, const Color(0xFFFFD166));
    final stripePaint = Paint()
      ..color = const Color(0xFFFFFFFF).withValues(alpha: 0.14)
      ..style = PaintingStyle.fill;
    for (int i = 0; i < 6; i++) {
      final y = size.height * (0.15 + i * 0.14);
      final path = Path()
        ..moveTo(0, y)
        ..lineTo(size.width, y - 90)
        ..lineTo(size.width, y - 40)
        ..lineTo(0, y + 50)
        ..close();
      canvas.drawPath(path, stripePaint);
    }
  }

  void _paintCyberGrid(Canvas canvas, Rect rect, Size size) {
    canvas.drawRect(rect, Paint()..color = const Color(0xFF080B14));
    _drawGlowBlob(canvas, Offset(size.width * 0.25, size.height * 0.25),
        size.width * 0.55, const Color(0xFF00E5FF));
    _drawGlowBlob(canvas, Offset(size.width * 0.75, size.height * 0.7),
        size.width * 0.6, const Color(0xFFFF2A85));

    final gridPaint = Paint()
      ..color = const Color(0xFFFFFFFF).withValues(alpha: 0.22)
      ..strokeWidth = 1.2;
    const step = 44.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final dotPaint = Paint()..color = const Color(0xFF00F5D4).withValues(alpha: 0.55);
    for (double x = 0; x < size.width; x += step * 2) {
      for (double y = 0; y < size.height; y += step * 2) {
        canvas.drawCircle(Offset(x, y), 3.0, dotPaint);
      }
    }
  }

  void _paintDeepOcean(Canvas canvas, Rect rect, Size size) {
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF021B2D), Color(0xFF05445E), Color(0xFF0B2545)],
        ).createShader(rect),
    );
    _drawGlowBlob(canvas, Offset(size.width * 0.6, size.height * 0.2),
        size.width * 0.55, const Color(0xFF189AB4));
    _drawGlowBlob(canvas, Offset(size.width * 0.2, size.height * 0.65),
        size.width * 0.6, const Color(0xFF75E6DA));
  }

  void _paintMonoWaves(Canvas canvas, Rect rect, Size size) {
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A1A1D), Color(0xFF2D2D32), Color(0xFF111113)],
        ).createShader(rect),
    );
    for (int i = 0; i < 8; i++) {
      final path = Path();
      final baseY = size.height * (0.1 + i * 0.11);
      path.moveTo(0, baseY);
      for (double x = 0; x <= size.width; x += 24) {
        final dy = math.sin((x / size.width) * math.pi * 2 + i * 0.7) * 28;
        path.lineTo(x, baseY + dy);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = const Color(0xFFFFFFFF).withValues(alpha: 0.18 + (i % 3) * 0.08)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0,
      );
    }
  }

  void _drawGlowBlob(Canvas canvas, Offset center, double radius, Color color) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: 0.85),
            color.withValues(alpha: 0.0),
          ],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _PresetWallpaperPainter oldDelegate) =>
      oldDelegate.preset != preset;
}
