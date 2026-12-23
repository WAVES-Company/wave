import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

enum WaveAnimation {
  idle,
  reading,
  thinking,
  sleeping,
  wakingUp,
  fallingAsleep,
  happyAnswer,
  error,
}

class _WaveAgentClock extends ChangeNotifier {
  _WaveAgentClock._();

  static final _WaveAgentClock instance = _WaveAgentClock._();

  Ticker? _ticker;
  int _listenerCount = 0;
  int _elapsedMicros = 0;

  int get elapsedMicros => _elapsedMicros;

  void attach(VoidCallback listener) {
    addListener(listener);
    _listenerCount++;
    if (_listenerCount == 1) {
      _ticker ??= Ticker(_onTick);
      if (!_ticker!.isActive) {
        _ticker!.start();
      }
    }
  }

  void detach(VoidCallback listener) {
    removeListener(listener);
    _listenerCount = math.max(0, _listenerCount - 1);
    if (_listenerCount == 0 && _ticker != null) {
      _ticker!.stop();
      _ticker!.dispose();
      _ticker = null;
      _elapsedMicros = 0;
    }
  }

  void _onTick(Duration elapsed) {
    _elapsedMicros = elapsed.inMicroseconds;
    notifyListeners();
  }
}

class _AgentAnimationDriver extends ChangeNotifier {
  _AgentAnimationDriver({
    required WaveAnimation animation,
    this.onOneShotComplete,
  }) : _animation = animation {
    _clockListener = _onClockTick;
    _WaveAgentClock.instance.attach(_clockListener);
    _animStartMicros = _WaveAgentClock.instance.elapsedMicros;
    _sync();
  }

  late final VoidCallback _clockListener;
  VoidCallback? onOneShotComplete;

  WaveAnimation _animation;
  WaveAnimation get animation => _animation;

  double _progress = 0.0;
  double get progress => _progress;

  double _transition = 1.0;
  double get transition => Curves.easeInOutCubic.transform(_transition);

  _AgentPose? _fromPose;
  _AgentPose? get fromPose => _fromPose;

  _AgentPose? lastRenderedPose;

  int _animStartMicros = 0;
  int _transitionStartMicros = 0;
  bool _isTransitioning = false;
  bool _oneShotCompleted = false;

  static const int _transitionDurationMicros = 260000; 

  bool get _isLooping {
    switch (_animation) {
      case WaveAnimation.idle:
      case WaveAnimation.reading:
      case WaveAnimation.thinking:
      case WaveAnimation.sleeping:
        return true;
      case WaveAnimation.wakingUp:
      case WaveAnimation.fallingAsleep:
      case WaveAnimation.happyAnswer:
      case WaveAnimation.error:
        return false;
    }
  }

  int _durationMicrosFor(WaveAnimation anim) {
    switch (anim) {
      case WaveAnimation.idle:
        return 5600000;
      case WaveAnimation.reading:
        return 3600000;
      case WaveAnimation.thinking:
        return 4200000;
      case WaveAnimation.sleeping:
        return 4400000;
      case WaveAnimation.wakingUp:
        return 950000;
      case WaveAnimation.fallingAsleep:
        return 1100000;
      case WaveAnimation.happyAnswer:
        return 1100000;
      case WaveAnimation.error:
        return 850000;
    }
  }

  void setAnimation(WaveAnimation next) {
    if (_animation == next) return;
    final nowMicros = _WaveAgentClock.instance.elapsedMicros;
    _fromPose = lastRenderedPose;
    _animation = next;
    _animStartMicros = nowMicros;
    _transitionStartMicros = nowMicros;
    _isTransitioning = _fromPose != null;
    _transition = _isTransitioning ? 0.0 : 1.0;
    _oneShotCompleted = false;
    _progress = 0.0;
    notifyListeners();
  }

