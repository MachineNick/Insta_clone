import 'package:flutter/material.dart';

class AppConfig {
  // Navigation Icon Sizes & Weight
  static const double navigationIconSize = 26.0;
  static const double iconStrokeWidth = 1.5; // Control icon weight/thickness
  static const double profileAvatarRadius = 13.0;
  static const double profileAvatarSelectedRadius = 11.0;

  // Colors
  static const Color selectedIconColor = Colors.black;
  static final Color unselectedIconColor = Colors.grey[600]!;
  static const Color backgroundColor = Colors.white;

  // Post Configuration
  static const double postImageHeight = 400.0;
  static const int postsPerPage = 10;
  static const Duration loadingDelay = Duration.zero; // Change to add delay

  // Image Optimization
  static const int imageMemCacheWidth = 400;
  static const int imageMemCacheHeight = 400;
  static const int avatarMemCacheSize = 100;

  // Animation Durations
  static const Duration heartAnimationDuration = Duration(milliseconds: 600);
  static const Duration zoomAnimationDuration = Duration(milliseconds: 300);
  static const Duration fadeInDuration = Duration.zero;

  // Zoom Configuration
  static const double minZoomScale = 1.0;
  static const double maxZoomScale = 5.0;

  // Asset Paths
  static const String shareIconPath = 'assets/share2.png';
  static const String reelsIconPath = 'assets/ss-removebg-preview.png';
  static const String messagesIconPath = 'assets/send.png';

  // Icon Sizes in Posts
  static const double postActionIconSize = 27.0;
  static const double shareIconSize = 24.0;

  // Spacing
  static const double postHorizontalPadding = 12.0;
  static const double postVerticalPadding = 4.0;
  static const double actionButtonSpacing = 16.0;

  // Typography
  static const double usernameTextSize = 13.0;
  static const double captionTextSize = 13.0;
  static const double likesTextSize = 13.0;
  static const double timeAgoTextSize = 11.0;

  // Stories Configuration
  static const double storyAvatarRadius = 32.0;
  static const double storyBorderWidth = 2.0;

  // Shimmer Configuration
  static const bool enableShimmer = true;
  static const Duration shimmerDuration = Duration(milliseconds: 1500);

  // Icon Weight Customization
  // Change these values to adjust icon thickness:
  // 1.0 = very thin, 1.5 = normal, 2.0 = thick, 3.0 = very thick
  static const double homeIconWeight = 1.1;
  static const double searchIconWeight = 1.1;
  static const double heartIconWeight = 1.1;
  static const double reelsIconOpacity = 1.1; // For custom PNG icons
}
