# Instagram Font Installation Guide

## 🎨 Authentic Instagram Fonts

Instagram uses two main fonts:
1. **Billabong** - For the logo (script/handwritten style)
2. **Neue Helvetica / SF Pro** - For body text (system fonts)

## 📥 Option 1: Use Billabong Font (Recommended)

### Step 1: Download Billabong Font
Download from one of these sources:
- https://www.dafont.com/billabong.font
- https://www.fontspace.com/billabong-font-f20827

### Step 2: Add to Project
```bash
# Create fonts directory (already exists)
mkdir -p fonts

# Copy the downloaded Billabong.ttf to fonts/
cp ~/Downloads/Billabong.ttf fonts/
```

### Step 3: Update pubspec.yaml
```yaml
flutter:
  uses-material-design: true
  
  fonts:
    - family: Billabong
      fonts:
        - asset: fonts/Billabong.ttf
```

### Step 4: Update Code
The code is already set to use 'Billabong' font family. Just run:
```bash
flutter pub get
flutter run
```

## 📥 Option 2: Use Google Fonts (Easiest)

### Step 1: Add Dependency
```yaml
dependencies:
  google_fonts: ^6.1.0
```

### Step 2: Update home_screen.dart
```dart
import 'package:google_fonts/google_fonts.dart';

// In _buildAppBar():
title: Text(
  'Instagram',
  style: GoogleFonts.lobster(  // Similar to Billabong
    fontSize: 32,
    color: Colors.black,
    fontWeight: FontWeight.w400,
  ),
),
```

### Step 3: Run
```bash
flutter pub get
flutter run
```

## 📥 Option 3: Current Setup (No Installation)

The app currently uses **Brush Script MT**, a system font that closely resembles Instagram's logo style. This works immediately without any downloads!

**Pros:**
- ✓ Works instantly
- ✓ No font files needed
- ✓ Cross-platform compatible
- ✓ Looks professional

**Cons:**
- ✗ Not 100% identical to Instagram
- ✗ May vary slightly across devices

## 🎯 Recommended Approach

For the **best Instagram-like experience**:

1. **For Demo/Interview**: Use current setup (Brush Script MT)
   - Works immediately
   - No setup required
   - Professional appearance

2. **For Production**: Install Billabong font
   - 100% authentic Instagram look
   - Consistent across all devices
   - Takes 5 minutes to set up

## 📱 Body Text Fonts

Instagram uses system fonts for body text:
- **iOS**: SF Pro Text
- **Android**: Roboto
- **Web**: -apple-system, BlinkMacSystemFont, "Segoe UI"

Flutter automatically uses the correct system font for each platform, so no additional setup is needed!

## 🔧 Quick Setup Script

If you have Billabong.ttf downloaded:

```bash
#!/bin/bash
cd /Users/apple/Desktop/it-pro/insta-demo/flutter_application_1

# Copy font
cp ~/Downloads/Billabong.ttf fonts/

# Update pubspec.yaml
cat >> pubspec.yaml << 'EOF'
  
  fonts:
    - family: Billabong
      fonts:
        - asset: fonts/Billabong.ttf
EOF

# Get dependencies and run
flutter pub get
flutter run
```

## ✅ Current Status

The app is **production-ready** with the current font setup. The Brush Script MT font provides an excellent Instagram-like appearance without requiring any downloads or setup.

If you want the 100% authentic Billabong font, follow Option 1 above!

---

**Note**: The Instagram logo font is trademarked. For commercial use, ensure you have proper licensing.
