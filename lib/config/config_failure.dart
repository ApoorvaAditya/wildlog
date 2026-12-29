import 'package:freezed_annotation/freezed_annotation.dart';

part 'config_failure.freezed.dart';

/// Why the build-time configuration is unusable.
@freezed
sealed class ConfigFailure with _$ConfigFailure {
  /// A required [key] was not provided.
  const factory missing(String key) = ConfigMissing;

  /// [key] was provided but [value] is not acceptable.
  const factory invalid(String key, String value) = ConfigInvalid;

  /// The app was built with native flavor [flavor] but `APP_ENV` says
  /// [environment]: the build and its configuration disagree.
  const factory flavorMismatch(String flavor, String environment) =
      ConfigFlavorMismatch;
}
