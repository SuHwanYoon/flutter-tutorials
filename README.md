# 📱 Flutter Tutorial

A Flutter project demonstrating core UI components, state management with `ValueNotifier`, dynamic dark/light theme switching, and seamless navigation flows.

---

## 📸 Screenshots

| Login / Welcome | Home | Settings |
| :---: | :---: | :---: |
| <img src="./docs/screenshots/login_page.png" width="240" /> | <img src="./docs/screenshots/home_page.png" width="240" /> | <img src="./docs/screenshots/settings_page.png" width="240" /> |

| Profile (Dark Mode) | Profile (Light Mode) |
| :---: | :---: |
| <img src="./docs/screenshots/profile_page.png" width="240" /> | <img src="./docs/screenshots/profile_page_white.png" width="240" /> |

---

## ✨ Key Features

- **🌗 Dynamic Theme Switching**: Seamlessly toggle between Light and Dark themes across the entire app using `ValueNotifier` and `ValueListenableBuilder`.
- **🖱️ Custom Drag-to-Scroll Behavior**: Configured custom `AppScrollBehavior` to support mouse and trackpad drag scrolling for web and desktop environments.
- **🧭 Navigation & Routing**:
  - `Navigator.push`: Navigate to sub-screens such as Settings.
  - `Navigator.pushReplacement`: Clear route history on Login and Logout transitions.
- **🎨 Material 3 Widgets Showcase**:
  - Floating SnackBar, DropdownButton, CheckboxListTile, SwitchListTile, Slider, and various button variants (Filled, Outlined, Text, ElevatedButton).
- **🖼️ Styled Hero Components**: Responsive banner with color blend styling (`BlendMode.lighten`).

---

## 📂 Project Structure

```tree
flutter_tutorial/
├── docs/
│   └── screenshots/          # Screenshots for documentation and README
├── lib/
│   ├── data/
│   │   └── notifiers.dart    # Global state management using ValueNotifier
│   ├── views/
│   │   ├── pages/            # App screens (Welcome, Home, Profile, Settings)
│   │   ├── widgets/          # Reusable UI widgets (HeroWidget, NavbarWidget)
│   │   └── widget_tree.dart  # Root navigation shell & AppBar
│   └── main.dart             # App entry point & theme configuration
└── pubspec.yaml
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or higher)
- Dart SDK

### Installation & Run

```bash
# 1. Clone the repository and install dependencies
flutter pub get

# 2. Run the application
flutter run
```
