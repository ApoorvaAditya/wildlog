/// Redacts personal and secret data from log text and structured fields.
///
/// It is a safety net, not a licence to log user content: it catches the
/// common shapes (emails, bearer tokens, JWTs, `password=...` pairs, card
/// numbers, phone numbers, IPv4 addresses, URL credentials) and every value
/// whose *key* names something sensitive (`password`, `token`, `email`, ...).
/// It never throws.
final class PiiScrubber {
  /// Creates the scrubber.
  const new();

  /// What replaces a redacted value.
  static const String redacted = '[redacted]';

  static final RegExp _email = RegExp(
    r'[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}',
  );
  static final RegExp _jwt = RegExp(
    r'eyJ[A-Za-z0-9_\-]+\.[A-Za-z0-9_\-]+\.[A-Za-z0-9_\-]*',
  );
  static final RegExp _bearer = RegExp(
    r'\b(Bearer|Basic)\s+[A-Za-z0-9._~+/\-]+=*',
    caseSensitive: false,
  );
  static final RegExp _userInfo = RegExp(r'://[^/\s:@]+:[^/\s@]+@');
  static final RegExp _pair = RegExp(
    r'''\b(password|passwd|pwd|secret|token|access_token|refresh_token|api[_-]?key|cookie)(["']?\s*[:=]\s*["']?)[^\s&,"';]+''',
    caseSensitive: false,
  );
  static final RegExp _card = RegExp(r'\b\d(?:[ \-]?\d){12,18}\b');
  static final RegExp _phone = RegExp(r'\+\d[\d\s().\-]{7,}\d');
  static final RegExp _ipv4 = RegExp(r'\b(?:\d{1,3}\.){3}\d{1,3}\b');

  /// Field names whose values are always redacted (compared lowercase, with
  /// `_` and `-` removed, as a substring).
  static const List<String> _sensitiveKeys = [
    'password',
    'passwd',
    'secret',
    'token',
    'authorization',
    'cookie',
    'apikey',
    'email',
    'phone',
    'ssn',
    'creditcard',
    'cardnumber',
  ];

  static const int _maxDepth = 5;

  /// [input] with personal and secret data replaced.
  String text(String input) => input
      .replaceAll(_jwt, '[jwt]')
      .replaceAllMapped(_bearer, (m) => '${m[1]} [token]')
      .replaceAll(_userInfo, '://[redacted]@')
      .replaceAllMapped(_pair, (m) => '${m[1]}${m[2]}$redacted')
      .replaceAll(_email, '[email]')
      .replaceAllMapped(
        _card,
        (m) => _isCard(m[0] ?? '') ? '[number]' : (m[0] ?? ''),
      )
      .replaceAll(_phone, '[phone]')
      .replaceAllMapped(
        _ipv4,
        (m) => _isIpv4(m[0] ?? '') ? '[ip]' : (m[0] ?? ''),
      );

  /// [fields] with every sensitive key redacted and every other value
  /// scrubbed.
  Map<String, Object?> fields(Map<String, Object?> fields) => {
    for (final e in fields.entries) e.key: _value(e.key, e.value, 0),
  };

  /// A description of [error] that is safe to log: its type and scrubbed
  /// text.
  String error(Object error) => '${error.runtimeType}: ${text('$error')}';

  Object? _value(String key, Object? value, int depth) {
    if (_isSensitive(key)) return redacted;
    if (depth >= _maxDepth) return '[truncated]';
    return switch (value) {
      null || num() || bool() => value,
      final String s => text(s),
      final Map<Object?, Object?> m => {
        for (final e in m.entries)
          '${e.key}': _value('${e.key}', e.value, depth + 1),
      },
      final Iterable<Object?> i => [
        for (final v in i) _value(key, v, depth + 1),
      ],
      _ => text('$value'),
    };
  }

  static bool _isSensitive(String key) {
    final normal = key.toLowerCase().replaceAll(RegExp('[_-]'), '');
    return _sensitiveKeys.any(normal.contains);
  }

  /// Whether [candidate] (digits, spaces, hyphens) passes the Luhn check, so
  /// ordinary long numbers such as timestamps are left alone.
  static bool _isCard(String candidate) {
    final digits = candidate.replaceAll(RegExp(r'[ \-]'), '');
    if (digits.length < 13 || digits.length > 19) return false;
    var sum = 0;
    var double = false;
    for (var i = digits.length - 1; i >= 0; i--) {
      var d = digits.codeUnitAt(i) - 0x30;
      if (double) {
        d *= 2;
        if (d > 9) d -= 9;
      }
      sum += d;
      double = !double;
    }
    return sum % 10 == 0;
  }

  static bool _isIpv4(String candidate) =>
      candidate.split('.').every((part) => (int.tryParse(part) ?? 256) <= 255);
}
