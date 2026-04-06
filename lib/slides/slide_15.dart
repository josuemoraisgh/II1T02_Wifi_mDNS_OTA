import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 15: Service Discovery e Web Server com mDNS
class Slide15 extends StatefulWidget {
  final int step;
  const Slide15({super.key, this.step = 0});
  @override
  State<Slide15> createState() => _Slide15State();
}

class _Slide15State extends State<Slide15>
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

  static const _code = '''#include <WiFi.h>
#include <ESPmDNS.h>
#include <WebServer.h>

WebServer server(80);

void setup() {
  WiFi.begin("SSID", "PASS");
  while (WiFi.status() != WL_CONNECTED)
    delay(500);

  // Registra nome mDNS
  MDNS.begin("esp32");

  // Anuncia: "Tenho um servidor HTTP"
  MDNS.addService("http", "tcp", 80);

  server.on("/", handleRoot);
  server.begin();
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
                        'Service Discovery e Web Server com mDNS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30 * s,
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
                                border: const Color(0xFF00BFA5),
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
                                      title: 'MDNS.addService()',
                                      color: const Color(0xFF00BFA5),
                                      desc:
                                          'Anuncia na rede: "Este dispositivo tem um servidor HTTP na porta 80". Outros dispositivos podem encontrá-lo automaticamente via DNS-SD (Service Discovery).',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    2,
                                    _InfoCard(
                                      s: s,
                                      title: 'Service Discovery (DNS-SD)',
                                      color: const Color(0xFF007AFF),
                                      desc:
                                          'Protocolo companheiro do mDNS (RFC 6763). Permite que dispositivos descubram serviços na rede local sem configuração.',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    3,
                                    _InfoCard(
                                      s: s,
                                      title: 'Como Acessar',
                                      color: const Color(0xFFFF9F0A),
                                      desc:
                                          'http://esp32.local no navegador\nFunciona no Windows, Mac, Linux e Android\niOS usa Bonjour (compatível nativamente)',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    4,
                                    _InfoCard(
                                      s: s,
                                      title: 'Tipos de Serviço Comuns',
                                      color: const Color(0xFF00C7FF),
                                      desc:
                                          '_http._tcp — Web Server\n_mqtt._tcp — Broker MQTT\n_ota._tcp — OTA Update (ArduinoOTA usa!)',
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
      padding: EdgeInsets.all(10 * s),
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
              fontSize: 12.5 * s,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 2 * s),
          Text(
            desc,
            style: TextStyle(
              color: const Color(0xFFCCDDE8),
              fontSize: 9.8 * s,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
