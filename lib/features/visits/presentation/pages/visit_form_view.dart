import 'package:app_core/app_core.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_confirmation.dart';
import 'package:wildlog/design_system/adaptive_date_picker.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/user_text.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/l10n/park_presentation.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/visits/domain/entities/activity.dart';
import 'package:wildlog/features/visits/domain/entities/photo_ref.dart';
import 'package:wildlog/features/visits/domain/entities/souvenirs.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/entities/visit_draft.dart';
import 'package:wildlog/features/visits/domain/value_objects/activity_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/all_trails_url.dart';
import 'package:wildlog/features/visits/domain/value_objects/google_photos_album_url.dart';
import 'package:wildlog/features/visits/domain/value_objects/person_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/place_name.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_dates.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_rating.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/features/visits/presentation/widgets/peak_rating.dart';
import 'package:wildlog/features/visits/presentation/widgets/permit_divider.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The visit form, laid out like a trail permit: park and days above the
/// tear, everything else below it. [parkId] and [visitId] come from the
/// location, so they are checked against the loaded parks and visits.
class VisitFormView extends StatelessWidget {
  /// Creates the form for a visit to [parkId]; a new visit unless [visitId]
  /// is given. [today] is the first and last day of a new visit, and
  /// [newId] gives ids to new activities.
  const new({
    required this.parkId,
    required this.today,
    required this.newId,
    this.visitId,
    super.key,
  });

  /// The park's id as it appears in the location.
  final String parkId;

  /// The visit's id as it appears in the location, when editing one.
  final String? visitId;

  /// Today, for a new visit's days.
  final CalendarDate today;

  /// A new id for each activity added.
  final UniqueId Function() newId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parks = context.watch<ParksBloc>().state;
    final visits = context.watch<VisitsBloc>().state;
    final title = visitId == null ? l10n.visitNewTitle : l10n.visitEditTitle;
    final body = switch ((parks, visits)) {
      (ParksError(:final failure), _) => _Message(failure.message(l10n)),
      (_, VisitsError(:final failure)) => _Message(failure.message(l10n)),
      (ParksInitial() || ParksLoading(), _) ||
      (_, VisitsInitial() || VisitsLoading()) => const ParksLoadingView(),
      (ParksLoaded(:final overview), VisitsLoaded(visits: final stored)) =>
        _resolve(
          ParkId.create(parkId).toOption().flatMap(overview.catalog.byId),
          stored,
          l10n,
        ),
    };
    return ContourBackdrop(
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: SafeArea(child: body),
      ),
    );
  }

  Widget _resolve(
    Option<Park> park,
    List<Visit> stored,
    AppLocalizations l10n,
  ) => switch (park) {
    None() => _Message(l10n.parkNotFound),
    Some(value: final park) => switch (_existing(stored)) {
      Some(value: Some(value: final visit)) when visit.parkId == park.id =>
        _VisitForm(park: park, visit: Some(visit), today: today, newId: newId),
      Some(value: None()) => _VisitForm(
        park: park,
        visit: const None(),
        today: today,
        newId: newId,
      ),
      Some(value: Some()) || None() => _Message(l10n.visitNotFound),
    },
  };

  /// `Some(None())` for a new visit, `Some(Some(visit))` for a stored one and
  /// `None` when [visitId] names no stored visit.
  Option<Option<Visit>> _existing(List<Visit> visits) => switch (visitId) {
    null => const Some(None()),
    final String id => Option.fromNullable(
      visits.where((v) => v.id.value == id).firstOrNull,
    ).map(Some.new),
  };
}

class _Message extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: EdgeInsets.all(context.spacing.md),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyLarge,
      ),
    ),
  );
}

/// Parses an optional text field: empty is `Right(None)`, valid is
/// `Right(Some)`, invalid is `Left`.
Either<Unit, Option<T>> _optionalText<T>(
  String text,
  Either<Object, T> Function(String) create,
) => text.trim().isEmpty
    ? right(const None())
    : create(text).bimap((_) => unit, Some.new);

class _VisitForm extends HookWidget {
  const new({
    required this.park,
    required this.visit,
    required this.today,
    required this.newId,
  });

  final Park park;
  final Option<Visit> visit;
  final CalendarDate today;
  final UniqueId Function() newId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final start = visit.toNullable();
    final first = useState(start?.dates.first ?? today);
    final last = useState(start?.dates.last ?? today);
    final rating = useState<Option<VisitRating>>(start?.rating ?? const None());
    final companions = useState<List<PersonName>>(start?.companions ?? []);
    final activities = useState<List<Activity>>(start?.activities ?? []);
    final stamp = useState(start?.souvenirs.passportStamp ?? false);
    final magnet = useState(start?.souvenirs.magnet ?? false);
    final notes = useTextEditingController(
      text: start?.notes.map((n) => n.value).toNullable() ?? '',
    );
    final stayedAt = useTextEditingController(
      text: start?.stayedAt.map((s) => s.value).toNullable() ?? '',
    );
    final album = useTextEditingController(
      text: start == null
          ? ''
          : [
                  for (final photo in start.photos)
                    if (photo case GooglePhotosAlbumRef(:final url)) '$url',
                ].firstOrNull ??
                '',
    );
    final companionInput = useTextEditingController();
    final activityName = useTextEditingController();
    final activityLink = useTextEditingController();
    // Rebuild when any text changes, so errors and Save follow the input.
    useListenable(
      Listenable.merge([
        notes,
        stayedAt,
        album,
        companionInput,
        activityName,
        activityLink,
      ]),
    );

