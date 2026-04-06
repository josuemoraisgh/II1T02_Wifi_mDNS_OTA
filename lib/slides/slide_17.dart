import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 17: O que é OTA?
class Slide17 extends StatefulWidget {
  final int step;
  const Slide17({super.key, required this.step});
  @override
  State<Slide17> createState() => _Slide17State();
}

class _Slide17State extends State<Slide17>
    with SingleTickerProviderStateMixin, SlideHelpers {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Animation<double> _iv(double a, double b) => CurvedAnimation(
    parent: _c,
    curve: Interval(a, b, curve: Curves.easeOutCubic),
  );

  @override
  Widget build(BuildContext context) {
    final hA = _iv(0.0, 0.3);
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
                padding: EdgeInsets.symmetric(
                  horizontal: 48 * s,
                  vertical: 32 * s,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      fade(
                        hA,
                        dy: -20 * s,
                        child: Text(
                          'O que é OTA?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32 * s,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(height: 28 * s),
                      reveal(
                        step,
                        1,
                        card(
                          s: s,
                          border: const Color(0xFFFF9F0A),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Definição',
                                style: TextStyle(
                                  color: const Color(0xFFFF9F0A),
                                  fontSize: 18 * s,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 8 * s),
                              Text(
                                'OTA (Over-The-Air) permite atualizar o firmware de um dispositivo remotamente via WiFi, sem conexão física USB.',
                                style: TextStyle(
                                  color: const Color(0xFFB0BEC5),
                                  fontSize: 15 * s,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20 * s),
                      reveal(
                        step,
                        2,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Por que usar OTA?',
                              style: TextStyle(
                                color: const Color(0xFFFF9F0A),
                                fontSize: 20 * s,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 12 * s),
                            _bullet(
                              s,
                              'Dispositivos em locais de difícil acesso',
                              Icons.location_off,
                            ),
                            _bullet(
                              s,
                              'Atualizações em massa de frotas IoT',
                              Icons.devices,
                            ),
                            _bullet(
                              s,
                              'Correções rápidas de bugs',
                              Icons.bug_report,
                            ),
                            _bullet(
                              s,
                              'Novas funcionalidades remotamente',
                              Icons.add_circle_outline,
                            ),
                          ],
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

  Widget _bullet(double s, String text, IconData icon) => Padding(
    padding: EdgeInsets.only(bottom: 8 * s),
    child: Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFFFF9F0A).withValues(alpha: 0.8),
          size: 20 * s,
        ),
        SizedBox(width: 10 * s),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: const Color(0xFFB0BEC5), fontSize: 15 * s),
          ),
        ),
      ],
    ),
  );
}
