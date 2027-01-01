import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_sheet.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Asks for the text of a plan in a sheet, starting from [current].
///
/// `None` when the user cancels; otherwise the new text, which is `None` when
/// it was emptied.
Future<Option<Option<VisitNotes>>> editPlan(
  BuildContext context, {
  required String title,
  required String hint,
  required Option<VisitNotes> current,
}) async {
  // The sheet is on the root navigator, above the blocs of the parks screens,
  // so it hands the text back.
  final edited = await showAdaptiveSheet<Option<VisitNotes>>(
    context,
    title: title,
    builder: (_) => PlanEditor(label: title, hint: hint, current: current),
  );
  return Option.fromNullable(edited);
}

/// What the sheet of [editPlan] holds: the text, Save and Cancel.
class PlanEditor extends HookWidget {
  /// Creates the editor.
  const new({
    required this.label,
    required this.hint,
    required this.current,
    super.key,
  });

  /// What the field is for, said by a screen reader also when it has text.
  final String label;

  /// What the empty field says.
  final String hint;

  /// The text to start from.
  final Option<VisitNotes> current;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = useTextEditingController(
      text: current.match(() => '', (text) => text.value),
    );
    final input = useValueListenable(controller).text;
    // Empty removes the plan; a text that is not valid cannot be saved.
    final parsed = input.trim().isEmpty
        ? some(none<VisitNotes>())
        : VisitNotes.create(input).toOption().map(some);
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          MergeSemantics(
            child: Semantics(
              label: label,
              child: TextField(
                controller: controller,
                autofocus: true,
                minLines: 3,
                maxLines: 8,
                maxLength: VisitNotes.maxLength,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: hint,
                  hintMaxLines: 3,
                  counterText: '',
                  errorText: parsed.isNone() ? l10n.visitTextInvalid : null,
                  errorMaxLines: 3,
                  border: const OutlineInputBorder(),
                ),
              ),
            ),
          ),
          AdaptiveButton(
            label: l10n.visitSaveButton,
            onPressed: parsed.match(
              () => null,
              (text) =>
                  () => Navigator.of(context).pop(text),
            ),
          ),
          AdaptiveButton(
            label: l10n.visitCancelButton,
            emphasis: ButtonEmphasis.subtle,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
