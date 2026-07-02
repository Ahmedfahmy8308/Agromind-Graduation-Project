# Agromind Mobile App - Flutter Application

> **The Next-Generation, AI-Powered Mobile Interface for Modern Agriculture and Aquaculture.**

> [!TIP]
> **🚀 Production APK Download**: [https://agromind.ufuq-tech.com/mobile/releases/](https://agromind.ufuq-tech.com/mobile/releases/)  
> In production, the app points to the unified secure SSL domain API gateway: `https://agromind.ufuq-tech.com/`.

---

## 📑 Comprehensive Table of Contents

1. [Overview & Vision](#1-overview--vision)
2. [Key Architectural Decisions](#2-key-architectural-decisions)
3. [Tech Stack Deep Dive](#3-tech-stack-deep-dive)
4. [Complete Folder & File Structure](#4-complete-folder--file-structure)
5. [Core Features & Capabilities](#5-core-features--capabilities)
6. [Prerequisites & Environment Setup](#6-prerequisites--environment-setup)
7. [Installation & Getting Started](#7-installation--getting-started)
8. [App Configuration & Pubspec](#8-app-configuration--pubspec)
9. [State Management (Riverpod)](#9-state-management-riverpod)
10. [Routing & Navigation (GoRouter)](#10-routing--navigation-gorouter)
11. [Hardware Integration (Camera & GPS)](#11-hardware-integration-camera--gps)
12. [API & Microservices Connectivity](#12-api--microservices-connectivity)
13. [Local Storage & Caching](#13-local-storage--caching)
14. [UI/UX Design System & Theming](#14-uiux-design-system--theming)
15. [Permissions & Privacy](#15-permissions--privacy)
16. [Security Considerations](#16-security-considerations)
17. [Performance Optimization](#17-performance-optimization)
18. [Testing Methodology](#18-testing-methodology)
19. [Deployment & Release Pipeline (CI/CD)](#19-deployment--release-pipeline-cicd)
20. [Troubleshooting & FAQ](#20-troubleshooting--faq)
21. [License & Copyright](#21-license--copyright)

---

## 1. Overview & Vision

The **Agromind Mobile App** is a highly responsive, natively compiled application built for iOS and Android using the Flutter framework. It places the vast computational power of the Agromind AI ecosystem directly into the hands of farmers, agronomists, and field operators. While the Web Dashboard is built for deep analytics and management, the Mobile App is engineered for rapid field diagnostics, real-time weather monitoring, and on-site AI assessments using the device's camera and GPS.

Through seamless integration with the Agromind backend microservices (Core API, AI API, and LLM API), the app provides an unrivaled mobile experience that bridges the gap between deep learning insights and on-the-ground agricultural operations.

---

## 2. Key Architectural Decisions

To ensure optimal performance and code maintainability, the mobile application strictly adheres to the following structural paradigms:

### Feature-First Folder Structure
Rather than organizing the app by layer (e.g., all models together, all views together), the codebase is organized by feature (e.g., `features/auth`, `features/weather`, `features/crop_disease`). This highly modular approach prevents spaghetti dependencies and aligns with clean architecture principles.

### Reactive State Management
By utilizing `Riverpod`, the app totally abandons legacy, error-prone state management (like `setState` or basic `Provider`). Riverpod allows compile-time-safe dependency injection, effortless asynchronous data handling (via `AsyncValue`), and reactive UI updates without deep widget tree traversals.

### Declarative Routing
`GoRouter` is strictly implemented over traditional `Navigator.push`. This provides a stable base for deep linking, parameterized routing, and nested navigation shells, essential for complex app flows spanning onboarding, authentication, and core dashboard usage.

---

## 3. Tech Stack Deep Dive

The technological foundation of the Agromind app relies on stable, widely supported Flutter packages.

#### Framework & Language
- **Flutter SDK**: The overarching cross-platform framework.
- **Dart 3.7+**: Powering the logic with exhaustive pattern matching, records, and 100% sound null safety.

#### Core Libraries
- **Flutter Riverpod (^2.3.6)**: Advanced state management and Dependency Injection.
- **GoRouter (^14.8.1)**: Declarative, URL-based routing architecture.
- **Http (^1.1.0)**: Standardized HTTP requests targeting backend APIs.

#### Hardware & Native Capabilities
- **Image Picker (^1.0.4)**: Interfacing natively with Android/iOS camera pipelines and gallery storage to capture high-definition crop and fish imagery.
- **Geolocator (^13.0.2)** & **Geocoding (^3.0.0)**: Securing real-time GPS coordinates and resolving them into human-readable locations (Reverse Geocoding) for weather and environmental context.

#### Storage & UI Essentials
- **Shared Preferences (^2.3.0)**: Managing lightweight persistent states (like JWT tokens, App Themes, Onboarding completion flags).
- **Google Fonts (^6.1.0)**: Dynamic fetching or embedding of curated typography to match the brand identity perfectly.
- **Font Awesome Flutter (^10.8.0)**: A vast iconography layout for diverse agricultural data points.

---

## 4. Complete Folder & File Structure

The project conforms strictly to an organized structure within the `lib/` directory:

```text
mobile/
├── android/                   # Native Android OS configurations
├── ios/                       # Native iOS OS configurations (Podfile, Info.plist)
├── assets/                    # Local binary assets
│   ├── images/                # Backgrounds, Launch Icons, Onboarding illustrations
│   └── fonts/                 # (Optional) Pre-downloaded font variants
├── pubspec.yaml               # Package manifests and dependency registry
├── analysis_options.yaml      # Dart Linter rules
└── lib/
    ├── main.dart              # Global entry point and ProviderScope wrapper
    ├── core/                  # Core mechanics shared across the application
    │   ├── theme/             # Global AppTheme (Colors, TextStyles)
    │   ├── network/           # API Clients, Interceptors, HTTP wrappers
    │   ├── utils/             # Constants, formatters, and utility functions
    │   ├── router/            # GoRouter configurations and Route boundaries
    │   └── providers/         # Global Riverpod state (e.g., AuthState)
    ├── features/              # The bulk of application functionality
    │   ├── auth/              # Registration, Login, Token management
    │   ├── dashboard/         # Main hubs, bottom navigation structures
    │   ├── diagnostics/       # The AI Computer Vision inference screens
    │   │   ├── crop/          # Specific logic for plants
    │   │   └── aqua/          # Specific logic for fish/shrimp
    │   ├── weather/           # Geolocator integrations and forecasting UI
    │   └── chat/              # LLM Conversational interface
    └── widgets/               # Truly generic widgets (Custom Buttons, TextFields)
```

---

## 5. Core Features & Capabilities

- **Field Computer Vision Integration**: Uses the `image_picker` to snap photos of diseased crops directly in the field. The image is converted entirely into bytes and piped to the FastAPI endpoints.
- **Location-Aware Weather Matrix**: Instantly polls the `geolocator` when the app opens to pull ultra-local, hyper-precise meteorological predictions via coordinates.
- **Interactive Agromind LLM Assistant**: A beautifully designed chat interface permitting farmers to converse natively with the system regarding crop rotations, AI suggestions, and historical agricultural data.
- **Secure Token Handshake**: Local tokens are persisted using `shared_preferences`, and all network requests possess interception headers for JWT validation.
- **Adaptive Launcher Icons**: Dynamically configured via `flutter_launcher_icons` to match Android adaptive structures flawlessly.

---

## 6. Prerequisites & Environment Setup

To begin development, specific native SDKs are required:

- **Flutter SDK**: Ensure you are running globally installed Flutter (Stable Channel preferably).
- **Android Studio / SDK**: With appropriate Android Emulators (SDK >= 21).
- **Xcode (Mac Only)**: Required if attempting compilation for iOS targets natively.
- **CocoaPods**: Necessary for compiling iOS dependency trees.

### Running Flutter Doctor
Ensure everything is marked successfully by running:
```bash
flutter doctor -v
```

---

## 7. Installation & Getting Started

1. **Verify Location**:
   Ensure you are in the `mobile` directory.
   ```bash
   cd mobile
   ```

2. **Acquire Packages**:
   Automatically resolve the `pubspec.yaml` graph dependencies:
   ```bash
   flutter pub get
   ```

3. **Deploy to Device**:
   Boot your Emulator or connect a physical phone (with USB Debugging checked) and execute:
   ```bash
   flutter run
   ```

---

## 8. App Configuration & Pubspec

The `pubspec.yaml` holds the versioning paradigm:
`version: 1.0.0+1`
- `1.0.0` translates to the user-facing readable version.
- `+1` represents the absolute build integer, which must increment monotonically upon hitting Google Play or App Store Connect.

**Launcher Icons Configuration:**
Automatically rebuild launcher icons via terminal if the logo changes:
```bash
flutter pub run flutter_launcher_icons
```

---

## 9. State Management (Riverpod)

A colossal architectural decision.
- **Providers**: Basic values or asynchronous calls (`FutureProvider` for API calls).
- **Notifiers**: Utilizing `Notifier` or `AsyncNotifier` to handle complex states, like loading authentications or verifying image upload progressions.
- **UI Connectivity**: Widgets extend `ConsumerWidget` or utilize `ConsumerStatefulWidget` to `ref.watch()` dependencies optimally.

```dart
// Example concept
final weatherProvider = FutureProvider.autoDispose<WeatherModel>((ref) async {
  final pos = await ref.watch(locationProvider.future);
  return ApiClient.fetchWeather(pos.latitude, pos.longitude);
});
```

---

## 10. Routing & Navigation (GoRouter)

`GoRouter` serves as the singular source of truth for URL traversal.
- Handles redirects natively (e.g., Redirecting a user seamlessly to `/login` if `AuthNotifier` dictates no JWT exists).
- Employs deep-linking configurations handling incoming Android App Links transparently.
- Exposes `context.go('/path')` to clear the stack, or `context.push('/path')` to stack hierarchically.

---

## 11. Hardware Integration (Camera & GPS)

- **ImagePicker**: Handled inside `features/diagnostics`. Resolves permissions autonomously on newer Android APIs. Used heavily for pushing crop images to `FastAPI` (AI API).
- **Geolocator**: Calculates distances, requests "While In Use" permissions heavily gated through the OS level privacy contexts, and requires explicit XML/Manifest outlines.

---

## 12. API & Microservices Connectivity

All remote connectivity relies on an abstraction layered over the `http` module.

**Environment Configurations**:
Depending on the build flavor, Base URLs point to dynamic IP instances:
- Core API: Manages the RBAC and generic user data.
- AI API: Targets deep learning processes (YOLOv8 bindings).
- LLM API: Pipes directly into the multi-turn conversational NLP endpoints.

---

## 13. Local Storage & Caching

The app employs `shared_preferences` predominantly for non-critical, lightweight asynchronous persistency.
- **Onboarding Flags**: Determining if the `isFirstLaunch` schema equals true.
- **Localization/Theming**: Saving the user target language or Dark/Light mode preference natively.

---

## 14. UI/UX Design System & Theming

- **Material 3 Design**: Fully enforced leveraging the `useMaterial3: true` tag in the root initialization map.
- **Color Palettes**: Highly saturated agricultural greens merging harmoniously against deep dark surfaces or crisp light cards.
- **Typography**: Instanced by `GoogleFonts`. Specifically mapped text themes dictate overarching app-wide uniform styling without redundant widget-level adjustments.

---

## 15. Permissions & Privacy

### Android Specifics (`AndroidManifest.xml`)
Required bounds for hardware constraints:
```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
```

### iOS Specifics (`Info.plist`)
Strict justification matrix mapping:
```xml
<key>NSCameraUsageDescription</key>
<string>Required to diagnose crop diseases natively.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Required to establish real-time regional weather insights.</string>
```

---

## 16. Security Considerations

- App traffic heavily necessitates TLS (HTTPS) endpoints across all networking constraints.
- Sensitive environment variables are omitted from Git architecture tracking.
- Null-safety implementations block null-pointers during runtime, vastly enhancing crash resilience.

---

## 17. Performance Optimization

- **Const Constructors**: Widgets inject `const` relentlessly everywhere to prevent deep React-style paint invalidations during `build()` methods.
- **Image Caching**: Images loaded via network layers are persistently cached off-thread.
- **Async Iteration**: Riverpod automatically kills unlistened state nodes mapping memory intelligently (e.g. `autoDispose`).

---

## 18. Testing Methodology

- **Widget Testing**: Ensuring precise logic flows (Form inputs validate correctly, Routing shifts accordingly).
- **Provider Scopes**: Riverpod states can be natively overridden internally inside the test scaffold ensuring total API isolation/mocking seamlessly through `ProviderContainer`.

---

## 19. Deployment & Release Pipeline (CI/CD)

1. **Android Configuration**:
   A defined `key.jks` Keystore must orchestrate App-signing prior to bundle deployment (`app-release.aab`).
   ```bash
   flutter build appbundle --release
   ```
2. **iOS Configuration**:
   Mandates extensive App Store Connect provisioning profiles mapping bundle identifiers uniformly via XCode `Archive` mechanics.

---

## 20. Troubleshooting & FAQ

- **Symptom: Blank screen / Image Picker crashes**
  *Solution*: iOS heavily mandates `Info.plist` Camera Permissions. Ensure they exist. Android may require runtime requests natively checked before execution.
  
- **Symptom: HTTP / SocketException Errors**
  *Solution*: On the Android emulator, `localhost` maps to `10.0.2.2`. Targeting generic `localhost:5000` inside your API constants will infinitely fail. Update your constants.

- **Symptom: CocoaPods errors out during `flutter run`**
  *Solution*: Traverse into `/ios` and delete `Podfile.lock`, then run `pod install --repo-update`.

---

## 21. License & Copyright

**Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University**

Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb

This intellectual property is strictly protected. Unauthorized use, distribution, scaling, or commercial reproduction is explicitly prohibited without absolute written consent.