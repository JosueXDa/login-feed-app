import 'package:flutter/material.dart';
import '../atoms/post_card.dart';
import '../models/post.dart';

class PostList extends StatelessWidget {
  final List<Post> posts;
  final Function(Post)? onLikePressed;
  final Function(Post)? onCommentPressed;

  const PostList({
    Key? key,
    required this.posts,
    this.onLikePressed,
    this.onCommentPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (posts.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.feed_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No posts yet',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Be the first to share something!',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8.0, bottom: 16.0),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          post: post,
          onLikePressed: onLikePressed != null ? () => onLikePressed!(post) : null,
          onCommentPressed: onCommentPressed != null ? () => onCommentPressed!(post) : null,
        );
      },
    );
  }
}