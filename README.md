# 🚀 Hosteday + Flutter Authentication System

A practical example of building a complete authentication system in Flutter powered by **Hosteday API**.

This project demonstrates how to connect a Flutter application with a real backend service, handle user authentication securely, and manage user sessions using token-based authentication.

---

## 📌 Overview

This project covers the full authentication flow:

- User Registration
- User Login
- Secure Token Storage
- Fetch Authenticated User Data
- Logout & Session Management

The goal is to provide a **clean, real-world implementation** that you can reuse as a foundation for your own apps.

---

## 🧠 What You Will Learn

- How to integrate REST APIs in Flutter
- How token-based authentication works (Bearer Token)
- Managing authentication state in mobile apps
- Using secure storage for sensitive data
- Structuring Flutter apps (UI + API + Models)

---

## ⚙️ Tech Stack

- Flutter
- Dart
- HTTP package
- Flutter Secure Storage

---

## 🌐 Backend Powered by Hosteday

This project uses **Hosteday** as the backend provider:

👉 https://hosteday.com

### Why Hosteday?

Hosteday simplifies backend development by providing ready-to-use APIs and infrastructure.

#### Key Features:

- 🔐 Built-in Authentication System (Register / Login / Logout)
- ⚡ Fast REST APIs ready for integration
- 🧩 Structured data handling (users, products, etc.)
- 🔑 Token-based authentication (Bearer Token support)
- ☁️ Scalable cloud backend without setup complexity
- 🛠 Ideal for mobile apps (especially Flutter)

With Hosteday, you can **skip backend complexity** and focus on building your app.

---

## 🔐 Authentication Flow

```text
App Start
   ↓
Check Token (Secure Storage)
   ↓
[Token Exists] → Go to Profile
[No Token]     → Go to Register/Login
   ↓
User Authenticates
   ↓
Token Saved Securely
   ↓
Access Protected APIs
   ↓
Logout → Token Deleted

📁 Project Structure
lib/
├── api/
│   ├── auth_api.dart
│   └── user_api.dart
│
├── models/
│   └── user_response.dart
│
├── pages/
│   ├── login_page.dart
│   ├── register_page.dart
│   └── profile_page.dart
│
├── themes/
│   └── app_theme.dart
│
└── app.dart
```

🔑 Key Concepts

1. Token Storage

All authentication tokens are stored securely using:

FlutterSecureStorage 2. Authorized Requests

All protected endpoints require:

Authorization: Bearer YOUR_TOKEN 3. Clean Separation

The app follows a clear separation of concerns:

UI (Pages)
API Layer (Services)
Data Models
▶️ Getting Started
Clone the repository:
git clone https://github.com/mustafa3max/lesson-hosteday-flutter/
cd hosteday-flutter-auth
Install dependencies:
flutter pub get
Run the app:
flutter run
📦 Future Lessons

This project is just the beginning.

Next steps will include:

🛍 Building Products System (CRUD)
🔗 Linking products to authenticated users
📊 Displaying dynamic data from Hosteday APIs
🧱 Scaling the app architecture
🤝 Contributing

Feel free to fork the project, improve it, or use it as a base for your own applications.

📄 License

This project is open-source and available for learning and development purposes.
