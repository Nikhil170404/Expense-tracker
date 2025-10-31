# 🐛 Debug Guide - Expenses Not Showing

## What I've Added

I've added comprehensive debug logging throughout the app to help diagnose why expenses aren't showing.

### Debug Logs Added:

1. **HomeScreen** (`lib/views/home/home_screen.dart`)
   - Shows when screen initializes
   - Shows current user email and UID
   - Shows auth status

2. **ExpenseViewModel** (`lib/viewmodels/expense_viewmodel.dart`)
   - Shows when loading expenses starts
   - Shows how many expenses received from Firestore
   - Shows first expense details
   - Shows any errors

3. **FirebaseService** (`lib/services/firebase_service.dart`)
   - Shows when stream is set up
   - Shows snapshot data
   - Shows document processing
   - Shows final expense count

---

## 🔍 How to Debug

### Step 1: Hot Restart the App
Press `R` (capital R) in your terminal, or:
```bash
flutter run -d chrome
```

### Step 2: Check Console Logs

After restarting, look for these emoji indicators in your browser's DevTools console (F12):

```
✅ Firebase initialized successfully
🏠 HomeScreen initState - User: yourname@email.com
🏠 Auth Status: AuthStatus.authenticated
✅ Loading expenses for user: abc123xyz
📊 ExpenseViewModel: Loading expenses for userId: abc123xyz
🔥 FirebaseService: Setting up expenses stream for userId: abc123xyz
🔥 FirebaseService: Snapshot received with X documents
🔥 Processing doc: doc_id_here
✅ FirebaseService: Returning X expenses
✅ ExpenseViewModel: Received X expenses from Firestore
📝 First expense: Coffee - $5.50
```

---

## 🎯 Common Issues & Solutions

### Issue 1: User is NULL
**Logs show:**
```
⚠️ WARNING: User is null in HomeScreen
```

**Solution:**
- Make sure you're logged in
- Check Firebase Authentication is enabled
- Try logging out and logging back in

---

### Issue 2: 0 Documents Received
**Logs show:**
```
🔥 FirebaseService: Snapshot received with 0 documents
```

**Possible Causes:**

**A) No expenses in Firestore**
- Go to Firebase Console: https://console.firebase.google.com/project/expensetracker-7f4de/firestore
- Check if `expenses` collection exists
- Check if expenses have correct structure

**B) userId mismatch**
- Expenses in Firestore must have `userId` field
- The `userId` must match the logged-in user's UID
- Check logs: compare user UID with expense userId

**Solution:**
1. Click "Load Sample Data" button (cloud icon in app)
2. Or add a test expense manually in the app
3. Or check Firestore Console and verify data

---

### Issue 3: Firestore Rules Blocking Access
**Logs show:**
```
❌ ExpenseViewModel: Error loading expenses: [permission-denied]
```

**Solution:**
Update Firestore rules to test mode temporarily:

1. Go to: https://console.firebase.google.com/project/expensetracker-7f4de/firestore/rules
2. Replace with:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```
3. Click "Publish"

---

### Issue 4: Firestore Not Created
**Error in console:**
```
Firestore has not been initialized
```

**Solution:**
1. Go to: https://console.firebase.google.com/project/expensetracker-7f4de/firestore
2. Click "Create database"
3. Select "Start in test mode"
4. Choose location
5. Click "Enable"

---

## 🧪 Testing Steps

### Test 1: Verify Firebase Connection
```
Expected logs:
✅ Firebase initialized successfully
```

If you see this, Firebase is working.

---

### Test 2: Verify User Authentication
```
Expected logs:
🏠 HomeScreen initState - User: test@example.com
🏠 Auth Status: AuthStatus.authenticated
```

If user email shows, authentication is working.

---

### Test 3: Verify Firestore Query
```
Expected logs:
🔥 FirebaseService: Setting up expenses stream for userId: [some-uid]
🔥 FirebaseService: Snapshot received with X documents
```

- If X = 0: No expenses in database
- If X > 0: Expenses exist, check if they're displaying

---

### Test 4: Verify Data Processing
```
Expected logs:
🔥 Processing doc: [doc-id]
✅ FirebaseService: Returning X expenses
✅ ExpenseViewModel: Received X expenses from Firestore
📝 First expense: Coffee - $5.50
```

If you see these, data is being processed correctly.

---

## 📊 Manual Firestore Check

### Check if expenses exist in Firestore:

1. Go to: https://console.firebase.google.com/project/expensetracker-7f4de/firestore/data

2. Look for `expenses` collection

3. Click on any expense document

4. Verify structure:
```javascript
{
  "amount": 5.50,
  "category": "food",
  "date": Timestamp,
  "description": "Morning coffee",
  "title": "Coffee",
  "userId": "abc123xyz" // <-- MUST match logged-in user's UID!
}
```

5. **IMPORTANT:** The `userId` field MUST match your logged-in user's UID

### How to find your user's UID:

Look in console logs for:
```
✅ Loading expenses for user: abc123xyz
```

The string after "user:" is your UID.

---

## 🔧 Quick Fixes

### Fix 1: Add Test Expense Directly in Firestore

1. Go to Firestore Console
2. Click `expenses` collection (or create it)
3. Click "Add document"
4. Use auto-generated ID
5. Add fields:
```
amount (number): 5.50
category (string): food
date (timestamp): [pick today]
title (string): Test Coffee
userId (string): [YOUR USER UID FROM LOGS]
```
6. Click "Save"
7. Check app - expense should appear!

---

### Fix 2: Verify User UID Matches

**In browser console, run:**
```javascript
// Check current user UID
console.log(firebase.auth().currentUser.uid);
```

Compare this with the `userId` field in your Firestore expenses.

---

### Fix 3: Reset Authentication

If nothing works:

1. Log out of the app
2. Sign up with a NEW email: `newtest@example.com`
3. Add a new expense
4. Check if it appears

This ensures a fresh user with matching UIDs.

---

## 📞 What to Share if Still Broken

If expenses still don't show after trying all fixes, copy these logs:

1. **From browser console (F12):**
   - All lines with 🏠, 📊, 🔥, ✅, ❌
   - Any red error messages

2. **From Firestore Console:**
   - Screenshot of `expenses` collection
   - One expense document structure
   - Count of documents

3. **From Authentication Console:**
   - Screenshot showing your test user exists

---

## ✅ Success Indicators

You'll know it's working when you see:

```
✅ Firebase initialized successfully
🏠 HomeScreen initState - User: test@example.com
✅ Loading expenses for user: abc123xyz
🔥 FirebaseService: Snapshot received with 5 documents
✅ ExpenseViewModel: Received 5 expenses from Firestore
📝 First expense: Coffee - $5.50
```

And expenses appear on the home screen!

---

**Last Updated:** 2025-10-31
**Purpose:** Debug why expenses aren't displaying in the app
