import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/section_heading.dart';
import 'package:wildlog/design_system/user_text.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/plans/presentation/l10n/plan_failure_message.dart';
import 'package:wildlog/features/plans/presentation/widgets/plan_editor.dart';
import 'package:wildlog/features/plans/presentation/widgets/plan_failure_listener.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_presentation.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's time at [park] as stops on a trail: what is still ahead at the
/// top, then the visits, newest first, and the button for a new one.
class ParkVisitTrail extends StatelessWidget {
  /// Creates the trail of [park].
  const new({required this.park, super.key});

  /// Whose visits these are.
  final Park park;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<VisitsBloc>().state;
    final visits = state.visitsTo(park.id);
    // Only a loaded, empty list means that the user has never been.
    final isNew = switch (state) {
      VisitsLoaded() => visits.isEmpty,
      VisitsInitial() || VisitsLoading() || VisitsError() => false,
    };
    return PlanSaveFailureListener(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeading(l10n.visitsSection),
          // Ink needs something to land on above the backdrop.
          Material(
            type: MaterialType.transparency,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _PlanStop(park: park, isNew: isNew, hasNext: visits.isNotEmpty),
                for (final (index, visit) in visits.indexed)
                  _VisitStop(
                    visit: visit,
                    hasPrevious: index > 0,
                    hasNext: index < visits.length - 1,
                  ),
              ],
            ),
          ),
          if (isNew)
            Padding(
              padding: EdgeInsets.only(top: context.spacing.sm),
              child: Text(
                l10n.visitsEmpty,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          SizedBox(height: context.spacing.md),
          AdaptiveButton(
            label: l10n.visitAddButton,
            onPressed: () =>
                NewVisitRoute(parkId: park.id.value).push<void>(context),
          ),
        ],
      ),
    );
  }
}

/// The stop for what the user still wants to do at [park].
class _PlanStop extends StatelessWidget {
  const new({required this.park, required this.isNew, required this.hasNext});

  final Park park;

  /// Whether the park has not been visited.
  final bool isNew;
  final bool hasNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.watch<ParkPlansBloc>();
    final scheme = context.colorScheme;
    final title = isNew ? l10n.planToSee : l10n.planNextTime;
    final prompt = isNew ? l10n.planToSeePrompt : l10n.planNextTimePrompt;
    final style = context.textTheme.labelMedium?.copyWith(
      color: scheme.secondary,
      fontWeight: FontWeight.w700,
      fontVariations: const [FontVariation('wght', 700)],
      height: _Stop.lineHeight,
    );
    final label = Text(
      title.toUpperCase(),
      // Capitals are for the eye: some readers spell them out.
      semanticsLabel: title,
      style: style,
    );
    final quiet = context.textTheme.bodyLarge?.copyWith(
      color: scheme.onSurfaceVariant,
    );
    Widget stop({required List<Widget> children, VoidCallback? onTap}) => _Stop(
      isAhead: true,
      hasLineAbove: false,
      hasLineBelow: hasNext,
      firstLine: style?.fontSize,
      onTap: onTap,
      hint: l10n.planEditHint,
      children: [label, ...children],
    );

    return switch (bloc.state) {
      ParkPlansInitial() || ParkPlansLoading() => const SizedBox.shrink(),
      ParkPlansError(:final failure) => stop(
        children: [
          Text(failure.message(l10n), style: quiet),
          AdaptiveButton(
            label: l10n.retryButtonLabel,
            emphasis: ButtonEmphasis.standard,
            onPressed: () => bloc.add(const ParkPlansEvent.started()),
          ),
        ],
      ),
      final ParkPlansLoaded loaded => stop(
        onTap: () async {
          final edited = await editPlan(
            context,
            title: title,
            hint: prompt,
            current: loaded.textOf(park.id),
          );
          if (edited case Some(value: final text)) {
            bloc.add(ParkPlansEvent.changed(parkId: park.id, text: text));
          }
        },
        children: [
          switch (loaded.textOf(park.id)) {
            Some(value: final text) => UserText(
              text.value,
              style: context.textTheme.bodyLarge,
            ),
            None() => Text(prompt, style: quiet),
          },
          if (loaded.loadFailure case Some(value: final failure))
            Text(
              failure.message(l10n),
              style: context.textTheme.bodyMedium?.copyWith(
                color: scheme.error,
              ),
            ),
        ],
      ),
    };
  }
}

/// One visit: its days, then only what it has.
class _VisitStop extends StatelessWidget {
  const new({
    required this.visit,
    required this.hasPrevious,
    required this.hasNext,
  });

  final Visit visit;
  final bool hasPrevious;
  final bool hasNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dates = visit.dates;
    final first = dates.first.local;
    final last = dates.last.local;
    final sameYear = first.year == last.year;
    final days = l10n.trailDayCount(dates.dayCount);
    final short = switch (dates.dayCount) {
      1 => l10n.trailDay(first),
      _ when sameYear && first.month == last.month => l10n.trailSameMonth(
        first,
        last,
        first,
        last,
      ),
      _ => l10n.trailRange(first, last),
    };
    final year = DateFormat.y(locale);
    final years = sameYear
        ? year.format(first)
        : l10n.trailYears(year.format(first), year.format(last));

    final quiet = context.colorScheme.onSurfaceVariant;
    final small = context.textTheme.bodyMedium?.copyWith(color: quiet);
    final heading = context.textTheme.titleLarge?.copyWith(
      // The sign lettering of the headings.
      fontFamily: context.textTheme.headlineSmall?.fontFamily,
      fontWeight: FontWeight.w700,
      height: _Stop.lineHeight,
    );

