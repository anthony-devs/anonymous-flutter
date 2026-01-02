# Anonymous

An end-to-end anonymous messaging system built for speed, simplicity, and clean separation of concerns.

This project lets anyone send anonymous messages through a public web interface, while recipients securely receive them inside a mobile app.

No accounts. No emails. Just a username and a device.

---

## ✨ Overview

Anonymous is a **three-part system**:

1. **Backend API (Flask)**  
   Handles authentication, device-locking, and message delivery using JWT.

2. **Public Web App (Next.js)**  
   A lightweight interface for sending anonymous messages to a username.

3. **Mobile App (Flutter)**  
   A private inbox where users receive and view their messages.

All clients talk to the same API.

---

## 🧠 How It Works

1. A user opens the Flutter app and creates a username.
2. The backend generates a **non-expiring JWT**, locked to a single device.
3. The user shares their public link.
4. Anyone can send anonymous messages via the web app.
5. Messages appear in the mobile app inbox in real time.

No passwords. No email verification. No identity leakage.

---

## 🏗 Architecture

      ┌────────────┐
      │  Next.js   │
      │  Web App   │
      │ (Anonymous)│
      └─────┬──────┘
            │
            ▼
      ┌────────────┐
      │   Flask    │
      │   API      │
      │ (JWT Auth) │
      └─────┬──────┘
            │
            ▼
      ┌────────────┐
      │  Flutter   │
      │  Mobile    │
      │  Inbox     │
      └────────────┘

---

## 🔐 Authentication Model

- Users authenticate with a **username + device ID**
- JWT tokens:
  - Never expire
  - Are locked to a single device
- If a token is used from another device → access is denied

This keeps the system simple while preventing account hijacking.

---

## 📦 Tech Stack

### Backend
- Flask
- Flask-JWT-Extended
- MongoDB
- PyJWT

### Web
- Next.js
- Fetch API

### Mobile
- Flutter
- HTTP package
- Secure Storage

---

## 📁 Repository Structure

├── backend/ # Flask API
│ ├── auth/
│ ├── messages/
│ └── extensions/
│
├── web/ # Next.js anonymous sender
│
├── mobile/ # Flutter app
│ ├── auth/
│ ├── messages/
│ └── views/
│
└── README.md


---

## 🚀 Running Locally

### Backend
https://github.com/anthony-devs/anonymous-backend
```bash
cd server
pip install -r requirements.txt
flask run
cd client
npm install
npm run dev
```

### Launch Mobile App
```bash
flutter pub get
flutter run
