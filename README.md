# DoDoList

A simple Flutter productivity app to manage **Todos and Notes** with support for **Light Mode and Dark Mode** using **Provider State Management**.

---

## Features

### Todos

* Add new tasks
* Mark tasks as completed
* Delete tasks

### Notes (In-Memory Only)

* Create notes
* Edit notes
* Delete notes

> **Note:** Notes are not persisted and will be lost when the app is closed or restarted.

### Theme Support

* Toggle between **Light Mode** and **Dark Mode**
* Theme state managed using Provider
* Instant UI updates across the entire app

---

## Project Structure

```
lib/
├── app.dart
├── main.dart
├── main_scaffold.dart
│
├── models/
│   ├── note.dart
│   ├── todo.dart
│   └── todo.g.dart
│
├── providers/
│   ├── bottom_nav_provider.dart
│   ├── notes_provider.dart
│   ├── theme_provider.dart
│   └── todo_provider.dart
│
├── screens/
│   ├── notes_screen.dart
│   └── todos_screen.dart
│
├── theme/
│   ├── app_colors.dart
│   └── app_theme.dart
│
└── widgets/
    ├── notes_dialog.dart
    ├── notes_tile.dart
    └── todo_tile.dart
```

---

## Built With

* Flutter
* Provider (State Management)
* Hive (Local persistence for Todos)
* Shared preferences (Local storage for theme management)
* File Upload (To upload files in notes)

---

## Getting Started

### 1. Clone the repository

```
git clone https://github.com/AritraC1/Do-Do-List.git
```

### 2. Navigate to the project folder

```
cd Do-Do-List
```

### 3. Install dependencies

```
flutter pub get
```

### 4. Run the app

```
flutter run
```