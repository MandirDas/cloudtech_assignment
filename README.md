<div align="center">
  <img src="assets/logo/app_logo.png" width="150" alt="Nexus Logo">
  <h1>Nexus Directory</h1>
</div>

A modern, functional Flutter application that displays a list of users fetched from the JSONPlaceholder API. It features a stunning UI, fluid animations, and a well-architected codebase.

---

## 🎯 Task Highlights (Completed)

### Features Completed:
- ✅ **Display the list of users** on the main screen.
- ✅ **Detail Screen**: When a user taps on a list item, opens a detail screen showing the user’s information (Address, Company, Contact Info).
- ✅ **Search Feature**: Implemented a real-time reactive search feature to filter users by name and email.
- ✅ **Pull-to-refresh**: Added pull-to-refresh functionality using `RefreshIndicator` to reload the data from the server.
- ✅ **Properly handle loading, empty, and error states**: 
  - **Loading**: Displays a premium silver-gradient skeleton loading structure.
  - **Empty**: Shows an intuitive empty state when no search results match.
  - **Error**: Catches errors securely and displays an animated error UI instead of breaking.

### Technical Requirements Met:
- ✅ **Flutter and Dart**: Built entirely in standard Flutter/Dart.
- ✅ **State Management**: Implemented using `flutter_bloc` mapping precise Events (`FetchUsers`, `RefreshUsers`, `SearchUsers`) to precise States (`UserLoading`, `UserLoaded`, `UserError`).
- ✅ **Clean and Organized Structure**: Features are heavily segregated using feature-based architecture pattern.
- ✅ **Reusable Widgets**: Abstract components extracted out organically (e.g., `UserListItem`, `AnimatedErrorCharacter`).
- ✅ **Simple, Clean, Functional UI**: Emphasized a modern aesthetic utilizing white space, shadows, circular aesthetics, and smooth transitions.

---

## ✨ Extra Enhancements (Going Above & Beyond)

1. **Premium Application Branding & Splash Screen**
   - Generated a sleek, modern, abstract node vector logo (Nexus).
   - Implemented a true native splash screen for both Android and iOS that preserves through Flutter initialization, providing a flawless, 0-glitch start sequence.
2. **Advanced Shimmer Loading (Skeleton UI)**
   - Abandoned standard circular spinners in favor of a detailed, animated skeleton-frame loading experience leveraging `flutter_animate`, utilizing an elegant silver-shine scanning effect.
3. **Hero Image/Avatar Animations**
   - Wrapped user avatars inside transparent `Material` & `Hero` widgets allowing the avatars to "fly" directly from the list page into the detail app bar dynamically at 60fps without text rendering glitches.
4. **Animated Custom Error Architecture**
   - Rather than just simple text, network anomalies prompt an exclusive, bouncing, blinking robot character built cleanly inside Flutter utilizing `flutter_animate` to capture user feedback beautifully.
5. **Modernized UI Toolkit**
   - Utilizes `SliverAppBar` with deep purple/blue gradients instead of flat app bars.
   - Built with Google Fonts (`Inter` text styling) for maximum typography legibility.

---

## 🏗 Architecture & Networking

The codebase relies on a **Feature-based Clean Architecture** subset. While pure clean-architecture introduces unnecessary bloat (like extraneous `UseCases` and domain `Entities`) for small scope apps, this structure maintains absolute separation of concerns:

```
lib/
├── core/
│   ├── error/failures.dart         # Standardized Error handling objects
│   ├── network/dio_client.dart     # Centralized Dio HTTP Client
│   └── theme/app_theme.dart        # Native ThemeData properties
│
├── features/users/
│   ├── data/
│   │   ├── datasources/UserRemoteDataSource  # API layer
│   │   ├── models/User                       # JSON Parsing mapping
│   │   └── repositories/UserRepository       # State repository bridging
│   │
│   └── presentation/
│       ├── bloc/UserBloc           # Core BLoC components linking UI to Data
│       ├── pages/UsersPage         # Main visual components
│       ├── widgets/UserListItem    # Reusable modular UI building blocks
│
└── main.dart                       # App Root & Primitive Dependency Injection
```

### Centralized Networking (`Dio`)
All API calls pass through `lib/core/network/dio_client.dart`. 
- Providing a **centralized configuration** for `BaseUrl`.
- Utilizing **global timeouts** (Receive & Connect limits).
- Ensuring headers are standardized (JSON/Accept). 
The `UserRemoteDataSource` layer parses exact network codes (e.g. 500, 501, or connection timeouts) to render friendly `ServerFailure` abstractions directly to the BLoC.

---

## 🛠 Prerequisites

Before running the application, ensure your development environment satisfies the following version constraints used during development:
- **Flutter SDK**: `3.35.0` (Dart `3.9.0`)
- **Java JDK**: `21.0.7`
- **Kotlin**: `2.1.0`
- **Gradle**: `8.12`

---

## 🏃 How to Run the Project

1. **Clone & Setup**:
   ```bash
   git clone <repo-url>
   cd cloudtech
   ```
2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
3. **Run Application**:
   Execute on an iOS/Android Simulator, or a connected physical device:
   ```bash
   flutter run
   ```

---

## 🤔 Assumptions Made During Development

- **No Local Caching Required**: Data is requested universally from the network upon boot or refresh. State is housed strictly in BLoC's memory cache while the application lives. (Tools like Hive or drift were excluded to honor the "simple but clean" requirement).
- **No External Image URLs Available**: Because JSONPlaceholder does not return actual user profile picture URLs, the app programmatically generates avatars based on a gradient background and the User's first initial to maintain the modern aesthetic without relying on slow external image generator APIs.
- **Dependency Injection Frameworks Prohibited Bloat**: Packages like `get_it` or `injectable` are typically best-practice, but for a one-feature application, simple constructor-based DI was manually wired inside `main.dart` to maximize readability and minimize boilerplate.
