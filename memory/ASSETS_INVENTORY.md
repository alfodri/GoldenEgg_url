# Assets & Resources Inventory

## 📁 Project Assets Location
All visual assets are stored in: `/assets/images/`

## 🖼️ Available Assets

### App Icons
- **File**: `golden_egg.png`
- **Size**: 244KB
- **Dimensions**: Optimized for app icon generation
- **Usage**:
  - Android: All mipmap densities (generated automatically)
  - iOS: All AppIcon sizes (generated automatically)
- **Status**: ✅ Configured and working

### Splash Screens
- **Static (Retired)**: `splash.png` (1,095KB) - No longer used
- **Animated (Active)**: `splash_screen.gif` (1,095KB - animated)
- **Usage**: Custom full-screen animated splash screen
- **Background**: Dark green (#2D5016) matching GIF theme
- **Animation**: Golden egg outline animation loop
- **Display**: Full-screen with BoxFit.cover
- **Status**: ✅ Implemented as custom splash widget

### Video Assets
- **Location**: `/assets/video/`
- **Status**: Present but not currently used in app
- **Note**: Could be used for enhanced splash screen if needed

## 🎨 Color Scheme & Branding

### Primary Colors
- **Main Brand**: Amber/Golden theme
- **Primary Swatch**: `Colors.amber`
- **Navigation Active**: `Colors.amber[800]`
- **Background Light**: `Colors.amber[50]`
- **Loading Indicator**: `Colors.amber`

### UI Elements
- **App Name**: "GoldenEgg" (consistent across platforms)
- **Loading Text**: "Loading GoldenEgg..."
- **Theme**: Material Design with amber accents
- **Navigation**: Bottom bar with golden theme

## 📱 Generated Platform Assets

### Android Assets (Auto-generated)
- `android/app/src/main/res/mipmap-*/ic_launcher.png`
- `android/app/src/main/res/drawable*/launch_background.xml` (green background only)
- Native splash configurations (static images removed)

### iOS Assets (Auto-generated)
- `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- `ios/Runner/Assets.xcassets/LaunchImage.imageset/`
- Launch screen storyboard integration

## 🔧 Asset Configuration

### pubspec.yaml Configuration
```yaml
assets:
  - assets/images/golden_egg.png
  - assets/images/splash.png
  - assets/images/splash_screen.gif

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/images/golden_egg.png"

flutter_native_splash:
  color: "#2D5016"
  # No image - using custom animated splash widget instead
  android: true
  ios: true
  android_12:
    color: "#2D5016"
  fullscreen: true
```

## 🎯 Asset Quality & Standards

### App Icon Requirements Met ✅
- **Android**: All required densities generated
- **iOS**: All AppIcon sizes generated
- **Format**: PNG with proper transparency
- **Quality**: High resolution source provided

### Splash Screen Requirements Met ✅
- **Background**: Dark green color (#2D5016)
- **Animation**: Full-screen animated golden egg GIF
- **Platforms**: Both Android and iOS configured
- **Loading**: Smooth transition from animation to app content
- **Display**: Full-screen coverage with proper scaling

## ⚠️ Asset Notes & Limitations

### Current Status
- ✅ Animated splash screen implemented using splash_screen.gif
- ✅ Native splash shows seamless green background
- ✅ Full-screen animation display achieved
- Static splash.png no longer used (could be removed if needed)
- Video assets exist but unused

### Potential Improvements
- Could add adaptive icons for Android 8+
- Could add dark mode variants
- Could optimize GIF file size if needed
- Could add splash animation variations

## 🔄 Asset Update Process

### To Update App Icon
1. Replace `assets/images/golden_egg.png`
2. Run: `dart run flutter_launcher_icons`
3. Rebuild app

### To Update Animated Splash Screen
1. Replace `assets/images/splash_screen.gif`
2. No regeneration needed - Flutter handles GIF animation
3. Hot reload to see changes

### To Update Native Splash Background
1. Update color in `pubspec.yaml` under `flutter_native_splash`
2. Run: `dart run flutter_native_splash:create`
3. Rebuild app

### Asset Verification Commands
```bash
# Generate icons
dart run flutter_launcher_icons

# Generate splash screens
dart run flutter_native_splash:create

# List all assets
find assets -type f -name "*.png" -o -name "*.gif" -o -name "*.jpg"
```

## 📊 Asset File Sizes
- **golden_egg.png**: 244KB (reasonable for icon source)
- **splash.png**: 1,095KB (large but acceptable for splash)
- **splash_screen.gif**: 1,095KB (unused animated option)

## 🎨 Brand Consistency Checklist ✅
- [ ] ✅ App icon matches golden egg theme
- [ ] ✅ Splash screen uses consistent branding
- [ ] ✅ App name "GoldenEgg" used throughout
- [ ] ✅ Golden/amber color scheme in UI
- [ ] ✅ Professional appearance on both platforms
- [ ] ✅ No branding conflicts or inconsistencies