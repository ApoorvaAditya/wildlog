import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_buttons.dart';
import 'package:template/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/theme_context.dart';

/// The "Offline data" block of the settings screen: what it is, and a button
/// that clears it. Expects an [OfflineDataBloc] above it. Tells the user how
/// clearing went with a snack bar.
class OfflineDataSection extends StatelessWidget {
  /// Creates the section.
  const new({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<OfflineDataBloc, OfflineDataState>(
        listenWhen: (previous, current) =>
            current is OfflineDataCleared || current is OfflineDataFailed,
        // Only the two outcomes are worth telling the user about.
        listener: (context, state) {
          final l10n = context.l10n;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  state is OfflineDataFailed
                      ? l10n.offlineDataClearFailed
                      : l10n.offlineDataCleared,
                ),
              ),
            );
        },
        builder: (context, state) => Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.spacing.md,
            vertical: context.spacing.sm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.offlineDataDescription,
                style: context.textTheme.bodyMedium,
              ),
              SizedBox(height: context.spacing.sm),
              AdaptiveButton(
                label: context.l10n.offlineDataClearButton,
                emphasis: ButtonEmphasis.standard,
                // Disabled, not hidden, while it works.
                onPressed: state is OfflineDataClearing
                    ? null
                    : () => context.read<OfflineDataBloc>().add(
                        const OfflineDataEvent.clearPressed(),
                      ),
              ),
            ],
          ),
        ),
      );
}
