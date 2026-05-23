# Quick Firebase Setup Commands

## Prerequisites
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Install FlutterFire CLI
dart pub global activate flutterfire_cli
```

## Setup Steps

### 1. Login to Firebase
```bash
firebase login
```

### 2. Initialize Firebase in Project
```bash
cd kutb
firebase init
```

Select:
- Firestore
- Authentication

### 3. Configure FlutterFire
```bash
flutterfire configure
```

This will:
- Create `firebase_options.dart`
- Link your Flutter app to Firebase project
- Configure for Android and iOS

### 4. Deploy Firestore Rules
```bash
firebase deploy --only firestore:rules
```

### 5. Test Connection
```bash
flutter run
```

## Manual Configuration (Alternative)

If automatic configuration doesn't work:

### Android Setup

1. Download `google-services.json` from Firebase Console
2. Place in: `android/app/google-services.json`
3. Verify `android/build.gradle` has:
   ```gradle
   classpath 'com.google.gms:google-services:4.4.2'
   ```
4. Verify `android/app/build.gradle` has:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

### iOS Setup

1. Download `GoogleService-Info.plist` from Firebase Console
2. Place in: `ios/Runner/GoogleService-Info.plist`
3. Open `ios/Runner.xcworkspace` in Xcode
4. Drag `GoogleService-Info.plist` into Runner folder

## Verify Setup

Run this command to check if everything is configured:
```bash
flutter doctor -v
```

## Common Issues

### Issue: FlutterFire command not found
```bash
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

### Issue: Firebase CLI not found
```bash
npm install -g firebase-tools
```

### Issue: Permission denied
```bash
sudo npm install -g firebase-tools
```

## Quick Test

Create a test file to verify Firebase connection:

```dart
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  print('Firebase initialized successfully!');
}
```

Run:
```bash
flutter run
```

If you see "Firebase initialized successfully!" in console, setup is complete!
