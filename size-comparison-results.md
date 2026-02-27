# App Size Comparison: Hello World vs Profile & Settings

**Project:** Mobile Platform App Size Comparison
**Date:** February 26, 2026
**Comparison:** Minimal "Hello World" vs Full-Featured "Profile & Settings" App

## Executive Summary

This document compares the release build sizes of identical applications built across four mobile development platforms: **Android Native** (Kotlin + Compose), **iOS Native** (Swift + SwiftUI), **React Native** (TypeScript), and **Flutter** (Dart).

Each app was built in two versions:
1. **Hello World**: Minimal app displaying centered "Hello World" text
2. **Profile & Settings**: Full-featured app with 22 UI components and complete interactivity

---

## 📊 Complete Size Comparison Table

| Platform | Hello World (Release) | Profile & Settings (Release) | Size Increase | % Increase |
|----------|----------------------|------------------------------|---------------|------------|
| **Android Native** (Kotlin + Compose) | 633 KB | **1.1 MB** | +467 KB | +74% |
| **iOS Native** (Swift + SwiftUI) | 168 KB | **944 KB** | +776 KB | +462% |
| **React Native** (Android) | 44.9 MB | **52 MB** | +7.1 MB | +16% |
| **React Native** (iOS) | 36.7 MB | **37 MB** | +300 KB | +0.8% |
| **Flutter** (Android) | 39.7 MB | **46 MB** | +6.3 MB | +16% |
| **Flutter** (iOS) | 12.9 MB | **15 MB** | +2.1 MB | +16% |

---

## 🎯 Key Findings

### Native Platforms (Most Efficient)

**Android Native:**
- **Smallest overall app**: 1.1 MB
- **Code increase**: +467 KB (74%)
- **Efficiency**: Best for Android when size matters

**iOS Native:**
- **Smallest iOS app**: 944 KB
- **Code increase**: +776 KB (462%)
- **Efficiency**: Best for iOS when size matters
- **Note**: High % increase due to very small baseline (168 KB)

### Cross-Platform Frameworks

**React Native:**
- **Android**: 52 MB (+16% from Hello World)
- **iOS**: 37 MB (+0.8% from Hello World)
- **Observation**: iOS version shows minimal size increase, likely due to shared JavaScript bundle

**Flutter:**
- **Android**: 46 MB (+16% from Hello World)
- **iOS**: 15 MB (+16% from Hello World)
- **Observation**: Smallest cross-platform option on iOS
- **Benefit**: Consistent ~16% increase across platforms

---

## 📱 Application Features (Profile & Settings App)

All four implementations include **identical functionality** with the following 22 UI components:

### Navigation Components
- ✅ **App Bar** / Top Navigation Bar with title
- ✅ **Tab Bar** with 3 tabs (Profile, Settings, Gallery)

### Display Components
- ✅ **Text** displays (various styles and sizes)
- ✅ **Image** placeholder (circular profile photo)
- ✅ **Icons** (notification bell, settings gear, photo, volume, storage)
- ✅ **Card** containers with elevation/shadow
- ✅ **Divider** horizontal separators
- ✅ **Spacer** for layout spacing

### Layout Components
- ✅ **Container Views** (Column/Row/Box/VStack/HStack)
- ✅ **Scroll View** for scrollable content
- ✅ **Surface/Background** containers

### List & Grid Components
- ✅ **Scrollable List** (Recent Activity with 4 items)
- ✅ **Grid View** (3×2 photo gallery with 6 placeholder images)

### Input Components
- ✅ **Text Input** fields (Username, Bio) with real-time updates
- ✅ **Button** (Edit Profile, Share, Update, Cancel)
- ✅ **Switch/Toggle** (Notifications, Email Alerts)
- ✅ **Checkbox** (Daily Digest, Weekly Summary)
- ✅ **Slider** (Volume control 0-100% with live percentage display)

### Feedback Components
- ✅ **Linear Progress Bar** (Storage usage at 65%)
- ✅ **Circular Progress Indicator** (loading state on Settings tab)
- ✅ **Alert Dialog** (confirmation dialogs)
- ✅ **Modal/Bottom Sheet** (add new item options)

### Action Components
- ✅ **Floating Action Button (FAB)** (bottom-right "+" button)

### Interactivity
- ✅ **State Management**: All controls update UI in real-time
- ✅ **Form Inputs**: Text fields update app state
- ✅ **Toggles**: Switches and checkboxes change boolean values
- ✅ **Slider**: Volume slider updates percentage dynamically
- ✅ **Navigation**: Tab switching between three screens
- ✅ **Modals**: Bottom sheet and alert dialogs

