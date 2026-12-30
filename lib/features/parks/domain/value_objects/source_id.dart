import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'source_id.freezed.dart';

/// Always-valid id of a park in someone else's data, such as `yose` in the
/// US National Park Service's ([nps]). Photos and descriptions are looked up
/// with it.
@Freezed(copyWith: false)
abstract class SourceId with _$SourceId {
  const new _();

  const factory _internal({required String source, required String id}) =
      _SourceId;

  /// The US National Park Service.
  static const String nps = 'nps';

  static final RegExp _source = RegExp(r'^[a-z][a-z0-9_]{1,19}$');
  static final RegExp _id = RegExp(r'^[A-Za-z0-9_.-]{1,64}$');

  /// Validates [source], a short lowercase name of whose data it is, and
  /// [id], the park's id there.
  static Either<ValueFailure<String>, SourceId> create({
    required String source,
    required String id,
  }) => !_source.hasMatch(source)
      ? left(ValueFailure.invalidFormat(failedValue: source))
      : !_id.hasMatch(id)
      ? left(ValueFailure.invalidFormat(failedValue: id))
      : right(SourceId._internal(source: source, id: id));
}
