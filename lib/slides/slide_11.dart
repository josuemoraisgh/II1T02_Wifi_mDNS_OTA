import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 11: O que é mDNS?
class Slide11 extends StatefulWidget {
  final int step;
  const Slide11({super.key, this.step = 0});
  @override
  State<Slide11> createState() => _Slide11State();
}

class _Slide11State extends State<Slide11>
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
                        'O que é mDNS?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 6 * s),
                    fade(
                      _iv(0.1, 0.5),
                      dy: 12 * s,
                      child: Text(
                        'mDNS (Multicast DNS) permite que dispositivos se encontrem na rede local usando nomes amigáveis ao invés de endereços IP',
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
                            child: reveal(
                              step,
                              1,
                              card(
                                s: s,
                                border: const Color(0xFFFF9F0A),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Detalhes Técnicos',
                                      style: TextStyle(
                                        color: const Color(0xFFFF9F0A),
                                        fontSize: 13 * s,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 8 * s),
                                    _bullet(s, 'Protocolo RFC 6762'),
                                    _bullet(s, 'Usa porta UDP 5353'),
                                    _bullet(
                                      s,
                                      'Endereço multicast 224.0.0.251',
                                    ),
                                    _bullet(s, 'Domínio .local'),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          Expanded(
                            child: reveal(
                              step,
                              2,
                              card(
                                s: s,
                                border: const Color(0xFFFF9F0A),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Vantagens',
                                      style: TextStyle(
                                        color: const Color(0xFFFF9F0A),
                                        fontSize: 13 * s,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: 8 * s),
                                    _bullet(s, 'Não precisa de servidor DNS'),
                                    _bullet(
                                      s,
                                      'Funciona em redes locais sem internet',
                                    ),
                                    _bullet(s, 'Nome amigável: esp32.local'),
                                    _bullet(
                                      s,
                                      'Descoberta automática de serviços',
                                    ),
                                    SizedBox(height: 12 * s),
                                    Container(
                                      padding: EdgeInsets.all(10 * s),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF060E1A),
                                        borderRadius: BorderRadius.circular(
                                          8 * s,
                                        ),
                                      ),
                                      child: Text(
                                        'Ao invés de acessar 192.168.1.105,\nbasta digitar "esp32.local" no navegador!',
                                        style: TextStyle(
                                          color: const Color(0xFF00BFA5),
                                          fontSize: 11.5 * s,
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                  ],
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
