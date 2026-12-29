import 'package:app_core/app_core.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/design_system/adaptive_buttons.dart';
import 'package:template/features/posts/domain/entities/post.dart';
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:template/features/posts/presentation/l10n/posts_failure_message.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/theme_context.dart';

/// Posts screen UI. Expects a [PostsBloc] above it.
class PostsView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.postsTitle)),
    body: SafeArea(
      child: ConstrainedContent(
        child: BlocBuilder<PostsBloc, PostsState>(
          builder: (context, state) => switch (state) {
            PostsInitial() || PostsLoading() => Center(
              child: CircularProgressIndicator.adaptive(
                semanticsLabel: context.l10n.loadingSemanticLabel,
              ),
            ),
            PostsEmpty() => _Message(text: context.l10n.postsEmpty),
            PostsLoaded(:final posts) => _PostList(posts: posts),
            PostsOffline(:final posts, :final savedAt) => _PostList(
              posts: posts,
              offlineSince: savedAt,
            ),
            PostsError(:final failure) => _Message(
              text: failure.message(context.l10n),
              retry: () =>
                  context.read<PostsBloc>().add(const PostsEvent.started()),
            ),
          },
        ),
      ),
    ),
  );
}

class _PostList extends StatelessWidget {
  const new({required this.posts, this.offlineSince});

  final NonEmptyList<Post> posts;

  /// When the shown copy was saved, if it is not live data.
  final DateTime? offlineSince;

  @override
  Widget build(BuildContext context) {
    final since = offlineSince;
    return Column(
      children: [
        if (since != null) _OfflineBanner(since: since),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(context.spacing.md),
            itemCount: posts.length,
            separatorBuilder: (_, _) => SizedBox(height: context.spacing.sm),
            itemBuilder: (context, index) => Card(
              child: ListTile(title: Text(posts.items[index].title.value)),
            ),
          ),
        ),
      ],
    );
  }
}

/// Tells the user the list is a saved copy and offers another try.
class _OfflineBanner extends StatelessWidget {
  const new({required this.since});

  final DateTime since;

  @override
  Widget build(BuildContext context) => Material(
    color: context.colorScheme.secondaryContainer,
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.spacing.md,
        vertical: context.spacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(
                context.l10n.postsOfflineNotice(since),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.onSecondaryContainer,
                ),
              ),
            ),
          ),
          AdaptiveButton(
            label: context.l10n.retryButtonLabel,
            onPressed: () =>
                context.read<PostsBloc>().add(const PostsEvent.started()),
          ),
        ],
      ),
    ),
  );
}

class _Message extends StatelessWidget {
  const new({required this.text, this.retry});

  final String text;
  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            liveRegion: true,
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge,
            ),
          ),
          if (retry != null) ...[
            SizedBox(height: context.spacing.md),
            AdaptiveButton(
              label: context.l10n.retryButtonLabel,
              onPressed: retry,
            ),
          ],
        ],
      ),
    ),
  );
}
