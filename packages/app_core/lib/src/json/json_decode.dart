import 'dart:convert';

import 'package:fpdart/fpdart.dart';

/// Decodes [raw] as a JSON object, or `None` when it is not valid JSON or not
/// an object. Never throws, and never relies on a failed cast: use it instead
/// of `jsonDecode(raw) as Map<String, dynamic>`.
Option<Map<String, dynamic>> decodeJsonObject(String raw) {
  try {
    return switch (jsonDecode(raw)) {
      final Map<String, dynamic> object => Some(object),
      _ => const None(),
    };
  } on FormatException {
    return const None();
  }
}

/// Decodes [raw] as a JSON array, or `None` when it is not valid JSON or not
/// an array. Never throws.
Option<List<dynamic>> decodeJsonList(String raw) {
  try {
    return switch (jsonDecode(raw)) {
      final List<dynamic> list => Some(list),
      _ => const None(),
    };
  } on FormatException {
    return const None();
  }
}

/// Decodes [raw] as a JSON object and builds a `T` from it with [fromJson]
/// (typically a json_serializable `fromJson`), or `None` when [raw] is not a
/// JSON object or does not have the shape [fromJson] expects. Never throws:
/// generated `fromJson`s throw a `TypeError` on a missing or mistyped field.
Option<T> decodeJsonModel<T>(
  String raw,
  T Function(Map<String, dynamic> json) fromJson,
) =>
    decodeJsonObject(raw)
        .flatMap((json) => Option.tryCatch(() => fromJson(json)));
