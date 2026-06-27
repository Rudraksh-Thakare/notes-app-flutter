# 📝 Flutter Notes App

A beautiful and responsive **Notes Management** mobile application built with Flutter and Dart. Supports adding, editing, deleting, and searching notes with local persistence using SharedPreferences.

---

## ✨ Features

- 📌 **Add Notes** — Create notes with a title, body, and custom color
- ✏️ **Edit Notes** — Tap any note to update it
- 🗑️ **Delete Notes** — Remove notes with a confirmation dialog
- 🔍 **Search Notes** — Live search filters by title and content
- 🎨 **10 Note Colors** — Choose from curated pastel color themes
- 📱 **Grid / List View** — Toggle between layouts
- 💾 **Local Storage** — Notes persist across app restarts via SharedPreferences
- 🌙 **Premium Dark UI** — Modern dark theme with smooth animations

---

## 📸 Screenshots

> Run the app on your device to see it in action!

---

## 🛠️ Tech Stack

| Technology | Usage |
|---|---|
| **Flutter** | UI Framework |
| **Dart** | Programming Language |
| **SharedPreferences** | Local data persistence |
| **intl** | Date formatting |

---

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point & theme
├── models/
│   └── note.dart               # Note data model with JSON serialization
├── services/
│   └── storage_service.dart    # SharedPreferences CRUD operations
├── views/
│   ├── home_page.dart          # Main dashboard (search, grid/list)
│   └── note_editor_page.dart   # Add / Edit note screen
└── widgets/
    └── note_card.dart          # Reusable note card component
```

---

## 🚀 Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.0+)
- Android Studio / VS Code
- Android device or emulator

### Installation

```bash
# Clone the repository
git clone https://github.com/Rudraksh-Thakare/notes-app-flutter.git

# Navigate into the project
cd notes-app-flutter

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## 📦 Dependencies

```yaml
dependencies:
  shared_preferences: ^2.5.5   # Local storage
  intl: ^0.20.3                # Date formatting
```

---

## 👨‍💻 Author

**Rudraksh Thakare**  
[GitHub](https://github.com/Rudraksh-Thakare)

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
