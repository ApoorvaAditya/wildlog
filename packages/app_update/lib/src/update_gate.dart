import 'dart:async';

import 'package:app_update/src/update_checker.dart';
import 'package:app_update/src/update_texts.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:upgrader/upgrader.dart';

/// Shows the update prompt above [child] when the store has a newer version.
///
/// `upgrader` decides *whether* to prompt (store lookup, minimum version,
/// snooze and ignore history); this widget draws the prompt with the app's
/// own `material_ui` widgets and the app's [texts], because `upgrader`'s
/// built-in dialog needs the legacy Material library.
///
/// - An optional update offers Update, Later (snoozed for the policy's
///   period) and Ignore (this version only).
/// - A required update offers only Update and cannot be dismissed.
///
/// Place it where a `Navigator` is available, e.g. in
/// `MaterialApp.router(builder: ...)`, passing the router's navigator key.
class AppUpdateGate extends HookWidget {
  /// Creates the gate.
  const new({
    required this.checker,
    required this.texts,
    required this.child,
    this.navigatorKey,
    super.key,
  });

  /// The started checker (`getIt<UpgraderUpdateChecker>()`).
  final UpgraderUpdateChecker checker;

  /// The localized prompt text.
  final UpdatePromptTexts texts;

  /// The app content.
  final Widget child;

  /// The navigator to show the dialog on, when the gate is above it.
  final GlobalKey<NavigatorState>? navigatorKey;

  @override
  Widget build(BuildContext context) {
    final upgrader = checker.upgrader;
    // Whether the dialog is open: a ref, not state, so changing it never
    // rebuilds the gate.
    final showing = useRef(false);

    useEffect(() {
      Future<void> evaluate() async {
        if (showing.value || !context.mounted) return;
        if (upgrader.state.versionInfo == null) return;
        if (!upgrader.shouldDisplayUpgrade()) return;

        final dialogContext = navigatorKey?.currentContext ?? context;
        showing.value = true;
        final required = upgrader.blocked();
        await showDialog<void>(
          context: dialogContext,
          barrierDismissible: false,
          builder: (context) => _UpdateDialog(
            texts: texts,
            version: upgrader.currentAppStoreVersion ?? '',
            required: required,
            onUpdate: checker.openStore,
            onLater: () async {
              await upgrader.saveLastAlerted();
              if (context.mounted) Navigator.of(context).pop();
            },
            onIgnore: () async {
              await upgrader.saveIgnored();
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        );
        showing.value = false;
      }

      final subscription = upgrader.stateStream.listen(
        (_) => unawaited(evaluate()),
      );
      // The checker is already started, so there may be no further event.
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => unawaited(evaluate()),
      );
      return () => unawaited(subscription.cancel());
    }, [checker, texts, navigatorKey]);

    return child;
  }
}

class _UpdateDialog extends StatelessWidget {
  const new({
    required this.texts,
    required this.version,
    required this.required,
    required this.onUpdate,
    required this.onLater,
    required this.onIgnore,
  });

  final UpdatePromptTexts texts;
  final String version;
  final bool required;
  final Future<void> Function() onUpdate;
  final Future<void> Function() onLater;
  final Future<void> Function() onIgnore;

  @override
  Widget build(BuildContext context) => PopScope(
    // A required update cannot be backed out of.
    canPop: !required,
    child: AlertDialog(
      title: Text(texts.title),
      content: Text(texts.bodyFor(version)),
      actions: [
        if (!required) ...[
          TextButton(onPressed: onIgnore, child: Text(texts.ignoreLabel)),
          TextButton(onPressed: onLater, child: Text(texts.laterLabel)),
        ],
        FilledButton(onPressed: onUpdate, child: Text(texts.updateLabel)),
      ],
    ),
  );
}
