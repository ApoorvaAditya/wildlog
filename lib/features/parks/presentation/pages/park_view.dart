import 'dart:ui' show clampDouble;

import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/section_heading.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_description_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_photo_header.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_sign_name.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_status_picker.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_visit_facts_row.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_visit_trail.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/ranking/domain/entities/ranked_park.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/stats/domain/entities/park_visit_facts.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/widgets/visits_failure_listener.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One park: its picture and facts, and the user's status for it. [parkId]
/// comes from the location, so it is checked against the loaded parks.
class ParkView extends StatelessWidget {
  /// Creates the page of the park with id [parkId].
  const new({required this.parkId, super.key});

  /// The park's id as it appears in the location.
  final String parkId;

  @override
  Widget build(BuildContext context) => BlocBuilder<ParksBloc, ParksState>(
    builder: (context, state) => switch (state) {
      ParksInitial() ||
      ParksLoading() => const _Frame(child: ParksLoadingView()),
      ParksError(:final failure) => _Frame(
        child: ParksErrorView(failure: failure),
      ),
      ParksLoaded(:final overview) => switch (ParkId.create(parkId)
          .toOption()
          .flatMap(overview.catalog.byId)) {
        Some(value: final park) => _Park(
          key: ValueKey(park.id),
          park: park,
          overview: overview,
        ),
        None() => const _Frame(child: _NotFound()),
      },
    },
  );
}

/// What the frame of the page needs to know of a picture at the top: how far
/// it has given way to the app bar, from 0 to 1, and whether the status bar
/// icons stand on a dark part of it.
typedef _TopPhoto = ({ValueNotifier<double> gone, bool isTopDark});

/// The frame of the page. With a picture the content starts at the very top
/// of the screen, under an app bar that is clear until the picture is
/// scrolled away.
class _Frame extends StatelessWidget {
  const new({required this.child, this.photo = const None()});

  final Widget child;

  /// The picture, if the page has one. How far it has gone is kept up to date
  /// here.
  final Option<_TopPhoto> photo;

  /// How far the page scrolls while the picture gives way.
  static const double _fadeLength = 112;

  /// How far the picture has gone when the page is scrolled by [pixels]: all
  /// the way when what is below it reaches the bar.
  static double _goneAt(double pixels, double width) {
    final end = ParkPhotoHeader.heightFor(width) - kToolbarHeight;
    return clampDouble(1 - (end - pixels) / _fadeLength, 0, 1);
  }

  @override
  Widget build(BuildContext context) {
    final ground = context.colorScheme.surface;
    final canGoBack = ModalRoute.canPopOf(context) ?? false;
    return ContourBackdrop(
      child: Scaffold(
        extendBodyBehindAppBar: photo.isSome(),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          // Text must not run under a clear bar.
          flexibleSpace: photo
              .map(
                (photo) => ValueListenableBuilder(
                  valueListenable: photo.gone,
                  builder: (context, gone, _) => AnnotatedRegion(
                    value: AppTheme.overlayStyle(switch (photo.isTopDark) {
                      // Its darker middle is behind them by then.
                      _ when gone > 0 => context.colorScheme.brightness,
                      true => Brightness.dark,
                      false => Brightness.light,
                    }),
                    child: ColoredBox(
                      color: ground.withValues(alpha: gone),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
              )
              .toNullable(),
          // A disc of the ground keeps the arrow legible on any picture.
          leading: photo.isSome() && canGoBack
              ? Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ground.withValues(alpha: 0.8),
                    ),
                    child: const BackButton(),
                  ),
                )
              : null,
        ),
        body: ParksSaveFailureListener(
          child: VisitsFailureListener(
            child: switch (photo) {
              Some(value: (:final gone, isTopDark: _)) =>
                NotificationListener<ScrollNotification>(
                  onNotification: (scroll) {
                    gone.value = _goneAt(
                      scroll.metrics.pixels,
                      MediaQuery.sizeOf(context).width,
                    );
                    return false;
                  },
                  child: child,
                ),
              None() => SafeArea(child: child),
            },
          ),
        ),
      ),
    );
  }
}

