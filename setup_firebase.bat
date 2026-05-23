@echo off
echo ========================================
echo    KUTB Firebase Setup Script
echo ========================================
echo.

echo Step 1: Adding FlutterFire CLI to PATH...
set PATH=%PATH%;C:\Users\ASUS\AppData\Local\Pub\Cache\bin
echo Done!
echo.

echo Step 2: Checking FlutterFire CLI installation...
flutterfire --version
if %errorlevel% neq 0 (
    echo FlutterFire CLI not found. Installing...
    dart pub global activate flutterfire_cli
)
echo.

echo Step 3: Configuring Firebase...
echo.
echo IMPORTANT: You will need to:
echo 1. Login to Firebase (if not already logged in)
echo 2. Select or create a Firebase project
echo 3. Select platforms (Android, iOS, Web)
echo.
pause

flutterfire configure

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo    Firebase Configuration Successful!
    echo ========================================
    echo.
    echo Next steps:
    echo 1. Enable Authentication in Firebase Console
    echo 2. Create Firestore Database
    echo 3. Deploy security rules
    echo 4. Run: flutter pub get
    echo 5. Run: flutter run
    echo.
) else (
    echo.
    echo ========================================
    echo    Configuration Failed!
    echo ========================================
    echo.
    echo Please follow manual setup in:
    echo FIREBASE_CONNECTION_GUIDE.md
    echo.
)

pause
