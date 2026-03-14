class PostModel {
  final String id;
  final String username;
  final String userAvatar;
  final List<String> imageUrls;
  final String caption;
  final int likes;
  final String timeAgo;
  bool isLiked;
  bool isSaved;

  PostModel({
    required this.id,
    required this.username,
    required this.userAvatar,
    required this.imageUrls,
    required this.caption,
    required this.likes,
    required this.timeAgo,
    this.isLiked = false,
    this.isSaved = false,
  });
}

class StoryModel {
  final String username;
  final String avatarUrl;
  final bool hasStory;

  StoryModel({
    required this.username,
    required this.avatarUrl,
    this.hasStory = true,
  });
}
