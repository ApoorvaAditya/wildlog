import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_segmented_control.dart';
import 'package:template/features/offline_data/presentation/widgets/offline_data_section.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/value_objects/app_language.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';
import 'package:template/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:template/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/theme_context.dart';

/// Theme and language preferences. Uses the app-wide [SettingsBloc] provided
/// above `MaterialApp`.
class SettingsPage extends StatelessWidget {
  /// Creates the settings page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.settingsTitle)),
    body: ConstrainedContent(
      child: BlocConsumer<SettingsBloc, SettingsState>(
        listenWhen: (previous, current) =>
            previous != current && _failureOf(current).isSome(),
        listener: (context, state) {
          final failure = _failureOf(state).toNullable();
          if (failure == null) return;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(failure.message(context.l10n))),
            );
        },
        builder: (context, state) => switch (state) {
          SettingsInitial() => const SizedBox.shrink(),
          SettingsReady(:final settings) => _SettingsList(settings: settings),
        },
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
    return SafeArea(
      child: ListView(
        padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
        children: [
          _SectionHeader(l10n.settingsThemeSection),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.md,
              vertical: context.spacing.sm,
            ),
            child: AdaptiveSegmentedControl<ThemePreference>(
              values: ThemePreference.values,
              selected: settings.theme,
              labelOf: (theme) => theme.label(l10n),
              semanticLabel: l10n.settingsThemeSection,
              onChanged: (theme) => bloc.add(SettingsEvent.themeChanged(theme)),
            ),
          ),
          const Divider(),
          _SectionHeader(l10n.settingsLanguageSection),
          RadioGroup<LocalePreference>(
            groupValue: settings.locale,
            onChanged: (locale) => locale == null
                ? null
                : bloc.add(SettingsEvent.localeChanged(locale)),
            child: Column(
              children: [
                RadioListTile<LocalePreference>(
                  value: const LocalePreference.system(),
                  title: Text(l10n.settingsLanguageSystem),
                ),
                // One option per shipped translation, named in itself.
                for (final language in AppLanguage.values)
                  RadioListTile<LocalePreference>(
                    value: LocalePreference.language(language),
                    title: _LanguageName(language.locale),
                  ),
              ],
            ),
          ),
          const Divider(),
          _SectionHeader(l10n.offlineDataSection),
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

class _SectionHeader extends StatelessWidget {
  const new(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.fromSTEB(
      context.spacing.md,
      context.spacing.md,
      context.spacing.md,
      context.spacing.xs,
    ),
    child: Semantics(
      header: true,
      child: Text(
        title,
        style: context.textTheme.titleSmall?.copyWith(
          color: context.colorScheme.primary,
        ),
      ),
    ),
  );
}
