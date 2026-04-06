import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 20: Web OTA — Interface no Navegador
class Slide20 extends StatefulWidget {
  final int step;
  const Slide20({super.key, required this.step});
  @override
  State<Slide20> createState() => _Slide20State();
}

class _Slide20State extends State<Slide20>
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
#include <WebServer.h>
#include <Update.h>

WebServer server(80);

// Página HTML com formulário de upload
const char* uploadPage = R"(
  <form method="POST" action="/update"
    enctype="multipart/form-data">
    <input type="file" name="update">
    <input type="submit" value="Update">
  </form>)";

void setup() {
  // Rota para página de upload
  server.on("/update", HTTP_GET, []() {
    server.send(200,"text/html",uploadPage);
  });
  // Rota que recebe o firmware
  server.on("/update", HTTP_POST, ...);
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
                  vertical: 14 * s,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    fade(
                      hA,
                      dy: -20 * s,
                      child: Text(
                        'Web OTA — Interface no Navegador',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24 * s,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(height: 10 * s),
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
                                border: const Color(0xFFEF5350),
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
                                    2,
                                    card(
                                      s: s,
                                      border: const Color(0xFFEF5350),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'O que é Web OTA?',
                                            style: TextStyle(
                                              color: const Color(0xFFEF5350),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 4 * s),
                                          Text(
                                            'Diferente do ArduinoOTA (que usa a IDE), o Web OTA cria uma página web no próprio ESP32. O usuário acessa pelo navegador e faz upload do arquivo .bin diretamente.',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 11 * s,
                                              height: 1.3,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 6 * s),
                                  reveal(
                                    step,
                                    3,
                                    card(
                                      s: s,
                                      border: const Color(0xFFFF6F00),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Update.h — API de Gravação',
                                            style: TextStyle(
                                              color: const Color(0xFFFF6F00),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 4 * s),
                                          Text(
                                            'Update.begin(size) — Inicia gravação na flash\nUpdate.write(data, len) — Grava blocos\nUpdate.end() — Finaliza e valida checksum\nUpdate.hasError() — Verifica se houve erro',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 11 * s,
                                              height: 1.3,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 6 * s),
                                  reveal(
                                    step,
                                    3,
                                    card(
                                      s: s,
                                      border: const Color(0xFF42A5F5),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Vantagem sobre ArduinoOTA',
                                            style: TextStyle(
                                              color: const Color(0xFF42A5F5),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 4 * s),
                                          Text(
                                            'Não precisa da Arduino IDE instalada! Qualquer pessoa com acesso à rede pode atualizar o firmware pelo navegador.',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 11 * s,
                                              height: 1.3,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 6 * s),
                                  reveal(
                                    step,
                                    4,
                                    card(
                                      s: s,
                                      border: const Color(0xFF4DB6AC),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Com mDNS!',
                                            style: TextStyle(
                                              color: const Color(0xFF4DB6AC),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 4 * s),
                                          Text(
                                            'Combine com MDNS.begin("esp32") e acesse a página de update em: http://esp32.local/update',
                                            style: TextStyle(
                                              color: const Color(0xFFB0BEC5),
                                              fontSize: 11 * s,
                                              height: 1.3,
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