    final dates = VisitDates.create(first: first.value, last: last.value);
    final parsedNotes = _optionalText(notes.text, VisitNotes.create);
    final parsedStay = _optionalText(stayedAt.text, PlaceName.create);
    final parsedAlbum = _optionalText(album.text, GooglePhotosAlbumUrl.create);
    final newCompanion = PersonName.create(companionInput.text).toOption();
    final newActivityName = ActivityName.create(activityName.text).toOption();
    final newActivityLink = _optionalText(
      activityLink.text,
      AllTrailsUrl.create,
    );

    // Photos from the phone are kept; the album link is replaced.
    final devicePhotos = [
      for (final photo in start?.photos ?? const <PhotoRef>[])
        if (photo case DevicePhotoRef()) photo,
    ];

    final draft = Option.Do(
      ($) => VisitDraft(
        id: visit.map((v) => v.id),
        parkId: park.id,
        dates: $(dates.toOption()),
        notes: $(parsedNotes.toOption()),
        rating: rating.value,
        companions: companions.value,
        activities: activities.value,
        photos: [
          ...devicePhotos,
          ...$(parsedAlbum.toOption()).match(
            () => const <PhotoRef>[],
            (url) => [PhotoRef.googlePhotosAlbum(url)],
          ),
        ],
        stayedAt: $(parsedStay.toOption()),
        souvenirs: Souvenirs(passportStamp: stamp.value, magnet: magnet.value),
      ),
    );

    final bloc = context.read<VisitsBloc>();
    void save() => draft.match(() {}, (value) {
      bloc.add(VisitsEvent.saved(value));
      context.pop();
    });

    Future<void> delete(Visit existing) async {
      final confirmed = await confirmDestructiveAction(
        context,
        title: l10n.visitDeleteTitle,
        message: l10n.visitDeleteMessage,
        confirmLabel: l10n.visitDeleteButton,
        cancelLabel: l10n.visitCancelButton,
      );
      if (!confirmed || !context.mounted) return;
      bloc.add(VisitsEvent.deleted(existing.id));
      context.pop();
    }

    Future<void> pick({required bool arrive}) async {
      final picked = await pickDate(
        context,
        title: arrive ? l10n.visitArriveLabel : l10n.visitLeaveLabel,
        initial: arrive ? first.value : last.value,
        first: CalendarDate.of(DateTime.utc(1872)),
        last: CalendarDate.of(DateTime.utc(today.local.year + 1, 12, 31)),
      );
      if (picked == null) return;
      if (arrive) {
        first.value = picked;
        // Arriving after the old leave day moves it along.
        if (last.value.isBefore(picked)) last.value = picked;
      } else {
        last.value = picked;
      }
    }

    // Read the fields when called: a keyboard's Done can come before the
    // rebuild that follows the last letter.
    void addCompanion() =>
        PersonName.create(companionInput.text).toOption().match(() {}, (name) {
          companions.value = [...companions.value, name];
          companionInput.clear();
        });

    void addActivity() =>
        ActivityName.create(activityName.text).toOption().match(() {}, (name) {
          final link = _optionalText(
            activityLink.text,
            AllTrailsUrl.create,
          ).getOrElse((_) => const None());
          activities.value = [
            ...activities.value,
            Activity(
              id: newId(),
              name: name,
              date: const None(),
              notes: const None(),
              allTrails: link,
              stats: const None(),
            ),
          ];
          activityName.clear();
          activityLink.clear();
        });

    String? errorOf(Either<Unit, Object?> parsed, String message) =>
        parsed.isLeft() ? message : null;

