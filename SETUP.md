# 🚀 Quick Setup Guide - Expense Splitter

## Step 1: Install Dependencies
```bash
cd c:\ExpenseSplitter
npm install
```

## Step 2: Set up Firebase

### 2.1 Create Firebase Project
1. Go to https://console.firebase.google.com/
2. Click "Add project"
3. Enter project name (e.g., "expense-splitter")
4. Disable Google Analytics (optional)
5. Click "Create project"

### 2.2 Enable Authentication
1. In Firebase Console, go to **Authentication**
2. Click "Get started"
3. Click "Email/Password"
4. Enable it and click "Save"

### 2.3 Enable Firestore
1. Go to **Firestore Database**
2. Click "Create database"
3. Choose "Start in test mode"
4. Select a location
5. Click "Enable"

### 2.4 Get Firebase Credentials

**For Backend (Service Account):**
1. Go to **Project Settings** (gear icon)
2. Click **Service accounts** tab
3. Click "Generate new private key"
4. Download the JSON file
5. Open it and copy:
   - `project_id` → FIREBASE_PROJECT_ID
   - `private_key` → FIREBASE_PRIVATE_KEY
   - `client_email` → FIREBASE_CLIENT_EMAIL

**For Frontend (Web App):**
1. Go to **Project Settings** > **General** tab
2. Scroll to "Your apps"
3. Click web icon (</>) to add web app
4. Register app with nickname
5. Copy the config values:
   - apiKey → REACT_APP_FIREBASE_API_KEY
   - authDomain → REACT_APP_FIREBASE_AUTH_DOMAIN
   - projectId → REACT_APP_FIREBASE_PROJECT_ID
   - storageBucket → REACT_APP_FIREBASE_STORAGE_BUCKET
   - messagingSenderId → REACT_APP_FIREBASE_MESSAGING_SENDER_ID
   - appId → REACT_APP_FIREBASE_APP_ID

### 2.5 Update .env File
Open `c:\ExpenseSplitter\.env` and fill in all the Firebase values

## Step 3: Set up MongoDB

### Option A: Local MongoDB
1. Install MongoDB from https://www.mongodb.com/try/download/community
2. Start MongoDB service
3. Keep default connection: `mongodb://localhost:27017/expense_splitter`

### Option B: MongoDB Atlas (Cloud)
1. Go to https://www.mongodb.com/cloud/atlas
2. Create free account
3. Create a free cluster
4. Click "Connect" → "Connect your application"
5. Copy connection string
6. Update `.env` with: `MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/expense_splitter`

## Step 4: Deploy Firestore Security Rules

```bash
# Install Firebase CLI (if not installed)
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase in project
firebase init firestore
# Select your project
# Press Enter for default firestore.rules
# Press Enter for default firestore.indexes.json

# Deploy security rules
firebase deploy --only firestore:rules
```

## Step 5: Run the Application

```bash
# Run both backend and frontend
npm run dev
```

The app will open at http://localhost:3000

## Step 6: Test the Application

1. **Register**: Create a new account
2. **Create Group**: Add a group with members
3. **Add Expense**: Create an expense and split it
4. **View Dashboard**: See real-time summaries
5. **Test Real-time**: Open in two browsers and see live updates!

---

## Troubleshooting

### MongoDB Connection Error
- Make sure MongoDB is running
- Check connection string in `.env`

### Firebase Authentication Error
- Verify all Firebase credentials in `.env`
- Make sure Email/Password is enabled in Firebase Console

### Port Already in Use
- Change PORT in `.env` to 5001 or another available port

### Firestore Permission Denied
- Make sure security rules are deployed
- Verify user is authenticated

---

## Project Requirements Checklist

✅ **MongoDB**
- 3 Collections (users, groups, expenses)
- CRUD operations on all collections
- Aggregation pipeline for summaries
- Indexes on key fields
- Query performance analysis with explain()

✅ **Firebase**
- Email/Password authentication
- Firestore for real-time sync
- Security rules for data protection
- Live updates across clients

✅ **GUI**
- Login/Register screen
- Expense entry form
- Dashboard with real-time data
- Interactive and user-friendly
- Modern glassmorphism design

---

## Next Steps After Setup

1. **Customize**: Modify colors, add more categories
2. **Enhance**: Add user profiles, expense photos
3. **Deploy**: Host on Vercel/Netlify (frontend) + Heroku (backend)
4. **Scale**: Add more features like recurring expenses, notifications

Enjoy your Expense Splitter! 🎉
