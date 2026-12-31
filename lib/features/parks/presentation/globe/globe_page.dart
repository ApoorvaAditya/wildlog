import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'globe_page.freezed.dart';

/// How far the page with the globe is. From Visado.
@freezed
sealed class GlobePage with _$GlobePage {
  /// It does not listen yet.
  const factory loading() = GlobePageLoading;

  /// It does what it is told. A browser may [load] it again, and then it has
  /// to be told everything again.
  const factory running({required int load, required bool isShown}) =
      GlobePageRunning;

  /// It cannot show a globe on this device.
  const factory failed() = GlobePageFailed;

  const new _();

  /// The load that can be told something, if the page listens.
  Option<int> get listening => switch (this) {
    GlobePageRunning(:final load) => Some(load),
    GlobePageLoading() || GlobePageFailed() => const None(),
  };

  /// Whether the globe can be seen.
  bool get isInSight => switch (this) {
    GlobePageRunning(:final isShown) => isShown,
    GlobePageLoading() || GlobePageFailed() => false,
  };

  /// After the page said that it listens.
  GlobePage ready() => GlobePage.running(
    load: switch (this) {
      GlobePageRunning(:final load) => load + 1,
      GlobePageLoading() || GlobePageFailed() => 0,
    },
    isShown: false,
  );

  /// After the page drew what it was told. Only a page that listens can.
  GlobePage shown() => switch (this) {
    final GlobePageRunning page => page.copyWith(isShown: true),
    GlobePageLoading() || GlobePageFailed() => this,
  };

  /// After an error in the page. A globe that is in sight stays there.
  GlobePage failedToShow() => isInSight ? this : const GlobePage.failed();
}
