import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:pulseboard_client/pulseboard_client.dart';

import '../theme/pulseboard_theme.dart';

/// Subtle animated pulsing dot for live connections and SEV-1 indicators.
class PulsingDot extends StatefulWidget {
  const PulsingDot({
    super.key,
    required this.color,
    this.size = 8,
    this.active = true,
  });

  final Color color;
  final double size;
  final bool active;

  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1450),
  );

  @override
  void initState() {
    super.initState();
    if (widget.active) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant PulsingDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.active && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.active && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size * 2.1,
      height: widget.size * 2.1,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value;
          return Stack(
            alignment: Alignment.center,
            children: [
              if (widget.active)
                Container(
                  width: widget.size * (1 + t * 1.1),
                  height: widget.size * (1 + t * 1.1),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.color.withValues(alpha: (1 - t) * 0.48),
                  ),
                ),
              Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.color,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Obsidian-to-emerald hero backdrop with subtle architectural grid lines
/// and soft ambient emerald light bloom.
class HeroBannerBackdrop extends StatelessWidget {
  const HeroBannerBackdrop({
    super.key,
    this.child,
    this.accentGlowColor = PulseColors.clearBright,
  });

  final Widget? child;
  final Color accentGlowColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: PulseColors.heroGradient,
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _HeroAmbientPainter(glowColor: accentGlowColor),
            ),
          ),
          ?child,
        ],
      ),
    );
  }
}

class _HeroAmbientPainter extends CustomPainter {
  const _HeroAmbientPainter({required this.glowColor});

  final Color glowColor;

  @override
  void paint(Canvas canvas, Size size) {
    // Soft radial emerald/status bloom top-right.
    final bloomPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.75, -0.55),
        radius: 0.95,
        colors: <Color>[
          glowColor.withValues(alpha: 0.22),
          glowColor.withValues(alpha: 0.05),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bloomPaint);

    // Subtle secondary glow bottom-left.
    final leftBloom = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.85, 0.95),
        radius: 0.75,
        colors: <Color>[
          PulseColors.clearBright.withValues(alpha: 0.14),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, leftBloom);

    // Crisp ambient hairline grid.
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..strokeWidth = 1;

    const spacing = 44.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // Subtle diagonal architectural sweep accent lines.
    final accentLine = Paint()
      ..color = PulseColors.clearBright.withValues(alpha: 0.09)
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(size.width * 0.52, 0),
      Offset(size.width * 0.88, size.height),
      accentLine,
    );
    canvas.drawLine(
      Offset(size.width * 0.62, 0),
      Offset(size.width * 0.98, size.height),
      accentLine,
    );
  }

  @override
  bool shouldRepaint(covariant _HeroAmbientPainter oldDelegate) =>
      oldDelegate.glowColor != glowColor;
}

/// Floating white bento card with hairline border and ultra-soft shadow.
class BentoCard extends StatelessWidget {
  const BentoCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 18,
    this.borderColor = PulseColors.border,
    this.backgroundColor = PulseColors.surface,
    this.useElevatedShadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color borderColor;
  final Color backgroundColor;
  final bool useElevatedShadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor),
        boxShadow: useElevatedShadow
            ? PulseColors.bentoShadow
            : PulseColors.subtleShadow,
      ),
      child: child,
    );
  }
}

/// Translucent glass pill container for top navigation bars inside the dark hero.
class HeroGlassPill extends StatelessWidget {
  const HeroGlassPill({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
    this.backgroundColor = PulseColors.heroSurface,
    this.borderColor = PulseColors.heroBorder,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final pill = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );

    if (onTap == null) return pill;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: pill,
      ),
    );
  }
}

/// Crisp brand mark with optional light-on-dark hero styling.
class PulseBoardMark extends StatelessWidget {
  const PulseBoardMark({
    super.key,
    this.compact = false,
    this.onDark = false,
  });

  final bool compact;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: compact ? 28 : 34,
          height: compact ? 28 : 34,
          decoration: BoxDecoration(
            color: onDark ? PulseColors.heroSurface : PulseColors.heroStart,
            borderRadius: BorderRadius.circular(compact ? 8 : 10),
            border: Border.all(
              color: onDark
                  ? PulseColors.clearBright.withValues(alpha: 0.45)
                  : Colors.transparent,
            ),
          ),
          alignment: Alignment.center,
          child: PulsingDot(
            color: PulseColors.clearBright,
            size: compact ? 6.5 : 7,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'PulseBoard',
          style: TextStyle(
            fontSize: compact ? 15.5 : 19,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.45,
            color: onDark ? Colors.white : PulseColors.ink,
          ),
        ),
      ],
    );
  }
}

/// Initials avatar badge colored deterministically per responder.
class ResponderAvatar extends StatelessWidget {
  const ResponderAvatar({
    super.key,
    required this.name,
    required this.hexColor,
    this.size = 28,
    this.statusDotColor,
    this.ringColor = Colors.white,
  });

  final String name;
  final String hexColor;
  final double size;
  final Color? statusDotColor;
  final Color ringColor;

  @override
  Widget build(BuildContext context) {
    final bg = colorFromHex(hexColor);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: Border.all(color: ringColor, width: 1.5),
          ),
          child: Text(
            initialsFor(name),
            style: TextStyle(
              color: Colors.white,
              fontSize: size * 0.36,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ),
        if (statusDotColor != null)
          Positioned(
            right: -1,
            bottom: -1,
            child: Container(
              width: size * 0.36,
              height: size * 0.36,
              decoration: BoxDecoration(
                color: statusDotColor,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

/// Compact semicircle gauge for the Tasks Resolved KPI bento card.
class SemicircleProgressGauge extends StatelessWidget {
  const SemicircleProgressGauge({
    super.key,
    required this.progress,
    this.color = PulseColors.clearBright,
    this.trackColor = PulseColors.surfaceSubtle,
    this.width = 72,
    this.height = 40,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    return SizedBox(
      width: width,
      height: height,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(end: clamped),
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) {
          return CustomPaint(
            painter: _SemicircleGaugePainter(
              value: value,
              color: color,
              trackColor: trackColor,
            ),
          );
        },
      ),
    );
  }
}

class _SemicircleGaugePainter extends CustomPainter {
  const _SemicircleGaugePainter({
    required this.value,
    required this.color,
    required this.trackColor,
  });

  final double value;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 7.0;
    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      (size.height - strokeWidth) * 2,
    );

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, math.pi, math.pi, false, trackPaint);
    if (value > 0) {
      canvas.drawArc(rect, math.pi, math.pi * value, false, progressPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SemicircleGaugePainter oldDelegate) =>
      oldDelegate.value != value ||
      oldDelegate.color != color ||
      oldDelegate.trackColor != trackColor;
}

/// Reusable high-contrast severity pill badge.
class SeverityBadge extends StatelessWidget {
  const SeverityBadge({
    super.key,
    required this.level,
    this.showDescription = false,
  });

  final SeverityLevel level;
  final bool showDescription;

  @override
  Widget build(BuildContext context) {
    final p = severityPaletteFor(level);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: p.background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: p.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: p.accent, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            p.label,
            style: monoStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: p.text,
            ),
          ),
          if (showDescription) ...[
            const SizedBox(width: 6),
            Text(
              '· ${p.shortDescription}',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: p.text,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
