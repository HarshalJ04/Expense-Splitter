# Expense Splitter

A real-time expense splitting application built with MongoDB and Firebase that allows users to track shared expenses, split bills among friends, and see live updates.

## Features

✅ **User Authentication** - Firebase Email/Password authentication  
✅ **CRUD Operations** - Create, read, update, and delete expenses  
✅ **Real-time Sync** - Live updates using Firebase Firestore  
✅ **Aggregation** - Category-wise expense summaries and balance calculations  
✅ **Indexing** - Optimized MongoDB queries with indexes  
✅ **Security** - Firebase security rules and token-based API authentication  
✅ **Filtering** - Search and filter expenses by category  
✅ **Premium UI** - Modern glassmorphism design with smooth animations

## Technology Stack

### Backend
- **Node.js** with Express
- **MongoDB** - Main data storage with indexing
- **Firebase Admin SDK** - Server-side authentication

### Frontend
- **React** - UI framework
- **Firebase Client SDK** - Authentication & Firestore
- **Axios** - API client with token injection

### Database Architecture
- **MongoDB Collections**: `users`, `groups`, `expenses`
- **Firestore Collections**: Real-time sync for expenses
- **Data Model**: Referenced model (groups reference users, expenses reference groups)

## Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or MongoDB Atlas)
- Firebase project with Authentication and Firestore enabled

## Setup Instructions

### 1. Clone and Install Dependencies

```bash
cd ExpenseSplitter
npm install
```

### 2. Configure MongoDB

**Option A: Local MongoDB**
```bash
# Make sure MongoDB is running on localhost:27017
```

**Option B: MongoDB Atlas**
- Create a free cluster at [mongodb.com/cloud/atlas](https://www.mongodb.com/cloud/atlas)
- Get your connection string

### 3. Configure Firebase

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Enable **Authentication** → Email/Password
4. Enable **Firestore Database**
5. Download service account key:
   - Project Settings → Service Accounts → Generate New Private Key
6. Get web app config:
   - Project Settings → Your apps → Web app

### 4. Environment Variables

Create a `.env` file in the root directory:

```env
# MongoDB
MONGODB_URI=mongodb://localhost:27017/expense_splitter
# Or: mongodb+srv://username:password@cluster.mongodb.net/expense_splitter

# Server
PORT=5000

# Firebase Admin SDK (from service account JSON)
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxxxx@your-project.iam.gserviceaccount.com

# Firebase Client SDK (from web app config)
REACT_APP_FIREBASE_API_KEY=AIzaSyXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
REACT_APP_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
REACT_APP_FIREBASE_PROJECT_ID=your-project-id
REACT_APP_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
REACT_APP_FIREBASE_MESSAGING_SENDER_ID=123456789012
REACT_APP_FIREBASE_APP_ID=1:123456789012:web:abcdef123456
```

### 5. Deploy Firestore Security Rules

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase in project
firebase init firestore

# Deploy security rules
firebase deploy --only firestore:rules
```

### 6. Run the Application

**Development Mode (runs both backend and frontend):**
```bash
npm run dev
```

**Or run separately:**

Backend:
```bash
npm run server
```

Frontend (in a new terminal):
```bash
npm start
```

The app will open at `http://localhost:3000`

## Project Structure

```
ExpenseSplitter/
├── config/
│   ├── db.js              # MongoDB connection & indexing
│   └── firebase.js        # Firebase Admin initialization
├── middleware/
│   └── auth.js            # JWT token verification
├── routes/
│   ├── auth.js            # Authentication routes
│   ├── groups.js          # Group CRUD operations
│   └── expenses.js        # Expense CRUD + aggregation
├── src/
│   ├── components/
│   │   ├── Auth/          # Login & Register
│   │   ├── Dashboard/     # Main dashboard
│   │   ├── Expenses/      # Expense form & list
│   │   └── Groups/        # Group management
│   ├── styles/            # CSS files
│   ├── firebase.js        # Firebase client config
│   ├── api.js             # Axios client
│   └── App.js             # Main React app
├── server.js              # Express server
├── firestore.rules        # Firestore security rules
└── package.json
```

## Key Features Demonstrated

### MongoDB Requirements ✅
- **2 Collections**: `users`, `groups`, `expenses`
- **CRUD Operations**: All routes implement Create, Read, Update, Delete
- **Aggregation Pipeline**: Category summaries and balance calculations
- **Indexes**: Created on `groupId`, `date`, `createdBy`, `members`, `firebaseUid`
- **Query Performance**: `/expenses/group/:groupId/performance` endpoint with `explain()`
- **Data Model**: Referenced (groups store member IDs, expenses reference group IDs)

### Firebase Requirements ✅
- **Email/Password Authentication**: Login and registration
- **Firestore**: Real-time expense updates across clients
- **Security Rules**: Users can only access their own groups and expenses
- **Real-time Sync**: Dashboard updates instantly when expenses are added

### GUI Requirements ✅
- **3+ Screens**: Login, Register, Dashboard, Expense Form, Group Manager
- **Interactive**: Real-time updates, filtering, search
- **User-friendly**: Modern UI with glassmorphism and smooth animations

## Testing the Application

### 1. Authentication
- Register a new account
- Login with credentials
- Verify token-based API access

### 2. Groups
- Create a new expense group
- Add multiple members
- View all groups

### 3. Expenses
- Add expenses to a group
- Edit and delete expenses
- View category breakdown
- Check member balances

### 4. Real-time Sync
- Open app in two browsers with different users in same group
- Add expense in one browser
- See it appear instantly in the other

### 5. Aggregation & Performance
- View dashboard summaries
- Test filtering by category
- Check `/api/expenses/group/:groupId/performance` for query analysis

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register user
- `GET /api/auth/profile` - Get user profile
- `PUT /api/auth/profile` - Update profile

### Groups
- `POST /api/groups` - Create group
- `GET /api/groups` - Get all user's groups
- `GET /api/groups/:id` - Get single group
- `PUT /api/groups/:id` - Update group
- `DELETE /api/groups/:id` - Delete group

### Expenses
- `POST /api/expenses` - Create expense
- `GET /api/expenses/group/:groupId` - Get group expenses
- `GET /api/expenses/:id` - Get single expense
- `PUT /api/expenses/:id` - Update expense
- `DELETE /api/expenses/:id` - Delete expense
- `GET /api/expenses/group/:groupId/summary` - Get aggregated summary
- `GET /api/expenses/group/:groupId/performance` - Query performance analysis

## License

MIT