    final spacing = context.spacing;
    return ConstrainedContent(
      child: ListView(
        padding: EdgeInsets.all(spacing.md),
        children: [
          Card(
            margin: EdgeInsets.zero,
            color: context.colorScheme.surfaceContainerHigh,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: EdgeInsets.all(spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DefaultTextStyle.merge(
                    style: context.textTheme.headlineMedium,
                    child: ParkNameText(park),
                  ),
                  SizedBox(height: spacing.sm),
                  Wrap(
                    spacing: spacing.md,
                    runSpacing: spacing.sm,
                    children: [
                      _DateField(
                        label: l10n.visitArriveLabel,
                        date: first.value,
                        onPressed: () => pick(arrive: true),
                      ),
                      _DateField(
                        label: l10n.visitLeaveLabel,
                        date: last.value,
                        onPressed: () => pick(arrive: false),
                      ),
                    ],
                  ),
                  if (dates.isLeft())
                    Padding(
                      padding: EdgeInsets.only(top: spacing.xs),
                      child: Semantics(
                        liveRegion: true,
                        child: Text(
                          l10n.visitDatesInvalid,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.colorScheme.error,
                          ),
                        ),
                      ),
                    ),
                  const PermitDivider(),
                  _Label(l10n.visitWithLabel),
                  Wrap(
                    spacing: spacing.xs,
                    runSpacing: spacing.xs,
                    children: [
                      for (final (index, name) in companions.value.indexed)
                        InputChip(
                          label: UserText(name.value),
                          deleteButtonTooltipMessage: l10n.visitRemoveTooltip(
                            name.value,
                          ),
                          onDeleted: () =>
                              companions.value = [...companions.value]
                                ..removeAt(index),
                        ),
                    ],
                  ),
                  TextField(
                    controller: companionInput,
                    maxLength: PersonName.maxLength,
                    decoration: InputDecoration(
                      hintText: l10n.visitCompanionHint,
                      counterText: '',
                    ),
                    onSubmitted: (_) => addCompanion(),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Padding(
                      padding: EdgeInsets.only(top: spacing.xs),
                      child: AdaptiveButton(
                        label: l10n.visitAddCompanion,
                        emphasis: ButtonEmphasis.standard,
                        onPressed: newCompanion.isSome() ? addCompanion : null,
                      ),
                    ),
                  ),
                  SizedBox(height: spacing.md),
                  TextField(
                    controller: stayedAt,
                    decoration: InputDecoration(
                      labelText: l10n.visitStayedAtLabel,
                      errorText: errorOf(parsedStay, l10n.visitTextInvalid),
                    ),
                  ),
                  SizedBox(height: spacing.md),
                  _Label(l10n.visitActivitiesLabel),
                  for (final (index, activity) in activities.value.indexed)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: UserText(activity.name.value),
                      subtitle: activity.allTrails
                          .map<Widget>((url) => UserText('$url'))
                          .toNullable(),
                      trailing: AdaptiveIconButton(
                        icon: AppIcons.remove,
                        label: l10n.visitRemoveTooltip(activity.name.value),
                        emphasis: ButtonEmphasis.subtle,
                        onPressed: () =>
                            activities.value = [...activities.value]
                              ..removeAt(index),
                      ),
                    ),
                  TextField(
                    controller: activityName,
                    maxLength: ActivityName.maxLength,
                    decoration: InputDecoration(
                      hintText: l10n.visitActivityHint,
                      counterText: '',
                    ),
                  ),
                  TextField(
                    controller: activityLink,
                    keyboardType: TextInputType.url,
                    decoration: InputDecoration(
                      hintText: l10n.visitActivityLinkHint,
                      errorText: errorOf(
                        newActivityLink,
                        l10n.visitActivityLinkInvalid,
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Padding(
                      padding: EdgeInsets.only(top: spacing.xs),
                      child: AdaptiveButton(
                        label: l10n.visitAddActivity,
                        emphasis: ButtonEmphasis.standard,
                        onPressed:
                            newActivityName.isSome() &&
                                newActivityLink.isRight()
                            ? addActivity
                            : null,
                      ),
                    ),
                  ),
                  SizedBox(height: spacing.md),
                  _Label(l10n.visitRatingLabel),
                  PeakRating(
                    rating: rating.value,
                    onChanged: (value) => rating.value = value,
                  ),
                  SizedBox(height: spacing.md),
                  TextField(
                    controller: notes,
                    minLines: 3,
                    maxLines: 8,
                    decoration: InputDecoration(
                      labelText: l10n.visitNotesLabel,
                      alignLabelWithHint: true,
                      errorText: errorOf(parsedNotes, l10n.visitTextInvalid),
                    ),
                  ),
                  SizedBox(height: spacing.md),
                  TextField(
                    controller: album,
                    keyboardType: TextInputType.url,
                    decoration: InputDecoration(
                      labelText: l10n.visitAlbumLabel,
                      errorText: errorOf(parsedAlbum, l10n.visitAlbumInvalid),
                    ),
                  ),
                  SizedBox(height: spacing.md),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.visitStampLabel),
                    value: stamp.value,
                    onChanged: (value) => stamp.value = value,
                  ),
                  SwitchListTile.adaptive(
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.visitMagnetLabel),
                    value: magnet.value,
                    onChanged: (value) => magnet.value = value,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: spacing.md),
          AdaptiveButton(
            label: l10n.visitSaveButton,
            onPressed: draft.isSome() ? save : null,
          ),
          if (start case final Visit existing) ...[
            SizedBox(height: spacing.sm),
            AdaptiveButton(
              label: l10n.visitDeleteButton,
              emphasis: ButtonEmphasis.destructive,
              onPressed: () => delete(existing),
            ),
          ],
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: context.spacing.xs),
    child: Text(
      text,
      style: context.textTheme.labelLarge?.copyWith(
        color: context.colorScheme.onSurfaceVariant,
      ),
    ),
  );
}

class _DateField extends StatelessWidget {
  const new({required this.label, required this.date, required this.onPressed});

  final String label;
  final CalendarDate date;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Label(label),
      AdaptiveButton(
        label: context.l10n.visitDate(date.local),
        emphasis: ButtonEmphasis.standard,
        onPressed: onPressed,
      ),
    ],
  );
}