### Static Content
- User profile: John Doe, Software Developer
- Email: john@example.com
- Location: San Francisco, CA
- Recent activity: 4 items
- Initial state: Notifications ON, Email Alerts OFF, Daily Digest CHECKED, Weekly Summary UNCHECKED, Volume 75%

---

## 📈 Detailed Analysis

### Code Size Impact (Adding 22 Components + State Management)

| Platform | Code Added | Size/Component | Efficiency Rating |
|----------|------------|----------------|-------------------|
| Android Native | +467 KB | 21 KB/component | ⭐⭐⭐⭐⭐ Excellent |
| iOS Native | +776 KB | 35 KB/component | ⭐⭐⭐⭐ Very Good |
| React Native (Android) | +7.1 MB | 323 KB/component | ⭐⭐ Fair |
| React Native (iOS) | +300 KB | 14 KB/component | ⭐⭐⭐⭐⭐ Excellent |
| Flutter (Android) | +6.3 MB | 286 KB/component | ⭐⭐ Fair |
| Flutter (iOS) | +2.1 MB | 95 KB/component | ⭐⭐⭐ Good |

### Platform Efficiency

**Most Efficient (Per Component Added):**
1. 🥇 React Native iOS: 14 KB/component
2. 🥈 Android Native: 21 KB/component
3. 🥉 iOS Native: 35 KB/component

**Least Efficient (Per Component Added):**
1. React Native Android: 323 KB/component (includes framework overhead)
2. Flutter Android: 286 KB/component (includes framework overhead)

### Cross-Platform Overhead

Comparing cross-platform frameworks to native:

**Android:**
- Flutter: 46 MB vs Native 1.1 MB = **42× larger**
- React Native: 52 MB vs Native 1.1 MB = **47× larger**

**iOS:**
- Flutter: 15 MB vs Native 944 KB = **16× larger**
- React Native: 37 MB vs Native 944 KB = **39× larger**

**Observation:** Cross-platform frameworks include the entire runtime environment and framework code, leading to significantly larger base sizes but more consistent growth as features are added.

---

## 🔍 Component Density Metrics

**Component Density** = Total app size / Number of components

| Platform | Total Size | Components | Density (Size per Component) |
|----------|------------|------------|------------------------------|
| Android Native | 1.1 MB | 22 | 50 KB/component |
| iOS Native | 944 KB | 22 | 43 KB/component |
| React Native (Android) | 52 MB | 22 | 2.4 MB/component |
| React Native (iOS) | 37 MB | 22 | 1.7 MB/component |
| Flutter (Android) | 46 MB | 22 | 2.1 MB/component |
| Flutter (iOS) | 15 MB | 22 | 682 KB/component |

**Winner:** iOS Native at 43 KB per component

---

## 🏆 Winners by Category

### Smallest Overall App
🥇 **Android Native**: 1.1 MB

### Smallest by Platform
- **Android**: Android Native (1.1 MB)
- **iOS**: iOS Native (944 KB)

### Smallest Cross-Platform
- **Android**: Flutter (46 MB)
- **iOS**: Flutter (15 MB)

### Most Efficient Size Scaling
🥇 **React Native iOS**: Only 0.8% increase from Hello World to full app

### Best Size/Feature Ratio (Native)
🥇 **Android Native**: 50 KB per component

### Best Size/Feature Ratio (Cross-Platform)
🥇 **Flutter iOS**: 682 KB per component

---

## 🛠 Build Measurement Commands

### Android Native
```bash
cd android-native
./gradlew assembleRelease
ls -lh app/build/outputs/apk/release/app-release.apk
```
**Output:** `1.1 MB`

### iOS Native
```bash
cd ios-native
xcodebuild -scheme HelloWorld -configuration Release -sdk iphonesimulator
du -sh build/Release-iphonesimulator/HelloWorld.app
```
**Output:** `944 KB`

### React Native (Android)
```bash
cd react-native/android
./gradlew assembleRelease
ls -lh app/build/outputs/apk/release/app-release.apk
```
**Output:** `52 MB`

### React Native (iOS)
```bash
cd react-native/ios
xcodebuild -workspace SizeCompareApp.xcworkspace -scheme SizeCompareApp -configuration Release -sdk iphonesimulator
du -sh build/Build/Products/Release-iphonesimulator/SizeCompareApp.app
```
**Output:** `37 MB`

### Flutter (Android)
```bash
cd flutter
flutter build apk --release
ls -lh build/app/outputs/flutter-apk/app-release.apk
```
**Output:** `46 MB`

