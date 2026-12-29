import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/di/injection.dart';
import 'package:template/features/counter/presentation/bloc/counter_bloc.dart';
import 'package:template/features/counter/presentation/pages/counter_view.dart';

/// Route entry for the counter feature: creates the [CounterBloc] and shows
/// [CounterView].
///
/// Kept separate from [CounterView] so the view can be tested with a mock
/// bloc and no DI container.
class CounterPage extends StatelessWidget {
  /// Creates the counter page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<CounterBloc>()..add(const CounterEvent.started()),
    child: const CounterView(),
  );
}