    final companions = visitCompanionsText(l10n, visit);
    final stayedAt = visit.stayedAt.map(
      (place) => l10n.trailStayedAt(place.value),
    );
    final extras = [
      ?companions.toNullable(),
      ?stayedAt.toNullable(),
      if (visit.souvenirs.passportStamp) l10n.visitStampLabel,
      if (visit.souvenirs.magnet) l10n.visitMagnetLabel,
    ].join('  •  ');

    return _Stop(
      isAhead: false,
      hasLineAbove: hasPrevious,
      hasLineBelow: hasNext,
      firstLine: heading?.fontSize,
      hint: l10n.visitOpenHint,
      onTap: () => EditVisitRoute(
        parkId: visit.parkId.value,
        visitId: visit.id.value,
      ).push<void>(context),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.spacing.sm,
          children: [
            Expanded(
              // Heard as whole dates, not as the short ones on screen.
              child: Semantics(
                label: '${visitDatesText(l10n, dates)}, $days',
                excludeSemantics: true,
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: context.spacing.sm,
                  children: [
                    Text(short, style: heading),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        l10n.trailYearAndDays(years, days),
                        style: context.textTheme.labelMedium?.copyWith(
                          color: quiet,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: context.spacing.xs),
              child: Icon(AppIcons.chevron.of(context), size: 18, color: quiet),
            ),
          ],
        ),
        if (visit.activities.isNotEmpty) SizedBox(height: context.spacing.xs),
        for (final activity in visit.activities)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: context.spacing.sm,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Icon(
                  AppIcons.activity.of(context),
                  size: 18,
                  color: quiet,
                ),
              ),
              Expanded(
                child: UserText(
                  activity.name.value,
                  style: context.textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        if (extras.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: context.spacing.xs),
            child: companions.isSome() || stayedAt.isSome()
                ? UserText(extras, style: small)
                : Text(extras, style: small),
          ),
        if (visit.notes case Some(value: final notes))
          Padding(
            padding: EdgeInsets.only(top: context.spacing.xs),
            child: UserText(
              notes.value,
              style: small,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
    );
  }
}

/// A stop of the trail: its marker and the line, beside [children]. With
/// [onTap] the whole of it is one button.
class _Stop extends StatelessWidget {
  const new({
    required this.isAhead,
    required this.hasLineAbove,
    required this.hasLineBelow,
    required this.firstLine,
    required this.onTap,
    required this.hint,
    required this.children,
  });

  /// The line height of the first line of a stop, which its marker is level
  /// with.
  static const double lineHeight = 1.25;

  static const double _rail = 20;

  final bool isAhead;
  final bool hasLineAbove;
  final bool hasLineBelow;

  /// The font size of the first line.
  final double? firstLine;
  final VoidCallback? onTap;

  /// What a tap does, for a screen reader.
  final String hint;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final body = Stack(
      children: [
        PositionedDirectional(
          start: 0,
          top: 0,
          bottom: 0,
          width: _rail,
          child: CustomPaint(
            painter: _RailPainter(
              isAhead: isAhead,
              hasLineAbove: hasLineAbove,
              hasLineBelow: hasLineBelow,
              center:
                  MediaQuery.textScalerOf(context).scale(firstLine ?? 14) *
                  lineHeight /
                  2,
              marker: isAhead ? scheme.secondary : scheme.primary,
              line: scheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.only(
            start: _rail + context.spacing.md,
            bottom: hasLineBelow ? context.spacing.lg : 0,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: kMinInteractiveDimension,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
      ],
    );
    final tap = onTap;
    if (tap == null) return body;
    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: hint,
        child: InkWell(onTap: tap, child: body),
      ),
    );
  }
}

/// The marker of a stop, a dot or, for what is ahead, a ring, and the line to
/// its neighbours. The line from a ring is dashed.
class _RailPainter extends CustomPainter {
  const new({
    required this.isAhead,
    required this.hasLineAbove,
    required this.hasLineBelow,
    required this.center,
    required this.marker,
    required this.line,
  });

  static const double _radius = 7;
  static const double _dash = 5;
  static const double _gap = 4;

  final bool isAhead;
  final bool hasLineAbove;
  final bool hasLineBelow;
  final double center;
  final Color marker;
  final Color line;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final stroke = Paint()
      ..color = line
      ..strokeWidth = 2;
    if (hasLineAbove) {
      canvas.drawLine(Offset(x, 0), Offset(x, center), stroke);
    }
    if (hasLineBelow && isAhead) {
      // Whole dashes only: a clipped one at the end reads as a dot.
      for (
        var y = center + _radius + _gap;
        y + _dash <= size.height;
        y += _dash + _gap
      ) {
        canvas.drawLine(Offset(x, y), Offset(x, y + _dash), stroke);
      }
    } else if (hasLineBelow) {
      canvas.drawLine(Offset(x, center), Offset(x, size.height), stroke);
    }
    final dot = Paint()..color = marker;
    if (isAhead) {
      dot
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5;
    }
    canvas.drawCircle(
      Offset(x, center),
      isAhead ? _radius - 1 : _radius - 2,
      dot,
    );
  }

  @override
  bool shouldRepaint(_RailPainter old) =>
      old.isAhead != isAhead ||
      old.hasLineAbove != hasLineAbove ||
      old.hasLineBelow != hasLineBelow ||
      old.center != center ||
      old.marker != marker ||
      old.line != line;
}
