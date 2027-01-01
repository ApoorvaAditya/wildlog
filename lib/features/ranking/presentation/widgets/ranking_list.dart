import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/glyph_button.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/ranking/presentation/l10n/ranking_presentation.dart';
import 'package:wildlog/features/ranking/presentation/widgets/ranking_row.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's ranking of the parks of [overview], best first, then the parks
/// not ranked yet. Expects a [RankingBloc] above it. Tapping a row calls
/// [onParkSelected].
///
/// While the ranking cannot be read every park is still listed, so that it
/// can be opened: the map points screen readers here.
class RankingList extends StatelessWidget {
  /// Creates the list.
  const new({required this.overview, required this.onParkSelected, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  /// Called with the park the user tapped.
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) => BlocBuilder<RankingBloc, RankingState>(
    builder: (context, state) => switch (state) {
      RankingInitial() || RankingLoading() => Center(
        child: CircularProgressIndicator.adaptive(
          semanticsLabel: context.l10n.loadingSemanticLabel,
        ),
      ),
      RankingError(:final failure) => _scroll(context, [
        _Notice(
          message: failure.message(context.l10n),
          action: AdaptiveButton(
            label: context.l10n.retryButtonLabel,
            onPressed: () =>
                context.read<RankingBloc>().add(const RankingEvent.started()),
          ),
        ),
        _parks(overview.catalog.parks.items),
      ]),
      final RankingLoaded loaded => _ranking(context, loaded),
    },
  );

  Widget _ranking(BuildContext context, RankingLoaded state) {
    final l10n = context.l10n;
    final country = CountryCode.of(overview.catalog.country);
    final order = state.orderOf(country);
    final parks = overview.catalog.parks.items;
    final byId = {for (final park in parks) park.id: park};
    // Ids of parks no longer in the catalog stay stored but are not shown, so
    // ranks count only the parks on screen.
    final ranked = [for (final id in order.parkIds) ?byId[id]];
    final unranked = [
      for (final park in parks)
        if (!order.parkIds.contains(park.id)) park,
    ];
    void change(RankingChange change) => context.read<RankingBloc>().add(
      RankingEvent.changed(country: country, change: change),
    );

    return _scroll(context, [
      if (state.loadFailure case Some(value: final failure))
        _Notice(message: failure.message(l10n)),
      _Heading(
        title: l10n.rankingYourTitle,
        help: ranked.isEmpty ? l10n.rankingEmpty : l10n.rankingHelp,
      ),
      SliverReorderableList(
        itemCount: ranked.length,
        onReorderItem: (from, to) {
          final moved = ranked[from].id;
          final rest = [
            for (final park in ranked)
              if (park.id != moved) park.id,
          ];
          change(
            RankingChange.moved(
              parkId: moved,
              before: Option.fromNullable(rest.elementAtOrNull(to)),
            ),
          );
        },
        proxyDecorator: (child, _, _) =>
            Transform.scale(scale: 1.03, child: child),
        itemBuilder: (context, index) {
          final park = ranked[index];
          return RankingRow(
            key: ValueKey(park.id),
            park: park,
            status: overview.statusOf(park),
            rank: index + 1,
            onTap: () => onParkSelected(park),
            actions: [
              GlyphButton(
                icon: AppIcons.remove,
                label: l10n.rankingRemoveTooltip(park.name.value),
                onPressed: () => change(RankingChange.removed(park.id)),
              ),
              // Screen readers move the row with the list's own actions.
              ExcludeSemantics(
                child: ReorderableDragStartListener(
                  index: index,
                  child: MouseRegion(
                    cursor: SystemMouseCursors.grab,
                    // Opaque, so that the whole square can be grabbed.
                    child: ColoredBox(
                      color: context.colorScheme.surfaceContainerHigh,
                      child: SizedBox.square(
                        dimension: GlyphButton.size,
                        child: Icon(
                          AppIcons.dragHandle.of(context),
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      if (unranked.isNotEmpty) ...[
        _Heading(title: l10n.rankingUnrankedTitle),
        _parks(
          unranked,
          actionsOf: (park) => [
            GlyphButton(
              icon: AppIcons.add,
              label: l10n.rankingAddTooltip(park.name.value),
              onPressed: () => change(RankingChange.added(park.id)),
            ),
          ],
        ),
      ],
    ]);
  }

  Widget _scroll(BuildContext context, List<Widget> slivers) =>
      CustomScrollView(
        slivers: [
          ...slivers,
          SliverPadding(padding: EdgeInsets.only(bottom: context.spacing.lg)),
        ],
      );

  /// Rows of parks without a rank.
  Widget _parks(
    List<Park> parks, {
    List<Widget> Function(Park park)? actionsOf,
  }) => SliverList.builder(
    itemCount: parks.length,
    itemBuilder: (context, index) {
      final park = parks[index];
      return Semantics(
        key: ValueKey(park.id),
        // One node for the park, as in the ranked rows.
        container: true,
        child: RankingRow(
          park: park,
          status: overview.statusOf(park),
          onTap: () => onParkSelected(park),
          actions: actionsOf?.call(park) ?? const [],
        ),
      );
    },
  );
}

class _Heading extends StatelessWidget {
  const new({required this.title, this.help});

  final String title;
  final String? help;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        context.spacing.md,
        context.spacing.md,
        context.spacing.md,
        context.spacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.xs,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: context.textTheme.headlineSmall),
          ),
          if (help case final String help)
            Text(
              help,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
        ],
      ),
    ),
  );
}

class _Notice extends StatelessWidget {
  const new({required this.message, this.action});

  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsets.fromLTRB(
        context.spacing.md,
        context.spacing.sm,
        context.spacing.md,
        0,
      ),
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
          ?action,
        ],
      ),
    ),
  );
}
