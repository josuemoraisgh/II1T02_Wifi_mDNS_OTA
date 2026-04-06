import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 18: Partições Flash em Detalhe
class Slide18 extends StatefulWidget {
  final int step;
  const Slide18({super.key, required this.step});
  @override
  State<Slide18> createState() => _Slide18State();
}

class _Slide18State extends State<Slide18>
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
                  horizontal: 40 * s,
                  vertical: 24 * s,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      fade(
                        hA,
                        dy: -20 * s,
                        child: Text(
                          'Partições Flash em Detalhe',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30 * s,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      SizedBox(height: 20 * s),
                      // Partition boxes
                      reveal(
                        step,
                        1,
                        Row(
                          children: [
                            _partBox(
                              s,
                              'Bootloader',
                              '0x8000',
                              const Color(0xFF42A5F5),
                              10,
                            ),
                            SizedBox(width: 8 * s),
                            _partBox(
                              s,
                              'Partition\nTable',
                              '0x1000',
                              const Color(0xFFB0BEC5),
                              8,
                            ),
                            SizedBox(width: 8 * s),
                            _partBox(
                              s,
                              'app0\n(Factory)',
                              '~1.5 MB',
                              const Color(0xFF4DB6AC),
                              18,
                            ),
                            SizedBox(width: 8 * s),
                            _partBox(
                              s,
                              'app1\n(OTA)',
                              '~1.5 MB',
                              const Color(0xFFFF6F00),
                              18,
                            ),
                            SizedBox(width: 8 * s),
                            _partBox(
                              s,
                              'SPIFFS/\nNVS',
                              '~1 MB',
                              const Color(0xFF26C6DA),
                              15,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 6 * s),
                      // Descriptions
                      reveal(
                        step,
                        2,
                        Row(
                          children: [
                            _descBox(
                              s,
                              'Carrega a partição ativa\n(app0 ou app1)',
                              10,
                            ),
                            SizedBox(width: 8 * s),
                            _descBox(s, 'Mapa das partições\nna flash', 8),
                            SizedBox(width: 8 * s),
                            _descBox(
                              s,
                              'Firmware principal ativo\n— executa agora',
                              18,
                            ),
                            SizedBox(width: 8 * s),
                            _descBox(
                              s,
                              'Recebe o novo firmware\ndurante atualização',
                              18,
                            ),
                            SizedBox(width: 8 * s),
                            _descBox(
                              s,
                              'Arquivos, configurações\ne dados persistentes',
                              15,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24 * s),
                      // Explanation
                      reveal(
                        step,
                        3,
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.all(16 * s),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0A1929),
                            borderRadius: BorderRadius.circular(10 * s),
                            border: Border.all(
                              color: const Color(
                                0xFF42A5F5,
                              ).withValues(alpha: 0.7),
                              width: 1.5,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Como funciona o OTA com duas partições?',
                                style: TextStyle(
                                  color: const Color(0xFFFF6F00),
                                  fontSize: 15 * s,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 12 * s),
                              _step(
                                s,
                                '1',
                                'O firmware atual roda na app0. O ESP32 recebe o novo firmware e grava na app1',
                              ),
                              _step(
                                s,
                                '2',
                                'Após gravação completa, o bootloader marca app1 como ativa e reinicia',
                              ),
                              reveal(
                                step,
                                4,
                                Column(
                                  children: [
                                    _step(
                                      s,
                                      '3',
                                      'Se o novo firmware falhar, o bootloader pode reverter para app0 (rollback automático)',
                                    ),
                                    _step(
                                      s,
                                      '4',
                                      'SPIFFS/NVS mantém dados de configuração que sobrevivem à atualização',
                                    ),
                                  ],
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

  Widget _partBox(double s, String label, String size, Color c, int flex) =>
      Expanded(
        flex: flex,
        child: Container(
          height: 80 * s,
          decoration: BoxDecoration(
            color: const Color(0xFF1B2838),
            borderRadius: BorderRadius.circular(8 * s),
            border: Border.all(color: c, width: 2),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: c,
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 4 * s),
              Text(
                size,
                style: TextStyle(
                  color: const Color(0xFFE8ECF1),
                  fontSize: 11 * s,
                  fontFamily: 'Consolas',
                ),
              ),
            ],
          ),
        ),
      );

  Widget _descBox(double s, String text, int flex) => Expanded(
    flex: flex,
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: const Color(0xFFB0BEC5),
        fontSize: 11 * s,
        height: 1.3,
      ),
    ),
  );

  Widget _step(double s, String num, String text) => Padding(
    padding: EdgeInsets.only(bottom: 6 * s),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$num. ',
          style: TextStyle(
            color: const Color(0xFF42A5F5),
            fontSize: 14 * s,
            fontWeight: FontWeight.w700,
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: const Color(0xFFE8ECF1),
              fontSize: 12 * s,
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}
