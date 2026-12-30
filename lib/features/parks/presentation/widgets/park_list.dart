import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/status_mark.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Every park in name order, with its regions and status. Tapping a row
/// calls [onParkSelected].
class ParkList extends StatelessWidget {
  /// Creates the list of [overview].
  const new({required this.overview, required this.onParkSelected, super.key});

  /// The parks and statuses.
  final ParkOverview overview;

  /// Called with the park the user tapped.
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedSection(
      children: [
        for (final park in overview.catalog.parks.items)
          Semantics(
            hint: l10n.parkOpenHint,
            child: GroupedRow(
              leading: StatusMark(status: overview.statusOf(park), size: 18),
              title: ParkNameText(park),
              subtitle: Text(
                l10n.parkListSubtitle(
                  park.regions.items.map((r) => r.local).join(', '),
                  overview.statusOf(park).label(l10n),
                ),
              ),
              onTap: () => onParkSelected(park),
            ),
          ),
      ],
    );
  }
}
