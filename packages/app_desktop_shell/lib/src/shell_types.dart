import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shell_types.freezed.dart';

/// A window size in logical pixels: finite, and 200 to 20000 in each
/// dimension (smaller or larger windows are unusable or rejected).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class WindowSize with _$WindowSize {
  const new _();

  const factory _internal(double width, double height) = _WindowSize;

  static const double _min = 200;
  static const double _max = 20000;

  /// Validates [width] and [height].
  static Either<ValueFailure<double>, WindowSize> create(
    double width,
    double height,
  ) {
    for (final value in [width, height]) {
      if (!value.isFinite || value < _min) {
        return left(ValueFailure.belowMinimum(failedValue: value, min: _min));
      }
      if (value > _max) {
        return left(ValueFailure.aboveMaximum(failedValue: value, max: _max));
      }
    }
    return right(WindowSize._internal(width, height));
  }
}

/// How the main window starts: a non-blank [title], an initial [size] and an
/// optional [minimumSize] that is never larger than [size].
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class DesktopWindowConfig with _$DesktopWindowConfig {
  const new _();

  const factory _internal(
    String title,
    WindowSize size,
    Option<WindowSize> minimumSize,
  ) = _DesktopWindowConfig;

  /// Validates the combination.
  static Either<ValueFailure<String>, DesktopWindowConfig> create({
    required String title,
    required WindowSize size,
    Option<WindowSize> minimumSize = const None(),
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: title));
    }
    final tooBig = minimumSize.match(
      () => false,
      (min) => min.width > size.width || min.height > size.height,
    );
    return tooBig
        ? left(const ValueFailure.invalidFormat(failedValue: 'minimum > size'))
        : right(DesktopWindowConfig._internal(trimmed, size, minimumSize));
  }
}

/// Identifies a tray menu entry: lowercase `snake_case`, 1 to 40 characters.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class TrayItemId with _$TrayItemId {
  const new _();

  const factory _internal(String value) = _TrayItemId;

  static final RegExp _pattern = RegExp(r'^[a-z][a-z0-9_]{0,39}$');

  /// Validates [input].
  static Either<ValueFailure<String>, TrayItemId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(TrayItemId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// One tray menu entry.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class TrayItem with _$TrayItem {
  const new _();

  const factory _internal(TrayItemId id, String label) = _TrayItem;

  /// Validates [label] (trimmed, non-blank).
  static Either<ValueFailure<String>, TrayItem> create(
    TrayItemId id,
    String label,
  ) {
    final trimmed = label.trim();
    return trimmed.isEmpty
        ? left(ValueFailure.invalidFormat(failedValue: label))
        : right(TrayItem._internal(id, trimmed));
  }
}

/// The tray (menu bar) icon: an icon asset, a tooltip, and at least one menu
/// entry, with distinct ids.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class TrayConfig with _$TrayConfig {
  const new _();

  const factory _internal(
    String iconAsset,
    String tooltip,
    List<TrayItem> items,
  ) = _TrayConfig;

  /// Validates the combination.
  static Either<ValueFailure<String>, TrayConfig> create({
    required String iconAsset,
    required String tooltip,
    required List<TrayItem> items,
  }) {
    if (iconAsset.trim().isEmpty) {
      return left(ValueFailure.invalidFormat(failedValue: iconAsset));
    }
    if (items.isEmpty ||
        items.map((i) => i.id).toSet().length != items.length) {
      return left(const ValueFailure.invalidFormat(failedValue: 'items'));
    }
    return right(
      TrayConfig._internal(
        iconAsset.trim(),
        tooltip.trim(),
        List.unmodifiable(items),
      ),
    );
  }
}
