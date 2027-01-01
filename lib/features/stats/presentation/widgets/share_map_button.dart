import 'dart:async';

import 'package:app_share/app_share.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' show Right;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/notice.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/stats/presentation/widgets/map_poster.dart';
import 'package:wildlog/features/stats/presentation/widgets/off_screen_png.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Shares a picture of the user's map, drawn when tapped. Shows nothing
/// until the parks are loaded. Expects a [ParksBloc] above it.
class ShareMapButton extends HookWidget {
  /// Creates the button, sharing through [share].
  const new({required this.share, super.key});

  /// Opens the share sheet.
  final ShareService share;

  /// Width of the shared picture in logical pixels, on every device.
  static const double posterWidth = 360;

  /// Pixels per logical pixel of the shared picture, so it stays sharp.
  static const double pixelRatio = 3;

  /// The name the picture is shared under.
  static const String fileName = 'wildlog-map.png';

  @override
  Widget build(BuildContext context) {
    final busy = useState(false);
    final overview = switch (context.watch<ParksBloc>().state) {
      ParksLoaded(:final overview) => overview,
      ParksInitial() || ParksLoading() || ParksError() => null,
    };

    Future<void> onShare(BuildContext button, ParkOverview overview) async {
      busy.value = true;
      final l10n = button.l10n;
      final anchor = ShareAnchor.of(button);
      final text = ShareText.create(
        l10n.statsShareText(overview.visitedCount, overview.totalCount),
      ).toOption();
      final png = await offScreenPng(
        button,
        width: posterWidth,
        pixelRatio: pixelRatio,
        child: MapPoster(overview: overview),
      );
      var shared = false;
      if (ShareImage.create(png, fileName: fileName, text: text) case Right(
        value: final image,
      )) {
        shared = (await share.shareImage(image, anchor)).isRight();
      }
      if (!context.mounted) return;
      busy.value = false;
      if (!shared) showNotice(context, l10n.statsShareUnavailable);
    }

    if (overview == null) return const SizedBox.shrink();
    return Builder(
      builder: (button) => AdaptiveIconButton(
        icon: AppIcons.share,
        label: button.l10n.statsShareMap,
        emphasis: ButtonEmphasis.subtle,
        onPressed: busy.value
            ? null
            : () => unawaited(onShare(button, overview)),
      ),
    );
  }
}
