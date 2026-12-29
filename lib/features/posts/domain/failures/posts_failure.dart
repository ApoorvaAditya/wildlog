import 'package:app_core/app_core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'posts_failure.freezed.dart';

/// Every way loading posts can fail.
@freezed
sealed class PostsFailure with _$PostsFailure {
  /// The request failed; [failure] says how (offline, timeout, bad response).
  const factory network(NetworkFailure failure) = PostsNetworkFailure;
}
