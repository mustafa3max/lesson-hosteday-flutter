# 🔐 Flutter Authentication with Hosteday (Lesson 1)

A minimal implementation of user authentication in Flutter using **Hosteday API**.  
This lesson focuses on the core concepts required to connect your app with a backend and manage user sessions securely.

---

## 📌 What This Lesson Covers

- Basic connection between Flutter and Hosteday API
- User Registration & Login
- Token-based Authentication (Bearer Token)
- Secure token storage using `FlutterSecureStorage`
- Fetching authenticated user data
- Logout and session handling

---

## 🌐 Backend Service

This project uses **Hosteday** as the backend provider:

👉 https://hosteday.com

### Why Hosteday?

- Ready-to-use authentication system
- Clean REST APIs
- Token-based security
- Fast integration with Flutter apps

Hosteday allows you to skip backend setup and focus directly on building your application.

---

## 🔁 Authentication Flow (Simplified)

```text
App Start
   ↓
Check Token
   ↓
[Exists] → Profile Page
[Not Found] → Register/Login
   ↓
User Auth
   ↓
Save Token
   ↓
Fetch User Data
   ↓
Logout → Delete Token
```

🧩 Key Idea

Instead of building a backend from scratch, this lesson shows how to consume a ready backend (Hosteday) and integrate it cleanly inside a Flutter app.

📦 What's Next?

In the next lesson, we will start working with:

Products (CRUD)
Linking data with authenticated users
📎 Full Source Code

The complete implementation is available on GitHub for reference and practice.

```

```
