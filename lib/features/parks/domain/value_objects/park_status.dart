import 'package:fpdart/fpdart.dart';

/// How far the user has got with a park. They set it themselves.
enum ParkStatus {
  /// Done: seen what they wanted to see.
  completed('completed'),

  /// Visited and saw most of it.
  mostlyComplete('mostly_complete'),

  /// Visited, but want to go back.
  needToGoBack('need_to_go_back'),

  /// Not been yet.
  notVisited('not_visited');

  new(this.wireName);

  /// Stored and synced name. Spelled out and pinned by tests, so renaming a
  /// value can never change what is on disk.
  final String wireName;

  /// Whether the user has been to the park at all.
  bool get isVisited => switch (this) {
    completed || mostlyComplete || needToGoBack => true,
    notVisited => false,
  };

  /// The status stored as [input], or `None`.
  static Option<ParkStatus> fromWireName(String input) =>
      Option.fromNullable(values.where((s) => s.wireName == input).firstOrNull);
}
