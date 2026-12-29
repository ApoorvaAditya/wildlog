import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
// fpdart also exports a `State` class; import only what is needed.
import 'package:fpdart/fpdart.dart' show None, Option;
import 'package:material_ui/material_ui.dart';
import 'package:{{package}}/design_system/adaptive_buttons.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_title.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/bloc/{{name.snakeCase()}}_bloc.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/l10n/{{name.snakeCase()}}_failure_message.dart';
import 'package:{{package}}/l10n/l10n.dart';
import 'package:{{package}}/theme/theme_context.dart';

/// {{name.sentenceCase()}} screen UI. Expects a [{{name.pascalCase()}}Bloc] above it.
class {{name.pascalCase()}}View extends StatelessWidget {
  /// Creates the view.
  const {{name.pascalCase()}}View({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.{{name.camelCase()}}Title)),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(context.spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            BlocBuilder<{{name.pascalCase()}}Bloc, {{name.pascalCase()}}State>(
              builder: (context, state) => switch (state) {
                {{name.pascalCase()}}Initial() || {{name.pascalCase()}}Loading() => Center(
                  child: CircularProgressIndicator.adaptive(
                    semanticsLabel: context.l10n.loadingSemanticLabel,
                  ),
                ),
                {{name.pascalCase()}}Empty() => Text(
                  context.l10n.{{name.camelCase()}}Empty,
                  style: context.textTheme.bodyLarge,
                ),
                {{name.pascalCase()}}Loaded(:final value) => Semantics(
                  liveRegion: true,
                  child: Text(
                    value.title.value,
                    style: context.textTheme.headlineSmall,
                  ),
                ),
                {{name.pascalCase()}}Error(:final failure) => _Error(
                  message: failure.message(context.l10n),
                ),
              },
            ),
            SizedBox(height: context.spacing.lg),
            const _TitleForm(),
          ],
        ),
      ),
    ),
  );
}

class _Error extends StatelessWidget {
  const _Error({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Semantics(
        liveRegion: true,
        child: Text(message, style: context.textTheme.bodyLarge),
      ),
      SizedBox(height: context.spacing.sm),
      AdaptiveButton(
        label: context.l10n.retryButtonLabel,
        onPressed: () =>
            context.read<{{name.pascalCase()}}Bloc>().add(const {{name.pascalCase()}}Event.started()),
      ),
    ],
  );
}

/// Saving is only possible with a valid [{{name.pascalCase()}}Title]: the button stays
/// disabled until the input parses. The controller and the parsed value live
/// in hooks, so nothing is disposed by hand.
class _TitleForm extends HookWidget {
  const _TitleForm();

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final title = useState<Option<{{name.pascalCase()}}Title>>(const None());

    void save() => title.value.match(() {}, (value) {
      context.read<{{name.pascalCase()}}Bloc>().add({{name.pascalCase()}}Event.saved(value));
      controller.clear();
      title.value = const None();
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller,
          maxLength: {{name.pascalCase()}}Title.maxLength,
          decoration: InputDecoration(labelText: context.l10n.{{name.camelCase()}}InputLabel),
          onChanged: (text) =>
              title.value = {{name.pascalCase()}}Title.create(text).toOption(),
          onSubmitted: (_) => save(),
        ),
        SizedBox(height: context.spacing.sm),
        AdaptiveButton(
          label: context.l10n.{{name.camelCase()}}SaveButton,
          onPressed: title.value.isSome() ? save : null,
        ),
      ],
    );
  }
}
