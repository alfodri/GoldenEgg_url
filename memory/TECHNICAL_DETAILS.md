# Technical Implementation Details

## 🛠️ Technology Stack
- **Framework**: Flutter 3.35.3
- **Language**: Dart 3.9.2
- **WebView Package**: webview_flutter ^4.4.2
- **Splash Screen**: flutter_native_splash ^2.3.5
- **Icons**: flutter_launcher_icons ^0.13.1

## 📱 Platform Configurations

### Android Configuration
- **Package Name**: `com.goldenegg.app`
- **Min SDK**: Flutter default
- **Target SDK**: Flutter default
- **Permissions**:
  - `android.permission.INTERNET` (for WebView)
- **App Label**: "GoldenEgg"

### iOS Configuration
- **Bundle Identifier**: `com.goldenegg.app`
- **Display Name**: "GoldenEgg"
- **App Transport Security**: Allows arbitrary loads for HTTPS websites
- **Orientations**: Portrait, Landscape Left, Landscape Right

## 🎨 UI Implementation

### WebView Container
- **Full Screen**: WebView occupies entire screen with overlay navigation
- **Animated Splash**: Custom animated GIF splash screen on app launch
- **Loading States**:
  - Native splash: Green background (#2D5016)
  - Custom splash: Full-screen animated golden egg GIF
  - Loading indicator: White background with amber progress (if needed after splash)
- **Error Handling**: SnackBar notifications for web resource errors
- **JavaScript**: Enabled for full website functionality
- **Responsive**: No padding restrictions - maximum viewing area

### Bottom Navigation Bar (Overlay)
- **Height**: Responsive 60-90px (8-12% of screen height)
- **Background**: Amber[50] with no shadow for clean overlay
- **Layout**: 4 equally spaced buttons with Expanded widgets
- **Position**: Overlay at bottom using Positioned widget
- **SafeArea**: Proper bottom padding for system navigation areas
- **Button States**:
  - Enabled: Amber[800] color
  - Disabled: Grey color
- **Icons**: Responsive size 20-28px based on navigation height
- **Text**: Responsive size 10-14px with overflow protection

### Navigation Functions
```dart
_goHome() -> Loads https://goldenegg.company.site/
_goBack() -> WebView.goBack() if canGoBack
_goForward() -> WebView.goForward() if canGoForward
_refresh() -> WebView.reload()
_updateNavigationState() -> Updates button enabled states
```

## 📄 Key Files Modified

### /lib/main.dart
- Main application entry point
- WebView implementation with navigation controls
- State management for loading and navigation states
- Custom bottom navigation bar implementation

### /pubspec.yaml
- Dependencies: webview_flutter, flutter_native_splash, flutter_launcher_icons
- Assets: images from assets/images/
- Flutter launcher icons configuration
- Native splash screen configuration

### /android/app/src/main/AndroidManifest.xml
- Internet permission added
- App label updated to "GoldenEgg"

### /ios/Runner/Info.plist
- Bundle display name: "GoldenEgg"
- Bundle name: "GoldenEgg"
- App Transport Security configured for web browsing

### /android/app/build.gradle.kts
- Application ID: com.goldenegg.app
- Namespace: com.goldenegg.app

### /ios/Runner.xcodeproj/project.pbxproj
- Product Bundle Identifier: com.goldenegg.app

## 🔄 WebView Navigation Flow
1. App launches → Shows splash screen
2. WebView loads https://goldenegg.company.site/
3. Loading indicator appears
4. Page loads → Navigation buttons become available
5. User navigates → Button states update automatically
6. All website functionality works normally within WebView

## 🎯 Performance Considerations
- **Loading States**: Proper loading indicators prevent user confusion
- **Memory Management**: WebView handles web content memory automatically
- **Network Handling**: Standard web error handling with user feedback
- **Button Updates**: Navigation state updates on page load completion

## 📱 Responsive Design Implementation
- **Screen Detection**: MediaQuery-based sizing for all screen dimensions
- **Breakpoints**: Automatic adjustment for screens under 600px height
- **SafeArea Handling**: Proper insets for notches, rounded corners, system UI
- **Touch Targets**: Minimum 44px touch areas with responsive scaling
- **Density Support**: Works across all Android densities (ldpi to xxxhdpi)
- **Aspect Ratios**: Compatible with all modern phone aspect ratios

## 🔧 Build Configuration
- **Debug Builds**: Use default Flutter debug configuration
- **Release Builds**: Require proper signing keys for store deployment
- **Asset Generation**: Icons and splash screens auto-generated from source images
- **Splash Screen**:
  - Native splash: Green background only (removed static images)
  - Custom splash: Animated GIF (splash_screen.gif) with full-screen display
  - Android 12+ splash screen API integrated
- **Animation Support**: Flutter handles GIF animation natively

## 🐛 Known Limitations
- No offline functionality (requires internet connection)
- Limited to website's responsive design
- Cannot access device-specific features beyond WebView capabilities
- Navigation limited to web-based navigation plus provided controls
- Small overlay area may cover bottom website content (intentional design choice)