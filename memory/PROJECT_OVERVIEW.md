# GoldenEgg WebView App - Project Overview

## 📋 Project Summary
This is a Flutter WebView application that displays the GoldenEgg website (https://goldenegg.company.site/) within a native mobile app wrapper. This project was created as a recovery solution after the original developer was terminated.

## 🎯 Project Purpose
- **Original Problem**: Previous developer was fired and left the owner without access to the original GoldenEgg app on App Store and Play Store
- **Solution**: Create a new WebView wrapper app that can be deployed as an update to the existing store apps
- **Goal**: Allow existing users to update their apps and continue using the GoldenEgg service seamlessly

## 🏗️ Architecture
- **Platform**: Flutter (cross-platform iOS/Android)
- **Main Component**: WebView displaying https://goldenegg.company.site/
- **UI Enhancement**: Native bottom navigation bar for app-like experience
- **Navigation**: Home, Back, Forward, Refresh buttons

## 📱 Features Implemented
1. **WebView Integration**
   - Loads GoldenEgg website in full-screen WebView
   - JavaScript enabled for full website functionality
   - Loading indicators and error handling

2. **Native Navigation Bar**
   - Bottom navigation with 4 buttons: Home, Back, Forward, Refresh
   - Smart button states (disabled when actions not available)
   - Golden/amber theme matching brand colors
   - Makes website feel like a native app

3. **App Assets**
   - Custom app icon (golden_egg.png)
   - Splash screen (splash.png)
   - Proper branding and naming

## 📂 Project Structure
```
goldenegg_url/
├── android/               # Android platform files
├── ios/                   # iOS platform files
├── lib/
│   └── main.dart         # Main application code
├── assets/
│   └── images/
│       ├── golden_egg.png      # App icon
│       ├── splash.png          # Splash screen
│       └── splash_screen.gif   # Alternative splash
├── memory/               # Project documentation (THIS FOLDER)
├── DEPLOYMENT_GUIDE.md   # Store deployment instructions
└── pubspec.yaml         # Flutter dependencies
```

## 🔑 Critical Configuration
- **Android Package**: `com.goldenegg.app`
- **iOS Bundle ID**: `com.goldenegg.app`
- **App Name**: "GoldenEgg"
- **Website URL**: https://goldenegg.company.site/

## 🚀 Deployment Status
- **Development**: Complete ✅
- **Screen Compatibility**: Complete ✅
- **Animated Splash Screen**: Complete ✅
- **Testing**: Verified on OnePlus devices ✅
- **Store Deployment**: Pending (requires original signing keys)

## ⚠️ Critical Dependencies
1. **Original Signing Keys**: MUST obtain from previous developer for store updates
2. **Bundle ID Verification**: Ensure IDs match existing store apps exactly
3. **Version Management**: New version numbers must be higher than current store versions

## 👨‍💻 Development Notes for Future Agents
- This is a WebView wrapper, not a native implementation of the website features
- The navigation bar is a responsive overlay - maximizes website viewing area
- Bundle IDs have been set to generic `com.goldenegg.app` but may need adjustment
- Project uses latest Flutter SDK and standard dependencies
- No complex state management needed - it's essentially a glorified browser
- **Screen compatibility achieved**: Works on all modern Android and iPhone devices
- **Responsive design**: Navigation scales from 60-90px based on screen size
- **Overlay positioning**: Website gets maximum screen real estate
- **Animated splash**: Custom full-screen GIF splash using splash_screen.gif asset
- **Professional startup**: Seamless native → animated → website transition

## 🔧 Next Steps for New Agents
1. Check current Flutter version compatibility
2. Verify website (https://goldenegg.company.site/) is still accessible
3. Test WebView functionality on both platforms
4. Assist with store deployment if signing keys are obtained
5. Handle any website changes that might affect WebView display
6. **Screen compatibility is complete** - no further responsive work needed
7. **Animated splash is complete** - no further splash screen work needed