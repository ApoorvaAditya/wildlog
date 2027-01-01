import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_designation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A park's name as on an old park sign: slab letters, with "National Park"
/// (or whatever the park is officially) in script, lapping over them a
/// little. A screen reader hears one heading, the official name.
class ParkSignName extends StatelessWidget {
  /// Shows the sign of [park].
  const new(this.park, {super.key});

  /// The park to name.
  final Park park;

  /// How far the script laps over the name, as a share of its font size, so
  /// that the overlap grows with the text size.
  static const double _lap = 0.4;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = park.name.value;
    final (lettering, official) = switch (park.designation) {
      ParkDesignation.nationalPark => (
        l10n.parkDesignationNationalPark,
        l10n.parkDesignationNationalParkName(name),
      ),
      ParkDesignation.nationalParkAndPreserve => (
        l10n.parkDesignationPreserve,
        l10n.parkDesignationPreserveName(name),
      ),
      ParkDesignation.nationalParkOf => (
        l10n.parkDesignationOf,
        l10n.parkDesignationOfName(name),
      ),
      ParkDesignation.nationalAndStateParks => (
        l10n.parkDesignationStateParks,
        l10n.parkDesignationStateParksName(name),
      ),
      ParkDesignation.nationalParkReserve => (
        l10n.parkDesignationReserve,
        l10n.parkDesignationReserveName(name),
      ),
      ParkDesignation.nationalParkAndReserve => (
        l10n.parkDesignationAndReserve,
        l10n.parkDesignationAndReserveName(name),
      ),
    };
    // "National Park of" comes before the name.
    final above = park.designation == ParkDesignation.nationalParkOf;
    final scheme = context.colorScheme;
    final style = context.textTheme.headlineMedium?.copyWith(
      fontFamily: AppTheme.scriptFont,
      fontWeight: FontWeight.w400,
      color: scheme.primary,
      height: 1.2,
    );
    final lap = MediaQuery.textScalerOf(context)
        .scale((style?.fontSize ?? 0) * _lap);
    return Semantics(
      header: true,
      // The official name is English, like the park's name.
      attributedLabel: AttributedString(
        official,
        attributes: [
          LocaleStringAttribute(
            range: TextRange(start: 0, end: official.length),
            locale: ParkNameText.dataLocale,
          ),
        ],
      ),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        // The script comes second either way, so it is painted on top.
        verticalDirection: above
            ? VerticalDirection.up
            : VerticalDirection.down,
        children: [
          DefaultTextStyle.merge(
            style: context.textTheme.displaySmall,
            child: ParkNameText(park),
          ),
          // Moved rather than laid out over the name, by a share of one
          // line: script that wraps must not cover more of the name.
          Transform.translate(
            offset: Offset(0, above ? lap : -lap),
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: context.spacing.lg),
              child: Text(
                lettering,
                style: style?.copyWith(
                  // An edge in the ground's colour keeps the two apart
                  // where they cross.
                  shadows: [
                    for (final offset in const [
                      Offset(2, 0),
                      Offset(-2, 0),
                      Offset(0, 2),
                      Offset(0, -2),
                    ])
                      Shadow(color: scheme.surface, offset: offset),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
