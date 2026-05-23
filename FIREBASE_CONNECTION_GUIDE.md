# 🔥 Firebase Connection Guide - KUTB

## Quick Firebase Setup (Choose One Method)

### Method 1: Automatic Setup (Recommended) ⚡

#### Step 1: Login to Firebase
```bash
firebase login
```

#### Step 2: Configure FlutterFire
```bash
cd kutb
flutterfire configure
```

This will:
1. Show you a list of your Firebase projects
2. Let you create a new project or select existing one
3. Automatically generate `firebase_options.dart`
4. Configure Android and iOS apps

---

### Method 2: Manual Setup (If automatic fails) 🔧

#### Step 1: Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"** or **"Create a project"**
3. Enter project name: **KUTB** (or any name you prefer)
4. Click **Continue**
5. Disable Google Analytics (optional)
6. Click **Create project**
7. Wait for project creation
8. Click **Continue**

#### Step 2: Add Android App

1. In Firebase Console, click the **Android icon** (robot)
2. Enter Android package name: `com.example.kutb`
3. Enter app nickname: **KUTB Android** (optional)
4. Leave SHA-1 empty for now
5. Click **Register app**
6. **Download `google-services.json`**
7. Place the file in: `kutb/android/app/google-services.json`
8. Click **Next** → **Next** → **Continue to console**

#### Step 3: Add iOS App (Optional - for iOS development)

1. Click the **iOS icon** (Apple logo)
2. Enter iOS bundle ID: `com.example.kutb`
3. Enter app nickname: **KUTB iOS** (optional)
4. Click **Register app**
5. **Download `GoogleService-Info.plist`**
6. Place the file in: `kutb/ios/Runner/GoogleService-Info.plist`
7. Click **Next** → **Next** → **Continue to console**

#### Step 4: Create firebase_options.dart

Create this file manually: `kutb/lib/firebase_options.dart`

```dart
// File: lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    appId: 'YOUR_WEB_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: 'YOUR_ANDROID_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: 'YOUR_IOS_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
    iosBundleId: 'com.example.kutb',
  );
}
```

**To get these values:**
1. Go to Firebase Console → Project Settings (gear icon)
2. Scroll down to "Your apps"
3. Click on your Android/iOS/Web app
4. Copy the configuration values

---

## Step 5: Enable Firebase Services

### A. Enable Authentication

1. In Firebase Console, go to **Authentication**
2. Click **Get started**
3. Go to **Sign-in method** tab
4. Click on **Email/Password**
5. **Enable** the first toggle (Email/Password)
6. Click **Save**

### B. Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click **Create database**
3. Select **Start in production mode**
4. Choose a location (closest to your users)
5. Click **Enable**

### C. Set Firestore Security Rules

1. In Firestore Database, go to **Rules** tab
2. Replace the rules with this:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Helper functions
    function isAuthenticated() {
      return request.auth != null;
    }
    
    function isAdmin() {
      return isAuthenticated() && 
             get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    
    function isOwner(userId) {
      return isAuthenticated() && request.auth.uid == userId;
    }
    
    // Users collection
    match /users/{userId} {
      allow read: if isAuthenticated();
      allow create: if isAuthenticated() && request.auth.uid == userId;
      allow update: if isOwner(userId);
      allow delete: if isAdmin();
    }
    
    // Tokens collection
    match /tokens/{tokenId} {
      allow read: if isAuthenticated() && 
                     (resource.data.userId == request.auth.uid || isAdmin());
      
      allow create: if isAuthenticated() && 
                       request.resource.data.userId == request.auth.uid &&
                       request.resource.data.status == 'pending';
      
      allow update: if isAdmin();
      allow delete: if isAdmin();
    }
  }
}
```

3. Click **Publish**

---

## Step 6: Update main.dart

Make sure your `lib/main.dart` imports firebase_options:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const KUTBApp());
}
```

---

## Step 7: Run the App

```bash
cd kutb
flutter pub get
flutter run
```

---

## Verification Checklist

After setup, verify:

- [ ] Firebase project created
- [ ] Android app registered (google-services.json downloaded)
- [ ] iOS app registered (GoogleService-Info.plist downloaded) - if needed
- [ ] firebase_options.dart created
- [ ] Authentication enabled (Email/Password)
- [ ] Firestore database created
- [ ] Security rules published
- [ ] App runs without Firebase errors

---

## Troubleshooting

### Error: "Firebase not initialized"

**Solution:**
```bash
cd kutb
flutter clean
flutter pub get
flutter run
```

### Error: "google-services.json not found"

**Solution:**
1. Download `google-services.json` from Firebase Console
2. Place in: `kutb/android/app/google-services.json`
3. Verify the path is correct

### Error: "Default FirebaseApp is not initialized"

**Solution:**
Make sure `firebase_options.dart` exists and is imported in `main.dart`

### Error: "FlutterFire command not found"

**Solution:**
```bash
# Add to PATH permanently (Windows)
setx PATH "%PATH%;C:\Users\ASUS\AppData\Local\Pub\Cache\bin"

# Then restart terminal and run
flutterfire configure
```

---

## Quick Commands Reference

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
cd kutb
flutterfire configure

# Run app
flutter run

# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

---

## Testing Firebase Connection

After setup, test the connection:

1. Run the app: `flutter run`
2. Try to sign up with a test account
3. Check Firebase Console → Authentication → Users
4. You should see the new user listed

If you see the user, Firebase is connected successfully! ✅

---

## Need Help?

1. Check Firebase Console for errors
2. Check terminal for error messages
3. Verify all files are in correct locations
4. Make sure all Firebase services are enabled

---

**Next Steps:**
1. Create your first user account
2. Make yourself admin (change role in Firestore)
3. Test token booking
4. Explore admin panel

Good luck! 🚀
