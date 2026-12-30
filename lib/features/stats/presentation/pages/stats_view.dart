import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:app_responsive/app_responsive.dart';
import 'package:app_share/app_share.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/stats/domain/entities/park_stats.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/stats/domain/entities/year_in_review.dart';
import 'package:wildlog/features/stats/presentation/widgets/distance_units.dart';
import 'package:wildlog/features/stats/presentation/widgets/map_poster.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_badge.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's stats for the country on the home screen: totals, milestones,
/// each year and a picture of their map to share. Expects a [ParksBloc] and
/// a [VisitsBloc] above it.
class StatsView extends StatelessWidget {
  /// Creates the screen, sharing the map through [share].
  const new({required this.share, super.key});

  /// Opens the share sheet.
  final ShareService share;

  @override
  Widget build(BuildContext context) {
    final parks = context.watch<ParksBloc>().state;
    final visits = context.watch<VisitsBloc>().state;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.statsTitle)),
      body: switch ((parks, visits)) {
        (ParksError(:final failure), _) => ParksErrorView(failure: failure),
        (_, VisitsError(:final failure)) => _VisitsError(
          message: failure.message(context.l10n),
        ),
        (ParksLoaded(:final overview), VisitsLoaded(:final visits)) => _Stats(
          overview: overview,
          visits: visits,
          share: share,
        ),
        _ => const ParksLoadingView(),
      },
    );
  }
}

class _VisitsError extends StatelessWidget {
  const new({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: Semantics(
        liveRegion: true,
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: context.textTheme.bodyLarge,
        ),
      ),
    ),
  );
}

class _Stats extends HookWidget {
  const new({
    required this.overview,
    required this.visits,
    required this.share,
  });

  final ParkOverview overview;
  final List<Visit> visits;
  final ShareService share;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stats = useMemoized(() => ParkStats.of(overview, visits), [
      overview,
      visits,
    ]);
    final units = DistanceUnits.of(
      Localizations.localeOf(context),
      overview.catalog.country.code,
    );
    return SafeArea(
      child: ConstrainedContent(
        child: ListView(
          padding: EdgeInsets.all(context.spacing.md),
          children: [
            Text(
              l10n.statsParksVisited(stats.parksVisited, stats.parksTotal),
              style: context.textTheme.headlineMedium,
            ),
            Text(
              l10n.statsParksCompleted(stats.parksCompleted),
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
            _Heading(l10n.statsTotalsSection),
            _Totals(totals: stats.totals, units: units),
            _Heading(l10n.statsMapSection),
            _ShareMap(overview: overview, share: share),
            _Heading(l10n.statsMilestonesSection),
            Wrap(
              spacing: context.spacing.md,
              runSpacing: context.spacing.md,
              children: [
                for (final milestone in stats.milestones)
                  MilestoneBadge(milestone: milestone),
              ],
            ),
            _Heading(l10n.statsYearsSection),
            if (stats.years.isEmpty)
              Text(
                l10n.statsNoVisits,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            for (final year in stats.years) _Year(year: year),
          ],
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(
      top: context.spacing.lg,
      bottom: context.spacing.sm,
    ),
    child: Semantics(
      header: true,
      child: Text(text, style: context.textTheme.titleLarge),
    ),
  );
}

class _Totals extends StatelessWidget {
  const new({required this.totals, required this.units});

  final VisitTotals totals;
  final DistanceUnits units;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cells = [
      (l10n.statsNumber(totals.visits), l10n.statsVisitsLabel(totals.visits)),
      (l10n.statsNumber(totals.days), l10n.statsDaysLabel(totals.days)),
      (l10n.statsNumber(totals.nights), l10n.statsNightsLabel(totals.nights)),
      (l10n.statsNumber(totals.stamps), l10n.statsStampsLabel(totals.stamps)),
      (
        l10n.statsNumber(totals.magnets),
        l10n.statsMagnetsLabel(totals.magnets),
      ),
      if (totals.hikes > 0) ...[
        (l10n.statsNumber(totals.hikes), l10n.statsHikesLabel(totals.hikes)),
        (
          l10n.statsDistanceNumber(units.distance(totals.distanceMeters)),
          units.distanceLabel(l10n),
        ),
        (
          l10n.statsNumber(units.climb(totals.elevationGainMeters)),
          units.climbLabel(l10n),
        ),
      ],
    ];
    return Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        for (final (number, label) in cells)
          _Total(number: number, label: label),
      ],
    );
  }
}

class _Total extends StatelessWidget {
  const new({required this.number, required this.label});

  final String number;
  final String label;

  /// Narrowest a total gets, so two or three fit on a phone's row.
  static const double width = 104;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: '$number $label',
    excludeSemantics: true,
    child: Container(
      constraints: const BoxConstraints(minWidth: width),
      padding: EdgeInsets.all(context.spacing.sm),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(number, style: context.textTheme.headlineSmall),
          Text(
            label,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    ),
  );
}

class _Year extends StatelessWidget {
  const new({required this.year});

  final YearInReview year;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final totals = year.totals;
    final muted = context.textTheme.bodyMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.statsYearHeading(year.year),
              style: context.textTheme.titleMedium,
            ),
          ),
          Wrap(
            spacing: context.spacing.md,
            children: [
              Text(l10n.statsYearNewParks(year.newParks.length), style: muted),
              Text(l10n.statsYearVisits(totals.visits), style: muted),
              Text(l10n.statsYearNights(totals.nights), style: muted),
            ],
          ),
          for (final park in year.newParks)
            Padding(
              padding: EdgeInsets.only(top: context.spacing.xs),
              child: ParkNameText(park),
            ),
        ],
      ),
    );
  }
}

class _ShareMap extends HookWidget {
  const new({required this.overview, required this.share});

  final ParkOverview overview;
  final ShareService share;

  /// Pixels per logical pixel of the shared picture, so it stays sharp.
  static const double pixelRatio = 3;

  /// The name the picture is shared under.
  static const String fileName = 'wildlog-map.png';

  @override
  Widget build(BuildContext context) {
    final poster = useMemoized(GlobalKey.new);
    final busy = useState(false);

    Future<void> onShare(BuildContext button) async {
      final boundary = poster.currentContext?.findRenderObject();
      if (!context.mounted || boundary is! RenderRepaintBoundary) return;
      busy.value = true;
      final l10n = context.l10n;
      final anchor = ShareAnchor.of(button);
      final text = ShareText.create(
        l10n.statsShareText(overview.visitedCount, overview.totalCount),
      ).toOption();
      final png = await _pngOf(boundary);
      var shared = false;
      if (ShareImage.create(png, fileName: fileName, text: text) case Right(
        value: final image,
      )) {
        shared = (await share.shareImage(image, anchor)).isRight();
      }
      if (!context.mounted) return;
      busy.value = false;
      if (!shared) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.statsShareUnavailable)));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: RepaintBoundary(
            key: poster,
            child: MapPoster(overview: overview),
          ),
        ),
        SizedBox(height: context.spacing.sm),
        Builder(
          builder: (button) => AdaptiveButton(
            label: context.l10n.statsShareMap,
            onPressed: busy.value ? null : () => unawaited(onShare(button)),
          ),
        ),
      ],
    );
  }

  /// What [boundary] shows as PNG bytes; empty if it could not be encoded.
  static Future<Uint8List> _pngOf(RenderRepaintBoundary boundary) async {
    final image = await boundary.toImage(pixelRatio: pixelRatio);
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data?.buffer.asUint8List() ?? Uint8List(0);
    } finally {
      image.dispose();
    }
  }
}
