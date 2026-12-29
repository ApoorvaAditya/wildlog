import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'non_empty_list.freezed.dart';

/// An unmodifiable list with at least one element.
///
/// Use it where "empty" is a different situation from "has items" (a loaded
/// screen versus an empty screen), so the empty case cannot slip into the
/// wrong branch.
///
/// `copyWith` is disabled: it would let callers swap in an empty list.
@Freezed(copyWith: false)
abstract class NonEmptyList<T> with _$NonEmptyList<T> {
  const new _();

  const factory _internal(List<T> items) = _NonEmptyList<T>;

  /// `Some` when [items] has at least one element (the list is copied).
  static Option<NonEmptyList<T>> fromList<T>(List<T> items) => items.isEmpty
      ? const None()
      : Some(NonEmptyList<T>._internal(List.of(items)));

  /// [first] and whatever comes after it: cannot be empty.
  static NonEmptyList<T> of<T>(T first, [List<T> rest = const []]) =>
      NonEmptyList<T>._internal([first, ...rest]);

  /// The first element, which always exists.
  T get first => items.first;

  /// How many elements there are (at least 1).
  int get length => items.length;
}
