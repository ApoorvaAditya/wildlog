import 'package:fpdart/fpdart.dart';

/// A country whose parks the app can log. Only the US for now; a new value
/// makes every exhaustive `switch` over countries fail until it is handled.
enum Country {
  /// The United States.
  unitedStates('US');

  new(this.code);

  /// ISO 3166-1 alpha-2 code, as written in data files.
  final String code;

  /// The country whose [code] is [input], or `None`.
  static Option<Country> fromCode(String input) =>
      Option.fromNullable(values.where((c) => c.code == input).firstOrNull);
}
