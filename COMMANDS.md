# 📟 KUTB - All Commands Reference

## Flutter Commands

### Project Setup
```bash
# Create new Flutter project
flutter create kutb

# Navigate to project
cd kutb

# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Check for outdated packages
flutter pub outdated

# Clean build files
flutter clean
```

### Running the App
```bash
# Run in debug mode
flutter run

# Run in release mode
flutter run --release

# Run on specific device
flutter run -d <device-id>

# Run on Android
flutter run -d android

# Run on iOS
flutter run -d ios

# Run on Chrome (web)
flutter run -d chrome

# Run with hot reload enabled
flutter run --hot
```

### Building the App
```bash
# Build Android APK (debug)
flutter build apk --debug

# Build Android APK (release)
flutter build apk --release

# Build Android App Bundle (for Play Store)
flutter build appbundle --release

# Build iOS (release)
flutter build ios --release

# Build for web
flutter build web

# Build with split per ABI (smaller APKs)
flutter build apk --split-per-abi
```

### Development Tools
```bash
# Check Flutter installation
flutter doctor

# Check Flutter installation (verbose)
flutter doctor -v

# List connected devices
flutter devices

# Analyze code
flutter analyze

# Format code
flutter format .

# Run tests
flutter test

# Run specific test
flutter test test/widget_test.dart

# Generate code coverage
flutter test --coverage

# View logs
flutter logs
```

### Package Management
```bash
# Add a package
flutter pub add package_name

# Add a dev dependency
flutter pub add --dev package_name

# Remove a package
flutter pub remove package_name

# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade

# Upgrade specific package
flutter pub upgrade package_name

# Show dependency tree
flutter pub deps
```

## Firebase Commands

### Firebase CLI Setup
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Logout from Firebase
firebase logout

# List Firebase projects
firebase projects:list

# Select Firebase project
firebase use project-id
```

### Firebase Initialization
```bash
# Initialize Firebase in project
firebase init

# Initialize specific features
firebase init firestore
firebase init auth
firebase init hosting
```

### FlutterFire CLI
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase for Flutter
flutterfire configure

# Reconfigure Firebase
flutterfire reconfigure
```

### Firebase Deployment
```bash
# Deploy all
firebase deploy

# Deploy Firestore rules only
firebase deploy --only firestore:rules

# Deploy Firestore indexes only
firebase deploy --only firestore:indexes

# Deploy hosting only
firebase deploy --only hosting

# Deploy functions only
firebase deploy --only functions
```

### Firebase Emulator
```bash
# Start emulators
firebase emulators:start

# Start specific emulator
firebase emulators:start --only firestore

# Export emulator data
firebase emulators:export ./emulator-data

# Import emulator data
firebase emulators:start --import=./emulator-data
```

## Git Commands

### Basic Git
```bash
# Initialize repository
git init

# Add all files
git add .

# Add specific file
git add filename

# Commit changes
git commit -m "commit message"

# Push to remote
git push origin main

# Pull from remote
git pull origin main

# Check status
git status

# View commit history
git log

# View changes
git diff
```

### Branching
```bash
# Create new branch
git branch branch-name

# Switch to branch
git checkout branch-name

# Create and switch to branch
git checkout -b branch-name

# List branches
git branch

# Delete branch
git branch -d branch-name

# Merge branch
git merge branch-name
```

### Remote Repository
```bash
# Add remote
git remote add origin <url>

# View remotes
git remote -v

# Remove remote
git remote remove origin

# Clone repository
git clone <url>
```

## Android Commands

### Gradle
```bash
# Navigate to android folder
cd android

# Clean build
./gradlew clean

# Build debug APK
./gradlew assembleDebug

# Build release APK
./gradlew assembleRelease

# Build app bundle
./gradlew bundleRelease

# List tasks
./gradlew tasks

# Check dependencies
./gradlew dependencies
```

### ADB (Android Debug Bridge)
```bash
# List devices
adb devices

# Install APK
adb install app-release.apk

# Uninstall app
adb uninstall com.example.kutb

# View logs
adb logcat

# Clear app data
adb shell pm clear com.example.kutb

# Take screenshot
adb shell screencap /sdcard/screen.png

# Pull file from device
adb pull /sdcard/screen.png

# Push file to device
adb push file.txt /sdcard/
```

## iOS Commands (Mac Only)

### CocoaPods
```bash
# Navigate to ios folder
cd ios

# Install pods
pod install

# Update pods
pod update

# Deintegrate pods
pod deintegrate

# Clean pods
pod cache clean --all
```

### Xcode
```bash
# Open workspace
open Runner.xcworkspace

# Clean build folder
xcodebuild clean

# Build project
xcodebuild -workspace Runner.xcworkspace -scheme Runner build

# Archive project
xcodebuild -workspace Runner.xcworkspace -scheme Runner archive
```

## VS Code Commands

### Terminal Commands
```bash
# Open VS Code
code .

# Open specific file
code filename.dart

# Install extension
code --install-extension extension-id

# List extensions
code --list-extensions
```

