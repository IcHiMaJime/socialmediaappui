class Post {
  final String username;
  final String profileImage;
  final String timeAgo;
  final String postText;
  final String? postImage; // Nullable if it's a text-only post

  Post({
    required this.username,
    required this.profileImage,
    required this.timeAgo,
    required this.postText,
    this.postImage,
  });
}