import 'package:material_ui/material_ui.dart';

/// The colour a park has on the calendar. It follows from the park's id, so
/// a park keeps its colour whatever else is visited or added to the park
/// list. Every colour stands out (3:1 or more) from the cards of its theme,
/// and carries the ink of [inkOn] (4.5:1 or more).
///
/// There are more parks than colours that can be told apart, so colour never
/// stands alone: the parks are also named.
abstract final class ParkColors {
  /// For dark grounds.
  static const List<Color> onDark = [
    Color(0xFFFF8A4C),
    Color(0xFFFFD166),
    Color(0xFFB5E655),
    Color(0xFF52E07A),
    Color(0xFF3FD9C0),
    Color(0xFF5CD0FF),
    Color(0xFF86ACFF),
    Color(0xFFB4A7FF),
    Color(0xFFD892FF),
    Color(0xFFFF8FE0),
    Color(0xFFFF93AC),
    Color(0xFFFF7268),
    Color(0xFFD9AD85),
    Color(0xFFF2EDDF),
    Color(0xFFA6BFD1),
    Color(0xFFC6C455),
  ];

  /// For light grounds: deeper shades of the same hues, in the same order.
  static const List<Color> onLight = [
    Color(0xFFB8430A),
    Color(0xFF8A6200),
    Color(0xFF4D6B00),
    Color(0xFF1B7A30),
    Color(0xFF00756A),
    Color(0xFF006C8E),
    Color(0xFF1F52B8),
    Color(0xFF4B3BB0),
    Color(0xFF7B2A9E),
    Color(0xFFA51E78),
    Color(0xFFB01F50),
    Color(0xFFA81F17),
    Color(0xFF73492A),
    Color(0xFF14261D),
    Color(0xFF3F586A),
    Color(0xFF5C5A00),
  ];

  /// Text on a park's colour, on a ground of [brightness]: dark on the
  /// bright colours, white on the deep ones.
  static Color inkOn(Brightness brightness) => switch (brightness) {
    Brightness.dark => const Color(0xFF06150F),
    Brightness.light => const Color(0xFFFFFFFF),
  };

  /// The colour of the park with id [parkId] on a ground of [brightness].
  static Color of(String parkId, Brightness brightness) {
    // Not `hashCode`, which may change between runs. The numbers stay small
    // enough to be exact on the web. The modulus was picked because it
    // spreads the parks of the United States better than others tried: 1 to
    // 6 parks on a colour.
    final hash = parkId.codeUnits.fold(
      0,
      (hash, unit) => (hash * 31 + unit) % 999983,
    );
    final palette = switch (brightness) {
      Brightness.dark => onDark,
      Brightness.light => onLight,
    };
    return palette[hash % palette.length];
  }
}
