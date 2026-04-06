import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 4: Padrões e Segurança WiFi
class Slide04 extends StatefulWidget {
  final int step;
  const Slide04({super.key, this.step = 0});
  @override
  State<Slide04> createState() => _Slide04State();
}

class _Slide04State extends State<Slide04>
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
                        'Padrões e Segurança WiFi',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 20 * s),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Left column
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
                                      border: const Color(0xFF00C7FF),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Padrões IEEE 802.11',
                                            style: TextStyle(
                                              color: const Color(0xFF00C7FF),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 8 * s),
                                          _std(
                                            s,
                                            '802.11b',
                                            '2.4 GHz, até 11 Mbps',
                                          ),
                                          _std(
                                            s,
                                            '802.11g',
                                            '2.4 GHz, até 54 Mbps',
                                          ),
                                          _std(
                                            s,
                                            '802.11n',
                                            '2.4/5 GHz, até 600 Mbps',
                                          ),
                                          SizedBox(height: 6 * s),
                                          Text(
                                            'ESP32 suporta b/g/n (2.4 GHz)',
                                            style: TextStyle(
                                              color: const Color(0xFFFF9F0A),
                                              fontSize: 11 * s,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 12 * s),
                                  reveal(
                                    step,
                                    1,
                                    card(
                                      s: s,
                                      border: const Color(0xFF00C7FF),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Frequências',
                                            style: TextStyle(
                                              color: const Color(0xFF00C7FF),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 8 * s),
                                          _bullet(
                                            s,
                                            '2.4 GHz: maior alcance, mais interferência',
                                          ),
                                          _bullet(
                                            s,
                                            '5 GHz: menor alcance, mais velocidade',
                                          ),
                                          _bullet(
                                            s,
                                            '13 canais disponíveis em 2.4 GHz',
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 16 * s),
                          // Right column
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
                                      border: const Color(0xFFFF9F0A),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'Protocolos de Segurança',
                                            style: TextStyle(
                                              color: const Color(0xFFFF9F0A),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 8 * s),
                                          _sec(
                                            s,
                                            'WEP',
                                            'Obsoleto, facilmente quebrado',
                                            const Color(0xFFFF453A),
                                          ),
                                          _sec(
                                            s,
                                            'WPA2',
                                            'Padrão atual, AES 128-bit',
                                            const Color(0xFFFF9F0A),
                                          ),
                                          _sec(
                                            s,
                                            'WPA3',
                                            'Mais recente, SAE handshake',
                                            const Color(0xFF00BFA5),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 12 * s),
                                  reveal(
                                    step,
                                    2,
                                    card(
                                      s: s,
                                      border: const Color(0xFFFF9F0A),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            'DHCP e Endereçamento',
                                            style: TextStyle(
                                              color: const Color(0xFFFF9F0A),
                                              fontSize: 13 * s,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 8 * s),
                                          _bullet(
                                            s,
                                            'DHCP atribui IP automaticamente',
                                          ),
                                          _bullet(
                                            s,
                                            'IP estático: WiFi.config(ip, gw, sub)',
                                          ),
                                          _bullet(
                                            s,
                                            'MAC address: identificador único do ESP32',
                                          ),
                                          _bullet(
                                            s,
                                            'WiFi.localIP() retorna o IP atribuído',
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

  Widget _bullet(double s, String text) => Padding(
    padding: EdgeInsets.only(bottom: 4 * s),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '• ',
          style: TextStyle(color: const Color(0xFF00C7FF), fontSize: 12 * s),
        ),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: const Color(0xFFCCDDE8),
              fontSize: 12 * s,
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _std(double s, String name, String desc) => Padding(
    padding: EdgeInsets.only(bottom: 4 * s),
    child: RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$name — ',
            style: TextStyle(
              color: const Color(0xFF00C7FF),
              fontSize: 12 * s,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            text: desc,
            style: TextStyle(color: const Color(0xFFCCDDE8), fontSize: 12 * s),
          ),
        ],
      ),
    ),
  );

  Widget _sec(double s, String name, String desc, Color c) => Padding(
    padding: EdgeInsets.only(bottom: 6 * s),
    child: Row(
      children: [
        Container(
          width: 6 * s,
          height: 6 * s,
          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
        ),
        SizedBox(width: 8 * s),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '$name — ',
                style: TextStyle(
                  color: c,
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextSpan(
                text: desc,
                style: TextStyle(
                  color: const Color(0xFFCCDDE8),
                  fontSize: 12 * s,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
