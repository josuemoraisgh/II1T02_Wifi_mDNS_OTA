import 'package:flutter/material.dart';

/// Shared helpers for content slides
mixin SlideHelpers {
  Widget fade(
    Animation<double> a, {
    required double dy,
    required Widget child,
  }) => AnimatedBuilder(
    animation: a,
    builder: (context, _) => Opacity(
      opacity: a.value.clamp(0.0, 1.0),
      child: Transform.translate(
        offset: Offset(0, dy * (1 - a.value)),
        child: child,
      ),
    ),
  );

  Widget reveal(int step, int threshold, Widget child) {
    final visible = step >= threshold;
    return AnimatedOpacity(
      opacity: visible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOut,
      child: AnimatedScale(
        scale: visible ? 1.0 : 0.75,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutBack,
        child: child,
      ),
    );
  }

  Widget card({
    required double s,
    required Color border,
    required Widget child,
  }) {
    return Container(
      padding: EdgeInsets.all(13.5 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1E38).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: border.withValues(alpha: 0.7), width: 1.5),
        boxShadow: [
          BoxShadow(color: border.withValues(alpha: 0.12), blurRadius: 16 * s),
        ],
      ),
      child: child,
    );
  }

  Widget codeBlock({
    required double s,
    required Color border,
    required String code,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16 * s),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E),
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: border.withValues(alpha: 0.5), width: 1),
      ),
      child: SelectableText.rich(
        TextSpan(children: _highlightCpp(code, s)),
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 10.5 * s,
          color: const Color(0xFFD4D4D4),
          height: 1.5,
        ),
      ),
    );
  }

  // ── VS Code Dark+ colour palette ──────────────────────────────
  static const _cKeyword = Color(0xFF569CD6); // blue  – keywords
  static const _cControl = Color(
    0xFFC586C0,
  ); // purple – control flow / preprocessor
  static const _cType = Color(0xFF4EC9B0); // teal  – types / classes
  static const _cString = Color(0xFFCE9178); // orange – strings
  static const _cComment = Color(0xFF6A9955); // green – comments
  static const _cNumber = Color(0xFFB5CEA8); // lime  – numbers
  static const _cFunction = Color(0xFFDCDCAA); // yellow – function calls
  static const _cPlain = Color(0xFFD4D4D4); // light gray – plain text

  static final _cppKeywords = {
    'auto',
    'bool',
    'break',
    'case',
    'catch',
    'char',
    'class',
    'const',
    'continue',
    'default',
    'delete',
    'do',
    'double',
    'else',
    'enum',
    'explicit',
    'extern',
    'false',
    'float',
    'for',
    'goto',
    'if',
    'inline',
    'int',
    'long',
    'namespace',
    'new',
    'nullptr',
    'operator',
    'private',
    'protected',
    'public',
    'register',
    'return',
    'short',
    'signed',
    'sizeof',
    'static',
    'struct',
    'switch',
    'template',
    'this',
    'throw',
    'true',
    'try',
    'typedef',
    'typename',
    'union',
    'unsigned',
    'using',
    'virtual',
    'void',
    'volatile',
    'while',
    'define',
    'ifdef',
    'ifndef',
    'endif',
    'include',
    'pragma',
    'elif',
  };

  static final _cppTypes = {
    'String',
    'WiFi',
    'Serial',
    'WiFiServer',
    'WiFiClient',
    'WebServer',
    'IPAddress',
    'MDNS',
    'ArduinoOTA',
    'ESP',
    'WiFiEvent',
    'WiFiEventInfo',
    'SoftAPClientsChanged',
    'WiFiAP',
    'WiFiSTA',
    'DNSServer',
    'HTTPClient',
    'esp_err_t',
    'size_t',
    'uint8_t',
    'uint16_t',
    'uint32_t',
    'int8_t',
    'int16_t',
    'int32_t',
    'boolean',
    'byte',
    'word',
    'PROGMEM',
    'ota_error_t',
    'WiFiMode_t',
    'wl_status_t',
    'Preferences',
  };

  static final _tokenRe = RegExp(
    r'(\/\/[^\n]*)' // 1 → line comment
    r'|(\/\*[\s\S]*?\*\/)' // 2 → block comment
    r'|("(?:[^"\\]|\\.)*")' // 3 → double-quoted string
    r"|('(?:[^'\\]|\\.)*')" // 4 → single-quoted char
    r'|(#\s*\w+)' // 5 → preprocessor directive
    r'|(\b\d+\.?\d*[fFuUlL]?\b)' // 6 → number literal
    r'|(\b[A-Za-z_]\w*(?=\s*\())' // 7 → function call (identifier before '(')
    r'|(\b[A-Za-z_]\w*\b)', // 8 → identifier / keyword
  );

  List<TextSpan> _highlightCpp(String src, double s) {
    final spans = <TextSpan>[];
    final baseStyle = TextStyle(
      fontFamily: 'monospace',
      fontSize: 10.5 * s,
      height: 1.5,
    );
    int pos = 0;

    for (final m in _tokenRe.allMatches(src)) {
      // plain text before this match
      if (m.start > pos) {
        spans.add(
          TextSpan(
            text: src.substring(pos, m.start),
            style: baseStyle.copyWith(color: _cPlain),
          ),
        );
      }

      final Color c;
      FontStyle fs = FontStyle.normal;

      if (m.group(1) != null || m.group(2) != null) {
        c = _cComment;
        fs = FontStyle.italic;
      } else if (m.group(3) != null || m.group(4) != null) {
        c = _cString;
      } else if (m.group(5) != null) {
        c = _cControl;
      } else if (m.group(6) != null) {
        c = _cNumber;
      } else if (m.group(7) != null) {
        final w = m.group(7)!;
        if (_cppKeywords.contains(w)) {
          c = _cKeyword;
        } else if (_cppTypes.contains(w)) {
          c = _cType;
        } else {
          c = _cFunction;
        }
      } else {
        // group 8 – identifier
        final w = m.group(8)!;
        if (_cppKeywords.contains(w)) {
          c = _cKeyword;
        } else if (_cppTypes.contains(w)) {
          c = _cType;
        } else {
          c = _cPlain;
        }
      }

      spans.add(
        TextSpan(
          text: m.group(0),
          style: baseStyle.copyWith(color: c, fontStyle: fs),
        ),
      );
      pos = m.end;
    }

    // trailing text
    if (pos < src.length) {
      spans.add(
        TextSpan(
          text: src.substring(pos),
          style: baseStyle.copyWith(color: _cPlain),
        ),
      );
    }
    return spans;
  }

  Widget slideBackground() {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0C1B30), Color(0xFF071320), Color(0xFF040D18)],
          stops: [0.0, 0.55, 1.0],
        ),
      ),
    );
  }
}

class DotGrid extends CustomPainter {
  final double s;
  const DotGrid({required this.s});
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xFF1E3854).withValues(alpha: 0.55)
      ..style = PaintingStyle.fill;
    final sp = 30.0 * s;
    final r = 1.0 * s;
    for (double x = sp; x < size.width; x += sp) {
      for (double y = sp; y < size.height; y += sp) {
        canvas.drawCircle(Offset(x, y), r, p);
      }
    }
  }

  @override
  bool shouldRepaint(DotGrid o) => false;
}
