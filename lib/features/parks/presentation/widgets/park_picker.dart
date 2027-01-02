import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_search_field.dart';
import 'package:wildlog/design_system/adaptive_sheet.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Asks which park of [catalog] a new visit is to, in a sheet with a search
/// field. `None` when the user closes the sheet.
Future<Option<Park>> pickPark(BuildContext context, ParkCatalog catalog) async {
  final picked = await showAdaptiveSheet<Park>(
    context,
    title: context.l10n.parkPickerTitle,
    height: .tall,
    builder: (_) => ParkPicker(catalog: catalog),
  );
  return Option.fromNullable(picked);
}

/// What the sheet of [pickPark] holds: a search field over the parks of
/// [catalog]. Tapping one closes the route with it.
class ParkPicker extends HookWidget {
  /// Creates the picker.
  const new({required this.catalog, super.key});

  /// The parks to pick from.
  final ParkCatalog catalog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final query = useState('');
    final needle = SearchText.of(query.value).folded;
    final parks = [
      for (final park in catalog.parks.items)
        if (SearchText.of(park.name.value).folded.contains(needle)) park,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: context.spacing.md),
          child: AdaptiveSearchField(
            autofocus: true,
            placeholder: l10n.parkPickerSearch,
            onChanged: (value) => query.value = value,
          ),
        ),
        if (parks.isEmpty)
          Padding(
            padding: EdgeInsets.all(context.spacing.md),
            child: Text(
              l10n.parkPickerEmpty,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          )
        else
          GroupedSection(
            children: [
              for (final park in parks)
                GroupedRow(
                  title: ParkNameText(park),
                  onTap: () => Navigator.of(context).pop(park),
                ),
            ],
          ),
      ],
    );
  }
}
