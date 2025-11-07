import 'package:flutter/material.dart';
import '../molecules/post_list.dart';
import '../models/post.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  late List<Post> _posts;

  @override
  void initState() {
    super.initState();
    _loadMockPosts();
  }

  void _loadMockPosts() {
    _posts = [
      Post(
        id: '1',
        username: 'Alice Johnson',
        userAvatar: 'AJ',
        content: 'Just finished an amazing hike in the mountains! The view was breathtaking. Nature never ceases to amaze me. 🏔️✨',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
        likes: 24,
        comments: 5,
        isLiked: true,
      ),
      Post(
        id: '2',
        username: 'Bob Smith',
        userAvatar: 'BS',
        content: 'Working on some exciting new Flutter features. The development experience keeps getting better! 🚀',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        likes: 18,
        comments: 8,
      ),
      Post(
        id: '3',
        username: 'Carol Davis',
        userAvatar: 'CD',
        content: 'Coffee and code - the perfect combination for a productive morning. What\'s your favorite coding beverage? ☕💻',
        timestamp: DateTime.now().subtract(const Duration(hours: 4)),
        likes: 31,
        comments: 12,
        isLiked: true,
      ),
      Post(
        id: '4',
        username: 'David Wilson',
        userAvatar: 'DW',
        content: 'Just launched my new app! It\'s been a journey of learning and growth. Grateful for the amazing developer community. 📱❤️',
        timestamp: DateTime.now().subtract(const Duration(hours: 6)),
        likes: 67,
        comments: 23,
      ),
      Post(
        id: '5',
        username: 'Emma Brown',
        userAvatar: 'EB',
        content: 'Beautiful sunset tonight. Sometimes you just need to pause and appreciate the simple moments in life. 🌅',
        timestamp: DateTime.now().subtract(const Duration(hours: 8)),
        likes: 42,
        comments: 7,
        isLiked: true,
      ),
      Post(
        id: '6',
        username: 'Frank Miller',
        userAvatar: 'FM',
        content: 'Excited to share that I\'ve started learning Dart and Flutter. The documentation is fantastic and the community is so welcoming!',
        timestamp: DateTime.now().subtract(const Duration(hours: 12)),
        likes: 15,
        comments: 9,
      ),
      Post(
        id: '7',
        username: 'Grace Lee',
        userAvatar: 'GL',
        content: 'Team meeting went great today! Love collaborating with such talented people. Together we can build amazing things. 👥💪',
        timestamp: DateTime.now().subtract(const Duration(hours: 18)),
        likes: 28,
        comments: 6,
      ),
      Post(
        id: '8',
        username: 'Henry Taylor',
        userAvatar: 'HT',
        content: 'Weekend project: Built a weather app with beautiful animations. Flutter makes creating smooth UIs so enjoyable! 🌤️',
        timestamp: DateTime.now().subtract(const Duration(hours: 24)),
        likes: 53,
        comments: 19,
      ),
    ];
  }

  void _handleLikePressed(Post post) {
    setState(() {
      final index = _posts.indexWhere((p) => p.id == post.id);
      if (index != -1) {
        final updatedPost = _posts[index].copyWith(
          isLiked: !post.isLiked,
          likes: post.isLiked ? post.likes - 1 : post.likes + 1,
        );
        _posts[index] = updatedPost;
      }
    });
  }

  void _handleCommentPressed(Post post) {
    // For now, just show a snackbar. In a real app, this would open a comments screen
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Comments for "${post.username}\'s post"'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Social Feed',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // In a real app, this would open a create post screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Create post feature coming soon!')),
              );
            },
            icon: Icon(
              Icons.add,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
          IconButton(
            onPressed: () {
              // Show logout confirmation dialog
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text(
                      'Logout',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    content: Text(
                      'Are you sure you want to logout?',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // Close dialog
                          Navigator.of(context).pushReplacementNamed('/login'); // Go to login
                        },
                        child: Text(
                          'Logout',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(
              Icons.logout,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // Simulate loading new posts
          await Future.delayed(const Duration(seconds: 1));
          setState(() {
            _loadMockPosts();
          });
        },
        color: Theme.of(context).colorScheme.primary,
        child: PostList(
          posts: _posts,
          onLikePressed: _handleLikePressed,
          onCommentPressed: _handleCommentPressed,
        ),
      ),
    );
  }
}