import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 13: Como Funciona o mDNS — Flow diagram
class Slide13 extends StatefulWidget {
  final int step;
  const Slide13({super.key, this.step = 0});
  @override
  State<Slide13> createState() => _Slide13State();
}

class _Slide13State extends State<Slide13>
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
                        'Como Funciona o mDNS',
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
                            // Browser
                            reveal(
                              step,
                              1,
                              _FlowNode(
                                s: s,
                                icon: Icons.computer,
                                label: 'Navegador Web',
                                sub: 'Digita: esp32.local',
                                color: const Color(0xFF007AFF),
                              ),
                            ),
                            reveal(
                              step,
                              2,
                              _FlowHArrow(s: s, label: 'esp32.local?'),
                            ),
                            // Network
                            reveal(
                              step,
                              2,
                              _FlowNode(
                                s: s,
                                icon: Icons.wifi,
                                label: 'Rede Local\n(Multicast)',
                                sub: '224.0.0.251:5353',
                                color: const Color(0xFFFF9F0A),
                              ),
                            ),
                            reveal(step, 3, _FlowHArrow(s: s, label: 'Query')),
                            // ESP32
                            reveal(
                              step,
                              3,
                              _FlowNode(
                                s: s,
                                icon: Icons.memory,
                                label: 'ESP32',
                                sub: 'mDNS Responder\nesp32.local',
                                color: const Color(0xFF00C7FF),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 12 * s),
                    reveal(
                      step,
                      4,
                      Center(
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 24 * s,
                            vertical: 12 * s,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF0A1E38,
                            ).withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(8 * s),
                            border: Border.all(
                              color: const Color(
                                0xFF00BFA5,
                              ).withValues(alpha: 0.5),
                            ),
                          ),
                          child: Text(
                            'Resposta: esp32.local = 192.168.1.105 → Acesso via http://esp32.local',
                            style: TextStyle(
                              color: const Color(0xFF00BFA5),
                              fontSize: 13 * s,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 8 * s),
                    reveal(
                      step,
                      4,
                      Center(
                        child: Text(
                          'Protocolo: UDP | Porta: 5353 | Domínio: .local',
                          style: TextStyle(
                            color: const Color(0xFF7B8EA2),
                            fontSize: 11 * s,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 12 * s),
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

class _FlowNode extends StatelessWidget {
  final double s;
  final IconData icon;
  final String label;
  final String sub;
  final Color color;
  const _FlowNode({
    required this.s,
    required this.icon,
    required this.label,
    required this.sub,
    required this.color,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150 * s,
      padding: EdgeInsets.all(14 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 12 * s),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 28 * s),
          SizedBox(height: 6 * s),
          Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 12 * s,
              fontWeight: FontWeight.w700,
              height: 1.3,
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

class _FlowHArrow extends StatelessWidget {
  final double s;
  final String label;
  const _FlowHArrow({required this.s, required this.label});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4 * s),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(color: const Color(0xFF7B8EA2), fontSize: 9 * s),
          ),
          Icon(
            Icons.arrow_forward_rounded,
            color: const Color(0xFF00C7FF).withValues(alpha: 0.5),
            size: 22 * s,
          ),
        ],
      ),
    );
  }
}