class _NotFound extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: Text(
        context.l10n.parkNotFound,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyLarge,
      ),
    ),
  );
}

class _Park extends HookWidget {
  const new({required this.park, required this.overview, super.key});

  final Park park;
  final ParkOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final months = [...park.bestMonths]..sort((a, b) => a.index - b.index);
    final monthNames = months
        .map((m) => DateFormat.MMM(locale).format(DateTime.utc(2000, m.number)))
        .join(', ');
    final bloc = context.read<ParksBloc>();
    final visits = context.watch<VisitsBloc>().state;
    // A park with a visit has been visited, whatever its status says.
    final hasVisits = visits.visitsTo(park.id).isNotEmpty;
    final facts = ParkVisitFacts.of(park.id, overview.catalog, switch (visits) {
      VisitsLoaded(:final visits) => visits,
      VisitsInitial() || VisitsLoading() || VisitsError() => const [],
    });
    final rank = switch ((context.watch<RankingBloc>().state, visits)) {
      (final RankingLoaded ranking, VisitsLoaded(:final visits)) =>
        RankedPark.rankOf(
          park.id,
          overview: overview,
          visits: visits,
          order: ranking.orderOf(CountryCode.of(overview.catalog.country)),
        ),
      _ => const None(),
    };
    final topInset = MediaQuery.paddingOf(context).top;
    final photoGone = useValueNotifier<double>(0);
    // A picture that cannot be shown leaves the page as if there were none.
    final isMissing = useState(false);
    final photo = isMissing.value ? const None() : park.photo;
    final quiet = context.colorScheme.onSurfaceVariant;

    return _Frame(
      photo: photo.map(
        (photo) => (gone: photoGone, isTopDark: photo.isTopDark),
      ),
      child: Builder(
        builder: (context) => ListView(
          padding: EdgeInsets.only(
            bottom: context.spacing.lg + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            if (photo case Some(value: final photo))
              ValueListenableBuilder(
                valueListenable: photoGone,
                builder: (context, gone, header) =>
                    Opacity(opacity: 1 - gone, child: header),
                child: ParkPhotoHeader(
                  parkId: park.id,
                  photo: photo,
                  topInset: topInset,
                  onMissing: () => isMissing.value = true,
                ),
              ),
            SafeArea(
              top: false,
              bottom: false,
              child: ConstrainedContent(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    context.spacing.md,
                    photo.isSome() ? context.spacing.xs : context.spacing.md,
                    context.spacing.md,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ParkSignName(park),
                      SizedBox(height: context.spacing.xs),
                      // State codes are USPS abbreviations, read out in
                      // English.
                      Text(
                        park.regions.items.map((r) => r.local).join(', '),
                        locale: ParkNameText.dataLocale,
                        style: context.textTheme.titleMedium?.copyWith(
                          color: quiet,
                        ),
                      ),
                      Text(
                        l10n.parkEstablished(
                          DateTime.utc(park.established.value),
                        ),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: quiet,
                        ),
                      ),
                      if (monthNames.isNotEmpty)
                        Text(
                          l10n.parkBestMonths(monthNames),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: quiet,
                          ),
                        ),
                      if (park.description case Some(
                        value: final description,
                      )) ...[
                        SizedBox(height: context.spacing.md),
                        ParkDescriptionText(description),
                      ] else
                        SizedBox(height: context.spacing.md),
                      if (rank.isSome() || facts.isSome())
                        ParkVisitFactsRow(rank: rank, facts: facts),
                      SectionHeading(l10n.parkStatusSection),
                      ParkStatusPicker(
                        status: overview.statusOf(park),
                        hasVisits: hasVisits,
                        onChanged: (status) => bloc.add(
                          ParksEvent.statusChanged(
                            parkId: park.id,
                            status: status,
                          ),
                        ),
                      ),
                      ParkVisitTrail(park: park),
                      if (photo case Some(value: final photo))
                        Padding(
                          padding: EdgeInsets.only(top: context.spacing.lg),
                          child: Text(
                            l10n.parkPhotoCredit(photo.credit),
                            textAlign: TextAlign.center,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: quiet,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
