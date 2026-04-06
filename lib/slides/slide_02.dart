import 'package:flutter/material.dart';

/// Slide 2: Agenda — 3 cards (WiFi, mDNS, OTA)
class Slide02 extends StatefulWidget {
  final int step;
  const Slide02({super.key, this.step = 0});
  @override
  State<Slide02> createState() => _Slide02State();
}

class _Slide02State extends State<Slide02> with SingleTickerProviderStateMixin {
  late final AnimationController _entry;

  @override
  void initState() {
    super.initState();
    _entry = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..forward();
  }

  @override
  void dispose() {
    _entry.dispose();
    super.dispose();
  }

  Animation<double> _iv(double a, double b) => CurvedAnimation(
    parent: _entry,
    curve: Interval(a, b, curve: Curves.easeOutCubic),
  );

  Widget _fade(
    Animation<double> a, {
    required double dy,
    required Widget child,
  }) => AnimatedBuilder(
    animation: a,
    builder: (context, _) => Opacity(
      opacity: a.value.clamp(0.0, 1.0),
      child: Transform.translate(
        offset: Offset(0, dy * (1 - a.value)),
        child: child,
      ),
    ),
  );

  Widget _reveal(int threshold, Widget child) {
    final visible = widget.step >= threshold;
    return AnimatedOpacity(
      opacity: visible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOut,
      child: AnimatedScale(
        scale: visible ? 1.0 : 0.75,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutBack,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final titleA = _iv(0.0, 0.4);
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
                child: CustomPaint(painter: _DotGrid(s: s)),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(36 * s, 28 * s, 36 * s, 16 * s),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _fade(
                      titleA,
                      dy: -20 * s,
                      child: Text(
                        'Agenda',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 24 * s),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: _reveal(
                              1,
                              _AgendaCard(
                                s: s,
                                number: '01',
                                title: 'WiFi',
                                color: const Color(0xFF00C7FF),
                                desc:
                                    'Padrões, segurança, modos STA/AP, código completo, eventos e fluxo de conexão',
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          Expanded(
                            child: _reveal(
                              2,
                              _AgendaCard(
                                s: s,
                                number: '02',
                                title: 'mDNS',
                                color: const Color(0xFF007AFF),
                                desc:
                                    'DNS vs mDNS, Service Discovery, Web Server com .local e código detalhado',
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          Expanded(
                            child: _reveal(
                              3,
                              _AgendaCard(
                                s: s,
                                number: '03',
                                title: 'OTA',
                                color: const Color(0xFFFF9F0A),
                                desc:
                                    'Partições Flash, ArduinoOTA, Web OTA, segurança e integração completa',
                              ),
                            ),
                          ),
                        ],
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

class _AgendaCard extends StatelessWidget {
  final double s;
  final String number;
  final String title;
  final Color color;
  final String desc;
  const _AgendaCard({
    required this.s,
    required this.number,
    required this.title,
    required this.color,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(22 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(16 * s),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 20 * s),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            number,
            style: TextStyle(
              color: color.withValues(alpha: 0.5),
              fontSize: 48 * s,
              fontWeight: FontWeight.w800,
              height: 1,
            ),
          ),
          SizedBox(height: 12 * s),
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 28 * s,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 12 * s),
          Text(
            desc,
            style: TextStyle(
              color: const Color(0xFF7B8EA2),
              fontSize: 12 * s,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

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
