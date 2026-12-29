import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shortcut_types.freezed.dart';

/// A shortcut identifier: lowercase `snake_case`, starts with a letter, 1 to
/// 40 characters. The platform hands it back when the user picks the shortcut.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ShortcutId with _$ShortcutId {
  const new _();

  const factory _internal(String value) = _ShortcutId;

  static final RegExp _pattern = RegExp(r'^[a-z][a-z0-9_]{0,39}$');

  /// Validates [input].
  static Either<ValueFailure<String>, ShortcutId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(ShortcutId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// One home-screen shortcut: an [id] and a localized, non-blank [title].
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class AppShortcut with _$AppShortcut {
  const new _();

  const factory _internal(ShortcutId id, String title) = _AppShortcut;

  /// Longest title the platforms display without truncating badly.
  static const int maxTitleLength = 30;

  /// Validates [title] (trimmed, 1 to [maxTitleLength] characters).
  static Either<ValueFailure<String>, AppShortcut> create(
    ShortcutId id,
    String title,
  ) {
    final trimmed = title.trim();
    return switch (trimmed.length) {
      0 => left(ValueFailure.invalidFormat(failedValue: title)),
      > maxTitleLength => left(
        ValueFailure.aboveMaximum(failedValue: title, max: '$maxTitleLength'),
      ),
      _ => right(AppShortcut._internal(id, trimmed)),
    };
  }
}

/// The shortcuts to publish: at most [maxShortcuts], with distinct ids. A set
/// that the platforms would reject or silently truncate cannot be built.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ShortcutSet with _$ShortcutSet {
  const new _();

  const factory _internal(List<AppShortcut> shortcuts) = _ShortcutSet;

  /// How many shortcuts iOS and Android both show.
  static const int maxShortcuts = 4;

  /// No shortcuts (clears the published ones).
  static const ShortcutSet empty = ShortcutSet._internal([]);

  /// Validates count and id uniqueness.
  static Either<ValueFailure<int>, ShortcutSet> create(
    List<AppShortcut> shortcuts,
  ) {
    if (shortcuts.length > maxShortcuts) {
      return left(
        ValueFailure.aboveMaximum(
          failedValue: shortcuts.length,
          max: maxShortcuts,
        ),
      );
    }
    final ids = shortcuts.map((s) => s.id).toSet();
    return ids.length == shortcuts.length
        ? right(ShortcutSet._internal(List.unmodifiable(shortcuts)))
        : left(ValueFailure.invalidFormat(failedValue: shortcuts.length));
  }
}
