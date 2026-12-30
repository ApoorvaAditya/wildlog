import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_dates.dart';
import 'package:wildlog/l10n/gen/app_localizations.dart';

/// The days of a visit: one date, or the first and last.
String visitDatesText(AppLocalizations l10n, VisitDates dates) =>
    dates.dayCount == 1
    ? l10n.visitDate(dates.first.local)
    : l10n.visitDates(dates.first.local, dates.last.local);

/// Who went along, for a visit's row; `None` when nobody did.
Option<String> visitCompanionsText(AppLocalizations l10n, Visit visit) =>
    visit.companions.isEmpty
    ? const None()
    : Some(
        l10n.visitWithNames(visit.companions.map((c) => c.value).join(', ')),
      );
