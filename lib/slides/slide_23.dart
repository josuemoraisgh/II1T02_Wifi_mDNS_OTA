import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 23: Integração Completa: WiFi + mDNS + OTA
class Slide23 extends StatefulWidget {
  final int step;
  const Slide23({super.key, required this.step});
  @override
  State<Slide23> createState() => _Slide23State();
}

class _Slide23State extends State<Slide23>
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

    const code = '''#include <WiFi.h>
#include <ESPmDNS.h>
#include <ArduinoOTA.h>
#include <WebServer.h>

WebServer server(80);

void setup() {
  // 1. Conecta ao WiFi
  WiFi.begin("SSID", "PASS");
  while (WiFi.status() != WL_CONNECTED)
    delay(500);

  // 2. Registra nome mDNS
  MDNS.begin("esp32");
  MDNS.addService("http", "tcp", 80);

  // 3. Configura OTA
  ArduinoOTA.setHostname("esp32");
  ArduinoOTA.setPassword("admin");
  ArduinoOTA.begin();

  // 4. Inicia Web Server
  server.on("/", handleRoot);
  server.begin();
}

void loop() {
  ArduinoOTA.handle(); // Verifica OTA
  server.handleClient(); // Serve HTTP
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
                        'Integração Completa: WiFi + mDNS + OTA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26 * s,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(height: 14 * s),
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
                                border: const Color(0xFF00BCD4),
                                code: code,
                              ),
                            ),
                          ),
                          SizedBox(width: 14 * s),
                          // Cards
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  reveal(
                                    step,
                                    1,
                                    card(
                                      s: s,
                                      border: const Color(0xFF00BCD4),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'WiFi — A Base',
                                            style: TextStyle(
                                              color: const Color(0xFF00BCD4),
                                              fontSize: 14 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'Tudo começa com a conexão WiFi. Sem ela, não há rede, não há mDNS, não há OTA. WiFi.begin() é sempre o primeiro passo.',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 12 * s,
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
                                      border: const Color(0xFF42A5F5),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'mDNS — O Nome',
                                            style: TextStyle(
                                              color: const Color(0xFF42A5F5),
                                              fontSize: 14 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'Registra esp32.local na rede. Sem mDNS, você precisaria saber o IP (que pode mudar com DHCP). addService() anuncia os serviços.',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 12 * s,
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
                                      border: const Color(0xFFFF6F00),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'OTA — A Atualização',
                                            style: TextStyle(
                                              color: const Color(0xFFFF6F00),
                                              fontSize: 14 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'ArduinoOTA usa mDNS para ser encontrado pela IDE! O setHostname() cria o registro .local. handle() no loop verifica se há update pendente.',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 12 * s,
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
                                            'Web Server — A Interface',
                                            style: TextStyle(
                                              color: const Color(0xFF4DB6AC),
                                              fontSize: 14 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'Serve páginas HTML no ESP32. Acessível via http://esp32.local (graças ao mDNS). Pode incluir dashboard de sensores e página de OTA web.',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 12 * s,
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
