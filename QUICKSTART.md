# Quick Start Guide

## 🚀 Run the App

### Option 1: Android Emulator
```bash
# Launch emulator
flutter emulators --launch Medium_Phone_API_36.1

# Wait for emulator to boot, then run
flutter run
```

### Option 2: iOS Simulator (if available)
```bash
# List iOS simulators
xcrun simctl list devices

# Boot a simulator (replace with your device ID)
open -a Simulator

# Run the app
flutter run
```

### Option 3: Chrome (Web)
```bash
flutter run -d chrome
```

## 🎬 Record Demo

### iOS Simulator
```bash
# Start recording
xcrun simctl io booted recordVideo --codec=h264 demo.mov

# In another terminal, run the app and interact
# Press Ctrl+C in recording terminal when done
```

### Android Emulator
```bash
# Start recording (max 3 minutes)
adb shell screenrecord /sdcard/demo.mp4

# In another terminal, run the app and interact
# Press Ctrl+C when done

# Pull the video
adb pull /sdcard/demo.mp4
```

## 🧪 Test Features

### 1. Loading State
- Launch app
- Observe shimmer effect for 1.5 seconds

### 2. Stories
- Swipe horizontally through stories
- Notice gradient borders

### 3. Feed Scrolling
- Scroll vertically through posts
- Feel the smooth physics

### 4. Like Interactions
- Double-tap any image → heart animation
- Tap heart icon → toggle like state
- Notice like count updates

### 5. Save Interaction
- Tap bookmark icon
- Notice it toggles filled/outline

### 6. Carousel Posts
- Find posts with multiple images
- Swipe left/right
- Watch dot indicators sync
- See image counter (e.g., "2/3")

### 7. Pinch-to-Zoom
- Long-press any image
- Pinch to zoom in/out
- Release → smooth zoom-out animation

### 8. Infinite Scroll
- Scroll to near bottom
- Watch loading indicator appear
- See new posts load seamlessly

### 9. Snackbars
- Tap comment icon → snackbar
- Tap share icon → snackbar
- Tap more (three dots) → snackbar

## 🔍 Code Quality Checks

```bash
# Analyze code
flutter analyze

# Format code
flutter format lib/

# Check for outdated packages
flutter pub outdated
```

## 📦 Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── post_model.dart         # Data models
├── services/
│   └── post_repository.dart    # Mock data layer
├── providers/
│   └── feed_provider.dart      # State management
├── screens/
│   └── home_screen.dart        # Main screen
└── widgets/
    ├── stories_bar.dart        # Stories component
    ├── post_card.dart          # Post component
    ├── image_carousel.dart     # Multi-image carousel
    ├── zoomable_image.dart     # Pinch-to-zoom overlay
    └── post_shimmer.dart       # Loading skeleton
```

## 🐛 Troubleshooting

### Issue: "No devices found"
```bash
# Check devices
flutter devices

# List emulators
flutter emulators

# Launch an emulator
flutter emulators --launch <emulator_id>
```

### Issue: "Package not found"
```bash
# Clean and reinstall
flutter clean
flutter pub get
```

### Issue: "Build failed"
```bash
# Check Flutter doctor
flutter doctor

# Update Flutter
flutter upgrade
```

## 📱 Device Requirements

- **Android**: API 21+ (Android 5.0+)
- **iOS**: iOS 12.0+
- **Web**: Modern browsers (Chrome, Safari, Firefox)
- **macOS**: macOS 10.14+

## 🎯 Performance Tips

- Use physical device for best performance
- Enable "Profile mode" for performance testing:
  ```bash
  flutter run --profile
  ```
- Check performance overlay:
  ```bash
  flutter run --profile --trace-skia
  ```

## 📊 Metrics to Observe

- Initial load time: ~1.5s (simulated)
- Scroll FPS: Should be 60fps
- Memory usage: Stable with image caching
- Network requests: Only for images
- Build time: ~30-60s (first build)

---

**Need Help?** Check the main README.md or IMPLEMENTATION.md for detailed documentation.
