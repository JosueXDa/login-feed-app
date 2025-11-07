class Post {
  final String id;
  final String username;
  final String userAvatar;
  final String content;
  final String? imageUrl;
  final DateTime timestamp;
  final int likes;
  final int comments;
  final bool isLiked;

  const Post({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.content,
    this.imageUrl,
    required this.timestamp,
    required this.likes,
    required this.comments,
    this.isLiked = false,
  });

  Post copyWith({
    String? id,
    String? username,
    String? userAvatar,
    String? content,
    String? imageUrl,
    DateTime? timestamp,
    int? likes,
    int? comments,
    bool? isLiked,
  }) {
    return Post(
      id: id ?? this.id,
      username: username ?? this.username,
      userAvatar: userAvatar ?? this.userAvatar,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      timestamp: timestamp ?? this.timestamp,
      likes: likes ?? this.likes,
      comments: comments ?? this.comments,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}