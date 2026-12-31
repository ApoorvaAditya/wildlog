import 'package:freezed_annotation/freezed_annotation.dart';

part 'souvenirs.freezed.dart';

/// What the user collected on a visit. Each is independent of the other.
@freezed
abstract class Souvenirs with _$Souvenirs {
  /// Creates the record.
  const factory({required bool passportStamp, required bool magnet}) =
      _Souvenirs;

  /// Nothing collected.
  static const Souvenirs none = Souvenirs(passportStamp: false, magnet: false);
}
