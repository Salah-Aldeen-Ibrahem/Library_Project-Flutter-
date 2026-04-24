# 📚 Library Management System

A Flutter mobile application that allows users to browse and explore a library catalog through a clean and intuitive interface, powered by REST APIs.

---

## ✨ Features

- 🔐 **Authentication** — Secure Sign Up and Login for users
- 📖 **Browse Books** — View all available books in the library
- 🔍 **Search Books** — Search for books by title, author, or keyword
- 📄 **Book Details** — View full details of any selected book

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend | Flutter (Dart) |
| Backend | REST APIs |
| Authentication | Firebase / API Auth |
| State Management | Flutter built-in |

---

## 📱 Screens

| Screen | Description |
|--------|-------------|
| Sign Up | Register a new user account |
| Login | Authenticate and access the app |
| Home / Book List | Browse all books fetched via API |
| Search | Search for books dynamically |
| Book Details | View title, author, description and more |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK installed ([flutter.dev](https://flutter.dev))
- Dart SDK
- Android Studio or VS Code
- A running REST API backend

### Installation

```bash
# Clone the repository
git clone https://github.com/Salah-Aldeen-Ibrahem/library-management-system.git

# Navigate to project directory
cd library-management-system

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## 🔌 API Integration

All data is fetched and managed through REST API endpoints:

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/auth/signup` | POST | Register a new user |
| `/auth/login` | POST | Login and receive auth token |
| `/books` | GET | Fetch all books |
| `/books/{id}` | GET | Fetch details of a specific book |
| `/books/search?q={query}` | GET | Search books by keyword |

---

## 📂 Project Structure

```
lib/
├── main.dart
├── screens/
│   ├── login_screen.dart
│   ├── signup_screen.dart
│   ├── home_screen.dart
│   ├── search_screen.dart
│   └── book_details_screen.dart
├── models/
│   └── book.dart
├── services/
│   └── api_service.dart
└── widgets/
    └── book_card.dart
```

---

## 👨‍💻 Author

**Salah Aldeen Eid Khamis**
- GitHub: [@Salah-Aldeen-Ibrahem](https://github.com/Salah-Aldeen-Ibrahem)
- LinkedIn: [salah-aldeen-518b8131b](https://www.linkedin.com/in/salah-aldeen-518b8131b)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
