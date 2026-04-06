import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 14: Implementando mDNS na ESP32
class Slide14 extends StatefulWidget {
  final int step;
  const Slide14({super.key, this.step = 0});
  @override
  State<Slide14> createState() => _Slide14State();
}

class _Slide14State extends State<Slide14>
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

  static const _code = '''// Exemplo mDNS - Arduino IDE
#include <ESPmDNS.h>

void setup() {
  WiFi.begin("SSID", "PASS");
  while (WiFi.status() != WL_CONNECTED)
    delay(500);

  // Inicia mDNS com nome
  if (MDNS.begin("esp32")) {
    Serial.println("mDNS OK!");
  }

  // Registra serviço HTTP
  MDNS.addService("http","tcp",80);
}''';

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
                        'Implementando mDNS na ESP32',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 5,
                            child: reveal(
                              step,
                              1,
                              codeBlock(
                                s: s,
                                border: const Color(0xFF007AFF),
                                code: _code,
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          Expanded(
                            flex: 4,
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  reveal(
                                    step,
                                    2,
                                    _InfoCard(
                                      s: s,
                                      title: 'Library',
                                      color: const Color(0xFF00C7FF),
                                      desc:
                                          'ESPmDNS.h já inclusa no SDK da ESP32',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    3,
                                    _InfoCard(
                                      s: s,
                                      title: 'MDNS.begin()',
                                      color: const Color(0xFFFF9F0A),
                                      desc:
                                          'Registra o hostname na rede local .local',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    3,
                                    _InfoCard(
                                      s: s,
                                      title: 'addService()',
                                      color: const Color(0xFF00BFA5),
                                      desc:
                                          'Anuncia serviços (HTTP, MQTT, etc)',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    4,
                                    _InfoCard(
                                      s: s,
                                      title: 'Resultado',
                                      color: const Color(0xFF007AFF),
                                      desc: 'Acesse via http://esp32.local',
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

class _InfoCard extends StatelessWidget {
  final double s;
  final String title;
  final Color color;
  final String desc;
  const _InfoCard({
    required this.s,
    required this.title,
    required this.color,
    required this.desc,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(10 * s),
        border: Border.all(color: color.withValues(alpha: 0.5), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 13 * s,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6 * s),
          Text(
            desc,
            style: TextStyle(
              color: const Color(0xFFCCDDE8),
              fontSize: 11 * s,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
