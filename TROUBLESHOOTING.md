# 🚀 Quick Start Guide

## Common Issues & Solutions

### Issue: "This site can't be reached"

This means the servers aren't running. Follow these steps:

#### Solution 1: Using the Startup Script (Easiest)

1. **Double-click** `start.bat` in the ExpenseSplitter folder
2. Wait for both servers to start
3. Browser will open automatically at http://localhost:3000

#### Solution 2: Manual Start

1. **Open PowerShell as Administrator**
2. Navigate to project:
   ```powershell
   cd c:\ExpenseSplitter
   ```

3. **Install dependencies** (first time only):
   ```powershell
   npm install
   ```

4. **Start the application**:
   ```powershell
   npm run dev
   ```

5. **Open browser** to http://localhost:3000

#### Solution 3: Start Backend and Frontend Separately

**Terminal 1 - Backend:**
```powershell
cd c:\ExpenseSplitter
npm run server
```

**Terminal 2 - Frontend:**
```powershell
cd c:\ExpenseSplitter
npm start
```

---

## Before Running - IMPORTANT!

### 1. Configure Environment Variables

Edit `.env` file and add your credentials:

```env
# MongoDB - Use one of these:
MONGODB_URI=mongodb://localhost:27017/expense_splitter
# OR for MongoDB Atlas:
# MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/expense_splitter

# Firebase credentials (get from Firebase Console)
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxxxx@your-project.iam.gserviceaccount.com

REACT_APP_FIREBASE_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
REACT_APP_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
REACT_APP_FIREBASE_PROJECT_ID=your-project-id
REACT_APP_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
REACT_APP_FIREBASE_MESSAGING_SENDER_ID=123456789012
REACT_APP_FIREBASE_APP_ID=1:123456789012:web:abcdef123456
```

### 2. Start MongoDB

**If using local MongoDB:**
- Make sure MongoDB service is running
- Default: `mongodb://localhost:27017`

**If using MongoDB Atlas:**
- Create free cluster at mongodb.com/cloud/atlas
- Get connection string
- Update MONGODB_URI in .env

### 3. Set up Firebase

See [SETUP.md](SETUP.md) for detailed Firebase configuration steps.

---

## Troubleshooting

### PowerShell Script Execution Error

If you see "running scripts is disabled", run PowerShell as Administrator:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Port Already in Use

If port 3000 or 5000 is busy:

1. Find and kill the process:
   ```powershell
   netstat -ano | findstr :3000
   taskkill /PID <PID> /F
   ```

2. Or change the port in `.env`:
   ```env
   PORT=5001
   ```

### MongoDB Connection Error

- Verify MongoDB is running
- Check connection string in `.env`
- For Atlas: whitelist your IP address

### Firebase Authentication Error

- Verify all Firebase credentials in `.env`
- Check Email/Password is enabled in Firebase Console
- Deploy Firestore security rules:
  ```powershell
  firebase deploy --only firestore:rules
  ```

### Dependencies Not Installing

Try clearing cache:
```powershell
npm cache clean --force
npm install
```

---

## What Should Happen When Running

1. **Backend starts** on http://localhost:5000
   - You'll see: "✅ MongoDB connected successfully"
   - You'll see: "✅ Firebase Admin initialized successfully"
   - You'll see: "🚀 Server running on http://localhost:5000"

2. **Frontend starts** on http://localhost:3000
   - Browser opens automatically
   - You'll see the Login page

3. **Test the app**:
   - Register a new account
   - Create a group
   - Add expenses
   - See real-time updates!

---

## Quick Commands Reference

```powershell
# Install dependencies
npm install

# Start both servers (recommended)
npm run dev

# Start backend only
npm run server

# Start frontend only
npm start

# Build for production
npm run build
```

---

## Need Help?

1. Check `.env` file has all credentials
2. Verify MongoDB is running
3. Verify Firebase project is configured
4. Check console for error messages
5. Review [SETUP.md](SETUP.md) for detailed setup

---

**Ready to start?** Double-click `start.bat` or run `npm run dev`! 🚀
