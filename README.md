# KUTB - Token Booking Management System

A modern Flutter mobile application for online token booking and queue management with Firebase backend.

## Features

### User Features
- 🔐 User Authentication (Sign Up / Login)
- 🎫 Book Queue Tokens
- 📊 View Token Status & Queue Position
- ⏱️ Estimated Waiting Time
- 📜 Token History
- 👤 User Profile Management
- 🌓 Dark/Light Mode Support
- 📱 Responsive Material 3 Design

### Admin Features
- 📋 View All Tokens
- ✅ Mark Tokens as Completed
- ⏭️ Skip Tokens
- 🔍 Search & Filter Tokens
- 📅 Date-wise Token Management
- 👥 View User Details

## Tech Stack

- **Framework**: Flutter 3.x
- **State Management**: GetX
- **Backend**: Firebase
  - Firebase Authentication
  - Cloud Firestore
  - Firebase Cloud Messaging (optional)
- **UI Components**: Material 3
- **Animations**: Lottie, Flutter Animations
- **Utilities**: 
  - intl (Date formatting)
  - shared_preferences (Local storage)
  - connectivity_plus (Network status)
  - shimmer (Loading effects)

## Project Structure

```
lib/
├── controllers/          # GetX Controllers
│   ├── auth_controller.dart
│   └── token_controller.dart
├── models/              # Data Models
│   ├── user_model.dart
│   └── token_model.dart
├── services/            # Business Logic
│   ├── auth_service.dart
│   └── token_service.dart
├── views/               # UI Screens
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── dashboard/
│   │   └── dashboard_screen.dart
│   ├── token/
│   │   ├── book_token_screen.dart
│   │   ├── token_success_screen.dart
│   │   └── token_history_screen.dart
│   ├── profile/
│   │   └── profile_screen.dart
│   ├── admin/
│   │   └── admin_panel_screen.dart
│   └── splash_screen.dart
├── widgets/             # Reusable Widgets
│   ├── custom_button.dart
│   └── custom_text_field.dart
├── utils/               # Utilities
│   ├── theme.dart
│   └── connectivity_service.dart
└── main.dart
```

## Setup Instructions

### Prerequisites
- Flutter SDK (3.0 or higher)
- Firebase Account
- Android Studio / VS Code
- Git

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd kutb
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup**

   a. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
   
   b. Add Android/iOS app to your Firebase project
   
   c. Download configuration files:
      - Android: `google-services.json` → Place in `android/app/`
      - iOS: `GoogleService-Info.plist` → Place in `ios/Runner/`
   
   d. Enable Firebase Authentication:
      - Go to Authentication → Sign-in method
      - Enable Email/Password authentication
   
   e. Create Firestore Database:
      - Go to Firestore Database
      - Create database in production mode
      - Set up security rules (see below)

4. **Configure Firebase for Flutter**
   ```bash
   flutter pub add firebase_core
   flutterfire configure
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Tokens collection
    match /tokens/{tokenId} {
      // Users can read their own tokens
      allow read: if request.auth != null && 
                     (resource.data.userId == request.auth.uid || 
                      get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin');
      
      // Users can create tokens
      allow create: if request.auth != null && 
                       request.resource.data.userId == request.auth.uid;
      
      // Only admins can update/delete tokens
      allow update, delete: if request.auth != null && 
                               get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
  }
}
```

## Firestore Data Structure

### Users Collection
```json
{
  "uid": "string",
  "name": "string",
  "email": "string",
  "phone": "string",
  "role": "user | admin",
  "createdAt": "timestamp"
}
```

### Tokens Collection
```json
{
  "tokenId": "string",
  "tokenNumber": "string",
  "userId": "string",
  "name": "string",
  "email": "string",
  "phone": "string",
  "purpose": "string",
  "status": "pending | completed | skipped",
  "queuePosition": "number",
  "estimatedTime": "string",
  "createdAt": "timestamp"
}
```

## Creating Admin User

To create an admin user:

1. Sign up normally through the app
2. Go to Firebase Console → Firestore Database
3. Find the user document in `users` collection
4. Edit the document and change `role` field from `"user"` to `"admin"`
5. Restart the app

## Features Implementation

### Token Booking Logic
- Unique token number generation based on date and time
- Queue position calculation
- Estimated waiting time (10 minutes per token)
- One active token per user per day validation
- Daily token reset

### Admin Panel
- View all tokens (today's and historical)
- Search functionality (by token number, name, email, phone)
- Update token status (complete/skip)
- Real-time updates using Firestore streams

### Authentication
- Email/Password authentication
- Form validation
- Password visibility toggle
- Session management
- Auto-login on app restart

## Customization

### Theme Colors
Edit `lib/utils/theme.dart` to customize colors:
```dart
static const Color primaryColor = Color(0xFF6366F1);
static const Color secondaryColor = Color(0xFF8B5CF6);
```

### Token Timing
Edit `lib/services/token_service.dart` to change estimated time calculation:
```dart
// Change minutes per token (default: 10)
final minutes = queuePosition * 10;
```

### Lunch Break Time
Edit the note in `lib/views/token/book_token_screen.dart` and `token_success_screen.dart`

## Troubleshooting

### Common Issues

1. **Firebase not initialized**
   - Ensure `Firebase.initializeApp()` is called in `main.dart`
   - Check if configuration files are in correct locations

2. **Build errors**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

3. **Firestore permission denied**
   - Check security rules
   - Ensure user is authenticated
   - Verify user role for admin operations

## Future Enhancements

- [ ] Push notifications for token updates
- [ ] QR code generation for tokens
- [ ] PDF receipt download
- [ ] SMS notifications
- [ ] Multi-language support
- [ ] Analytics dashboard for admins
- [ ] Token cancellation feature
- [ ] Rating and feedback system

## License

This project is licensed under the MIT License.

## Support

For issues and questions, please create an issue in the repository.

---

**Developed with ❤️ using Flutter & Firebase**
