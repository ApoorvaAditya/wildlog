import 'package:app_core/app_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_list.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Lists the parks of [overview] that have [status], in a sheet. Answers the
/// park the user tapped, which closes the sheet.
Future<Park?> showStatusParks(
  BuildContext context,
  ParkOverview overview,
  ParkStatus status,
) => showModalBottomSheet<Park>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => _StatusParks(overview: overview, status: status),
);

class _StatusParks extends StatelessWidget {
  const new({required this.overview, required this.status});

  final ParkOverview overview;
  final ParkStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parks = NonEmptyList.fromList([
      for (final park in overview.catalog.parks.items)
        if (overview.statusOf(park) == status) park,
    ]);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        context.spacing.md,
        0,
        context.spacing.md,
        MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          Semantics(
            header: true,
            child: Text(
              status.label(l10n),
              style: context.textTheme.titleLarge,
            ),
          ),
          parks.match(
            () => Padding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.lg),
              child: Text(
                l10n.parkStatusListEmpty,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            (parks) => ParkList(
              overview: overview.copyWith(
                catalog: ParkCatalog(
                  country: overview.catalog.country,
                  parks: parks,
                ),
              ),
              onParkSelected: Navigator.of(context).pop,
            ),
          ),
        ],
      ),
    );
  }
}
