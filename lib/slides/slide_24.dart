import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 24: Resumo & Referências
class Slide24 extends StatefulWidget {
  final int step;
  const Slide24({super.key, required this.step});
  @override
  State<Slide24> createState() => _Slide24State();
}

class _Slide24State extends State<Slide24>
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
                  horizontal: 36 * s,
                  vertical: 4 * s,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacer(),
                    fade(
                      hA,
                      dy: -20 * s,
                      child: Text(
                        'Resumo & Referências',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28 * s,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(height: 20 * s),
                    // Summary cards row
                    reveal(
                      step,
                      0,
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: card(
                                s: s,
                                border: const Color(0xFF00BCD4),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Text(
                                        'WiFi',
                                        style: TextStyle(
                                          color: const Color(0xFF00BCD4),
                                          fontSize: 16 * s,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10 * s),
                                    ...[
                                      'Conexão sem fio IEEE 802.11',
                                      'Modos STA, AP e AP+STA',
                                      'Base para IoT com ESP32',
                                    ].map(
                                      (b) => Padding(
                                        padding: EdgeInsets.only(bottom: 6 * s),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '▸ ',
                                              style: TextStyle(
                                                color: const Color(0xFF00BCD4),
                                                fontSize: 13 * s,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                b,
                                                style: TextStyle(
                                                  color: const Color(
                                                    0xFFB0BEC5,
                                                  ),
                                                  fontSize: 13 * s,
                                                  height: 1.4,
                                                ),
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
                            SizedBox(width: 12 * s),
                            Expanded(
                              child: card(
                                s: s,
                                border: const Color(0xFF42A5F5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Text(
                                        'mDNS',
                                        style: TextStyle(
                                          color: const Color(0xFF42A5F5),
                                          fontSize: 16 * s,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10 * s),
                                    ...[
                                      'Resolução de nomes .local',
                                      'Sem servidor DNS necessário',
                                      'Acesso via esp32.local',
                                    ].map(
                                      (b) => Padding(
                                        padding: EdgeInsets.only(bottom: 6 * s),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '▸ ',
                                              style: TextStyle(
                                                color: const Color(0xFF42A5F5),
                                                fontSize: 13 * s,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                b,
                                                style: TextStyle(
                                                  color: const Color(
                                                    0xFFB0BEC5,
                                                  ),
                                                  fontSize: 13 * s,
                                                  height: 1.4,
                                                ),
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
                            SizedBox(width: 12 * s),
                            Expanded(
                              child: card(
                                s: s,
                                border: const Color(0xFFFF9F0A),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Text(
                                        'OTA',
                                        style: TextStyle(
                                          color: const Color(0xFFFF9F0A),
                                          fontSize: 16 * s,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10 * s),
                                    ...[
                                      'Atualização remota via WiFi',
                                      'ArduinoOTA / Web OTA',
                                      'Essencial para IoT em produção',
                                    ].map(
                                      (b) => Padding(
                                        padding: EdgeInsets.only(bottom: 6 * s),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '▸ ',
                                              style: TextStyle(
                                                color: const Color(0xFFFF9F0A),
                                                fontSize: 13 * s,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                b,
                                                style: TextStyle(
                                                  color: const Color(
                                                    0xFFB0BEC5,
                                                  ),
                                                  fontSize: 13 * s,
                                                  height: 1.4,
                                                ),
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
                      ),
                    ),
                    SizedBox(height: 24 * s),
                    // References
                    reveal(
                      step,
                      0,
                      card(
                        s: s,
                        border: const Color(0xFF546E7A),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Referências',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15 * s,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 10 * s),
                            ...[
                              'Espressif ESP-IDF Docs: docs.espressif.com/projects/esp-idf',
                              'RFC 6762 - Multicast DNS | RFC 6763 - DNS-Based Service Discovery',
                              'Arduino ESP32 Core: github.com/espressif/arduino-esp32',
                            ].map(
                              (ref) => Padding(
                                padding: EdgeInsets.only(bottom: 6 * s),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '•  ',
                                      style: TextStyle(
                                        color: const Color(0xFF546E7A),
                                        fontSize: 13 * s,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        ref,
                                        style: TextStyle(
                                          color: const Color(0xFFB0BEC5),
                                          fontSize: 13 * s,
                                          height: 1.4,
                                        ),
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
                    Spacer(),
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
