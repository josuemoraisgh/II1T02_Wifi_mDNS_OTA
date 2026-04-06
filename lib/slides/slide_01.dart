import 'package:flutter/material.dart';

/// Slide 1: Title — WiFi, mDNS & OTA na ESP32
class Slide01 extends StatefulWidget {
  const Slide01({super.key});
  @override
  State<Slide01> createState() => _Slide01State();
}

class _Slide01State extends State<Slide01> with TickerProviderStateMixin {
  late final AnimationController _entry;
  late final AnimationController _glow;
  late final AnimationController _scan;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..forward();
    _glow = AnimationController(vsync: this, duration: const Duration(milliseconds: 2800))..repeat(reverse: true);
    _scan = AnimationController(vsync: this, duration: const Duration(milliseconds: 3000))..repeat();
  }

  @override
  void dispose() {
    _entry.dispose();
    _glow.dispose();
    _scan.dispose();
    super.dispose();
  }

  Animation<double> _iv(double a, double b) =>
      CurvedAnimation(parent: _entry, curve: Interval(a, b, curve: Curves.easeOutCubic));

  @override
  Widget build(BuildContext context) {
    final chipA = _iv(0.00, 0.45);
    final titleA = _iv(0.20, 0.60);
    final lineA = _iv(0.35, 0.65);
    final subA = _iv(0.45, 0.75);
    final bodyA = _iv(0.60, 1.00);
    final glowA = Tween<double>(begin: 0.4, end: 1.0)
        .animate(CurvedAnimation(parent: _glow, curve: Curves.easeInOut));
    final scanA = CurvedAnimation(parent: _scan, curve: Curves.linear);

    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        final h = box.maxHeight;
        final s = (w / 960).clamp(0.25, 2.5);

        return DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0C1B30), Color(0xFF071320), Color(0xFF040D18)],
              stops: [0.0, 0.55, 1.0],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(child: CustomPaint(painter: _DotGrid(s: s))),

              // Scan line
              AnimatedBuilder(
                animation: scanA,
                builder: (context, _) => Positioned(
                  top: -2, left: 0, right: 0,
                  child: Transform.translate(
                    offset: Offset(0, (h + 4) * scanA.value),
                    child: Container(
                      height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          Colors.transparent,
                          const Color(0xFF00BCD4).withValues(alpha: 0.12),
                          Colors.transparent,
                        ]),
                      ),
                    ),
                  ),
                ),
              ),

              // Corner traces
              Positioned(top: 0, left: 0, child: CustomPaint(size: Size(100 * s, 70 * s), painter: _CornerTrace(s: s, flip: false))),
              Positioned(bottom: 0, right: 0, child: CustomPaint(size: Size(100 * s, 70 * s), painter: _CornerTrace(s: s, flip: true))),

              // Radial glow
              AnimatedBuilder(
                animation: glowA,
                builder: (context, _) => Positioned(
                  top: h * 0.04, left: w * 0.3, right: w * 0.3,
                  child: Container(
                    height: h * 0.55,
                    decoration: BoxDecoration(
                      gradient: RadialGradient(colors: [
                        const Color(0xFF00BCD4).withValues(alpha: 0.07 * glowA.value),
                        Colors.transparent,
                      ]),
                    ),
                  ),
                ),
              ),

              // Main content
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 48 * s),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // WiFi icon
                      AnimatedBuilder(
                        animation: Listenable.merge([chipA, glowA]),
                        builder: (context, _) => Opacity(
                          opacity: chipA.value.clamp(0.0, 1.0),
                          child: Transform.translate(
                            offset: Offset(0, (1 - chipA.value) * -28 * s),
                            child: SizedBox(
                              width: 96 * s,
                              height: 96 * s,
                              child: CustomPaint(painter: _WifiIcon(glow: glowA.value, s: s)),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 26 * s),

                      // Title
                      AnimatedBuilder(
                        animation: titleA,
                        builder: (context, _) => Opacity(
                          opacity: titleA.value.clamp(0, 1),
                          child: Transform.translate(
                            offset: Offset(0, (1 - titleA.value) * 22 * s),
                            child: Text(
                              'WiFi, mDNS & OTA na ESP32',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 42 * s,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.8 * s,
                                height: 1.1,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16 * s),

                      // Separator
                      AnimatedBuilder(
                        animation: lineA,
                        builder: (context, _) => Container(
                          width: 280 * s * lineA.value,
                          height: 1,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(colors: [
                              Colors.transparent,
                              const Color(0xFF00BCD4).withValues(alpha: 0.8),
                              Colors.transparent,
                            ]),
                          ),
                        ),
                      ),
                      SizedBox(height: 16 * s),

                      // Subtitle
                      AnimatedBuilder(
                        animation: subA,
                        builder: (context, _) => Opacity(
                          opacity: subA.value.clamp(0, 1),
                          child: Transform.translate(
                            offset: Offset(0, (1 - subA.value) * 14 * s),
                            child: Text(
                              'Conectividade e Atualização Remota em IoT',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF7B8EA2),
                                fontSize: 17 * s,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 0.3,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 44 * s),

                      // Description
                      AnimatedBuilder(
                        animation: bodyA,
                        builder: (context, _) => Opacity(
                          opacity: bodyA.value.clamp(0, 1),
                          child: Transform.translate(
                            offset: Offset(0, (1 - bodyA.value) * 18 * s),
                            child: Container(
                              constraints: BoxConstraints(maxWidth: 680 * s),
                              padding: EdgeInsets.only(top: 16 * s),
                              decoration: BoxDecoration(
                                border: Border(
                                  top: BorderSide(
                                    color: const Color(0xFF1E5080).withValues(alpha: 0.6),
                                    width: 1,
                                  ),
                                ),
                              ),
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  style: TextStyle(color: const Color(0xFF6B7D8E), fontSize: 14 * s, height: 1.6),
                                  children: [
                                    const TextSpan(text: 'Aprenda a conectar o '),
                                    TextSpan(text: 'ESP32', style: TextStyle(color: const Color(0xFF00C7FF), fontWeight: FontWeight.w700, fontSize: 14 * s)),
                                    const TextSpan(text: ' via '),
                                    TextSpan(text: 'WiFi', style: TextStyle(color: const Color(0xFFFF9F0A), fontWeight: FontWeight.w700, fontSize: 14 * s)),
                                    const TextSpan(text: ', usar '),
                                    TextSpan(text: 'mDNS', style: TextStyle(color: const Color(0xFF30D158), fontWeight: FontWeight.w700, fontSize: 14 * s)),
                                    const TextSpan(text: ' para nomes amigáveis e atualizar firmware via '),
                                    TextSpan(text: 'OTA', style: TextStyle(color: const Color(0xFFFF9F0A), fontWeight: FontWeight.w700, fontSize: 14 * s)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── WiFi Icon Painter ────────────────────────────────────────────────────────

class _WifiIcon extends CustomPainter {
  final double glow;
  final double s;
  const _WifiIcon({required this.glow, required this.s});
  static const _cyan = Color(0xFF00BCD4);

  @override
  void paint(Canvas canvas, Size sz) {
    final cx = sz.width / 2;
    final cy = sz.height * 0.65;

    // Glow halo
    canvas.drawCircle(
      Offset(cx, cy),
      sz.width * 0.45,
      Paint()
        ..color = _cyan.withValues(alpha: 0.15 * glow)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20),
    );

    final arcPaint = Paint()
      ..color = _cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5 * s
      ..strokeCap = StrokeCap.round;

    // WiFi arcs
    for (int i = 0; i < 3; i++) {
      final radius = (20.0 + i * 16.0) * s;
      final rect = Rect.fromCircle(center: Offset(cx, cy), radius: radius);
      final alpha = 0.4 + (2 - i) * 0.3;
      canvas.drawArc(rect, -2.36, 1.57, false, arcPaint..color = _cyan.withValues(alpha: alpha));
    }

    // Center dot
    canvas.drawCircle(
      Offset(cx, cy),
      4 * s,
      Paint()
        ..color = _cyan.withValues(alpha: 0.8 + 0.2 * glow)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 3 * glow),
    );
  }

  @override
  bool shouldRepaint(_WifiIcon o) => o.glow != glow;
}

// ── Dot Grid ─────────────────────────────────────────────────────────────────

class _DotGrid extends CustomPainter {
  final double s;
  const _DotGrid({required this.s});

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFF1E3854).withValues(alpha: 0.55)
      ..style = PaintingStyle.fill;
    final sp = 30.0 * s;
    final r = 1.0 * s;
    for (double x = sp; x < size.width; x += sp) {
      for (double y = sp; y < size.height; y += sp) {
        canvas.drawCircle(Offset(x, y), r, p);
      }
    }
  }

  @override
  bool shouldRepaint(_DotGrid o) => false;
}

// ── Corner Circuit Trace ─────────────────────────────────────────────────────

class _CornerTrace extends CustomPainter {
  final double s;
  final bool flip;
  const _CornerTrace({required this.s, required this.flip});

  @override
  void paint(Canvas canvas, Size sz) {
    if (flip) {
      canvas.translate(sz.width, sz.height);
      canvas.scale(-1, -1);
    }
    final stroke = Paint()
      ..color = const Color(0xFF00BCD4).withValues(alpha: 0.18)
      ..strokeWidth = 1.0 * s
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final dot = Paint()
      ..color = const Color(0xFF00BCD4).withValues(alpha: 0.4)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 20 * s)..lineTo(0, 0)..lineTo(20 * s, 0)
      ..moveTo(0, 45 * s)..lineTo(0, 35 * s)..lineTo(15 * s, 35 * s)
      ..moveTo(40 * s, 0)..lineTo(55 * s, 0)..lineTo(55 * s, 15 * s);

    canvas.drawPath(path, stroke);
    for (final pt in [Offset(15 * s, 35 * s), Offset(55 * s, 15 * s), Offset(20 * s, 0)]) {
      canvas.drawCircle(pt, 2.0 * s, dot);
    }
  }

  @override
  bool shouldRepaint(_CornerTrace o) => false;
}