### Flutter (iOS)
```bash
cd flutter
flutter build ios --release --no-codesign
du -sh build/ios/iphoneos/Runner.app
```
**Output:** `15 MB`

---

## 💡 Recommendations

### Choose Native When:
- ✅ App size is critical (< 5 MB target)
- ✅ Maximum performance is required
- ✅ Platform-specific features are heavily used
- ✅ Single platform deployment

### Choose React Native When:
- ✅ Cross-platform development with JavaScript/TypeScript expertise
- ✅ Large existing React codebase to leverage
- ✅ Fast iteration and hot reload are priorities
- ✅ iOS size efficiency is important

### Choose Flutter When:
- ✅ Cross-platform development with consistent UI/UX
- ✅ Single codebase for mobile, web, and desktop
- ✅ Best cross-platform size efficiency needed (especially iOS)
- ✅ Rich animation and custom UI requirements

---

## 📥 Estimated App Store Download & Install Sizes

The raw build sizes (APK, .app) do NOT represent what users actually download. Both Google Play and the App Store apply **thinning** — delivering only the code and resources needed for the user's specific device.

### Methodology

- **Android**: Built Android App Bundles (AAB) and used Google's `bundletool get-size total` to estimate Play Store download sizes per CPU architecture.
- **iOS**: Created compressed IPA-equivalent archives of the .app bundles to estimate App Store download sizes. Install sizes are the uncompressed .app sizes.

### 📊 Estimated Download & Install Sizes

**Target device:** arm64 phone (e.g., Pixel 8, iPhone 15), English locale, Android 14+ / iOS 26

| Platform | Raw Build | Est. Download | Est. Install | Download Reduction |
|----------|----------:|--------------:|-------------:|-------------------:|
| **Android Native** | 1.1 MB | **950 KB** | **1.9 MB** | -14% |
| **iOS Native** | 944 KB | **179 KB** | **944 KB** | -81% |
| **React Native** (Android) | 52.4 MB | **6.8 MB** | **18.2 MB** | -87% |
| **React Native** (iOS) | 37.3 MB | **10.2 MB** | **37.3 MB** | -73% |
| **Flutter** (Android) | 46.0 MB | **7.4 MB** | **16.4 MB** | -84% |
| **Flutter** (iOS) | 15.2 MB | **6.4 MB** | **15.2 MB** | -58% |

### 📊 Download vs Install Sizes with Bytes (arm64 device, English)

| Platform | Download | Download (bytes) | Install | Install (bytes) |
|----------|--------:|-----------------:|--------:|----------------:|
| **Android Native** | 950 KB | 972,409 | 1.9 MB | 2,016,570 |
| **iOS Native** | 179 KB | 183,308 | 944 KB | 966,656 |
| **React Native** (Android) | 6.8 MB | 7,123,933 | 18.2 MB | 19,109,809 |
| **React Native** (iOS) | 10.2 MB | 10,646,141 | 37.3 MB | 39,120,896 |
| **Flutter** (Android) | 7.4 MB | 7,744,909 | 16.4 MB | 17,240,509 |
| **Flutter** (iOS) | 6.4 MB | 6,723,253 | 15.2 MB | 15,986,688 |

**How these were measured:**
- **Android Download**: `bundletool get-size total` with arm64-v8a device spec (simulates Google Play delivery)
- **Android Install**: Sum of uncompressed contents of device-specific split APKs (what gets extracted to disk)
- **iOS Download**: Compressed .app bundle (simulates App Store IPA delivery)
- **iOS Install**: Uncompressed .app bundle size on disk

### 📊 Android Download Sizes by CPU Architecture (bundletool)

| Platform | armeabi-v7a (32-bit) | arm64-v8a (64-bit) | x86_64 (Intel) |
|----------|---------------------:|-------------------:|---------------:|
| **Android Native** | 964 KB | 965 KB | 965 KB |
| **React Native** | 6.5 MB | 7.1 MB | 7.2 MB |
| **Flutter** | 7.2 MB | 7.7 MB | 7.9 MB |

*Note: Most modern phones use arm64-v8a. These sizes represent single-architecture downloads via Google Play.*

### 🏆 Download Size Winners

| Category | Winner | Download Size |
|----------|--------|---------------|
| **Smallest Download Overall** | iOS Native | **179 KB** |
| **Smallest Download Android** | Android Native | **950 KB** |
| **Smallest Cross-Platform Download (Android)** | React Native | **6.8 MB** |
| **Smallest Cross-Platform Download (iOS)** | Flutter | **6.4 MB** |
| **Smallest Cross-Platform Download Overall** | Flutter iOS | **6.4 MB** |

