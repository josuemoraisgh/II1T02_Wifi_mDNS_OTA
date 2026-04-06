import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 3: O que é WiFi?
class Slide03 extends StatefulWidget {
  final int step;
  const Slide03({super.key, this.step = 0});
  @override
  State<Slide03> createState() => _Slide03State();
}

class _Slide03State extends State<Slide03>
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
    final subA = _iv(0.15, 0.55);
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
                        'O que é WiFi?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 6 * s),
                    fade(
                      subA,
                      dy: 12 * s,
                      child: Text(
                        'WiFi (Wireless Fidelity) é uma tecnologia de rede sem fio baseada no padrão IEEE 802.11',
                        style: TextStyle(
                          color: const Color(0xFFFF9F0A),
                          fontSize: 13 * s,
                          height: 1.4,
                        ),
                      ),
                    ),
                    SizedBox(height: 20 * s),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: Column(
                              children: [
                                reveal(
                                  step,
                                  1,
                                  card(
                                    s: s,
                                    border: const Color(0xFFFF9F0A),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Principais Características',
                                          style: TextStyle(
                                            color: const Color(0xFFFF9F0A),
                                            fontSize: 13 * s,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 8 * s),
                                        _bullet(
                                          s,
                                          'Opera nas frequências 2.4 GHz e 5 GHz',
                                        ),
                                        _bullet(
                                          s,
                                          'Alcance típico de 30-100 metros',
                                        ),
                                        _bullet(
                                          s,
                                          'Velocidades de até 9.6 Gbps (WiFi 6)',
                                        ),
                                        _bullet(
                                          s,
                                          'Protocolos: 802.11 a/b/g/n/ac/ax',
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 12 * s),
                                reveal(
                                  step,
                                  2,
                                  card(
                                    s: s,
                                    border: const Color(0xFFFF9F0A),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Aplicações IoT',
                                          style: TextStyle(
                                            color: const Color(0xFFFF9F0A),
                                            fontSize: 13 * s,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 8 * s),
                                        _bullet(
                                          s,
                                          'Conexão de dispositivos embarcados à internet',
                                        ),
                                        _bullet(
                                          s,
                                          'Comunicação entre dispositivos na rede local',
                                        ),
                                        _bullet(
                                          s,
                                          'Acesso remoto e monitoramento',
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 24 * s),
                          Expanded(
                            flex: 4,
                            child: reveal(
                              step,
                              3,
                              Center(
                                child: Image.asset(
                                  'assets/media/image2.svg',
                                  width: 250 * s,
                                  errorBuilder: (_, _, _) => Icon(
                                    Icons.wifi,
                                    size: 120 * s,
                                    color: const Color(
                                      0xFF00C7FF,
                                    ).withValues(alpha: 0.4),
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
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _bullet(double s, String text) => Padding(
    padding: EdgeInsets.only(bottom: 4 * s),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '• ',
          style: TextStyle(color: const Color(0xFF00C7FF), fontSize: 12 * s),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: const Color(0xFFCCDDE8),
              fontSize: 12 * s,
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}
