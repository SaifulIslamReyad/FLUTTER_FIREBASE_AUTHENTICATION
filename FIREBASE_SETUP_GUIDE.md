# 🔥 Firebase Setup Guide for Notice and Routine App

## Prerequisites

Make sure you have:

- ✅ Flutter SDK installed
- ✅ Node.js installed (for Firebase CLI)
- ✅ A Google account

## Step 1: Install Required Tools

### Install Firebase CLI

```bash
npm install -g firebase-tools
```

### Install FlutterFire CLI

```bash
dart pub global activate flutterfire_cli
```

## Step 2: Create Firebase Project

1. **Go to Firebase Console**: https://console.firebase.google.com/
2. **Click "Create a project"**
3. **Enter project details**:
   - Project name: `notice-and-routine` (or your preferred name)
   - Project ID: Will be auto-generated (e.g., `notice-and-routine-12345`)
4. **Enable Google Analytics** (optional but recommended)
5. **Click "Create project"**

## Step 3: Login to Firebase CLI

```bash
firebase login
```

This will open a browser window for Google authentication.

## Step 4: Configure FlutterFire

Navigate to your project directory and run:

```bash
cd "d:\dev2.0\flutterauth"
flutterfire configure
```

### During Configuration:

1. **Select your Firebase project** (the one you just created)
2. **Select platforms to support**:
   - ✅ Android (`com.notice.routine`)
   - ✅ iOS (`com.notice.routine`)
   - ✅ Web (if needed)
   - ✅ macOS (if needed)
   - ✅ Windows (if needed)

This will automatically:

- Generate proper `firebase_options.dart`
- Update `google-services.json` for Android
- Create `GoogleService-Info.plist` for iOS
- Configure all platform-specific settings

## Step 5: Enable Firebase Services

In the Firebase Console, enable the services you need:

### Authentication

1. Go to **Authentication** → **Sign-in method**
2. Enable providers you want:
   - ✅ **Email/Password**
   - ✅ **Google Sign-In**
   - Add others as needed

### Firestore Database (if needed)

1. Go to **Firestore Database**
2. Click **Create database**
3. Choose **Start in test mode** (for development)
4. Select a location

### Cloud Storage (if needed)

1. Go to **Storage**
2. Click **Get started**
3. Choose **Start in test mode**

## Step 6: Configure Google Sign-In (Additional Setup)

### For Android:

1. In Firebase Console → **Project Settings** → **General**
2. Download the updated `google-services.json`
3. Place it in `android/app/google-services.json`

### For iOS:

1. Download `GoogleService-Info.plist`
2. Add it to your iOS project through Xcode:
   - Open `ios/Runner.xcworkspace` in Xcode
   - Right-click on Runner → Add Files
   - Select `GoogleService-Info.plist`
   - Make sure to add it to the Runner target

### Update iOS Info.plist

Add this to `ios/Runner/Info.plist` inside the `<dict>` tag:

```xml
<!-- Google Sign-in Section -->
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <!-- Replace with your REVERSED_CLIENT_ID from GoogleService-Info.plist -->
            <string>YOUR_REVERSED_CLIENT_ID</string>
        </array>
    </dict>
</array>
<!-- End of the Google Sign-in Section -->
```

## Step 7: Test Your Setup

Run the app to test Firebase integration:

```bash
flutter run
```

## Troubleshooting

### Common Issues:

1. **Package name mismatch**: Ensure all package names are `com.notice.routine`
2. **SHA fingerprints**: For release builds, add SHA-1 fingerprints in Firebase Console
3. **iOS bundle ID**: Ensure it matches `com.notice.routine` in Xcode

### Generate SHA-1 fingerprint for Android:

```bash
cd android
./gradlew signingReport
```

### Add fingerprint to Firebase:

1. Go to **Project Settings** → **General** → **Your apps**
2. Click on your Android app
3. Add the SHA-1 fingerprint

## Next Steps

After completing the setup:

1. ✅ Test authentication flows
2. ✅ Update security rules for production
3. ✅ Configure app distribution
4. ✅ Set up analytics events

## Important Notes

⚠️ **Security**:

- Change Firestore rules from test mode to production rules
- Review and update security rules before launching

⚠️ **API Keys**:

- Never commit sensitive API keys to version control
- Use environment variables for sensitive configuration

🎉 **Your Notice and Routine app is now ready with Firebase!**
