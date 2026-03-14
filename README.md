# Instagram Feed Clone - Flutter

A pixel-perfect Instagram home feed clone built with Flutter, featuring advanced interactions and clean architecture.

## 🎯 Features Implemented

### UI Components
- **Top Bar**: Instagram logo, notifications, and messages icons
- **Stories Tray**: Horizontal scrollable stories with gradient borders
- **Post Feed**: Infinite scrolling feed with shimmer loading states

### Advanced Interactions
- **Carousel Posts**: Smooth horizontal scrolling with synchronized dot indicators and image counter
- **Pinch-to-Zoom**: Direct pinch-to-zoom on images (1x-5x), pan while zoomed, auto-reset on release - exactly like Instagram
- **Double-Tap Like**: Double-tap images to like with animated heart overlay
- **Stateful Actions**: Like (heart) and Save (bookmark) toggle with state persistence
- **Snackbar Feedback**: Unimplemented actions (Comments, Share, More) show temporary snackbars

### Technical Implementation
- **Clean Architecture**: Separated into models/, services/, providers/, widgets/, and screens/
- **State Management**: Provider pattern for reactive state updates
- **Mock Data Layer**: PostRepository with 1.5s simulated latency
- **Shimmer Loading**: Professional loading skeleton instead of spinners
- **Infinite Scroll**: Lazy loading triggers 2 posts before bottom, fetches 10 posts per page
- **Image Caching**: cached_network_image for memory and disk optimization
- **No Bundled Assets**: All images loaded from public URLs (Unsplash, Pravatar)

## 🏗️ Architecture

```
lib/
├── models/          # Data models (PostModel, StoryModel)
├── services/        # Data layer (PostRepository)
├── providers/       # State management (FeedProvider)
├── widgets/         # Reusable UI components
│   ├── stories_bar.dart
│   ├── post_card.dart
│   ├── image_carousel.dart
│   ├── zoomable_image.dart
│   └── post_shimmer.dart
├── screens/         # App screens (HomeScreen)
└── main.dart        # App entry point
```

## 📦 Dependencies

- **provider**: State management solution
- **cached_network_image**: Efficient image loading and caching
- **shimmer**: Loading skeleton animations

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.3 or higher)
- Dart SDK
- iOS Simulator / Android Emulator / Physical Device

### Installation

1. Clone the repository
```bash
cd flutter_application_1
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

## 🎨 State Management Choice: Provider

I chose **Provider** for this project because:

1. **Simplicity**: Minimal boilerplate for a single-screen app
2. **Performance**: Efficient rebuilds with Consumer widgets
3. **Scalability**: Easy to extend with additional providers
4. **Flutter Integration**: Official recommendation from Flutter team
5. **Learning Curve**: Straightforward for code review and maintenance

The FeedProvider manages:
- Posts list with pagination
- Stories data
- Loading states (initial and pagination)
- Like/Save toggle actions

## 🎯 Key Implementation Details

### Infinite Scroll
Triggers when user is 1600px (≈2 posts) from bottom:
```dart
if (_scrollController.position.pixels >= 
    _scrollController.position.maxScrollExtent - 1600) {
  provider.loadMorePosts();
}
```

### Pinch-to-Zoom
Uses `InteractiveViewer` with direct inline zoom:
- Direct pinch-to-zoom (no long-press needed)
- Zoom from 1x to 5x smoothly
- Pan around while zoomed
- Background stays visible (no overlay)
- Auto-snaps back to original size
- Works exactly like Instagram

### Shimmer Loading
Custom skeleton matching exact post layout with shimmer effect during 1.5s repository delay.

### Image Carousel
PageView with synchronized indicators:
- Dot indicators at bottom
- Image counter badge (top-right)
- Smooth page transitions

## 📱 Demo Features

- ✅ Shimmer loading state (1.5s delay)
- ✅ Smooth infinite scrolling
- ✅ Pinch-to-zoom interaction
- ✅ Like/Save toggle with animations
- ✅ Double-tap like with heart animation
- ✅ Carousel with dot indicators
- ✅ Stories tray with gradient borders
- ✅ Snackbar feedback for unimplemented actions

## 🎬 Recording Demo

To record a demo:
```bash
# iOS Simulator
xcrun simctl io booted recordVideo demo.mov

# Android
adb shell screenrecord /sdcard/demo.mp4
adb pull /sdcard/demo.mp4
```

## 🔧 Performance Optimizations

- Cached network images with memory/disk cache
- Lazy loading with pagination
- Efficient rebuilds with Consumer widgets
- Disposed controllers to prevent memory leaks
- BouncingScrollPhysics for native feel

## 📝 Notes

- All images loaded from public CDNs (no assets bundled)
- Mock data generates realistic posts with varied content
- Responsive to different screen sizes
- Smooth 60fps scrolling performance

---

**Time Investment**: 8-10 hours
**Focus Areas**: Visual fidelity, smooth interactions, clean architecture
