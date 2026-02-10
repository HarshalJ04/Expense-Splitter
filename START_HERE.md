# ⚡ START HERE - Quick Start Instructions

## The Problem
You're seeing "This site can't be reached" because the servers aren't running yet.

## The Solution (3 Steps)

### Step 1: Configure Firebase & MongoDB

1. **Edit the `.env` file** in this folder
2. **Add your Firebase credentials** (see SETUP.md for how to get these)
3. **Verify MongoDB** is running (or use MongoDB Atlas)

**IMPORTANT:** The app won't work without proper `.env` configuration!

### Step 2: Install Dependencies (One Time Only)

Open PowerShell in this folder and run:
```powershell
npm install
```

**OR** if you get a script execution error:
```powershell
powershell -ExecutionPolicy Bypass -Command "npm install"
```

### Step 3: Start the Application

**Option A - Easy Way:**
- Double-click `start.bat`

**Option B - Command Line:**
```powershell
npm run dev
```

This will start:
- Backend server on http://localhost:5000
- Frontend app on http://localhost:3000

The browser should open automatically to http://localhost:3000

---

## What You Should See

✅ **Backend Terminal:**
```
✅ MongoDB connected successfully
✅ Database indexes created successfully
✅ Firebase Admin initialized successfully
🚀 Server running on http://localhost:5000
```

✅ **Frontend Terminal:**
```
Compiled successfully!
webpack compiled with 0 warnings

You can now view expense-splitter in the browser.
  Local:            http://localhost:3000
```

✅ **Browser:**
- Login/Register page appears
- Modern dark theme with purple gradients

---

## Still Not Working?

### Check These:

1. **Is `.env` configured?**
   - Open `.env` file
   - Make sure Firebase credentials are filled in
   - Make sure MongoDB URI is correct

2. **Is MongoDB running?**
   - Local: Start MongoDB service
   - Atlas: Check connection string

3. **Are dependencies installed?**
   - Run `npm install` again
   - Check for errors

4. **Is port 3000/5000 already in use?**
   - Close other apps using these ports
   - Or change PORT in `.env`

### Get Detailed Help:
- See `TROUBLESHOOTING.md` for common issues
- See `SETUP.md` for Firebase/MongoDB setup
- See `README.md` for full documentation

---

## Quick Test After Starting

1. Click "Sign up" on login page
2. Create account with email/password
3. Create a group
4. Add an expense
5. See it appear on dashboard!

---

**Need Firebase credentials?** See SETUP.md Section 2.4
**Need MongoDB?** Use `mongodb://localhost:27017/expense_splitter` or MongoDB Atlas

🚀 **Ready? Run:** `npm run dev`
