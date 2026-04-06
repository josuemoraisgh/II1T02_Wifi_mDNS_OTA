import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 5: Arquitetura WiFi — Network diagram
class Slide05 extends StatefulWidget {
  final int step;
  const Slide05({super.key, this.step = 0});
  @override
  State<Slide05> createState() => _Slide05State();
}

class _Slide05State extends State<Slide05>
    with SingleTickerProviderStateMixin, SlideHelpers {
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

  @override
  Widget build(BuildContext context) {
    final titleA = _iv(0.0, 0.4);
    final step = widget.step;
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
              Padding(
                padding: EdgeInsets.fromLTRB(36 * s, 28 * s, 36 * s, 16 * s),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    fade(
                      titleA,
                      dy: -20 * s,
                      child: Text(
                        'Arquitetura WiFi',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 24 * s),
                    Expanded(
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            reveal(
                              step,
                              1,
                              _NetBox(
                                s: s,
                                label: 'Internet',
                                sub: 'WAN',
                                color: const Color(0xFF007AFF),
                                icon: Icons.public,
                              ),
                            ),
                            reveal(step, 1, _Arrow(s: s)),
                            reveal(
                              step,
                              2,
                              _NetBox(
                                s: s,
                                label: 'Roteador WiFi',
                                sub: '2.4 GHz / 5 GHz',
                                color: const Color(0xFFFF9F0A),
                                icon: Icons.router,
                              ),
                            ),
                            reveal(step, 2, _Arrow(s: s)),
                            reveal(
                              step,
                              3,
                              _NetBox(
                                s: s,
                                label: 'ESP32',
                                sub: 'WiFi STA Mode\n192.168.x.x',
                                color: const Color(0xFF00C7FF),
                                icon: Icons.memory,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    reveal(
                      step,
                      3,
                      Center(
                        child: Container(
                          margin: EdgeInsets.only(bottom: 12 * s),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20 * s,
                            vertical: 10 * s,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF0A1E38,
                            ).withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(8 * s),
                            border: Border.all(
                              color: const Color(
                                0xFF00BFA5,
                              ).withValues(alpha: 0.4),
                            ),
                          ),
                          child: Text(
                            'Sinal WiFi: IEEE 802.11 | SSID + Password',
                            style: TextStyle(
                              color: const Color(0xFF00BFA5),
                              fontSize: 12 * s,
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

class _NetBox extends StatelessWidget {
  final double s;
  final String label;
  final String sub;
  final Color color;
  final IconData icon;
  const _NetBox({
    required this.s,
    required this.label,
    required this.sub,
    required this.color,
    required this.icon,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160 * s,
      padding: EdgeInsets.all(16 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 16 * s),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 32 * s),
          SizedBox(height: 8 * s),
          Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14 * s,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4 * s),
          Text(
            sub,
            style: TextStyle(
              color: const Color(0xFF7B8EA2),
              fontSize: 10 * s,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Arrow extends StatelessWidget {
  final double s;
  const _Arrow({required this.s});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8 * s),
      child: Icon(
        Icons.arrow_forward_rounded,
        color: const Color(0xFF00C7FF).withValues(alpha: 0.6),
        size: 28 * s,
      ),
    );
  }
}
