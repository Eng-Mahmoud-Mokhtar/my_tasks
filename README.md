<div align="center">

<img src="https://play-lh.googleusercontent.com/7qoZF1aRleXaLVxuZj5zHoCIxdNXbbAjBMDsHMvATH-pxkf51hvBIujp3VceP1lYZCZk-PcUI6dyWdtx2iEC2g=w240-h240" alt="My Tasks icon" width="120" height="120" style="border-radius: 24px;" />

# My Tasks

**Log your daily activities — and never forget what matters.**

A clean, fast and distraction‑free daily task app built with Flutter.
No sign‑up. No ads. No data collected.

<a href="https://play.google.com/store/apps/details?id=com.mahmoudmokhtar.mytasks">
  <img src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" alt="Get it on Google Play" height="80" />
</a>

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.9-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android&logoColor=white)
![Version](https://img.shields.io/badge/version-1.0.1-4F46E5)
![Google Play](https://img.shields.io/badge/Google%20Play-Live-414141?logo=googleplay&logoColor=white)
![Ads](https://img.shields.io/badge/Ads-None-success)

</div>

---

## About

**My Tasks** is a lightweight daily‑activity logger that helps you write down everything you plan to do today, so nothing slips your mind. Open the app, jot down a task in a second, tick it off when it's done, and watch your daily progress fill up.

The app is **live on Google Play** and was designed around three principles:

- **Simplicity** – one screen, one purpose, zero learning curve.
- **Privacy** – no account, no tracking, no data shared with third parties.
- **Clean code** – a small, well‑structured Flutter codebase that is easy to read and extend.

## Screenshots

<div align="center">
<table>
  <tr>
    <td><img src="https://play-lh.googleusercontent.com/5DMZ00zr9sTKSOfFdin8VVSGupyDIxcjag_ibkmqp2LqnoUHwp9Or4IY1_P0YrjvqUw4f5Z5l1cXPz0ev3GS-_Q=h720" width="200" alt="Screenshot 1" /></td>
    <td><img src="https://play-lh.googleusercontent.com/8HVcfeyy0LuqhA1kO1UW_O629sb4HZQ1JxXy99JzfPyMdAwpV7VvzVgT2ZD6WxdYVNWZHTbHEURj6LT696xXnxQ=h720" width="200" alt="Screenshot 2" /></td>
    <td><img src="https://play-lh.googleusercontent.com/LSsc2J-9kwvsT-Qs3c8Wg2eRrLn6t626PpBZEahhcx9lA_tJXZ9ivrzSbgtrq2eRgOZHpXW964-732ZMD2Mhuw=h720" width="200" alt="Screenshot 3" /></td>
  </tr>
  <tr>
    <td><img src="https://play-lh.googleusercontent.com/duGpa3fAif56-HLzGtSLpd4sG-LE02u8cWzRg_BBOqWgIKYjlzBNgrMxNq3-hn3J3vi7iT6iuF7AAuXkhtvI=h720" width="200" alt="Screenshot 4" /></td>
    <td><img src="https://play-lh.googleusercontent.com/US-wIV3FBHK2SfivkXOuxbCalf2sY3hW5jZBsIs0yWZc5JykqQenW0Cz3G-e4XqzJPiLY5HcX902ifTGvcSZOvw=h720" width="200" alt="Screenshot 5" /></td>
    <td></td>
  </tr>
</table>
</div>

## Features

| Feature | Description |
|---|---|
| **Quick add** | Add a new task in seconds from a clean bottom sheet. |
| **Mark as done** | Tap a task to complete it, with a smooth strike‑through animation. |
| **Swipe to delete** | Swipe a task to the left to remove it instantly. |
| **Daily progress** | A live progress bar and counter show how much of your day is done. |
| **Light & dark mode** | Switch themes with one tap to match your style. |
| **Material 3 design** | Modern, responsive UI that adapts to every screen size. |
| **Private by design** | No account, no ads, no data collected. |

## Project Structure

The codebase follows **clean code** practices: small single‑responsibility files, immutable models, and reusable widgets separated from screens.

```
lib/
├── main.dart                  # Entry point
├── app/
│   └── app.dart               # MaterialApp, themes & theme switching
├── models/
│   └── todo.dart              # Immutable Todo model (copyWith)
├── screens/
│   └── home_screen.dart       # Main screen: list, progress & state
└── widgets/
    ├── add_todo_sheet.dart    # Bottom sheet for adding tasks
    ├── empty_state.dart       # Friendly empty‑list view
    └── todo_tile.dart         # Dismissible task tile with checkbox
```

**Highlights**

- **Separation of concerns** – UI widgets, screens, models and app setup each live in their own layer.
- **Immutable state** – the `Todo` model uses `copyWith` instead of mutating fields.
- **Reusable components** – `TodoTile`, `AddTodoSheet` and `EmptyState` are self‑contained and testable.
- **Responsive sizing** – layout values are derived from `MediaQuery` and clamped for phones and tablets.
- **Lint‑clean** – analysed with `flutter_lints`.

## Tech Stack

- **Framework:** [Flutter](https://flutter.dev)
- **Language:** [Dart](https://dart.dev) 3.9
- **UI:** Material Design 3
- **Tooling:** `flutter_lints`, `flutter_launcher_icons`

## Getting Started

### Prerequisites

- Flutter SDK (Dart `^3.9.0`)
- Android Studio or VS Code with the Flutter extension
- An Android device or emulator

### Run locally

```bash
# Clone the repository
git clone https://github.com/Eng-Mahmoud-Mokhtar/my_tasks.git
cd my_tasks

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build a release

```bash
flutter build appbundle --release   # For Google Play
flutter build apk --release         # Standalone APK
```

## Roadmap

- [ ] Save tasks locally between sessions
- [ ] Daily reminders & notifications
- [ ] Edit existing tasks
- [ ] Task categories and priorities
- [ ] Arabic localization

## Contributing

Contributions, issues and feature requests are welcome!

1. Fork the project
2. Create your feature branch: `git checkout -b feature/amazing-feature`
3. Commit your changes: `git commit -m "Add amazing feature"`
4. Push to the branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## Author

**Mahmoud Mokhtar**

- GitHub: [@Eng-Mahmoud-Mokhtar](https://github.com/Eng-Mahmoud-Mokhtar)
- Google Play: [My Tasks](https://play.google.com/store/apps/details?id=com.mahmoudmokhtar.mytasks)

---

<div align="center">

If you find this project useful, please consider giving it a star on GitHub!

</div>
