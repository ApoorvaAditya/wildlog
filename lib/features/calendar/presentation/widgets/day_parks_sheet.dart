import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_sheet.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/calendar/presentation/widgets/park_swatch.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Asks which of the [parks] visited on [day] to open, in a sheet. `None`
/// when the user closes it.
Future<Option<Park>> pickDayPark(
  BuildContext context, {
  required CalendarDate day,
  required List<Park> parks,
}) async {
  final picked = await showAdaptiveSheet<Park>(
    context,
    title: context.l10n.calendarDate(day.local),
    builder: (context) => GroupedSection(
      children: [
        for (final park in parks)
          GroupedRow(
            leading: ParkSwatch(park),
            title: ParkNameText(park),
            onTap: () => Navigator.of(context).pop(park),
          ),
      ],
    ),
  );
  return Option.fromNullable(picked);
}
