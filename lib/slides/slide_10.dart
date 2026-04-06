import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 10: mDNS — Section Title
class Slide10 extends StatefulWidget {
  const Slide10({super.key});
  @override
  State<Slide10> createState() => _Slide10State();
}

class _Slide10State extends State<Slide10> with TickerProviderStateMixin {
  late final AnimationController _entry;
  late final AnimationController _glow;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();
    _glow = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _entry.dispose();
    _glow.dispose();
    super.dispose();
  }

  Animation<double> _iv(double a, double b) => CurvedAnimation(
    parent: _entry,
    curve: Interval(a, b, curve: Curves.easeOutCubic),
  );

  @override
  Widget build(BuildContext context) {
    final titleA = _iv(0.2, 0.6);
    final lineA = _iv(0.35, 0.65);
    final subA = _iv(0.45, 0.75);
    final glowA = Tween<double>(
      begin: 0.4,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _glow, curve: Curves.easeInOut));

    return LayoutBuilder(
      builder: (context, box) {
        final s = (box.maxWidth / 960).clamp(0.25, 2.5);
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
              Positioned.fill(
                child: CustomPaint(painter: DotGrid(s: s)),
              ),
              AnimatedBuilder(
                animation: glowA,
                builder: (context, _) => Center(
                  child: Container(
                    width: 300 * s,
                    height: 300 * s,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(
                            0xFF007AFF,
                          ).withValues(alpha: 0.08 * glowA.value),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedBuilder(
                      animation: titleA,
                      builder: (context, _) => Opacity(
                        opacity: titleA.value.clamp(0, 1),
                        child: Transform.translate(
                          offset: Offset(0, (1 - titleA.value) * 22 * s),
                          child: Text(
                            'mDNS',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 60 * s,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    AnimatedBuilder(
                      animation: lineA,
                      builder: (context, _) => Container(
                        width: 200 * s * lineA.value,
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              const Color(0xFF007AFF).withValues(alpha: 0.8),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    AnimatedBuilder(
                      animation: subA,
                      builder: (context, _) => Opacity(
                        opacity: subA.value.clamp(0, 1),
                        child: Transform.translate(
                          offset: Offset(0, (1 - subA.value) * 14 * s),
                          child: Text(
                            'Multicast DNS — Resolução de Nomes na Rede Local',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: const Color(0xFF7B8EA2),
                              fontSize: 17 * s,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
