import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 21: Implementando OTA na ESP32
class Slide21 extends StatefulWidget {
  final int step;
  const Slide21({super.key, required this.step});
  @override
  State<Slide21> createState() => _Slide21State();
}

class _Slide21State extends State<Slide21>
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

    const code = '''// ArduinoOTA - Exemplo Básico
#include <ArduinoOTA.h>

void setup() {
  WiFi.begin("SSID", "PASS");
  while (WiFi.status() != WL_CONNECTED)
    delay(500);

  ArduinoOTA.setHostname("esp32");
  ArduinoOTA.setPassword("admin");

  ArduinoOTA.onStart([]() {
    Serial.println("Atualizando...");
  });

  ArduinoOTA.begin();
}

void loop() {
  ArduinoOTA.handle();
}''';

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
                  vertical: 20 * s,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    fade(
                      hA,
                      dy: -20 * s,
                      child: Text(
                        'Implementando OTA na ESP32',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28 * s,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Code
                          Expanded(
                            child: reveal(
                              step,
                              1,
                              codeBlock(
                                s: s,
                                border: const Color(0xFFFF6F00),
                                code: code,
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          // Cards
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  reveal(
                                    step,
                                    1,
                                    card(
                                      s: s,
                                      border: const Color(0xFFFF6F00),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'ArduinoOTA.h',
                                            style: TextStyle(
                                              color: const Color(0xFFFF6F00),
                                              fontSize: 15 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'Biblioteca nativa do framework Arduino para ESP32',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 13 * s,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10 * s),
                                  reveal(
                                    step,
                                    2,
                                    card(
                                      s: s,
                                      border: const Color(0xFF00BCD4),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'setHostname()',
                                            style: TextStyle(
                                              color: const Color(0xFF00BCD4),
                                              fontSize: 15 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'Define nome do dispositivo na rede (usa mDNS!)',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 13 * s,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10 * s),
                                  reveal(
                                    step,
                                    3,
                                    card(
                                      s: s,
                                      border: const Color(0xFFEF5350),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'setPassword()',
                                            style: TextStyle(
                                              color: const Color(0xFFEF5350),
                                              fontSize: 15 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'Protege com senha a atualização remota',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 13 * s,
                                              height: 1.4,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10 * s),
                                  reveal(
                                    step,
                                    3,
                                    card(
                                      s: s,
                                      border: const Color(0xFF4DB6AC),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'handle()',
                                            style: TextStyle(
                                              color: const Color(0xFF4DB6AC),
                                              fontSize: 15 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'Verifica novas atualizações a cada loop',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 13 * s,
                                              height: 1.4,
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
