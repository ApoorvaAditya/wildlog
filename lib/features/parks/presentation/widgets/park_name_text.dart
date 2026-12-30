import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';

/// A park's name. Names come from the park data file, in English whatever
/// the app's language, so the text is tagged English for screen readers.
class ParkNameText extends StatelessWidget {
  /// Shows the name of [park].
  const new(this.park, {super.key});

  /// The park to name.
  final Park park;

  /// The language park data is written in.
  static const Locale dataLocale = Locale('en');

  @override
  Widget build(BuildContext context) =>
      Text(park.name.value, locale: dataLocale);
}
