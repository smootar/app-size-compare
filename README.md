# App Size Compare

A comprehensive comparison of mobile app sizes across native and cross-platform frameworks for Android and iOS. This project includes **two app versions** to measure both baseline framework overhead and real-world scaling with features:

1. **Hello World**: Minimal apps to measure baseline framework size
2. **Profile & Settings**: Full-featured apps with 22 UI components to measure how size scales with functionality

## 📊 Quick Results

### Full-Featured App (Profile & Settings with 22 Components)

| Platform | App Size | vs Native |
|----------|----------|-----------|
| **Android Native** | **1.1 MB** | — |
| **iOS Native** | **944 KB** | — |
| React Native (Android) | 52 MB | 47× larger |
| React Native (iOS) | 37 MB | 39× larger |
| Flutter (Android) | 46 MB | 42× larger |
| Flutter (iOS) | 15 MB | 16× larger |

**📄 See [size-comparison-results.md](./size-comparison-results.md) for the complete analysis.**

## The Apps

### Hello World (Baseline)
All six apps display centered "Hello World" text on a blank screen — nothing more.

### Profile & Settings (Full-Featured)
All apps include identical functionality with 22 UI components:
- 3-tab navigation (Profile, Settings, Gallery)
- Profile card with image, text, buttons
- Activity list (scrollable)
- Text inputs with state management
- Switches, checkboxes, slider controls
- Progress indicators
- Image grid (3×2 gallery)
- Floating action button
- Bottom sheet modal
- Alert dialogs
- Full interactivity and state management

| Directory | Framework | Language | Platform |
|-----------|-----------|----------|----------|
| `android-native/` | Jetpack Compose | Kotlin | Android |
| `ios-native/` | SwiftUI | Swift | iOS |
| `flutter/` | Flutter 3.41.2 | Dart | Android + iOS |
| `react-native/` | React Native 0.84.0 | TypeScript | Android + iOS |

## Size Comparison: Hello World (Baseline)

### Results

| App | Platform | Build Type | Size | Human |
|-----|----------|------------|-----:|:------|
| **Android Native** (Kotlin + Compose) | Android | Release APK (R8 minified) | 648,537 B | **633 KB** |
| **iOS Native** (Swift + SwiftUI) | iOS | Release .app | 172,261 B | **168 KB** |
| **Flutter** | Android | Release APK | 41,593,202 B | **39.7 MB** |
| **Flutter** | iOS | Release .app | 13,562,491 B | **12.9 MB** |
| **React Native** | Android | Release APK (R8 minified) | 47,071,229 B | **44.9 MB** |
| **React Native** | iOS | Release .app | 38,496,901 B | **36.7 MB** |

### Size Multipliers vs Native

| Framework | Android vs Native | iOS vs Native |
|-----------|------------------:|--------------:|
| **Flutter** | 64x | 79x |
| **React Native** | 73x | 224x |

### Visual Comparison

```
Android (Release APK):
  Native (Compose) ▎ 633 KB
  Flutter           ████████████████████████████████████████████████████████████████ 39.7 MB
  React Native      ████████████████████████████████████████████████████████████████████████████ 44.9 MB

iOS (Release .app):
  Native (SwiftUI)  ▎ 168 KB
  Flutter           █████████████████████████████████████ 12.9 MB
  React Native      ██████████████████████████████████████████████████████████████████████████████████████████████████████████ 36.7 MB
```

## Key Takeaways

### Hello World Baseline
- **iOS Native is the smallest** at 168 KB. SwiftUI has essentially zero framework overhead since it ships as part of the OS.
- **Android Native is very lean** at 633 KB. Jetpack Compose libraries are bundled in the APK, but R8 strips unused code aggressively.
- **Flutter is smaller than React Native** on both platforms, especially iOS (12.9 MB vs 36.7 MB). Flutter compiles Dart to native ARM code, while React Native bundles the Hermes JavaScript engine.
- **React Native is the largest** at 44.9 MB (Android) and 36.7 MB (iOS), primarily due to the Hermes JS engine, React runtime, native bridge, and Yoga layout engine.
- **Cross-platform frameworks add 40–224x overhead** over native for a zero-functionality app. This is the baseline cost of the runtime before any application code is written.

### Profile & Settings (Full App)
- **Native apps scale efficiently**: Adding 22 components increased size by 467-776 KB (74-462%)
- **Cross-platform apps scale better**: Only 16% increase from Hello World due to large framework baseline already included
- **Flutter is most efficient cross-platform**: 46 MB (Android) and 15 MB (iOS) — smallest cross-platform option
- **React Native iOS shows exceptional scaling**: Only 0.8% size increase (300 KB) from Hello World to full app
- **Size per component**: Native apps average 21-35 KB/component, cross-platform averages 14 KB to 323 KB/component depending on platform

**📊 Full analysis with detailed metrics: [size-comparison-results.md](./size-comparison-results.md)**

## Build Details

### Android Native
- **SDK**: API 36.1 (compileSdk + targetSdk)
- **Compose BOM**: 2025.02.00
- **Kotlin**: 2.1.10
- **R8/ProGuard**: Enabled with minification and resource shrinking
- **Signed**: Release keystore

### iOS Native
- **Xcode**: 26.2
- **Swift**: 6.2.3
- **Target**: iOS 26.0
- **Configuration**: Release for simulator (iphonesimulator SDK)

### Flutter
- **Flutter**: 3.41.2 (stable channel)
- **Dart**: 3.11.0
- **Android**: Release APK with tree-shaking
- **iOS**: Release build for device (no codesign) — Flutter does not support release builds for simulator

### React Native
- **React Native**: 0.84.0
- **Engine**: Hermes
- **Node.js**: 25.6.1
- **Android**: Release APK with R8 minification and resource shrinking
- **iOS**: Release configuration for simulator (iphonesimulator SDK)

## Notes

- The iOS native and React Native iOS sizes are measured from simulator builds (x86_64 + arm64). The Flutter iOS size is from a device release build (arm64 only), which is actually a fairer representation of real-world app store size.
- Android APK sizes include all ABI architectures. Using App Bundles (AAB) instead of APKs would reduce download sizes for cross-platform frameworks significantly since users only download their device's architecture.
- These measurements represent the **floor** — the minimum size before any application logic, assets, or third-party dependencies are added.

## How to Build

### Prerequisites
- macOS with Xcode 26+
- Android SDK (API 36.1) with emulator
- Node.js 25+ and npm
- Flutter 3.41+
- CocoaPods
- Java 17

### Android Native
```bash
cd android-native
./gradlew assembleRelease
# APK: app/build/outputs/apk/release/app-release.apk
```

### iOS Native
```bash
cd ios-native
xcodebuild -project HelloWorld.xcodeproj -scheme HelloWorld \
  -configuration Release -sdk iphonesimulator \
  -derivedDataPath build clean build
# .app: build/Build/Products/Release-iphonesimulator/HelloWorld.app
```

### Flutter
```bash
cd flutter
flutter build apk --release        # Android
flutter build ios --release --no-codesign  # iOS
```

### React Native
```bash
cd react-native
cd android && ./gradlew assembleRelease  # Android APK
cd ../ios && pod install && xcodebuild \
  -workspace SizeCompareApp.xcworkspace \
  -scheme SizeCompareApp -configuration Release \
  -sdk iphonesimulator -derivedDataPath build clean build  # iOS
```
