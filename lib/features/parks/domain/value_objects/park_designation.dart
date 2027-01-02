import 'package:fpdart/fpdart.dart';

/// What a park is officially called besides its name, such as "National Park
/// & Preserve". A closed set: a new kind is a compile error until it is
/// handled everywhere.
enum ParkDesignation {
  /// "Zion National Park".
  nationalPark('nationalPark'),

  /// "Denali National Park & Preserve".
  nationalParkAndPreserve('nationalParkAndPreserve'),

  /// "National Park of American Samoa".
  nationalParkOf('nationalParkOf'),

  /// "Redwood National and State Parks".
  nationalAndStateParks('nationalAndStateParks'),

  /// "Gulf Islands National Park Reserve": run as a national park while an
  /// Indigenous land claim is open.
  nationalParkReserve('nationalParkReserve'),

  /// "Kluane National Park and Reserve".
  nationalParkAndReserve('nationalParkAndReserve');

  new(this.wireName);

  /// The name in park data files. Spelled out, so that renaming a value
  /// cannot change what the files mean.
  final String wireName;

  /// The designation written as [wireName], or `None` when unknown.
  static Option<ParkDesignation> fromWireName(String wireName) =>
      Option.fromNullable(
        values.where((d) => d.wireName == wireName).firstOrNull,
      );
}
