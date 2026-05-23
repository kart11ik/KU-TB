# 🚀 KUTB - Quick Start Guide

## ⚡ 5-Minute Setup

### Step 1: Install Dependencies (1 min)
```bash
cd kutb
flutter pub get
```

### Step 2: Firebase Setup (2 min)
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase
flutterfire configure
```

Select your Firebase project or create a new one.

### Step 3: Enable Firebase Services (1 min)

Go to [Firebase Console](https://console.firebase.google.com/):

1. **Authentication** → Enable Email/Password
2. **Firestore Database** → Create database
3. **Firestore Rules** → Copy from `firestore.rules` and publish

### Step 4: Run the App (1 min)
```bash
flutter run
```

## 🎯 First Time Usage

### Create Your Account
1. Open the app
2. Click "Sign Up"
3. Fill in your details
4. Click "Sign Up" button

### Book Your First Token
1. Login to Dashboard
2. Click "Book Token" card
3. Enter purpose
4. Click "Book Token"
5. View your token details!

### Make Yourself Admin
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Open Firestore Database
3. Find your user in `users` collection
4. Change `role` from `"user"` to `"admin"`
5. Restart the app

## 📱 Run Commands

### Android
```bash
flutter run
```

### iOS (Mac only)
```bash
flutter run -d ios
```

### Web (for testing)
```bash
flutter run -d chrome
```

### Release Build
```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 🔧 Common Commands

### Clean Build
```bash
flutter clean
flutter pub get
flutter run
```

### Update Dependencies
```bash
flutter pub upgrade
```

### Check for Issues
```bash
flutter doctor
```

### View Connected Devices
```bash
flutter devices
```

## 📂 Project Files Overview

```
kutb/
├── lib/main.dart              # Start here
├── pubspec.yaml               # Dependencies
├── firestore.rules            # Security rules
├── README.md                  # Full documentation
├── SETUP_GUIDE.md            # Detailed setup
├── FIREBASE_SETUP.md         # Firebase config
├── PROJECT_SUMMARY.md        # Complete overview
└── QUICK_START.md            # This file
```

## 🎨 Customization Quick Tips

### Change App Name
Edit `pubspec.yaml`:
```yaml
name: your_app_name
description: "Your app description"
```

### Change Colors
Edit `lib/utils/theme.dart`:
```dart
static const Color primaryColor = Color(0xFF6366F1);
static const Color secondaryColor = Color(0xFF8B5CF6);
```

### Change Package Name
```bash
# Install package
flutter pub add change_app_package_name

# Change package name
flutter pub run change_app_package_name:main com.yourcompany.appname
```

## 🐛 Quick Fixes

### Firebase Not Initialized
```bash
flutterfire configure
flutter clean
flutter pub get
flutter run
```

### Build Failed
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

### Dependencies Error
```bash
flutter pub upgrade --major-versions
flutter pub get
```

### Hot Reload Not Working
Press `R` in terminal or:
```bash
flutter run --hot
```

## 📊 Test Data

### Test User
- Email: `test@example.com`
- Password: `test123`
- Name: `Test User`
- Phone: `1234567890`

### Test Token Purpose
- "Document Verification"
- "New Application"
- "Status Inquiry"
- "General Query"

## 🎯 Key Features to Test

1. ✅ Sign Up / Login
2. ✅ Book Token
3. ✅ View Token History
4. ✅ Dark Mode Toggle
5. ✅ Admin Panel (after making yourself admin)
6. ✅ Search Tokens (admin)
7. ✅ Complete/Skip Token (admin)

## 📱 Supported Platforms

- ✅ Android (API 21+)
- ✅ iOS (iOS 12+)
- ⚠️ Web (limited Firebase support)
- ❌ Desktop (not configured)

## 🔗 Quick Links

- [Flutter Docs](https://docs.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)
- [GetX Docs](https://pub.dev/packages/get)
- [Material 3](https://m3.material.io/)

## 💡 Pro Tips

1. **Use Hot Reload**: Press `r` in terminal for quick UI updates
2. **Use Hot Restart**: Press `R` for full app restart
3. **Check Logs**: Use `flutter logs` to see detailed logs
4. **Use DevTools**: Run `flutter pub global activate devtools` then `flutter pub global run devtools`
5. **Format Code**: Press `Shift+Alt+F` in VS Code

## 🎓 Next Steps

After setup:
1. ✅ Test all features
2. ✅ Customize theme colors
3. ✅ Add app icon
4. ✅ Add splash screen
5. ✅ Test on real device
6. ✅ Build release version
7. ✅ Deploy to stores

## 📞 Need Help?

1. Check `README.md` for full documentation
2. Check `SETUP_GUIDE.md` for detailed setup
3. Check `FIREBASE_SETUP.md` for Firebase issues
4. Check `PROJECT_SUMMARY.md` for project overview

## ⚠️ Important Notes

- **Windows Users**: Enable Developer Mode for symlink support
- **First Run**: May take longer due to Gradle build
- **Firebase**: Requires internet connection
- **Admin Role**: Must be set manually in Firestore

---

**Ready to go? Run `flutter run` and start building! 🚀**
