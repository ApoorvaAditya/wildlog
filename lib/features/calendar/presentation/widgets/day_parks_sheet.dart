import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/calendar/presentation/widgets/park_swatch.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Asks which of the [parks] visited on [day] to open, in a sheet. `None`
/// when the user closes it.
Future<Option<Park>> pickDayPark(
  BuildContext context, {
  required CalendarDate day,
  required List<Park> parks,
}) async {
  final picked = await showModalBottomSheet<Park>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) => SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.spacing.md,
                vertical: context.spacing.sm,
              ),
              child: Semantics(
                header: true,
                child: Text(
                  context.l10n.calendarDate(day.local),
                  style: context.textTheme.titleLarge,
                ),
              ),
            ),
            for (final park in parks)
              ListTile(
                leading: ParkSwatch(park),
                title: ParkNameText(park),
                onTap: () => Navigator.of(context).pop(park),
              ),
          ],
        ),
      ),
    ),
  );
  return Option.fromNullable(picked);
}
