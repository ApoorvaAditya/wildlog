import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/section_heading.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/ranking/domain/entities/ranked_park.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/ranking/presentation/l10n/ranking_presentation.dart';
import 'package:wildlog/features/ranking/presentation/widgets/ranking_row.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The parks of [overview] the user has been to, in their order, as a sliver.
/// Expects a [RankingBloc] and a [VisitsBloc] above it. Tapping a row calls
/// [onParkSelected].
///
/// The order is locked until the user opens the lock, as a row is easily
/// dragged by mistake. It is locked again when they come back to the screen.
///
/// While the ranking cannot be read the parks are still listed, without a
/// rank, so that they can be opened.
class RankingList extends HookWidget {
  /// Creates the list.
  const new({required this.overview, required this.onParkSelected, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  /// Called with the park the user tapped.
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) {
    final visits = context.watch<VisitsBloc>().state;
    final isLocked = useState(true);
    return BlocBuilder<RankingBloc, RankingState>(
      builder: (context, state) => switch ((state, visits)) {
        (RankingInitial() || RankingLoading(), _) ||
        (_, VisitsInitial() || VisitsLoading()) => SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: CircularProgressIndicator.adaptive(
              semanticsLabel: context.l10n.loadingSemanticLabel,
            ),
          ),
        ),
        (final RankingState state, final VisitsLoaded loaded) => _content(
          context,
          state,
          loaded.visits,
          isLocked,
        ),
        // The parks the user marked as visited are still known.
        (final RankingState state, VisitsError(:final failure)) =>
          SliverMainAxisGroup(
            slivers: [
              _Notice(
                message: failure.message(context.l10n),
                onRetry: () =>
                    context.read<VisitsBloc>().add(const VisitsEvent.started()),
              ),
              _content(context, state, const [], isLocked),
            ],
          ),
      },
    );
  }

  Widget _content(
    BuildContext context,
    RankingState state,
    List<Visit> visits,
    ValueNotifier<bool> isLocked,
  ) {
    final l10n = context.l10n;
    List<RankedPark> parksIn(RankingOrder order) =>
        RankedPark.listOf(overview: overview, visits: visits, order: order);

    return switch (state) {
      // Never reached: the spinner stands in for these.
      RankingInitial() || RankingLoading() => const SliverToBoxAdapter(),
      RankingError(:final failure) => SliverMainAxisGroup(
        slivers: [
          _Notice(
            message: failure.message(l10n),
            onRetry: () =>
                context.read<RankingBloc>().add(const RankingEvent.started()),
          ),
          _still(parksIn(RankingOrder.empty), isRanked: false),
        ],
      ),
      final RankingLoaded loaded => _ranking(
        context,
        loaded,
        parksIn,
        isLocked,
      ),
    };
  }

  Widget _ranking(
    BuildContext context,
    RankingLoaded state,
    List<RankedPark> Function(RankingOrder order) parksIn,
    ValueNotifier<bool> isLocked,
  ) {
    final l10n = context.l10n;
    final country = CountryCode.of(overview.catalog.country);
    final ranked = parksIn(state.orderOf(country));

    return SliverMainAxisGroup(
      slivers: [
        if (state.loadFailure case Some(value: final failure))
          _Notice(message: failure.message(l10n)),
        SliverToBoxAdapter(
          child: SectionHeading(
            l10n.rankingYourTitle,
            help: ranked.isEmpty ? l10n.rankingEmpty : null,
            action: ranked.isEmpty ? null : _Lock(isLocked: isLocked),
          ),
        ),
        if (isLocked.value)
          _still(ranked, isRanked: true)
        else
          SliverReorderableList(
            itemCount: ranked.length,
            onReorderItem: (from, to) {
              final shown = [for (final entry in ranked) entry.park.id];
              final moved = shown[from];
              final rest = [...shown]..removeAt(from);
              context.read<RankingBloc>().add(
                RankingEvent.changed(
                  country: country,
                  change: RankingChange.moved(
                    shown: shown,
                    parkId: moved,
                    before: Option.fromNullable(rest.elementAtOrNull(to)),
                  ),
                ),
              );
            },
            proxyDecorator: (child, _, _) =>
                Transform.scale(scale: 1.03, child: child),
            itemBuilder: (context, index) {
              final entry = ranked[index];
              return RankingRow(
                key: ValueKey(entry.park.id),
                entry: entry,
                status: overview.statusOf(entry.park),
                rank: index + 1,
                dragIndex: index,
                onTap: () => onParkSelected(entry.park),
              );
            },
          ),
      ],
    );
  }

  /// Rows that cannot be moved, with their ranks if the parks have any.
  Widget _still(List<RankedPark> parks, {required bool isRanked}) =>
      SliverList.builder(
        itemCount: parks.length,
        itemBuilder: (context, index) {
          final entry = parks[index];
          return Semantics(
            key: ValueKey(entry.park.id),
            // One node for the park, as in the ranked rows.
            container: true,
            child: RankingRow(
              entry: entry,
              status: overview.statusOf(entry.park),
              rank: isRanked ? index + 1 : null,
              onTap: () => onParkSelected(entry.park),
            ),
          );
        },
      );
}

/// The lock on the order.
class _Lock extends StatelessWidget {
  const new({required this.isLocked});

  final ValueNotifier<bool> isLocked;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (icon, label, color) = isLocked.value
        ? (
            AppIcons.locked,
            l10n.rankingUnlock,
            context.colorScheme.onSurfaceVariant,
          )
        : (AppIcons.unlocked, l10n.rankingLock, context.colorScheme.primary);
    return IconButton(
      tooltip: label,
      onPressed: () => isLocked.value = !isLocked.value,
      color: color,
      icon: Icon(icon.of(context)),
    );
  }
}

class _Notice extends StatelessWidget {
  const new({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsets.only(top: context.spacing.sm),
      child: Column(
        spacing: context.spacing.sm,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.error,
              ),
            ),
          ),
          if (onRetry case final VoidCallback onRetry)
            AdaptiveButton(
              label: context.l10n.retryButtonLabel,
              onPressed: onRetry,
            ),
        ],
      ),
    ),
  );
}
