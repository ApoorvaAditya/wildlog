import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Asks which park of [catalog] a new visit is to, in a sheet with a search
/// field. `None` when the user closes the sheet.
Future<Option<Park>> pickPark(BuildContext context, ParkCatalog catalog) async {
  final picked = await showModalBottomSheet<Park>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => ParkPicker(catalog: catalog),
  );
  return Option.fromNullable(picked);
}

/// The parks of [catalog] with a search field over them; tapping one closes
/// the route with it.
class ParkPicker extends HookWidget {
  /// Creates the picker.
  const new({required this.catalog, super.key});

  /// The parks to pick from.
  final ParkCatalog catalog;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final query = useState('');
    final needle = query.value.trim().toLowerCase();
    final parks = [
      for (final park in catalog.parks.items)
        if (park.name.value.toLowerCase().contains(needle)) park,
    ];
    // Everything scrolls as one, so results can be reached over the keyboard
    // on a small screen with large text.
    return FractionallySizedBox(
      heightFactor: 0.85,
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom:
              MediaQuery.viewInsetsOf(context).bottom +
              MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
              child: Semantics(
                header: true,
                child: Text(
                  l10n.parkPickerTitle,
                  style: context.textTheme.titleLarge,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(context.spacing.md),
              child: TextField(
                autofocus: true,
                decoration: InputDecoration(
                  labelText: l10n.parkPickerSearch,
                  border: const OutlineInputBorder(),
                ),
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
              ),
            for (final park in parks)
              ListTile(
                title: ParkNameText(park),
                onTap: () => Navigator.of(context).pop(park),
              ),
          ],
        ),
      ),
    );
  }
}