  void _sync() {
    final nowMicros = _WaveAgentClock.instance.elapsedMicros;
    final durMicros = _durationMicrosFor(_animation);
    final elapsedInAnim = math.max(0, nowMicros - _animStartMicros);

    if (_isTransitioning) {
      final dtTrans = math.max(0, nowMicros - _transitionStartMicros);
      if (dtTrans >= _transitionDurationMicros) {
        _transition = 1.0;
        _isTransitioning = false;
        _fromPose = null;
      } else {
        _transition = (dtTrans / _transitionDurationMicros).clamp(0.0, 1.0);
      }
    }

    if (_isLooping) {
      _progress = (elapsedInAnim % durMicros) / durMicros;
    } else {
      _progress = (elapsedInAnim / durMicros).clamp(0.0, 1.0);
      if (_progress >= 1.0 && !_oneShotCompleted) {
        _oneShotCompleted = true;
        onOneShotComplete?.call();
      }
    }
  }

  void _onClockTick() {
    _sync();
    notifyListeners();
  }

  @override
  void dispose() {
    _WaveAgentClock.instance.detach(_clockListener);
    super.dispose();
  }
}

class WaveAgent extends StatefulWidget {
  const WaveAgent({
    super.key,
    this.animation = WaveAnimation.idle,
    this.color = const Color(0xFF008CFF),
    this.size = 64,
    this.eyeColor = Colors.white,
    this.onAnimationComplete,
  });

  final WaveAnimation animation;
  final Color color;
  final double size;
  final Color eyeColor;
  final VoidCallback? onAnimationComplete;

  @override
  State<WaveAgent> createState() => _WaveAgentState();
}

class _WaveAgentState extends State<WaveAgent> {
  late final _AgentAnimationDriver _driver;

  @override
  void initState() {
    super.initState();
    _driver = _AgentAnimationDriver(
      animation: widget.animation,
      onOneShotComplete: _handleOneShotComplete,
    );
  }

  void _handleOneShotComplete() {
    if (!mounted) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.onAnimationComplete?.call();
      }
    });
  }

  @override
  void didUpdateWidget(covariant WaveAgent oldWidget) {
    super.didUpdateWidget(oldWidget);
    _driver.onOneShotComplete = _handleOneShotComplete;
    if (oldWidget.animation != widget.animation) {
      _driver.setAnimation(widget.animation);
    }
  }

  @override
  void dispose() {
    _driver.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: widget.size,
        child: CustomPaint(
          painter: _WaveAgentPainter(
            driver: _driver,
            color: widget.color,
            eyeColor: widget.eyeColor,
          ),
        ),
      ),
    );
  }
}

class _AgentPose {
  const _AgentPose({
    this.bodyX = 0.0,
    this.bodyY = 0.0,
    this.rotation = 0.0,
    this.scaleX = 1.0,
    this.scaleY = 1.0,
    this.leftEyeOpen = 1.0,
    this.rightEyeOpen = 1.0,
    this.eyeWidthScale = 1.0,
    this.gazeX = 0.0,
    this.gazeY = 0.0,
    this.archAmount = 0.0,
    this.glowStrength = 1.0,
  });

  final double bodyX;
  final double bodyY;
  final double rotation;
  final double scaleX;
  final double scaleY;
  final double leftEyeOpen;
  final double rightEyeOpen;
  final double eyeWidthScale;
  final double gazeX;
  final double gazeY;

  final double archAmount;

  final double glowStrength;

  static _AgentPose lerp(_AgentPose a, _AgentPose b, double t) {
    double d(double x, double y) => x + (y - x) * t;
    return _AgentPose(
      bodyX: d(a.bodyX, b.bodyX),
      bodyY: d(a.bodyY, b.bodyY),
      rotation: d(a.rotation, b.rotation),
      scaleX: d(a.scaleX, b.scaleX),
      scaleY: d(a.scaleY, b.scaleY),
      leftEyeOpen: d(a.leftEyeOpen, b.leftEyeOpen),
      rightEyeOpen: d(a.rightEyeOpen, b.rightEyeOpen),
      eyeWidthScale: d(a.eyeWidthScale, b.eyeWidthScale),
      gazeX: d(a.gazeX, b.gazeX),
      gazeY: d(a.gazeY, b.gazeY),
      archAmount: d(a.archAmount, b.archAmount),
      glowStrength: d(a.glowStrength, b.glowStrength),
    );
  }
}

