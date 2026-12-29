import 'package:app_core/app_core.dart';
import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoDatePicker, CupertinoDatePickerMode;
import 'package:flutter/gestures.dart' show PointerDeviceKind;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_buttons.dart';
import 'package:template/design_system/ui_style.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/theme_context.dart';

/// Lets the user pick a day from [first] to [last]: Apple's wheels on a sheet
/// called [title], or Material's date picker. `null` when they close it
/// without picking.
///
/// Starts at [initial], or at the nearest day that can be picked.
Future<CalendarDate?> pickDate(
  BuildContext context, {
  required String title,
  required CalendarDate initial,
  required CalendarDate first,
  required CalendarDate last,
}) {
  assert(!last.isBefore(first), 'last must not be before first');
  final start = initial.isBefore(first)
      ? first
      : initial.isAfter(last)
      ? last
      : initial;
  return switch (UiStyle.of(context)) {
    UiStyle.apple => showModalBottomSheet<CalendarDate>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) =>
          _Wheels(title: title, initial: start, first: first, last: last),
    ),
    UiStyle.material => showDatePicker(
      context: context,
      initialDate: start.local,
      firstDate: first.local,
      lastDate: last.local,
    ).then((day) => day == null ? null : CalendarDate.of(day)),
  };
}

/// The wheels come from `cupertino_ui`, not from UIKit (ADR 0016).
class _Wheels extends HookWidget {
  const new({
    required this.title,
    required this.initial,
    required this.first,
    required this.last,
  });

  /// As high as Apple's.
  static const double _height = 216;

  final String title;
  final CalendarDate initial;
  final CalendarDate first;
  final CalendarDate last;

  @override
  Widget build(BuildContext context) {
    final picked = useRef(initial);
    final spacing = context.spacing;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.md),
          child: Semantics(
            header: true,
            child: Text(title, style: context.textTheme.titleLarge),
          ),
        ),
        // Lower on a phone on its side, so that the button stays in sight.
        Flexible(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: _height),
            child: ScrollConfiguration(
              // A mouse turns the wheels too.
              behavior: ScrollConfiguration.of(context)
                  .copyWith(dragDevices: PointerDeviceKind.values.toSet()),
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: initial.local,
                minimumDate: first.local,
                maximumDate: last.local,
                minimumYear: first.local.year,
                maximumYear: last.local.year,
                onDateTimeChanged: (day) => picked.value = CalendarDate.of(day),
              ),
            ),
          ),
        ),
        SafeArea(
          top: false,
          minimum: EdgeInsets.all(spacing.md),
          child: AdaptiveButton(
            label: context.l10n.doneButtonLabel,
            onPressed: () => Navigator.pop(context, picked.value),
          ),
        ),
      ],
    );
  }
}
