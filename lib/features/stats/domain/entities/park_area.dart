import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';

/// A part of a country whose parks make a milestone of their own.
enum ParkArea {
  /// The states that border each other.
  lower48,

  /// Alaska.
  alaska,

  /// Hawaii, American Samoa and the US Virgin Islands.
  islands;

  /// The country that has these areas.
  static const String _country = 'US';

  static const Set<String> _alaskaRegions = {'US-AK'};
  static const Set<String> _islandRegions = {'US-HI', 'US-AS', 'US-VI'};

  /// The area [park] lies in, if its country has areas. Every park outside
  /// Alaska and the islands counts for the lower 48.
  static Option<ParkArea> of(Park park) {
    if (park.country.code != _country) return const None();
    bool liesIn(Set<String> regions) =>
        park.regions.items.any((region) => regions.contains(region.value));
    if (liesIn(_alaskaRegions)) return const Some(alaska);
    if (liesIn(_islandRegions)) return const Some(islands);
    return const Some(lower48);
  }
}
