import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_buttons.dart';
import 'package:template/design_system/app_icon.dart';
import 'package:template/features/counter/domain/entities/counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/presentation/bloc/counter_bloc.dart';
import 'package:template/features/counter/presentation/l10n/counter_failure_message.dart';
import 'package:template/features/posts/presentation/routes/posts_route.dart';
import 'package:template/features/settings/presentation/routes/settings_route.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/theme_context.dart';

/// Counter screen UI. Expects a [CounterBloc] above it in the tree.
class CounterView extends StatelessWidget {
  /// Creates the counter view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.l10n.counterAppBarTitle),
      actions: [
        AdaptiveIconButton(
          icon: AppIcons.posts,
          label: context.l10n.postsOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => const PostsRoute().push<void>(context),
        ),
        AdaptiveIconButton(
          icon: AppIcons.settings,
          label: context.l10n.settingsOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => const SettingsRoute().push<void>(context),
        ),
      ],
    ),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.spacing.md),
          child: BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) => switch (state) {
              CounterInitial() || CounterLoading() => const _Loading(),
              CounterLoaded(:final counter) => _Loaded(counter: counter),
              CounterError(:final failure) => _Error(failure: failure),
            },
          ),
        ),
      ),
    ),
  );
}

class _Loading extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => CircularProgressIndicator.adaptive(
    semanticsLabel: context.l10n.loadingSemanticLabel,
  );
}

class _Loaded extends StatelessWidget {
  const new({required this.counter});

  final Counter counter;

  /// Keyboard hint is only useful where a hardware keyboard is expected.
  static bool get _hasKeyboard =>
      kIsWeb ||
      switch (defaultTargetPlatform) {
        TargetPlatform.macOS ||
        TargetPlatform.windows ||
        TargetPlatform.linux => true,
        TargetPlatform.android ||
        TargetPlatform.iOS ||
        TargetPlatform.fuchsia => false,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final bloc = context.read<CounterBloc>();
    final value = counter.value;

    void increment() {
      if (value.canIncrement) bloc.add(const CounterEvent.incrementPressed());
    }

    void decrement() {
      if (value.canDecrement) bloc.add(const CounterEvent.decrementPressed());
    }

    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowUp): increment,
        const SingleActivator(LogicalKeyboardKey.arrowDown): decrement,
        const CharacterActivator('+'): increment,
        const CharacterActivator('-'): decrement,
      },
      child: Focus(
        autofocus: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              container: true,
              liveRegion: true,
              label: l10n.counterValueSemanticLabel(value.value),
              hint: _hasKeyboard ? l10n.counterKeyboardHint : null,
              excludeSemantics: true,
              child: Column(
                children: [
                  Text(
                    l10n.counterValueLabel,
                    style: context.textTheme.titleMedium,
                  ),
                  SizedBox(height: spacing.sm),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      l10n.counterValue(value.value),
                      style: context.textTheme.displayLarge,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: spacing.xl),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AdaptiveIconButton(
                  icon: AppIcons.remove,
                  label: l10n.counterDecrementTooltip,
                  onPressed: value.canDecrement ? decrement : null,
                ),
                SizedBox(width: spacing.lg),
                AdaptiveIconButton(
                  icon: AppIcons.add,
                  label: l10n.counterIncrementTooltip,
                  emphasis: ButtonEmphasis.prominent,
                  onPressed: value.canIncrement ? increment : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Error extends StatelessWidget {
  const new({required this.failure});

  final CounterFailure failure;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.error_outline, color: context.colorScheme.error),
        SizedBox(height: context.spacing.sm),
        Semantics(
          liveRegion: true,
          child: Text(
            failure.message(l10n),
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge,
          ),
        ),
        SizedBox(height: context.spacing.md),
        AdaptiveButton(
          label: l10n.retryButtonLabel,
          onPressed: () =>
              context.read<CounterBloc>().add(const CounterEvent.started()),
        ),
      ],
    );
  }
}
