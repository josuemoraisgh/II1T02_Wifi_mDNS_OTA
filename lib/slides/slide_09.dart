import 'package:flutter/material.dart';
import 'slide_helpers.dart';

/// Slide 9: Eventos WiFi na ESP32
class Slide09 extends StatefulWidget {
  final int step;
  const Slide09({super.key, this.step = 0});
  @override
  State<Slide09> createState() => _Slide09State();
}

class _Slide09State extends State<Slide09>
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
    final subA = _iv(0.15, 0.55);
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
                        'Eventos WiFi na ESP32',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 6 * s),
                    fade(
                      subA,
                      dy: 12 * s,
                      child: Text(
                        'O ESP32 dispara callbacks quando o estado da conexão WiFi muda. Use WiFi.onEvent() para reagir automaticamente:',
                        style: TextStyle(
                          color: const Color(0xFF7B8EA2),
                          fontSize: 12 * s,
                          height: 1.4,
                        ),
                      ),
                    ),
                    SizedBox(height: 16 * s),
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: reveal(
                                    step,
                                    1,
                                    _EventCard(
                                      s: s,
                                      name: 'WIFI_EVENT_STA_START',
                                      color: const Color(0xFF007AFF),
                                      desc:
                                          'WiFi inicializado. O ESP32 está pronto para tentar conexão.',
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10 * s),
                                Expanded(
                                  child: reveal(
                                    step,
                                    2,
                                    _EventCard(
                                      s: s,
                                      name: 'WIFI_EVENT_STA_CONNECTED',
                                      color: const Color(0xFF00C7FF),
                                      desc:
                                          'Conectou ao roteador (AP). Ainda não tem IP — aguarda DHCP.',
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10 * s),
                                Expanded(
                                  child: reveal(
                                    step,
                                    3,
                                    _EventCard(
                                      s: s,
                                      name: 'WIFI_EVENT_STA_GOT_IP',
                                      color: const Color(0xFF00BFA5),
                                      desc:
                                          'IP recebido via DHCP. Agora pode acessar a rede e internet.',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10 * s),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: reveal(
                                    step,
                                    4,
                                    _EventCard(
                                      s: s,
                                      name: 'WIFI_EVENT_STA_DISCONNECTED',
                                      color: const Color(0xFFFF9F0A),
                                      desc:
                                          'Conexão perdida! Pode reconectar automaticamente com WiFi.reconnect().',
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10 * s),
                                Expanded(
                                  child: reveal(
                                    step,
                                    5,
                                    _EventCard(
                                      s: s,
                                      name: 'WIFI_EVENT_AP_STACONNECTED',
                                      color: const Color(0xFF00C7FF),
                                      desc:
                                          'Um dispositivo conectou ao ESP32 em modo AP. Recebe MAC do cliente.',
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10 * s),
                                Expanded(
                                  child: reveal(
                                    step,
                                    6,
                                    _EventCard(
                                      s: s,
                                      name: 'WIFI_EVENT_AP_STADISCONNECTED',
                                      color: const Color(0xFFFF453A),
                                      desc:
                                          'Cliente desconectou do AP. Útil para monitorar dispositivos ativos.',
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
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EventCard extends StatelessWidget {
  final double s;
  final String name;
  final Color color;
  final String desc;
  const _EventCard({
    required this.s,
    required this.name,
    required this.color,
    required this.desc,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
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
            name,
            style: TextStyle(
              fontFamily: 'monospace',
              color: color,
              fontSize: 10 * s,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8 * s),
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
