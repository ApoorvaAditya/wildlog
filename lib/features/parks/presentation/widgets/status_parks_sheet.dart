import 'package:app_core/app_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_sheet.dart';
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
) => showAdaptiveSheet<Park>(
  context,
  title: status.label(context.l10n),
  builder: (context) => _StatusParks(overview: overview, status: status),
);

class _StatusParks extends StatelessWidget {
  const new({required this.overview, required this.status});

  final ParkOverview overview;
  final ParkStatus status;

  @override
  Widget build(BuildContext context) =>
      NonEmptyList.fromList([
        for (final park in overview.catalog.parks.items)
          if (overview.statusOf(park) == status) park,
      ]).match(
        () => Padding(
          padding: EdgeInsets.symmetric(vertical: context.spacing.lg),
          child: Text(
            context.l10n.parkStatusListEmpty,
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
      );
}
