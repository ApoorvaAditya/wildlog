import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/design_system/notice.dart';
import 'package:wildlog/features/offline_data/presentation/widgets/offline_data_section.dart';
import 'package:wildlog/features/settings/domain/entities/app_settings.dart';
import 'package:wildlog/features/settings/domain/failures/settings_failure.dart';
import 'package:wildlog/features/settings/domain/value_objects/app_language.dart';
import 'package:wildlog/features/settings/domain/value_objects/locale_preference.dart';
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wildlog/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Theme and language preferences. Uses the app-wide [SettingsBloc] provided
/// above `MaterialApp`.
class SettingsPage extends StatelessWidget {
  /// Creates the settings page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => ContourBackdrop(
    child: Scaffold(
      appBar: AppBar(title: Text(context.l10n.settingsTitle)),
      body: ConstrainedContent(
        child: BlocConsumer<SettingsBloc, SettingsState>(
          listenWhen: (previous, current) =>
              previous != current && _failureOf(current).isSome(),
          listener: (context, state) {
            final failure = _failureOf(state).toNullable();
            if (failure == null) return;
            showNotice(context, failure.message(context.l10n));
          },
          builder: (context, state) => switch (state) {
            SettingsInitial() => const SizedBox.shrink(),
            SettingsReady(:final settings) => _SettingsList(settings: settings),
          },
        ),
      ),
    ),
  );
}

/// The failure of the last operation, if the state carries one.
Option<SettingsFailure> _failureOf(SettingsState state) => switch (state) {
  SettingsReady(:final failure) => failure,
  SettingsInitial() => const None(),
};

class _SettingsList extends StatelessWidget {
  const new({required this.settings});

  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<SettingsBloc>();
    GroupedRow choice(LocalePreference locale, Widget title) =>
        GroupedRow.choice(
          title: title,
          isChosen: settings.locale == locale,
          onTap: () => bloc.add(SettingsEvent.localeChanged(locale)),
        );
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.all(context.spacing.md),
        children: [
          GroupedSection(
            header: l10n.settingsLanguageSection,
            children: [
              choice(
                const LocalePreference.system(),
                Text(l10n.settingsLanguageSystem),
              ),
              // One option per shipped translation, named in itself.
              for (final language in AppLanguage.values)
                choice(
                  LocalePreference.language(language),
                  _LanguageName(language.locale),
                ),
            ],
          ),
          const OfflineDataSection(),
        ],
      ),
    );
  }
}

/// A language's name written in that language, tagged with its locale so
/// screen readers pronounce it correctly.
class _LanguageName extends StatelessWidget {
  const new(this.locale);

  final Locale locale;

  @override
  Widget build(BuildContext context) =>
      Text(lookupAppLocalizations(locale).languageName, locale: locale);
}
