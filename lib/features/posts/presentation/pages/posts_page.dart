import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/di/injection.dart';
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:template/features/posts/presentation/pages/posts_view.dart';

/// Route entry: creates the [PostsBloc] and shows [PostsView].
class PostsPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<PostsBloc>()..add(const PostsEvent.started()),
    child: const PostsView(),
  );
}
