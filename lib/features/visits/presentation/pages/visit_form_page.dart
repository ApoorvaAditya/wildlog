import 'package:app_core/app_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_view.dart';

/// Route entry for the visit form: supplies today's date and new ids from
/// DI, so [VisitFormView] can be tested without them.
class VisitFormPage extends StatelessWidget {
  /// Creates the page for a visit to [parkId]; a new visit unless [visitId]
  /// is given.
  const new({required this.parkId, this.visitId, super.key});

  /// The park's id as it appears in the location.
  final String parkId;

  /// The visit's id as it appears in the location, when editing one.
  final String? visitId;

  @override
  Widget build(BuildContext context) => VisitFormView(
    parkId: parkId,
    visitId: visitId,
    today: CalendarDate.of(getIt<Clock>().now()),
    newId: getIt<IdGenerator>().next,
  );
}
