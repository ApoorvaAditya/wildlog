import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/design_system/user_text.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_presentation.dart';
import 'package:wildlog/features/visits/presentation/widgets/visits_failure_listener.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One park: its facts and the user's status for it. [parkId] comes from
/// the location, so it is checked against the loaded parks.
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
        Some(value: final park) => _Frame(
          child: _Park(park: park, overview: overview),
        ),
        None() => const _Frame(child: _NotFound()),
      },
    },
  );
}

class _Frame extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ContourBackdrop(
    child: Scaffold(
      appBar: AppBar(),
      body: ParksSaveFailureListener(
        child: VisitsFailureListener(child: SafeArea(child: child)),
      ),
    ),
  );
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

class _Park extends StatelessWidget {
  const new({required this.park, required this.overview});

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
    final current = overview.statusOf(park);
    final bloc = context.read<ParksBloc>();
    // A park with a visit has been visited, whatever its status says.
    final hasVisits = context
        .watch<VisitsBloc>()
        .state
        .visitsTo(park.id)
        .isNotEmpty;

    return ConstrainedContent(
      child: ListView(
        padding: EdgeInsets.all(context.spacing.md),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: DefaultTextStyle.merge(
                    style: context.textTheme.displaySmall,
                    child: ParkNameText(park),
                  ),
                ),
              ),
              SizedBox(width: context.spacing.sm),
              StatusMark(status: current, size: 30),
            ],
          ),
          SizedBox(height: context.spacing.xs),
          // State codes are USPS abbreviations, read out in English.
          Text(
            park.regions.items.map((r) => r.local).join(', '),
            locale: ParkNameText.dataLocale,
            style: context.textTheme.titleMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            l10n.parkEstablished(DateTime.utc(park.established.value)),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          if (monthNames.isNotEmpty)
            Text(
              l10n.parkBestMonths(monthNames),
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          SizedBox(height: context.spacing.lg),
          Semantics(
            header: true,
            child: Text(
              l10n.parkStatusSection,
              style: context.textTheme.titleMedium,
            ),
          ),
          SizedBox(height: context.spacing.sm),
          Wrap(
            spacing: context.spacing.sm,
            runSpacing: context.spacing.sm,
            children: [
              for (final status in ParkStatus.values)
                ChoiceChip(
                  avatar: StatusMark(status: status),
                  showCheckmark: false,
                  label: Text(status.label(l10n)),
                  selected: status == current,
                  onSelected: hasVisits && !status.isVisited
                      ? null
                      : (_) => bloc.add(
                          ParksEvent.statusChanged(
                            parkId: park.id,
                            status: status,
                          ),
                        ),
                ),
            ],
          ),
          if (hasVisits) ...[
            SizedBox(height: context.spacing.xs),
            Text(
              l10n.parkStatusVisitedHint,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
          SizedBox(height: context.spacing.lg),
          _ParkVisits(park: park),
        ],
      ),
    );
  }
}

/// The visits to [park], newest first, and the button for a new one.
class _ParkVisits extends StatelessWidget {
  const new({required this.park});

  final Park park;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final visits = context.watch<VisitsBloc>().state.visitsTo(park.id);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GroupedSection(
          header: l10n.visitsSection,
          footer: visits.isEmpty ? l10n.visitsEmpty : null,
          children: [
            for (final visit in visits)
              Semantics(
                hint: l10n.visitOpenHint,
                child: GroupedRow(
                  title: Text(visitDatesText(l10n, visit.dates)),
                  subtitle: visitCompanionsText(
                    l10n,
                    visit,
                  ).map<Widget>(UserText.new).toNullable(),
                  onTap: () => EditVisitRoute(
                    parkId: park.id.value,
                    visitId: visit.id.value,
                  ).push<void>(context),
                ),
              ),
          ],
        ),
        SizedBox(height: context.spacing.sm),
        AdaptiveButton(
          label: l10n.visitAddButton,
          onPressed: () =>
              NewVisitRoute(parkId: park.id.value).push<void>(context),
        ),
      ],
    );
  }
}
