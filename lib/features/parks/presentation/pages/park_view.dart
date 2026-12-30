import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_dot.dart';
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
          title: ParkNameText(park),
          child: _Park(park: park, overview: overview),
        ),
        None() => const _Frame(child: _NotFound()),
      },
    },
  );
}

class _Frame extends StatelessWidget {
  const new({required this.child, this.title});

  final Widget? title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: title),
    body: ParksSaveFailureListener(child: SafeArea(child: child)),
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

    return ConstrainedContent(
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: context.spacing.md),
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // State codes are USPS abbreviations, read out in English.
                Text(
                  park.regions.items.map((r) => r.code).join(', '),
                  locale: ParkNameText.dataLocale,
                  style: context.textTheme.titleMedium,
                ),
                SizedBox(height: context.spacing.xs),
                Text(
                  l10n.parkEstablished(DateTime.utc(park.established.value)),
                  style: context.textTheme.bodyMedium,
                ),
                if (monthNames.isNotEmpty)
                  Text(
                    l10n.parkBestMonths(monthNames),
                    style: context.textTheme.bodyMedium,
                  ),
              ],
            ),
          ),
          SizedBox(height: context.spacing.md),
          GroupedSection(
            header: l10n.parkStatusSection,
            children: [
              for (final status in ParkStatus.values)
                GroupedRow.choice(
                  title: Row(
                    children: [
                      StatusDot(status: status),
                      SizedBox(width: context.spacing.sm),
                      Expanded(child: Text(status.label(l10n))),
                    ],
                  ),
                  isChosen: status == current,
                  onTap: () => bloc.add(
                    ParksEvent.statusChanged(parkId: park.id, status: status),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
