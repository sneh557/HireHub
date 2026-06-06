# HireHub 🚀

HireHub is a production-ready, high-fidelity Flutter job-board application designed with a premium, award-winning dark UI inspired by Awwwards.com and Dribbble.com aesthetics. It pulls live job listings from the Arbeitnow API and presents them using responsive search filtering, interactive filter chips, bookmark counts, and hero page transitions.

---

## 🎨 UI Design System

HireHub incorporates a bespoke dark theme mapping high-contrast neon accents, glassmorphic structures, and smooth micro-animations.

### Color Palette (Premium Dark Theme)
*   **Background:** `#0A0A0F` (deep near-black)
*   **Surface:** `#15151D` (elevated card shapes)
*   **Surface Variant:** `#1E1E28` (interactive search inputs)
*   **Primary Accent:** `#C7FF3D` (electric lime)
*   **Secondary Accent:** `#7C3AED` (vibrant purple)
*   **Heart Active:** `#FF3D71` (crimson red)
*   **Text Primary / Secondary / Muted:** `#FFFFFF` / `#9CA3AF` / `#6B7280`
*   **Borders:** `#2A2A35`

### Typography
*   **Font Family:** Google Fonts → **Space Grotesk** (display & headings), **Inter** (body & information details)
*   **Headline Large:** 32sp, weight 700, letter-spacing -1.0
*   **Headline:** 24sp, weight 600
*   **Title:** 18sp, weight 600
*   **Body:** 14sp, weight 400, line-height 1.6
*   **Caption:** 12sp, weight 500, uppercase tracking 1.2

### Aesthetics & Micro-interactions
*   **Corners:** 20px (cards), 16px (buttons), 14px (inputs), 999px (pills)
*   **Glassmorphism:** Back buttons, bookmark actions, and the bottom apply bar are styled with `BackdropFilter` 20px blur and semi-transparent white/dark boundaries.
*   **Animations:** Staggered list view entry transitions using `flutter_animate` (50ms stagger delays) and scale-animated bookmark hearts.
*   **Haptic Feedback:** Light haptic impacts (`HapticFeedback.lightImpact()`) attached to all primary click triggers.

---

## 🧠 Architecture & State Management

The app strictly follows GetX architecture rules, segregating modules into independent files for controllers, views, and sub-widgets.

```text
lib/
├── main.dart
└── app/
    ├── core/
    │   ├── theme/
    │   │   ├── app_colors.dart
    │   │   ├── app_text_styles.dart
    │   │   └── app_theme.dart
    │   └── constants/
    │       └── api_constants.dart
    ├── data/
    │   ├── models/
    │   │   └── job_model.dart
    │   └── services/
    │       └── job_service.dart
    ├── modules/
    │   ├── dashboard/
    │   │   ├── controllers/dashboard_controller.dart
    │   │   ├── views/dashboard_view.dart
    │   │   └── widgets/
    │   │       ├── job_card.dart
    │   │       ├── search_bar_widget.dart
    │   │       ├── shimmer_loader.dart
    │   │       └── error_view.dart
    │   └── detail/
    │       ├── controllers/detail_controller.dart
    │       ├── views/detail_view.dart
    │       └── widgets/
    │           ├── apply_button.dart
    │           └── detail_header.dart
    └── routes/
        ├── app_pages.dart
        └── app_routes.dart
```

*   **Decoupled State:** Absolutely no inline `setState` is used for network/API states. All reactive mutations utilize Rx Observables (`RxList`, `RxBool`, `RxSet`, etc.) inside controllers.
*   **Network Resilience:** Defended against internet connectivity dropouts using a try-catch pattern that presents an `ErrorView` with a Lime CTA retry button.
*   **Type-Safe Serializations:** Raw payloads map to a strictly-typed custom model footprint named `JobModel`.
*   **Debounced Search:** Querying is debounced by 300ms using the GetX `debounce` worker monitoring the `searchQuery` observable.

---

## 🛠 Setup & Run Instructions

Follow these steps to set up and run the project locally.

### Prerequisites
*   Flutter SDK (v3.10+ recommended) installed.
*   An Android/iOS simulator or physical test device.

### 1. Retrieve Packages
Fetch the library dependencies (GetX, http, google_fonts, cached_network_image, shimmer, flutter_animate, flutter_html):
```bash
flutter pub get
```

### 2. Run Static Analysis
Verify code syntax integrity:
```bash
flutter analyze
```

### 3. Run Unit Tests
Run the unit tests verifying model deserialization and time-ago formatting:
```bash
flutter test
```

### 4. Run App
Start the development server and run on the connected test device:
```bash
flutter run
```
