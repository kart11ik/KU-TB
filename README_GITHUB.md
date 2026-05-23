# KUTB - Token Booking Management System

A modern, production-ready mobile application for digital token booking and queue management, designed for Kannur University.

## 🎯 Overview

KUTB (Kannur University Token Booking) is a comprehensive queue management system that digitizes the token booking process, eliminating physical queues and providing real-time updates to users.

## ✨ Features

### For Users
- 📱 Digital token booking with auto-generated token numbers (TKN001, TKN002, etc.)
- 📊 Real-time queue position tracking
- ⏱️ Estimated waiting time calculation
- 📜 Token history and status tracking
- 🌓 Dark/Light mode support
- 👤 User profile management

### For Administrators
- 📈 Professional admin dashboard with statistics
- 🎫 Complete token management (view, update, complete, skip)
- 🔍 Advanced search and filtering
- 📊 Real-time token status updates
- 👥 User management capabilities

## 🛠️ Tech Stack

- **Frontend**: Flutter 3.41.4 (Dart 3.11.1)
- **Backend**: Firebase
  - Firebase Authentication (Email/Password)
  - Cloud Firestore (Real-time Database)
  - Firebase Cloud Messaging (Push Notifications)
- **State Management**: GetX 4.7.3
- **Architecture**: Clean Architecture / MVC
- **UI**: Material Design 3

## 📁 Project Structure

```
lib/
├── controllers/      # GetX Controllers (State Management)
├── models/          # Data Models
├── services/        # Business Logic Services
├── views/           # UI Screens
│   ├── auth/       # Login & Signup
│   ├── dashboard/  # User Dashboard
│   ├── admin/      # Admin Dashboard & Panel
│   ├── token/      # Token Booking & History
│   └── profile/    # User Profile
├── widgets/         # Reusable Widgets
├── utils/           # Utilities & Theme
└── main.dart        # App Entry Point
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0 or higher)
- Firebase Account
- Android Studio / VS Code
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/kutb.git
   cd kutb
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**
   ```bash
   # Install FlutterFire CLI
   dart pub global activate flutterfire_cli
   
   # Configure Firebase
   flutterfire configure
   ```

4. **Enable Firebase Services**
   - Go to Firebase Console
   - Enable Email/Password Authentication
   - Create Firestore Database
   - Deploy security rules from `firestore.rules`
   - Create required indexes (links provided in app logs)

5. **Run the app**
   ```bash
   flutter run
   ```

## 🔐 Firebase Configuration

### Firestore Security Rules
The app uses role-based access control. Deploy the rules from `firestore.rules`:

```bash
firebase deploy --only firestore:rules
```

### Required Firestore Indexes
Create these composite indexes in Firebase Console:
1. Collection: `tokens` | Fields: `status` (Asc), `userId` (Asc), `createdAt` (Asc)
2. Collection: `tokens` | Fields: `status` (Asc), `createdAt` (Asc)

## 👨‍💼 Admin Setup

To create an admin user:
1. Sign up normally through the app
2. Go to Firebase Console → Firestore Database
3. Find your user in `users` collection
4. Change `role` field from `"user"` to `"admin"`
5. Restart the app

## 📱 Features in Detail

### Token Generation
- Format: TKN001, TKN002, TKN003...
- Resets daily at midnight
- Unique per day

### Queue Management
- Real-time position updates
- Estimated wait time: 10 minutes per token
- One active token per user per day

### Admin Capabilities
- View all tokens (today's and historical)
- Mark tokens as completed or skipped
- Search by token number, name, email, or phone
- Real-time statistics dashboard

## 🎨 UI/UX Features

- Material Design 3
- Dark/Light mode support
- Smooth animations
- Responsive design
- Professional color scheme
- Gradient effects

## 📊 Database Schema

### Users Collection
```javascript
{
  uid: string,
  name: string,
  email: string,
  phone: string,
  role: "user" | "admin",
  createdAt: timestamp
}
```

### Tokens Collection
```javascript
{
  tokenId: string,
  tokenNumber: string,
  userId: string,
  name: string,
  email: string,
  phone: string,
  purpose: string,
  status: "pending" | "completed" | "skipped",
  queuePosition: number,
  estimatedTime: string,
  createdAt: timestamp
}
```

## 🔒 Security

- Firebase Authentication for user management
- Firestore security rules for data protection
- Role-based access control
- Secure token generation
- Input validation

## 📚 Documentation

- [Setup Guide](SETUP_GUIDE.md) - Detailed setup instructions
- [Firebase Setup](FIREBASE_SETUP.md) - Firebase configuration
- [Architecture](ARCHITECTURE.md) - System architecture
- [Commands Reference](COMMANDS.md) - All commands

## 🐛 Troubleshooting

### Common Issues

**Firebase not initialized**
```bash
flutter clean
flutter pub get
flutterfire configure
flutter run
```

**Index required error**
- Click the link in the error message
- Create the index in Firebase Console
- Wait 1-2 minutes for it to build

**Permission denied**
- Check Firestore security rules are published
- Ensure user is authenticated

## 🚀 Deployment

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS (Mac only)
```bash
flutter build ios --release
```

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🏛️ Built For

**Kannur University**  
Digital transformation initiative for efficient queue management

## 👨‍💻 Developer

Developed with ❤️ using Flutter & Firebase

## 📞 Support

For issues and questions, please create an issue in the repository.

---

**Version**: 1.0.0  
**Last Updated**: May 23, 2026  
**Status**: Production Ready ✅
