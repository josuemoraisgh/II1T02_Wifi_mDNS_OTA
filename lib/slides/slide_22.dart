import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 22: Segurança e Boas Práticas OTA
class Slide22 extends StatefulWidget {
  final int step;
  const Slide22({super.key, required this.step});
  @override
  State<Slide22> createState() => _Slide22State();
}

class _Slide22State extends State<Slide22>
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
                  vertical: 20 * s,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    fade(
                      hA,
                      dy: -20 * s,
                      child: Text(
                        'Segurança e Boas Práticas OTA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28 * s,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(height: 20 * s),
                    // Three cards row
                    Expanded(
                      child: Center(
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: reveal(
                                  step,
                                  1,
                                  _secCard(
                                    s,
                                    'Autenticação',
                                    const Color(0xFFEF5350),
                                    [
                                      'ArduinoOTA.setPassword("senha") — exige senha antes de aceitar upload',
                                      'Web OTA: adicione login HTTP Basic antes da página de update',
                                      'Nunca deixe OTA aberto sem senha em produção!',
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 12 * s),
                              Expanded(
                                child: reveal(
                                  step,
                                  2,
                                  _secCard(
                                    s,
                                    'Validação do Firmware',
                                    const Color(0xFFFF6F00),
                                    [
                                      'Checksum MD5 verificado automaticamente após gravação',
                                      'Update.setMD5(hash) — validação explícita antes de gravar',
                                      'Assinatura digital: garante que o firmware veio de fonte confiável',
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 12 * s),
                              Expanded(
                                child: reveal(
                                  step,
                                  3,
                                  _secCard(
                                    s,
                                    'Rollback e Proteção',
                                    const Color(0xFF4DB6AC),
                                    [
                                      'Rollback automático: se o novo firmware não chama esp_ota_mark_app_valid(), volta ao anterior',
                                      'Watchdog timer: reinicia se o firmware travar',
                                      'Partição de dados (NVS) preservada entre updates',
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    // Production tip
                    reveal(
                      step,
                      4,
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16 * s),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dica de Produção',
                              style: TextStyle(
                                color: const Color(0xFF42A5F5),
                                fontSize: 15 * s,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 6 * s),
                            Text(
                              'Em produção, use HTTPS para OTA e valide o firmware com assinatura digital. O ESP-IDF suporta Secure Boot e Flash Encryption para proteção completa da cadeia de firmware.',
                              style: TextStyle(
                                color: const Color(0xFFE8ECF1),
                                fontSize: 13 * s,
                                height: 1.5,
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
        );
      },
    );
  }

  Widget _secCard(double s, String title, Color color, List<String> bullets) =>
      Container(
        padding: EdgeInsets.all(16 * s),
        decoration: BoxDecoration(
          color: const Color(0xFF1B2838),
          borderRadius: BorderRadius.circular(10 * s),
          border: Border.all(color: color, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                title,
                style: TextStyle(
                  color: color,
                  fontSize: 17 * s,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(height: 12 * s),
            ...bullets.map(
              (b) => Padding(
                padding: EdgeInsets.only(bottom: 8 * s),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '▸ ',
                      style: TextStyle(color: color, fontSize: 14 * s),
                    ),
                    Expanded(
                      child: Text(
                        b,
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
      );
}