### Keyboard Shortcuts (Windows/Linux)
```
Ctrl + Shift + P    - Command Palette
Ctrl + P            - Quick Open File
Ctrl + `            - Toggle Terminal
Ctrl + B            - Toggle Sidebar
Ctrl + Shift + F    - Search in Files
Ctrl + Shift + H    - Replace in Files
F5                  - Start Debugging
Shift + F5          - Stop Debugging
Ctrl + K, Ctrl + S  - Keyboard Shortcuts
```

## Package-Specific Commands

### Change App Package Name
```bash
# Install package
flutter pub add change_app_package_name

# Change package name
flutter pub run change_app_package_name:main com.yourcompany.appname
```

### Flutter Launcher Icons
```bash
# Install package
flutter pub add --dev flutter_launcher_icons

# Generate icons
flutter pub run flutter_launcher_icons
```

### Flutter Native Splash
```bash
# Install package
flutter pub add --dev flutter_native_splash

# Generate splash screen
flutter pub run flutter_native_splash:create
```

## Debugging Commands

### Flutter DevTools
```bash
# Install DevTools
flutter pub global activate devtools

# Run DevTools
flutter pub global run devtools

# Open DevTools in browser
flutter pub global run devtools --port=9100
```

### Performance
```bash
# Profile app
flutter run --profile

# Trace performance
flutter run --trace-startup

# Measure build time
flutter build apk --release --verbose
```

## Testing Commands

### Unit Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/unit_test.dart

# Run tests with coverage
flutter test --coverage

# View coverage report
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

### Integration Tests
```bash
# Run integration tests
flutter test integration_test

# Run on device
flutter test integration_test/app_test.dart -d <device-id>
```

## Maintenance Commands

### Update Flutter
```bash
# Update Flutter SDK
flutter upgrade

# Switch Flutter channel
flutter channel stable
flutter channel beta
flutter channel dev

# Downgrade Flutter
flutter downgrade
```

### Clean Project
```bash
# Full clean
flutter clean
cd android && ./gradlew clean && cd ..
cd ios && pod deintegrate && pod install && cd ..
flutter pub get
```

### Fix Common Issues
```bash
# Fix pub cache
flutter pub cache repair

# Fix Flutter doctor issues
flutter doctor --android-licenses

# Reset Flutter
flutter clean
rm -rf ~/.pub-cache
flutter pub get
```

## Deployment Commands

### Android Deployment
```bash
# Generate keystore
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload

# Build signed APK
flutter build apk --release

# Build signed App Bundle
flutter build appbundle --release

# Verify APK
apksigner verify app-release.apk
```

### iOS Deployment
```bash
# Build for App Store
flutter build ios --release

# Archive in Xcode
# Product > Archive

# Upload to App Store
# Window > Organizer > Upload to App Store
```

## Useful Aliases (Optional)

Add to your `.bashrc` or `.zshrc`:

```bash
# Flutter aliases
alias fr="flutter run"
alias fb="flutter build"
alias fc="flutter clean"
alias fp="flutter pub get"
alias fd="flutter doctor"
alias ft="flutter test"

# Git aliases
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
alias gl="git log --oneline"

# Android aliases
alias adb-devices="adb devices"
alias adb-install="adb install"
alias adb-logs="adb logcat"
```

## Environment Variables

### Set Flutter Path (Windows)
```powershell
# Add to System Environment Variables
setx PATH "%PATH%;C:\flutter\bin"
```

### Set Flutter Path (Mac/Linux)
```bash
# Add to ~/.bashrc or ~/.zshrc
export PATH="$PATH:/path/to/flutter/bin"
export PATH="$PATH":"$HOME/.pub-cache/bin"
```

## Quick Reference

### Most Used Commands
```bash
# Development
flutter run
flutter hot reload (press 'r' in terminal)
flutter hot restart (press 'R' in terminal)

# Building
flutter build apk --release
flutter build appbundle --release

# Maintenance
flutter clean
flutter pub get
flutter doctor

# Testing
flutter test
flutter analyze
```

### Emergency Commands
```bash
# App not running?
flutter clean && flutter pub get && flutter run

# Build failing?
cd android && ./gradlew clean && cd .. && flutter clean && flutter run

# Dependency issues?
flutter pub cache repair && flutter pub get

# Flutter issues?
flutter doctor -v
```

## Help Commands

```bash
# General help
flutter help

# Command-specific help
flutter run --help
flutter build --help
flutter test --help

# Package help
flutter pub help

# Firebase help
firebase --help
firebase init --help
```

---

**Pro Tip**: Create a `Makefile` or `scripts/` folder with commonly used command combinations for your project!

**Example Makefile**:
```makefile
.PHONY: run clean build test

run:
	flutter run

clean:
	flutter clean
	flutter pub get

build:
	flutter build apk --release

test:
	flutter test

deploy:
	flutter build appbundle --release
```

Then just run: `make run`, `make clean`, `make build`, etc.
