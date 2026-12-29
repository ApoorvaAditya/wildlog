import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:{{package}}/di/injection.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/bloc/{{name.snakeCase()}}_bloc.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/pages/{{name.snakeCase()}}_view.dart';

/// Route entry: creates the [{{name.pascalCase()}}Bloc] and shows [{{name.pascalCase()}}View].
class {{name.pascalCase()}}Page extends StatelessWidget {
  /// Creates the page.
  const {{name.pascalCase()}}Page({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<{{name.pascalCase()}}Bloc>()..add(const {{name.pascalCase()}}Event.started()),
    child: const {{name.pascalCase()}}View(),
  );
}