class _WaveAgentPainter extends CustomPainter {
  _WaveAgentPainter({
    required this.driver,
    required this.color,
    required this.eyeColor,
  }) : super(repaint: driver);

  final _AgentAnimationDriver driver;
  final Color color;
  final Color eyeColor;

  _AgentPose _poseFor(WaveAnimation mode, double p, double unit) {
    final t = p * math.pi * 2.0;

    switch (mode) {
      case WaveAnimation.idle:
        final glanceRight = _smoothBell(p, 0.32, 0.54);
        final glanceLeftUp = _smoothBell(p, 0.62, 0.80);
        final blink = math.max(
          math.max(
            _smoothBell(p, 0.12, 0.18),
            _smoothBell(p, 0.20, 0.25),
          ),
          _smoothBell(p, 0.86, 0.92),
        );
        final open = (1.0 - blink * 0.88).clamp(0.12, 1.0);
        return _AgentPose(
          leftEyeOpen: open,
          rightEyeOpen: open,
          eyeWidthScale: 1.0 + (1.0 - open) * 0.12,
          gazeX: (glanceRight * 0.030 - glanceLeftUp * 0.026) * unit,
          gazeY: (-glanceRight * 0.006 - glanceLeftUp * 0.014) * unit,
        );

      case WaveAnimation.reading:
        final double scanX;
        final double scanY;

        if (p < 0.24) {
          final k = _smootherStep(p, 0.0, 0.24);
          scanX = _lerp(-0.044, 0.044, k);
          scanY = -0.022;
        } else if (p < 0.34) {
          final k = _smootherStep(p, 0.24, 0.34);
          scanX = _lerp(0.044, -0.044, k);
          scanY = _lerp(-0.022, 0.0, k);
        } else if (p < 0.56) {
          final k = _smootherStep(p, 0.34, 0.56);
          scanX = _lerp(-0.044, 0.046, k);
          scanY = 0.0;
        } else if (p < 0.66) {
          final k = _smootherStep(p, 0.60, 0.66);
          scanX = _lerp(0.046, -0.040, k);
          scanY = _lerp(0.0, 0.022, k);
        } else if (p < 0.84) {
          final k = _smootherStep(p, 0.66, 0.84);
          scanX = _lerp(-0.040, 0.038, k);
          scanY = 0.022;
        } else {
          final k = _smootherStep(p, 0.84, 1.0);
          scanX = _lerp(0.038, -0.044, k);
          scanY = _lerp(0.022, -0.022, k);
        }

        final intrigued = _smoothBell(p, 0.45, 0.58);
        final aha = _smoothBell(p, 0.82, 0.92);
        final blink = _smoothBell(p, 0.58, 0.64);

        final baseOpen = 0.88 + intrigued * 0.20 + aha * 0.14;
        final open = (baseOpen * (1.0 - blink * 0.86)).clamp(0.12, 1.08);

        return _AgentPose(
          leftEyeOpen: open,
          rightEyeOpen: open,
          eyeWidthScale:
              1.03 - intrigued * 0.03 + (1.0 - open.clamp(0.0, 1.0)) * 0.12,
          gazeX: scanX * unit,
          gazeY: (scanY - intrigued * 0.008 - aha * 0.012) * unit,
          glowStrength: 1.0 + intrigued * 0.45 + aha * 0.35,
        );

      case WaveAnimation.thinking:
        final double gazeX;
        final double gazeY;
        if (p < 0.28) {
          final k = _smootherStep(p, 0.0, 0.28);
          gazeX = _lerp(0.0, 0.040, k);
          gazeY = _lerp(0.0, -0.034, k);
        } else if (p < 0.54) {
          final k = _smootherStep(p, 0.28, 0.54);
          gazeX = _lerp(0.040, -0.038, k);
          gazeY = _lerp(-0.034, -0.026, k);
        } else if (p < 0.74) {
          final k = _smootherStep(p, 0.54, 0.74);
          gazeX = _lerp(-0.038, 0.0, k);
          gazeY = _lerp(-0.026, 0.016, k);
        } else {
          final k = _smootherStep(p, 0.74, 1.0);
          gazeX = 0.0;
          gazeY = _lerp(0.016, 0.0, k) - _smoothBell(p, 0.74, 0.94) * 0.028;
        }

        final squintBoth = _smoothBell(p, 0.06, 0.30);
        final hmmAsymmetry = _smoothBell(p, 0.30, 0.54);
        final doubleBlink = math.max(
          _smoothBell(p, 0.56, 0.62),
          _smoothBell(p, 0.65, 0.71),
        );
        final eureka = _smoothBell(p, 0.75, 0.95);

        final baseOpen = 0.94 - squintBoth * 0.12 + eureka * 0.14;
        final leftOpen = ((baseOpen - hmmAsymmetry * 0.14) *
                (1.0 - doubleBlink * 0.86))
            .clamp(0.12, 1.08);
        final rightOpen = ((baseOpen + hmmAsymmetry * 0.04) *
                (1.0 - doubleBlink * 0.86))
            .clamp(0.12, 1.08);

        return _AgentPose(
          leftEyeOpen: leftOpen,
          rightEyeOpen: rightOpen,
          eyeWidthScale:
              1.0 + (1.0 - math.min(leftOpen, rightOpen).clamp(0.0, 1.0)) * 0.10,
          gazeX: gazeX * unit,
          gazeY: gazeY * unit,
          glowStrength: 1.0 + eureka * 0.55,
        );

      case WaveAnimation.sleeping:
        final sleepPulse = 0.5 - 0.5 * math.cos(t);
        return _AgentPose(
          leftEyeOpen: 0.14,
          rightEyeOpen: 0.14,
          gazeY: unit * 0.016,
          archAmount: -1.0,
          glowStrength: 0.65 + sleepPulse * 0.45,
        );

      case WaveAnimation.wakingUp:
        final pop = Curves.easeOutBack.transform(p.clamp(0.0, 1.0));
        final ease = Curves.easeOutCubic.transform(p.clamp(0.0, 1.0));
        final lookRight = _smoothBell(p, 0.25, 0.62);
        final lookLeft = _smoothBell(p, 0.58, 0.94);
        final open = (0.14 + 0.86 * pop).clamp(0.14, 1.06);
        return _AgentPose(
          bodyY: (1.0 - ease) * unit * 0.018 -
              _smoothBell(p, 0.05, 0.60) * unit * 0.020,
          leftEyeOpen: open,
          rightEyeOpen: open,
          gazeX: (lookRight * 0.032 - lookLeft * 0.026) * unit,
          gazeY: (1.0 - ease) * unit * 0.014,
          archAmount: (-1.0 * (1.0 - ease)).clamp(-1.0, 0.0),
        );

      case WaveAnimation.fallingAsleep:
        final ease = Curves.easeInOutCubic.transform(p.clamp(0.0, 1.0));
        final open = (1.0 - ease * 0.86).clamp(0.14, 1.0);
        return _AgentPose(
          bodyY: ease * unit * 0.014,
          leftEyeOpen: open,
          rightEyeOpen: open,
          gazeY: ease * unit * 0.016,
          archAmount: -1.0 * ease,
          glowStrength: 1.0 - ease * 0.25,
        );

      case WaveAnimation.happyAnswer:
        final u = p.clamp(0.0, 1.0);
        final envelope = math.sin(u * math.pi);
        final dampedOsc = math.sin(u * math.pi * 3.0) * math.pow(1.0 - u, 1.3);
        final lift = (envelope * 0.65 + dampedOsc * 0.35).clamp(-0.2, 1.0);
        final smileEnvelope = _smoothBell(p, 0.04, 0.96);
        return _AgentPose(
          bodyY: -lift * unit * 0.045,
          leftEyeOpen: 1.0,
          rightEyeOpen: 1.0,
          gazeY: -lift * unit * 0.012,
          archAmount: smileEnvelope,
          glowStrength: 1.0 + smileEnvelope * 0.45,
        );

      case WaveAnimation.error:
        final u = p.clamp(0.0, 1.0);
        final decay = math.pow(1.0 - u, 1.6).toDouble();
        final shake = math.sin(u * math.pi * 4.0) * decay;
        final concern = _smoothBell(p, 0.04, 0.94);
        final open = (1.0 - concern * 0.26).clamp(0.72, 1.0);
        return _AgentPose(
          bodyX: shake * unit * 0.032,
          leftEyeOpen: open,
          rightEyeOpen: open,
          eyeWidthScale: 1.0 + concern * 0.06,
          gazeX: shake * unit * 0.024,
        );
    }
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;

  double _smootherStep(double x, double edge0, double edge1) {
    final t = ((x - edge0) / (edge1 - edge0)).clamp(0.0, 1.0);
    return t * t * t * (t * (t * 6.0 - 15.0) + 10.0);
  }

  double _smoothBell(double p, double start, double end) {
    if (p <= start || p >= end) return 0.0;
    final norm = (p - start) / (end - start);
    return 0.5 * (1.0 - math.cos(norm * math.pi * 2.0));
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final w = size.width;
    final h = size.height;
    final unit = math.min(w, h);

    final targetPose = _poseFor(driver.animation, driver.progress, unit);
    final fromPose = driver.fromPose;
    final pose = (fromPose != null && driver.transition < 0.999)
        ? _AgentPose.lerp(fromPose, targetPose, driver.transition)
        : targetPose;
    driver.lastRenderedPose = pose;

    final center = Offset(w * 0.5 + pose.bodyX, h * 0.49 + pose.bodyY);
    final baseRadius = unit * 0.44;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    if (pose.rotation.abs() > 0.0001) {
      canvas.rotate(pose.rotation);
    }
    if ((pose.scaleX - 1.0).abs() > 0.0001 ||
        (pose.scaleY - 1.0).abs() > 0.0001) {
      canvas.scale(pose.scaleX, pose.scaleY);
    }

    final sphereBounds = Rect.fromCircle(center: Offset.zero, radius: baseRadius);
    canvas.drawCircle(
      Offset.zero,
      baseRadius,
      Paint()
        ..isAntiAlias = true
        ..filterQuality = FilterQuality.high
        ..shader = RadialGradient(
          center: const Alignment(-0.28, -0.38),
          radius: 1.30,
          colors: [
            Color.lerp(color, Colors.white, 0.32)!,
            Color.lerp(color, Colors.white, 0.10)!,
            color,
            Color.lerp(color, Colors.black, 0.25)!,
          ],
          stops: const [0.0, 0.28, 0.72, 1.0],
        ).createShader(sphereBounds),
    );
    canvas.drawCircle(
      Offset.zero,
      baseRadius,
      Paint()
        ..isAntiAlias = true
        ..filterQuality = FilterQuality.high
        ..shader = RadialGradient(
          center: const Alignment(0.0, -0.58),
          radius: 0.88,
          colors: [
            Colors.white.withValues(alpha: 0.22),
            Colors.white.withValues(alpha: 0.04),
            Colors.white.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.50, 1.0],
        ).createShader(sphereBounds),
    );
    canvas.drawCircle(
      Offset.zero,
      baseRadius,
      Paint()
        ..isAntiAlias = true
        ..filterQuality = FilterQuality.high
        ..shader = RadialGradient(
          center: const Alignment(0.0, 0.88),
          radius: 0.62,
          colors: [
            Color.lerp(color, Colors.white, 0.40)!.withValues(alpha: 0.22),
            Colors.white.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 1.0],
        ).createShader(sphereBounds),
    );
    final gazeNormX = (pose.gazeX / (unit * 0.05)).clamp(-1.0, 1.0);
    final eyeSpacing = unit * 0.155;
    final eyeY = -unit * 0.008 + pose.gazeY;
    final baseEyeW = unit * 0.112 * pose.eyeWidthScale;

    final leftParallaxW = baseEyeW * (1.0 - math.max(0.0, -gazeNormX) * 0.06);
    final rightParallaxW = baseEyeW * (1.0 - math.max(0.0, gazeNormX) * 0.06);

    final leftEyeH = unit * 0.244 * pose.leftEyeOpen.clamp(0.12, 1.08);
    final rightEyeH = unit * 0.244 * pose.rightEyeOpen.clamp(0.12, 1.08);

    _drawExpressiveEye(
      canvas: canvas,
      unit: unit,
      center: Offset(-eyeSpacing + pose.gazeX, eyeY),
      width: leftParallaxW,
      height: leftEyeH,
      archAmount: pose.archAmount,
      glowStrength: pose.glowStrength,
    );

    _drawExpressiveEye(
      canvas: canvas,
      unit: unit,
      center: Offset(eyeSpacing + pose.gazeX, eyeY),
      width: rightParallaxW,
      height: rightEyeH,
      archAmount: pose.archAmount,
      glowStrength: pose.glowStrength,
    );

    canvas.restore();
  }

  void _drawExpressiveEye({
    required Canvas canvas,
    required double unit,
    required Offset center,
    required double width,
    required double height,
    required double archAmount,
    required double glowStrength,
  }) {
    final archStrength = archAmount.abs().clamp(0.0, 1.0);
    final capsuleAlpha = (1.0 - archStrength).clamp(0.0, 1.0);
    final glowAlpha = (0.14 * glowStrength).clamp(0.05, 0.28);
    if (capsuleAlpha > 0.01) {
      final capsuleRect = Rect.fromCenter(
        center: center,
        width: math.max(width, 1.8),
        height: math.max(height, unit * 0.030),
      );
      final radius =
          Radius.circular(math.min(capsuleRect.width, capsuleRect.height) * 0.5);
      final capsuleRRect = RRect.fromRectAndRadius(capsuleRect, radius);

      canvas.drawRRect(
        capsuleRRect.inflate(unit * 0.010),
        Paint()
          ..isAntiAlias = true
          ..color = eyeColor.withValues(alpha: glowAlpha * capsuleAlpha),
      );

      canvas.drawRRect(
        capsuleRRect,
        Paint()
          ..isAntiAlias = true
          ..color = eyeColor.withValues(alpha: capsuleAlpha),
      );
    }

    if (archStrength > 0.01) {
      final isHappy = archAmount > 0;
      final arcWidth = width * 1.32;
      final arcHeight = unit * 0.105;
      final strokeW = math.max(1.8, width * 0.54);

      final arcRect = Rect.fromCenter(
        center: Offset(
          center.dx,
          center.dy + (isHappy ? arcHeight * 0.18 : -arcHeight * 0.12),
        ),
        width: arcWidth,
        height: arcHeight,
      );

      final startAngle = isHappy ? math.pi * 1.08 : math.pi * 0.08;
      final sweepAngle = math.pi * 0.84;

      canvas.drawArc(
        arcRect,
        startAngle,
        sweepAngle,
        false,
        Paint()
          ..isAntiAlias = true
          ..color = eyeColor.withValues(alpha: glowAlpha * archStrength)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeW * 1.45
          ..strokeCap = StrokeCap.round,
      );

      canvas.drawArc(
        arcRect,
        startAngle,
        sweepAngle,
        false,
        Paint()
          ..isAntiAlias = true
          ..color = eyeColor.withValues(alpha: archStrength)
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeW
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveAgentPainter oldDelegate) {
    return oldDelegate.driver != driver ||
        oldDelegate.color != color ||
        oldDelegate.eyeColor != eyeColor;
  }
}

// this code was written by WAVES