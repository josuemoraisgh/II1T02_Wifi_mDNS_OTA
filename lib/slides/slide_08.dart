import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 8: Fluxo de Conexão WiFi na ESP32
class Slide08 extends StatefulWidget {
  final int step;
  const Slide08({super.key, this.step = 0});
  @override
  State<Slide08> createState() => _Slide08State();
}

class _Slide08State extends State<Slide08>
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
                        'Fluxo de Conexão WiFi na ESP32',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 10 * s),
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              reveal(
                                step,
                                1,
                                _FlowBox(
                                  s: s,
                                  label: 'WiFi.begin(ssid, pwd)',
                                  color: const Color(0xFF00C7FF),
                                  isTerminator: true,
                                ),
                              ),
                              reveal(step, 1, _FlowArrow(s: s)),
                              reveal(
                                step,
                                2,
                                _FlowBox(
                                  s: s,
                                  label: 'Escanear redes',
                                  color: const Color(0xFF007AFF),
                                ),
                              ),
                              reveal(step, 2, _FlowArrow(s: s)),
                              reveal(
                                step,
                                3,
                                _FlowDiamond(
                                  s: s,
                                  label: 'SSID\nencontrado?',
                                  color: const Color(0xFFFF9F0A),
                                ),
                              ),
                              reveal(step, 3, _FlowArrow(s: s)),
                              reveal(
                                step,
                                4,
                                _FlowBox(
                                  s: s,
                                  label: 'Handshake WPA2',
                                  color: const Color(0xFF00BFA5),
                                ),
                              ),
                              reveal(step, 4, _FlowArrow(s: s)),
                              reveal(
                                step,
                                5,
                                _FlowBox(
                                  s: s,
                                  label: 'Conectado! IP obtido',
                                  color: const Color(0xFF00BFA5),
                                  isTerminator: true,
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
        );
      },
    );
  }
}

class _FlowBox extends StatelessWidget {
  final double s;
  final String label;
  final Color color;
  final bool isTerminator;
  const _FlowBox({
    required this.s,
    required this.label,
    required this.color,
    this.isTerminator = false,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24 * s, vertical: 4 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(isTerminator ? 24 * s : 8 * s),
        border: Border.all(color: color.withValues(alpha: 0.7), width: 1.5),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.15), blurRadius: 12 * s),
        ],
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14 * s,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _FlowDiamond extends StatelessWidget {
  final double s;
  final String label;
  final Color color;
  const _FlowDiamond({
    required this.s,
    required this.label,
    required this.color,
  });
  @override
  Widget build(BuildContext context) {
    final w = 160 * s;
    final h = 80 * s;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2 * s),
      child: SizedBox(
        width: w,
        height: h,
        child: CustomPaint(
          painter: _DiamondPainter(color: color, s: s),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 12 * s,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}

class _FlowArrow extends StatelessWidget {
  final double s;
  const _FlowArrow({required this.s});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4 * s),
      child: Icon(
        Icons.arrow_downward_rounded,
        color: const Color(0xFF00C7FF).withValues(alpha: 0.5),
        size: 24 * s,
      ),
    );
  }
}

class _DiamondPainter extends CustomPainter {
  final Color color;
  final double s;
  const _DiamondPainter({required this.color, required this.s});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final path = Path()
      ..moveTo(cx, 0) // topo
      ..lineTo(size.width, cy) // direita
      ..lineTo(cx, size.height) // fundo
      ..lineTo(0, cy) // esquerda
      ..close();

    // Preenchimento
    canvas.drawPath(
      path,
      Paint()..color = const Color(0xFF0A1E38).withValues(alpha: 0.8),
    );

    // Sombra
    canvas.drawPath(
      path,
      Paint()
        ..color = color.withValues(alpha: 0.15)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12 * s),
    );

    // Borda
    canvas.drawPath(
      path,
      Paint()
        ..color = color.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(_DiamondPainter old) => old.color != color;
}
