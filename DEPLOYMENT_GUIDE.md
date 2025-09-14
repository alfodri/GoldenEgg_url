# GoldenEgg App Store Deployment Guide

This guide will help you deploy your GoldenEgg WebView app to both the Apple App Store and Google Play Store, with special focus on updating your existing app.

## ⚠️ CRITICAL: Bundle Identifier Requirements

**MUST DO FIRST**: Update your bundle identifiers to match your existing apps to enable updates:

### Current Default Identifiers (CHANGE THESE!)
- **Android**: `com.example.goldenegg_url`
- **iOS**: `com.example.goldeneggUrl`

### How to Update Bundle Identifiers

**For Android:**
1. Edit `android/app/build.gradle.kts`
2. Change line 24: `applicationId = "com.example.goldenegg_url"`
3. Replace with your existing Play Store app's package name (e.g., `"com.goldenegg.app"`)

**For iOS:**
1. Open `ios/Runner.xcodeproj` in Xcode
2. Select Runner target → General tab
3. Change Bundle Identifier from `com.example.goldeneggUrl` to your existing App Store bundle ID

---

## 📱 Google Play Store Deployment

### Prerequisites
1. **Google Play Console Account** ($25 one-time fee)
2. **Existing App Access**: You need access to your existing GoldenEgg app in Play Console
3. **Signing Key**: You need the original signing key used for your existing app

### Step 1: Set Up Signing Key
⚠️ **CRITICAL**: You MUST use the same signing key as your existing app for updates to work!

If you don't have the original key:
- Contact your previous developer immediately
- Without the original key, you cannot update the existing app
- You would need to publish as a completely new app

**If you have the key:**
1. Create `android/key.properties`:
```
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=YOUR_KEY_ALIAS
storeFile=../path/to/your/keystore.jks
```

2. Update `android/app/build.gradle.kts`:
```kotlin
// Add at the top
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    // ... existing config ...

    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

### Step 2: Build Release APK/AAB
```bash
# Clean and get dependencies
flutter clean
flutter pub get

# Build App Bundle (recommended)
flutter build appbundle --release

# OR build APK
flutter build apk --release
```

### Step 3: Upload to Play Console
1. Go to [Google Play Console](https://play.google.com/console)
2. Select your existing GoldenEgg app
3. Navigate to "Production" in the left sidebar
4. Click "Create new release"
5. Upload your `.aab` file from `build/app/outputs/bundle/release/`
6. Update version name and release notes
7. Review and roll out

### Version Management for Updates
- **Version Code**: Must be higher than your current app (check in Play Console)
- **Version Name**: Update in `pubspec.yaml` (e.g., from 1.0.0 to 1.1.0)

---

## 🍎 Apple App Store Deployment

### Prerequisites
1. **Apple Developer Account** ($99/year)
2. **Mac with Xcode** (required for iOS builds)
3. **Existing App Access**: Access to your existing GoldenEgg app in App Store Connect
4. **Certificates**: Development and Distribution certificates

### Step 1: Set Up Certificates and Provisioning
⚠️ **Important**: Use the same Team ID and Bundle ID as your existing app!

1. Open Xcode
2. Sign in with your Apple ID (Xcode → Preferences → Accounts)
3. Open `ios/Runner.xcodeproj`
4. Select Runner target → Signing & Capabilities
5. Choose your team
6. Ensure Bundle Identifier matches your existing app
7. Enable "Automatically manage signing"

### Step 2: Configure for Release
1. In Xcode, edit `ios/Runner/Info.plist`:
   - Ensure `CFBundleDisplayName` is "GoldenEgg"
   - Verify `CFBundleIdentifier` matches your existing app

2. Update version in `ios/Runner/Info.plist`:
   ```xml
   <key>CFBundleShortVersionString</key>
   <string>1.1.0</string> <!-- Must be higher than current -->
   <key>CFBundleVersion</key>
   <string>2</string> <!-- Must be higher than current -->
   ```

### Step 3: Build and Archive
1. In Xcode: Product → Scheme → Edit Scheme
2. Set Build Configuration to "Release"
3. Product → Archive
4. When archive completes, click "Distribute App"
5. Choose "App Store Connect"
6. Follow the upload wizard

### Step 4: Submit via App Store Connect
1. Go to [App Store Connect](https://appstoreconnect.apple.com)
2. Select your existing GoldenEgg app
3. Create a new version
4. Select your uploaded build
5. Update app information if needed
6. Submit for review

---

## 🔄 Update Strategy

### Gradual Rollout (Recommended)
1. **Play Store**: Use staged rollout (start with 1% of users)
2. **App Store**: Submit as normal (Apple doesn't have staged rollout)

### Testing Before Release
1. **Android**: Use Internal Testing track in Play Console
2. **iOS**: Use TestFlight for beta testing

### Version Numbering Strategy
- **Current version**: Check your existing app's version in both stores
- **New version**: Increment appropriately (e.g., 1.0.0 → 1.1.0)
- **Build numbers**: Must always increase

---

## 🚨 Troubleshooting Common Issues

### "App not eligible for update"
- **Cause**: Bundle ID doesn't match existing app
- **Solution**: Verify bundle identifiers are exactly the same

### "Upload failed: Invalid signature"
- **Cause**: Wrong signing key/certificate
- **Solution**: Use original signing credentials

### "Version already exists"
- **Cause**: Version number not incremented
- **Solution**: Increase version code/number

### "Missing required info"
- **Cause**: App Store metadata incomplete
- **Solution**: Complete all required fields in App Store Connect

---

## ✅ Pre-Launch Checklist

### Before Building:
- [ ] Updated bundle identifiers to match existing apps
- [ ] Incremented version numbers
- [ ] Tested app functionality
- [ ] Updated app name/display name
- [ ] Verified assets (icons, splash screens) are correct

### For Android:
- [ ] Original signing key available and configured
- [ ] Built release AAB/APK successfully
- [ ] Tested on physical device

### For iOS:
- [ ] Certificates and provisioning profiles set up
- [ ] Archive created successfully in Xcode
- [ ] TestFlight testing completed (recommended)

---

## 📞 Need Help?

If you encounter issues:
1. Check version numbers are correctly incremented
2. Verify bundle identifiers match exactly
3. Ensure you have original signing credentials
4. Test thoroughly before submitting

**Critical**: If you don't have the original signing keys, you cannot update the existing apps and will need to publish new apps with different package names/bundle IDs.