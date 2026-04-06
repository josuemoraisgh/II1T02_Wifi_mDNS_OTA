import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 7: Código Completo — WiFi Station
class Slide07 extends StatefulWidget {
  final int step;
  const Slide07({super.key, this.step = 0});
  @override
  State<Slide07> createState() => _Slide07State();
}

class _Slide07State extends State<Slide07>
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

const char* ssid = "MinhaRede";
const char* password = "Senha123";

void setup() {
  Serial.begin(115200);
  WiFi.mode(WIFI_STA);   // Define modo Station
  WiFi.begin(ssid, password);

  Serial.print("Conectando");
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }

  Serial.println("\\nConectado!");
  Serial.print("IP: ");
  Serial.println(WiFi.localIP());
  Serial.print("RSSI: ");
  Serial.println(WiFi.RSSI()); // Força do sinal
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
                        'Código Completo — WiFi Station',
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
                          // Code block
                          Expanded(
                            flex: 5,
                            child: reveal(
                              step,
                              1,
                              codeBlock(
                                s: s,
                                border: const Color(0xFF00C7FF),
                                code: _code,
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          // Explanation cards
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
                                      title: 'WiFi.mode(WIFI_STA)',
                                      color: const Color(0xFF00C7FF),
                                      desc:
                                          'Configura ESP32 como Station — ele se conecta a um roteador existente, como um celular ou notebook faria',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    3,
                                    _InfoCard(
                                      s: s,
                                      title: 'WiFi.begin(ssid, pwd)',
                                      color: const Color(0xFF007AFF),
                                      desc:
                                          'Inicia o processo de conexão: escaneia redes, encontra o SSID e realiza o handshake WPA2 com a senha',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    4,
                                    _InfoCard(
                                      s: s,
                                      title: 'WiFi.status()',
                                      color: const Color(0xFFFF9F0A),
                                      desc:
                                          'Retorna o estado atual: WL_CONNECTED, WL_DISCONNECTED, WL_CONNECT_FAILED, WL_NO_SSID_AVAIL, etc.',
                                    ),
                                  ),
                                  SizedBox(height: 8 * s),
                                  reveal(
                                    step,
                                    5,
                                    _InfoCard(
                                      s: s,
                                      title: 'WiFi.RSSI()',
                                      color: const Color(0xFF00C7FF),
                                      desc:
                                          'Retorna a força do sinal em dBm. Valores típicos: -30 (ótimo) a -90 (fraco)',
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
              fontFamily: 'monospace',
              color: color,
              fontSize: 12 * s,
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
