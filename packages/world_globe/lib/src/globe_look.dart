import 'dart:typed_data';
import 'dart:ui';

/// How a shape or a dot looks.
typedef GlobeLook = ({
  Color fill,
  Color border,

  /// In points.
  double borderWidth,

  /// Whether its border lies above all others.
  bool isOnTop,
});

/// Packs looks for MapKit's side.
extension GlobeLooks on List<GlobeLook> {
  /// The message that carries them.
  Map<String, Object> get message => {
    'fills': Int32List.fromList([
      for (final look in this) look.fill.toARGB32(),
    ]),
    'borders': Int32List.fromList([
      for (final look in this) look.border.toARGB32(),
    ]),
    'widths': Float64List.fromList([for (final look in this) look.borderWidth]),
    'onTop': Int32List.fromList([
      for (final (index, look) in indexed)
        if (look.isOnTop) index,
    ]),
  };
}
