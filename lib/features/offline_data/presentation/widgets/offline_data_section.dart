import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/design_system/notice.dart';
import 'package:wildlog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wildlog/l10n/l10n.dart';

/// The "Offline data" block of the settings screen: what it is, and a row
/// that clears it. Expects an [OfflineDataBloc] above it. Tells the user how
/// clearing went.
class OfflineDataSection extends StatelessWidget {
  /// Creates the section.
  const new({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<OfflineDataBloc, OfflineDataState>(
        listenWhen: (previous, current) =>
            current is OfflineDataCleared || current is OfflineDataFailed,
        // Only the two outcomes are worth telling the user about.
        listener: (context, state) => showNotice(
          context,
          state is OfflineDataFailed
              ? context.l10n.offlineDataClearFailed
              : context.l10n.offlineDataCleared,
        ),
        builder: (context, state) => GroupedSection(
          header: context.l10n.offlineDataSection,
          footer: context.l10n.offlineDataDescription,
          children: [
            GroupedRow.destructive(
              title: Text(context.l10n.offlineDataClearButton),
              // Disabled, not hidden, while it works.
              onTap: state is OfflineDataClearing
                  ? null
                  : () => context.read<OfflineDataBloc>().add(
                      const OfflineDataEvent.clearPressed(),
                    ),
            ),
          ],
        ),
      );
}
