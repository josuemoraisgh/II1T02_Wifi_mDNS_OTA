import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 19: Fluxo de Atualização OTA
class Slide19 extends StatefulWidget {
  final int step;
  const Slide19({super.key, required this.step});
  @override
  State<Slide19> createState() => _Slide19State();
}

class _Slide19State extends State<Slide19>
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

    final steps = <(String, String, String, Color)>[
      (
        '1',
        'Compilar',
        'Novo firmware compilado no PC',
        const Color(0xFF42A5F5),
      ),
      (
        '2',
        'Upload WiFi',
        'Firmware enviado via rede WiFi',
        const Color(0xFF00BCD4),
      ),
      (
        '3',
        'Receber',
        'ESP32 recebe dados na partição OTA',
        const Color(0xFFFF6F00),
      ),
      (
        '4',
        'Verificar',
        'Checksum e validação do firmware',
        const Color(0xFF4DB6AC),
      ),
      (
        '5',
        'Reboot',
        'ESP32 reinicia com o novo firmware',
        const Color(0xFF26C6DA),
      ),
    ];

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
                  horizontal: 40 * s,
                  vertical: 16 * s,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      fade(
                        hA,
                        dy: -20 * s,
                        child: Text(
                          'Fluxo de Atualização OTA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26 * s,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(height: 16 * s),
                      // Steps 1-2
                      reveal(
                        step,
                        1,
                        Row(
                          children: [
                            for (var i = 0; i < 2; i++) ...[
                              Expanded(
                                child: _stepBox(
                                  s,
                                  steps[i].$1,
                                  steps[i].$2,
                                  steps[i].$4,
                                ),
                              ),
                              if (i < 1)
                                Icon(
                                  Icons.arrow_forward,
                                  color: steps[i].$4,
                                  size: 18 * s,
                                ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: 4 * s),
                      reveal(
                        step,
                        1,
                        Row(
                          children: [
                            for (var i = 0; i < 2; i++) ...[
                              Expanded(
                                child: Text(
                                  steps[i].$3,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: const Color(0xFFB0BEC5),
                                    fontSize: 12 * s,
                                  ),
                                ),
                              ),
                              if (i < 1) SizedBox(width: 18 * s),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: 10 * s),
                      // Steps 3-4
                      reveal(
                        step,
                        2,
                        Row(
                          children: [
                            for (var i = 2; i < 4; i++) ...[
                              Expanded(
                                child: _stepBox(
                                  s,
                                  steps[i].$1,
                                  steps[i].$2,
                                  steps[i].$4,
                                ),
                              ),
                              if (i < 3)
                                Icon(
                                  Icons.arrow_forward,
                                  color: steps[i].$4,
                                  size: 18 * s,
                                ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: 4 * s),
                      reveal(
                        step,
                        2,
                        Row(
                          children: [
                            for (var i = 2; i < 4; i++) ...[
                              Expanded(
                                child: Text(
                                  steps[i].$3,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: const Color(0xFFB0BEC5),
                                    fontSize: 12 * s,
                                  ),
                                ),
                              ),
                              if (i < 3) SizedBox(width: 18 * s),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(height: 10 * s),
                      // Step 5
                      reveal(
                        step,
                        3,
                        Row(
                          children: [
                            Expanded(
                              child: _stepBox(
                                s,
                                steps[4].$1,
                                steps[4].$2,
                                steps[4].$4,
                              ),
                            ),
                            const Expanded(child: SizedBox.shrink()),
                          ],
                        ),
                      ),
                      SizedBox(height: 4 * s),
                      reveal(
                        step,
                        3,
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                steps[4].$3,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: const Color(0xFFB0BEC5),
                                  fontSize: 12 * s,
                                ),
                              ),
                            ),
                            const Expanded(child: SizedBox.shrink()),
                          ],
                        ),
                      ),
                      SizedBox(height: 14 * s),
                      // Partition diagram
                      reveal(
                        step,
                        4,
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20 * s,
                            vertical: 16 * s,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A1929),
                            borderRadius: BorderRadius.circular(10 * s),
                            border: Border.all(
                              color: const Color(
                                0xFF42A5F5,
                              ).withValues(alpha: 0.6),
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                'Partições Flash ESP32:',
                                style: TextStyle(
                                  color: const Color(0xFFFF6F00),
                                  fontSize: 14 * s,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 8 * s),
                              Text(
                                '[ Bootloader ]  [ App0 (ativa) ]  [ App1 (OTA) ]  [ SPIFFS/NVS ]',
                                style: TextStyle(
                                  color: const Color(0xFFE8ECF1),
                                  fontSize: 13 * s,
                                  fontFamily: 'Consolas',
                                ),
                              ),
                            ],
                          ),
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

  Widget _stepBox(double s, String num, String label, Color color) => Container(
    height: 54 * s,
    decoration: BoxDecoration(
      color: const Color(0xFF1B2838),
      borderRadius: BorderRadius.circular(8 * s),
      border: Border.all(color: color, width: 2),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          num,
          style: TextStyle(
            color: color,
            fontSize: 20 * s,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 2 * s),
        Text(
          label,
          style: TextStyle(
            color: const Color(0xFFE8ECF1),
            fontSize: 12 * s,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}