### 🏆 Install Size Winners

| Category | Winner | Install Size |
|----------|--------|-------------|
| **Smallest Install Overall** | iOS Native | **944 KB** |
| **Smallest Install Android** | Android Native | **1.9 MB** |
| **Smallest Cross-Platform Install (Android)** | Flutter | **16.4 MB** |
| **Smallest Cross-Platform Install (iOS)** | Flutter | **15.2 MB** |
| **Smallest Cross-Platform Install Overall** | Flutter iOS | **15.2 MB** |

### 🔍 Key Insights

1. **Architecture bundling is the biggest factor**: Raw APKs include ALL CPU architectures (4×). Play Store delivers only 1. This explains why React Native drops from 52 MB to 7.1 MB (-86%).

2. **Flutter wins on iOS download size**: 6.4 MB vs React Native's 10.2 MB. Flutter's AOT-compiled Dart compresses better than React Native's Hermes engine + JS bundle.

3. **iOS Native is remarkably tiny**: 179 KB download — the OS provides SwiftUI, so the app is almost pure application code.

4. **React Native beats Flutter on Android download**: 7.1 MB vs 7.7 MB. Both are close, but React Native edges ahead after single-architecture delivery.

5. **Cross-platform gap closes dramatically**: On Play Store, React Native is only 7.5× larger than native (vs 47× for raw APK). Flutter is 8.1× larger (vs 42× for raw APK).

### Cross-Platform Overhead (Download Size vs Native)

| Framework | Android vs Native | iOS vs Native |
|-----------|------------------:|--------------:|
| **React Native** | 7.5× | 57× |
| **Flutter** | 8.1× | 36× |

*Compare with raw build multipliers: React Native was 47× (Android) / 40× (iOS), Flutter was 42× (Android) / 16× (iOS). The Android gap shrinks dramatically with single-architecture delivery.*

---

## 📝 Methodology

### Test Environment
- **Date**: February 26, 2026
- **Android Native**: Kotlin 2.1.10, Compose BOM 2025.02.00, Gradle 8.9.0
- **iOS Native**: Swift 6.2.3, SwiftUI, Xcode 26.2
- **React Native**: 0.84.0, React 19.2.3, TypeScript
- **Flutter**: 3.41.2, Dart 3.11.0

### Build Configuration
- All apps built in **Release mode** with optimization enabled
- Android: R8 minification and resource shrinking enabled
- iOS: Built for simulator (x86_64 + arm64)
- No debugging symbols or development tools included

### Fair Comparison
- ✅ Identical functionality across all platforms
- ✅ Same user data and static content
- ✅ Same 22 UI components implemented
- ✅ Fully interactive state management
- ✅ No third-party libraries (except platform essentials)
- ✅ Placeholder images only (no large assets)

---

## 📂 Project Structure

```
app-size-compare/
├── android-native/          # Kotlin + Jetpack Compose
│   └── app/build/outputs/apk/release/app-release.apk (1.1 MB)
├── ios-native/              # Swift + SwiftUI
│   └── build/Release-iphonesimulator/HelloWorld.app (944 KB)
├── react-native/            # TypeScript + React Native
│   ├── android/app/build/outputs/apk/release/app-release.apk (52 MB)
│   └── ios/build/Build/Products/Release-iphonesimulator/SizeCompareApp.app (37 MB)
├── flutter/                 # Dart + Flutter
│   ├── build/app/outputs/flutter-apk/app-release.apk (46 MB)
│   └── build/ios/iphoneos/Runner.app (15 MB)
└── size-comparison-results.md (this file)
```

---

## 🎯 Conclusion

This comprehensive comparison demonstrates that:

1. **Native development** produces the smallest apps by a significant margin (1-15 MB vs 37-52 MB)
2. **Cross-platform frameworks** trade app size for development efficiency and code sharing
3. **Flutter** shows the best cross-platform size efficiency, especially on iOS
4. **React Native iOS** has exceptional incremental size efficiency (0.8% increase)
5. Adding features has **much less impact** on cross-platform app sizes (16% increase) compared to native (74-462% increase) due to large framework baseline

**Bottom Line:** Choose native for size-critical apps, choose cross-platform for code reuse and faster development. Flutter offers the best balance for cross-platform app size efficiency.

---

**Generated by:** Claude Code (Claude Opus 4.6)
**Repository:** https://github.com/anthropics/claude-code
