import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 12: DNS Tradicional vs mDNS
class Slide12 extends StatefulWidget {
  final int step;
  const Slide12({super.key, this.step = 0});
  @override
  State<Slide12> createState() => _Slide12State();
}

class _Slide12State extends State<Slide12>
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
                        'DNS Tradicional vs mDNS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 20 * s),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: reveal(
                              step,
                              1,
                              _CompareBox(
                                s: s,
                                title: 'DNS Tradicional (Unicast)',
                                color: const Color(0xFFFF453A),
                                items: [
                                  'Precisa de um servidor DNS central',
                                  'Consulta unicast: pergunta a 1 servidor',
                                  'Porta UDP 53',
                                  'Funciona na internet (domínios .com, .br)',
                                  'Registros mantidos manualmente',
                                  'Sem internet = sem resolução de nomes',
                                ],
                                example: 'PC → Servidor DNS → IP',
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          Expanded(
                            child: reveal(
                              step,
                              2,
                              _CompareBox(
                                s: s,
                                title: 'mDNS (Multicast)',
                                color: const Color(0xFF00BFA5),
                                items: [
                                  'Não precisa de servidor — descentralizado!',
                                  'Consulta multicast: pergunta a todos',
                                  'Porta UDP 5353, endereço 224.0.0.251',
                                  'Funciona só na rede local (domínio .local)',
                                  'Registros automáticos — cada dispositivo se anuncia',
                                  'Funciona sem internet — perfeito para IoT!',
                                ],
                                example: 'PC → Broadcast → ESP32 responde!',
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

class _CompareBox extends StatelessWidget {
  final double s;
  final String title;
  final Color color;
  final List<String> items;
  final String example;
  const _CompareBox({
    required this.s,
    required this.title,
    required this.color,
    required this.items,
    required this.example,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
      ),
      child: SingleChildScrollView(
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
            SizedBox(height: 12 * s),
            for (final item in items)
              Padding(
                padding: EdgeInsets.only(bottom: 6 * s),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• ',
                      style: TextStyle(
                        color: color.withValues(alpha: 0.7),
                        fontSize: 12 * s,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          color: const Color(0xFFCCDDE8),
                          fontSize: 12 * s,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            SizedBox(height: 8 * s),
            Container(
              padding: EdgeInsets.all(10 * s),
              decoration: BoxDecoration(
                color: const Color(0xFF060E1A),
                borderRadius: BorderRadius.circular(6 * s),
              ),
              child: Text(
                example,
                style: TextStyle(
                  fontFamily: 'monospace',
                  color: color,
                  fontSize: 11 * s,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
