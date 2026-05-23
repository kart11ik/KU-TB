# KUTB - Complete Setup Guide

## Step-by-Step Firebase Configuration

### 1. Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Enter project name: **KUTB**
4. Disable Google Analytics (optional)
5. Click "Create project"

### 2. Add Android App

1. In Firebase Console, click the Android icon
2. Enter package name: `com.example.kutb`
3. Enter app nickname: **KUTB Android**
4. Click "Register app"
5. Download `google-services.json`
6. Place it in: `kutb/android/app/google-services.json`
7. Click "Next" and "Continue to console"

### 3. Add iOS App (Optional)

1. Click the iOS icon in Firebase Console
2. Enter bundle ID: `com.example.kutb`
3. Enter app nickname: **KUTB iOS**
4. Download `GoogleService-Info.plist`
5. Place it in: `kutb/ios/Runner/GoogleService-Info.plist`
6. Click "Next" and "Continue to console"

### 4. Enable Firebase Authentication

1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Go to **Sign-in method** tab
4. Click on **Email/Password**
5. Enable the first toggle (Email/Password)
6. Click "Save"

### 5. Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click "Create database"
3. Select **Start in production mode**
4. Choose a location (closest to your users)
5. Click "Enable"

### 6. Set Firestore Security Rules

1. In Firestore Database, go to **Rules** tab
2. Replace the rules with the content from `firestore.rules` file
3. Click "Publish"

### 7. Configure Flutter Firebase

Run these commands in your terminal:

```bash
# Navigate to project directory
cd kutb

# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase for Flutter
flutterfire configure
```

Select your Firebase project when prompted.

### 8. Install Dependencies

```bash
flutter pub get
```

### 9. Run the App

```bash
# For Android
flutter run

# For iOS (Mac only)
flutter run -d ios

# For specific device
flutter devices
flutter run -d <device-id>
```

## Creating Your First Admin User

### Method 1: Through Firebase Console

1. Run the app and sign up with a new account
2. Go to Firebase Console → Firestore Database
3. Click on `users` collection
4. Find your user document (by email)
5. Click on the document
6. Click the edit icon (pencil) next to the `role` field
7. Change value from `"user"` to `"admin"`
8. Click "Update"
9. Restart the app and login again

### Method 2: Using Firebase Console Directly

1. Go to Firestore Database
2. Click "Start collection"
3. Collection ID: `users`
4. Add first document:
   - Document ID: (auto-generated)
   - Fields:
     ```
     uid: "your-firebase-auth-uid"
     name: "Admin User"
     email: "admin@example.com"
     phone: "1234567890"
     role: "admin"
     createdAt: (timestamp) - current time
     ```
5. Create the user in Firebase Authentication with the same email

## Testing the Application

### Test User Flow

1. **Sign Up**
   - Open the app
   - Click "Sign Up"
   - Fill in all fields
   - Click "Sign Up" button
   - Should redirect to Dashboard

2. **Book Token**
   - Click "Book Token" card on Dashboard
   - Fill in the purpose field (other fields auto-filled)
   - Click "Book Token"
   - Should see success screen with token details

3. **View History**
   - Go back to Dashboard
   - Click "Token History"
   - Should see your booked token

4. **Profile**
   - Click profile icon on Dashboard
   - View your profile details
   - Test dark mode toggle
   - Test logout

### Test Admin Flow

1. **Login as Admin**
   - Login with admin credentials
   - Dashboard should show "Admin Panel" option

2. **Admin Panel**
   - Click "Admin Panel"
   - View all tokens
   - Search for specific tokens
   - Test "Complete" and "Skip" actions
   - Switch between "Today's Tokens" and "All Tokens" tabs

## Troubleshooting

### Issue: "Firebase not initialized"

**Solution:**
```bash
flutter clean
flutter pub get
flutterfire configure
flutter run
```

### Issue: "google-services.json not found"

**Solution:**
- Ensure `google-services.json` is in `android/app/` directory
- Check if the file is not in `.gitignore`
- Re-download from Firebase Console if needed

### Issue: "Firestore permission denied"

**Solution:**
- Check if user is logged in
- Verify Firestore security rules are published
- Ensure user has correct role for admin operations

### Issue: "Build failed"

**Solution:**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### Issue: "Dependencies conflict"

**Solution:**
```bash
flutter pub upgrade
flutter pub get
```

## Environment Setup

### Required Tools

1. **Flutter SDK**
   ```bash
   # Check Flutter installation
   flutter doctor
   ```

2. **Android Studio** (for Android development)
   - Install Android SDK
   - Install Android Emulator
   - Install Flutter and Dart plugins

3. **Xcode** (for iOS development - Mac only)
   - Install from App Store
   - Install CocoaPods: `sudo gem install cocoapods`

4. **VS Code** (optional but recommended)
   - Install Flutter extension
   - Install Dart extension

## Production Deployment

### Android APK

```bash
# Build release APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

APK location: `build/app/outputs/flutter-apk/app-release.apk`

### iOS IPA (Mac only)

```bash
# Build iOS release
flutter build ios --release
```

Then use Xcode to archive and upload to App Store.

## Performance Optimization

### 1. Enable Multidex (Already configured)
- Required for Firebase on Android
- Configured in `android/app/build.gradle`

### 2. Optimize Images
- Use compressed images in `assets/images/`
- Recommended formats: WebP, PNG

### 3. Code Optimization
- Use `const` constructors where possible
- Implement lazy loading for lists
- Use `ListView.builder` for long lists

## Security Best Practices

1. **Never commit sensitive files:**
   - `google-services.json`
   - `GoogleService-Info.plist`
   - API keys

2. **Use environment variables for sensitive data**

3. **Keep Firestore rules strict:**
   - Only allow authenticated users
   - Validate data on write operations
   - Use role-based access control

4. **Enable App Check (recommended for production):**
   - Protects backend from abuse
   - Available in Firebase Console

## Monitoring & Analytics

### Enable Firebase Analytics

1. Go to Firebase Console → Analytics
2. Enable Google Analytics
3. View user engagement, crashes, and performance

### Crashlytics (Optional)

```bash
flutter pub add firebase_crashlytics
```

Add to `main.dart`:
```dart
await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
```

## Support & Resources

- **Flutter Documentation**: https://docs.flutter.dev/
- **Firebase Documentation**: https://firebase.google.com/docs
- **GetX Documentation**: https://pub.dev/packages/get
- **Material 3 Guidelines**: https://m3.material.io/

## Next Steps

1. ✅ Complete Firebase setup
2. ✅ Test all features
3. ✅ Create admin user
4. 📱 Add app icon and splash screen
5. 🎨 Customize theme colors
6. 🔔 Implement push notifications
7. 📊 Add analytics
8. 🚀 Deploy to stores

---

**Need Help?** Create an issue in the repository or check the README.md file.
