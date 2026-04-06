import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 6: Modos WiFi na ESP32 — 3 mode cards
class Slide06 extends StatefulWidget {
  final int step;
  const Slide06({super.key, this.step = 0});
  @override
  State<Slide06> createState() => _Slide06State();
}

class _Slide06State extends State<Slide06>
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
                        'Modos WiFi na ESP32',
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
                            child: reveal(
                              step,
                              1,
                              _ModeCard(
                                s: s,
                                title: 'Modo Station (STA)',
                                color: const Color(0xFF00C7FF),
                                desc:
                                    'ESP32 conecta-se a um roteador WiFi existente como cliente',
                                lines: [
                                  'WiFi.begin(ssid, password)',
                                  'Recebe IP via DHCP',
                                  'Acessa internet',
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 12 * s),
                          Expanded(
                            child: reveal(
                              step,
                              2,
                              _ModeCard(
                                s: s,
                                title: 'Modo Access Point (AP)',
                                color: const Color(0xFFFF9F0A),
                                desc:
                                    'ESP32 cria sua própria rede WiFi para outros dispositivos',
                                lines: [
                                  'WiFi.softAP(ssid, password)',
                                  'IP padrão: 192.168.4.1',
                                  'Até 10 clientes',
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 12 * s),
                          Expanded(
                            child: reveal(
                              step,
                              3,
                              _ModeCard(
                                s: s,
                                title: 'Modo AP + STA',
                                color: const Color(0xFF00BFA5),
                                desc:
                                    'ESP32 opera simultaneamente como AP e Station',
                                lines: [
                                  'WiFi.mode(WIFI_AP_STA)',
                                  'Bridge entre redes',
                                  'Máxima flexibilidade',
                                ],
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

class _ModeCard extends StatelessWidget {
  final double s;
  final String title;
  final Color color;
  final String desc;
  final List<String> lines;
  const _ModeCard({
    required this.s,
    required this.title,
    required this.color,
    required this.desc,
    required this.lines,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 16 * s),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 16 * s,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8 * s),
          Text(
            desc,
            style: TextStyle(
              color: const Color(0xFF7B8EA2),
              fontSize: 11 * s,
              height: 1.4,
            ),
          ),
          SizedBox(height: 12 * s),
          for (final line in lines)
            Padding(
              padding: EdgeInsets.only(bottom: 4 * s),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8 * s,
                  vertical: 4 * s,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF060E1A),
                  borderRadius: BorderRadius.circular(4 * s),
                ),
                child: Text(
                  line,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    color: const Color(0xFFD4D4D4),
                    fontSize: 10.5 * s,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
