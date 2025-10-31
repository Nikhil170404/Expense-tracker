# Firebase Setup Guide

This guide will walk you through setting up Firebase for the Finance Expense Tracker app.

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Create Firebase Project](#create-firebase-project)
3. [Android Setup](#android-setup)
4. [iOS Setup](#ios-setup)
5. [Enable Firebase Services](#enable-firebase-services)
6. [Configure FlutterFire](#configure-flutterfire)
7. [Security Rules](#security-rules)
8. [Testing](#testing)
9. [Troubleshooting](#troubleshooting)

---

## Prerequisites

Before you begin, ensure you have:
- ✅ A Google account
- ✅ Flutter SDK installed (3.9.2 or higher)
- ✅ Android Studio or Xcode (for iOS)
- ✅ Command line tools installed

---

## Create Firebase Project

### Step 1: Go to Firebase Console
1. Open [Firebase Console](https://console.firebase.google.com/)
2. Sign in with your Google account

### Step 2: Create New Project
1. Click **"Add project"** or **"Create a project"**
2. Enter project name: `finance-expense-tracker`
3. Click **"Continue"**

### Step 3: Google Analytics (Optional)
1. Toggle Google Analytics if you want analytics (recommended for production)
2. Select or create an Analytics account
3. Click **"Create project"**
4. Wait for project creation (takes ~30 seconds)
5. Click **"Continue"** when ready

---

## Android Setup

### Step 1: Register Android App

1. In Firebase Console, click the **Android icon** to add an Android app
2. Fill in the details:
   - **Android package name**: `com.example.finance_expense_tracker`
     - ⚠️ This must match the package name in your `android/app/build.gradle`
   - **App nickname** (optional): `Finance Tracker Android`
   - **Debug signing certificate SHA-1** (optional): Skip for now
3. Click **"Register app"**

### Step 2: Download Configuration File

1. Download `google-services.json`
2. Place it in: `android/app/google-services.json`

```bash
# From your project root
mv ~/Downloads/google-services.json android/app/
```

### Step 3: Configure Android Project

The Flutter Firebase plugins handle most configuration automatically, but verify:

**android/build.gradle** should have:
```gradle
buildscript {
    dependencies {
        // ... other dependencies
        classpath 'com.google.gms:google-services:4.3.15'
    }
}
```

**android/app/build.gradle** should have:
```gradle
apply plugin: 'com.android.application'
apply plugin: 'com.google.gms.google-services'  // Add this line

android {
    defaultConfig {
        applicationId "com.example.finance_expense_tracker"  // Verify this matches Firebase
        // ...
    }
}
```

---

## iOS Setup

### Step 1: Register iOS App

1. In Firebase Console, click the **iOS icon** to add an iOS app
2. Fill in the details:
   - **iOS bundle ID**: `com.example.financeExpenseTracker`
     - ⚠️ This must match the Bundle Identifier in Xcode
   - **App nickname** (optional): `Finance Tracker iOS`
   - **App Store ID** (optional): Skip for now
3. Click **"Register app"**

### Step 2: Download Configuration File

1. Download `GoogleService-Info.plist`
2. Open your project in Xcode:
   ```bash
   open ios/Runner.xcworkspace
   ```
3. Drag `GoogleService-Info.plist` into the `Runner` folder in Xcode
4. In the dialog, check **"Copy items if needed"**
5. Click **"Finish"**

### Step 3: Verify Bundle ID

1. In Xcode, select **Runner** in the navigator
2. Select **Runner** under **TARGETS**
3. Go to the **"Signing & Capabilities"** tab
4. Verify **Bundle Identifier** is: `com.example.financeExpenseTracker`

---

## Enable Firebase Services

### 1. Enable Firebase Authentication

1. In Firebase Console, go to **"Build" > "Authentication"**
2. Click **"Get started"**
3. Go to the **"Sign-in method"** tab
4. Click on **"Email/Password"**
5. Enable **"Email/Password"** (first toggle)
6. Click **"Save"**

### 2. Create Firestore Database

1. In Firebase Console, go to **"Build" > "Firestore Database"**
2. Click **"Create database"**
3. Select **"Start in test mode"** (for development)
   ```
   Warning: Test mode allows anyone to read/write data.
   We'll update security rules later.
   ```
4. Choose a location:
   - Select a region close to your users
   - Recommended: `us-central1` or closest to you
5. Click **"Enable"**

### 3. (Optional) Enable Firebase Storage

If you plan to add receipt image uploads:
1. Go to **"Build" > "Storage"**
2. Click **"Get started"**
3. Start in **test mode**
4. Choose same location as Firestore
5. Click **"Done"**

---

## Configure FlutterFire

### Step 1: Install FlutterFire CLI

```bash
# Activate FlutterFire CLI globally
dart pub global activate flutterfire_cli

# Verify installation
flutterfire --version
```

### Step 2: Login to Firebase

```bash
# Login to Firebase (opens browser)
firebase login

# If firebase command not found, install Firebase Tools:
npm install -g firebase-tools
```

### Step 3: Configure Your Flutter Project

```bash
# Navigate to your project directory
cd /path/to/flutter_application_1

# Run FlutterFire configure
flutterfire configure
```

This command will:
1. Ask you to select your Firebase project
2. Ask which platforms to support (Android, iOS, Web, etc.)
3. Generate `lib/firebase_options.dart` automatically
4. Configure all necessary settings

### Step 4: Verify Configuration

Check that `lib/firebase_options.dart` was created:
```bash
ls lib/firebase_options.dart
```

The file should look like:
```dart
// File generated by FlutterFire CLI.
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    // Platform-specific configuration...
  }
}
```

---

## Security Rules

### Firestore Security Rules

Update Firestore rules for production security:

1. In Firebase Console, go to **"Firestore Database" > "Rules"**
2. Replace the default rules with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // Helper function: Check if user is authenticated
    function isSignedIn() {
      return request.auth != null;
    }

    // Helper function: Check if user owns the document
    function isOwner(userId) {
      return request.auth.uid == userId;
    }

    // Users collection - users can only read/write their own data
    match /users/{userId} {
      allow read, write: if isSignedIn() && isOwner(userId);
    }

    // Expenses collection - users can only access their own expenses
    match /expenses/{expenseId} {
      // Allow create if user is signed in
      allow create: if isSignedIn()
                    && request.resource.data.userId == request.auth.uid;

      // Allow read, update, delete only if user owns the expense
      allow read, update, delete: if isSignedIn()
                                  && resource.data.userId == request.auth.uid;
    }

    // Deny all other access
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

3. Click **"Publish"**

### Firebase Storage Rules (if enabled)

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /receipts/{userId}/{receiptId} {
      allow read: if request.auth != null && request.auth.uid == userId;
      allow write: if request.auth != null
                   && request.auth.uid == userId
                   && request.resource.size < 5 * 1024 * 1024  // Max 5MB
                   && request.resource.contentType.matches('image/.*');
    }
  }
}
```

---

## Testing

### Test Firebase Connection

1. Run your app:
   ```bash
   flutter run
   ```

2. Check debug console for Firebase initialization:
   ```
   I/flutter: Firebase initialized successfully
   ```

### Test Authentication

1. Open the app
2. Click "Sign Up"
3. Enter email: `test@example.com`
4. Enter password: `password123`
5. Click "Sign Up"

6. Verify in Firebase Console:
   - Go to **Authentication > Users**
   - You should see the new user

### Test Firestore

1. In the app, add an expense
2. Verify in Firebase Console:
   - Go to **Firestore Database > Data**
   - You should see the `expenses` collection
   - Click on a document to see the expense data

---

## Troubleshooting

### Android Issues

#### Error: "google-services.json not found"
**Solution:**
```bash
# Verify file location
ls android/app/google-services.json

# If not there, re-download from Firebase Console
```

#### Error: "Default FirebaseApp is not initialized"
**Solution:**
1. Ensure `google-services.json` is in `android/app/`
2. Clean and rebuild:
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

### iOS Issues

#### Error: "GoogleService-Info.plist not found"
**Solution:**
1. Open Xcode: `open ios/Runner.xcworkspace`
2. Verify `GoogleService-Info.plist` is in Runner folder
3. Re-add it if missing (drag and drop, check "Copy items if needed")

#### Error: "Bundle Identifier doesn't match"
**Solution:**
1. In Xcode, check Bundle Identifier matches Firebase console
2. Update in Xcode or re-register app in Firebase

### General Issues

#### Error: "FlutterFire command not found"
**Solution:**
```bash
# Add Dart pub global bin to PATH
export PATH="$PATH":"$HOME/.pub-cache/bin"

# Or reinstall
dart pub global activate flutterfire_cli
```

#### Error: "Permission denied" in Firestore
**Solution:**
1. Check Firestore rules allow your operation
2. Verify user is authenticated: `FirebaseAuth.instance.currentUser != null`
3. Check `userId` field matches authenticated user's UID

---

## Next Steps

After successful setup:

1. ✅ Test signup/login functionality
2. ✅ Test adding/viewing/deleting expenses
3. ✅ Update security rules for production
4. ✅ Set up Firebase indexes for complex queries
5. ✅ Configure Firebase Analytics (optional)
6. ✅ Set up Cloud Functions (if needed)

---

## Resources

- [FlutterFire Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com/)
- [Firebase CLI Reference](https://firebase.google.com/docs/cli)
- [Firestore Security Rules Guide](https://firebase.google.com/docs/firestore/security/get-started)

---

## Support

If you encounter issues:
1. Check the [FlutterFire GitHub Issues](https://github.com/firebase/flutterfire/issues)
2. Review [Firebase Documentation](https://firebase.google.com/docs)
3. Ask on [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter+firebase)

---

**Last Updated:** 2025-10-31
**Firebase SDK Version:** Latest
**FlutterFire Version:** Check `pubspec.yaml`
