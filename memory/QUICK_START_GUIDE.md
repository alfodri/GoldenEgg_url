# Quick Start Guide for New Agents

This guide helps new AI agents quickly understand and work with the GoldenEgg WebView project.

## 🚀 Instant Context
- **Project Type**: Flutter WebView wrapper app
- **Website**: https://goldenegg.company.site/
- **Status**: Development complete, ready for store deployment
- **Critical Need**: Original signing keys from fired developer

## ⚡ 30-Second Overview
1. Owner's previous developer was fired
2. Lost access to existing GoldenEgg apps on App Store/Play Store
3. Created new Flutter WebView app as replacement
4. App loads website with native navigation bar
5. Ready to deploy as update to existing store apps

## 🔍 Project Health Check Commands
```bash
# Verify Flutter setup
flutter doctor

# Check dependencies
flutter pub get

# Test build (web - fastest)
flutter run -d chrome

# Test build (Android - if device connected)
flutter run -d android

# Test build (iOS - if on Mac with Xcode)
flutter run -d ios
```

## 📱 Current Configuration
- **App Name**: GoldenEgg
- **Android Package**: com.goldenegg.app
- **iOS Bundle**: com.goldenegg.app
- **Website URL**: https://goldenegg.company.site/
- **Navigation**: Bottom bar with Home/Back/Forward/Refresh

## 🎯 Common Tasks for New Agents

### If User Reports Website Issues
1. Test website directly in browser: https://goldenegg.company.site/
2. Check WebView console errors: Look in `main.dart` error handlers
3. Verify internet permissions are still configured

### If User Wants to Deploy
1. **FIRST**: Ask about signing keys - they're CRITICAL
2. Direct to DEPLOYMENT_GUIDE.md
3. Verify bundle IDs match their existing store apps
4. Help with version number management

### If User Wants UI Changes
1. Navigation changes: Edit `_buildNavButton()` in main.dart
2. Colors/theme: Update amber colors throughout main.dart
3. Layout changes: Modify `bottomNavigationBar` container

### If User Wants to Add Features
1. **Remember**: This is a WebView wrapper, not a native app
2. Most features should be added to the website, not the app
3. App-level features are limited (notifications, deep links, etc.)

## 🔧 Key Files to Know
- `lib/main.dart` - All app logic (single file!)
- `pubspec.yaml` - Dependencies and assets
- `DEPLOYMENT_GUIDE.md` - Store submission instructions
- `memory/` folder - All project documentation

## ⚠️ Critical Don'ts
- DON'T change bundle IDs without verifying store compatibility
- DON'T deploy without original signing keys
- DON'T modify website functionality (it's external)
- DON'T overcomplicate - it's intentionally simple

## 🆘 Emergency Debugging
```bash
# If app won't build
flutter clean
flutter pub get
flutter run

# If website won't load
# Check internet connection and website status
# Verify AndroidManifest.xml has INTERNET permission
# Check iOS Info.plist has NSAppTransportSecurity

# If navigation doesn't work
# Check WebViewController methods in main.dart
# Verify button state logic in _updateNavigationState()
```

## 🎪 Quick Demo Script
1. "This app displays the GoldenEgg website in a mobile app wrapper"
2. Show website loading with splash screen
3. Demonstrate navigation buttons (especially smart enable/disable)
4. Explain this replaces the original app that was lost

## 📞 When to Escalate
- User needs help contacting Apple/Google about signing keys
- Website is completely down or changed drastically
- User wants major architectural changes (consider if WebView is still right solution)
- Complex store submission issues beyond the deployment guide

## 🎯 Success Indicators
- Website loads properly in WebView ✅
- Navigation buttons work and update correctly ✅
- App builds for both Android and iOS ✅
- Looks professional with proper branding ✅
- **Responsive layout works on all screen sizes** ✅
- **OnePlus and high-DPI device compatibility** ✅
- **Maximum website viewing area achieved** ✅
- **Animated splash screen with golden egg GIF** ✅
- **Full-screen splash animation display** ✅
- Ready for store deployment (pending keys) ✅

## 📱 Screen Compatibility Status
- **Tested Devices**: OnePlus CPH2653 (1080x2376), various Android emulators
- **Navigation Bar**: Responsive 60-90px height, overlay positioning
- **Animated Splash**: Full-screen golden egg GIF animation
- **Native Splash**: Green background seamlessly matching animation
- **SafeArea**: Proper handling of notches, rounded corners, system navigation
- **Touch Areas**: Responsive sizing with proper minimum touch targets

Remember: This is a recovery project. The goal is getting users back to their service ASAP, not building a complex native app!