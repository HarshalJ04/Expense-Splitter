# MongoDB Compass Setup Guide for Expense Splitter

This guide will walk you through setting up MongoDB using MongoDB Compass for your Expense Splitter application.

---

## Prerequisites

- **MongoDB Compass** installed on your system
- **MongoDB Server** (Community Edition) installed locally OR MongoDB Atlas account for cloud database

---

## Step 1: Install MongoDB Compass

1. **Download MongoDB Compass**
   - Visit: https://www.mongodb.com/try/download/compass
   - Select your operating system (Windows)
   - Download the installer

2. **Install MongoDB Compass**
   - Run the downloaded installer
   - Follow the installation wizard
   - Launch MongoDB Compass after installation

---

## Step 2: Install MongoDB Server (Local Setup)

> [!NOTE]
> Skip this step if you're using MongoDB Atlas (cloud database)

1. **Download MongoDB Community Server**
   - Visit: https://www.mongodb.com/try/download/community
   - Select Windows version
   - Download the MSI installer

2. **Install MongoDB**
   - Run the installer
   - Choose "Complete" installation
   - Install MongoDB as a Windows Service
   - Install MongoDB Compass (if not already installed)
   - Default port: `27017`

3. **Verify MongoDB is Running**
   - Open Services (Windows + R, type `services.msc`)
   - Look for "MongoDB Server"
   - Ensure status is "Running"

---

## Step 3: Connect to MongoDB Using Compass

### Option A: Local MongoDB Connection

1. **Open MongoDB Compass**

2. **Connection String**
   ```
   mongodb://localhost:27017
   ```

3. **Click "Connect"**

### Option B: MongoDB Atlas (Cloud) Connection

1. **Create MongoDB Atlas Account**
   - Visit: https://www.mongodb.com/cloud/atlas/register
   - Sign up for free tier

2. **Create a Cluster**
   - Choose FREE tier (M0)
   - Select your preferred cloud provider and region
   - Click "Create Cluster"

3. **Configure Network Access**
   - Go to "Network Access" in Atlas dashboard
   - Click "Add IP Address"
   - Select "Allow Access from Anywhere" (0.0.0.0/0) for development
   - Click "Confirm"

4. **Create Database User**
   - Go to "Database Access"
   - Click "Add New Database User"
   - Choose authentication method: Username/Password
   - Create username and strong password
   - Set role: "Read and write to any database"
   - Click "Add User"

5. **Get Connection String**
   - Go to "Database" → "Connect"
   - Choose "Connect using MongoDB Compass"
   - Copy the connection string
   - Replace `<password>` with your actual password
   
   Example:
   ```
   mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/
   ```

6. **Connect in Compass**
   - Paste the connection string in MongoDB Compass
   - Click "Connect"

---

## Step 4: Create Database and Collections

1. **Create Database**
   - In MongoDB Compass, click "Create Database"
   - Database Name: `expense_splitter`
   - Collection Name: `users`
   - Click "Create Database"

2. **Create Additional Collections**
   - Select `expense_splitter` database
   - Click "Create Collection" button
   - Create these collections:
     - `groups`
     - `expenses`

Your database structure should now have:
```
expense_splitter/
├── users
├── groups
└── expenses
```

---

## Step 5: Create Indexes for Performance

Indexes are automatically created by the application when it starts. However, you can manually create them in Compass:

### Users Collection Indexes

1. Select `users` collection
2. Go to "Indexes" tab
3. Click "Create Index"
4. Add these indexes:

**Index 1: firebaseUid (Unique)**
```json
{
  "firebaseUid": 1
}
```
Options: Check "Unique"

**Index 2: email (Unique)**
```json
{
  "email": 1
}
```
Options: Check "Unique"

### Groups Collection Indexes

**Index 1: members**
```json
{
  "members": 1
}
```

**Index 2: createdAt**
```json
{
  "createdAt": -1
}
```

### Expenses Collection Indexes

**Index 1: groupId and date**
```json
{
  "groupId": 1,
  "date": -1
}
```

**Index 2: createdBy**
```json
{
  "createdBy": 1
}
```

**Index 3: date**
```json
{
  "date": -1
}
```

---

## Step 6: Configure Application Environment

1. **Update `.env` file**
   
   For **Local MongoDB**:
   ```env
   MONGODB_URI=mongodb://localhost:27017/expense_splitter
   ```
   
   For **MongoDB Atlas**:
   ```env
   MONGODB_URI=mongodb+srv://username:password@cluster0.xxxxx.mongodb.net/expense_splitter?retryWrites=true&w=majority
   ```

2. **Verify other environment variables**
   ```env
   PORT=5000
   
   # Firebase Admin SDK
   FIREBASE_PROJECT_ID=your-project-id
   FIREBASE_PRIVATE_KEY=your-private-key
   FIREBASE_CLIENT_EMAIL=your-client-email
   ```

---

## Step 7: Test Database Connection

1. **Start the Backend Server**
   ```bash
   npm start
   ```

2. **Check Console Output**
   You should see:
   ```
   ✅ MongoDB connected successfully
   ✅ Database indexes created successfully
   🚀 Server running on http://localhost:5000
   ```

3. **Test Health Endpoint**
   - Open browser: http://localhost:5000/api/health
   - Should return:
   ```json
   {
     "status": "OK",
     "message": "Expense Splitter API is running",
     "timestamp": "2026-02-09T07:01:50.000Z"
   }
   ```

---

## Step 8: Verify Data in Compass

After using the application:

1. **View Collections**
   - Open MongoDB Compass
   - Navigate to `expense_splitter` database
   - Click on each collection to view documents

2. **Query Documents**
   - Use the filter bar to search
   - Example: Find user by email
   ```json
   { "email": "user@example.com" }
   ```

3. **Monitor Performance**
   - Go to "Performance" tab
   - View slow queries
   - Check index usage

---

## Database Schema Reference

### Users Collection
```json
{
  "_id": ObjectId,
  "firebaseUid": "string (unique)",
  "name": "string",
  "email": "string (unique)",
  "createdAt": Date,
  "updatedAt": Date
}
```

### Groups Collection
```json
{
  "_id": ObjectId,
  "name": "string",
  "description": "string",
  "members": ["firebaseUid1", "firebaseUid2"],
  "createdBy": "firebaseUid",
  "createdAt": Date,
  "updatedAt": Date
}
```

### Expenses Collection
```json
{
  "_id": ObjectId,
  "groupId": ObjectId,
  "description": "string",
  "amount": Number,
  "paidBy": "firebaseUid",
  "splitAmong": ["firebaseUid1", "firebaseUid2"],
  "category": "string",
  "date": Date,
  "createdBy": "firebaseUid",
  "createdAt": Date,
  "updatedAt": Date
}
```

---

## Troubleshooting

### Connection Issues

**Problem**: Cannot connect to MongoDB
- **Solution**: Verify MongoDB service is running (check Windows Services)
- **Solution**: Check firewall settings
- **Solution**: Verify connection string is correct

**Problem**: Authentication failed (Atlas)
- **Solution**: Verify username and password are correct
- **Solution**: Check IP whitelist in Atlas Network Access
- **Solution**: Ensure user has proper permissions

### Performance Issues

**Problem**: Slow queries
- **Solution**: Verify indexes are created
- **Solution**: Use Compass Performance tab to identify slow queries
- **Solution**: Add appropriate indexes based on query patterns

### Data Issues

**Problem**: Duplicate key error
- **Solution**: Ensure unique fields (firebaseUid, email) are not duplicated
- **Solution**: Check existing documents before inserting

---

## Best Practices

1. **Regular Backups**
   - Use MongoDB Compass to export collections
   - For Atlas: Enable automated backups

2. **Security**
   - Never commit `.env` file with credentials
   - Use strong passwords for database users
   - Restrict IP access in production

3. **Monitoring**
   - Regularly check database size
   - Monitor index usage
   - Review slow queries

4. **Development vs Production**
   - Use local MongoDB for development
   - Use MongoDB Atlas for production
   - Keep separate databases for each environment

---

## Next Steps

1. ✅ MongoDB Compass installed and connected
2. ✅ Database and collections created
3. ✅ Indexes configured
4. ✅ Application connected to MongoDB
5. 📋 Configure Firebase (see `CONFIGURE_FIREBASE.md`)
6. 📋 Start building your application

---

## Useful MongoDB Compass Features

- **Schema Analysis**: View field types and distributions
- **Aggregation Pipeline Builder**: Visual query builder
- **Import/Export**: JSON, CSV data import/export
- **Validation Rules**: Add document validation
- **Performance Metrics**: Monitor query performance

---

## Additional Resources

- [MongoDB Compass Documentation](https://docs.mongodb.com/compass/)
- [MongoDB Manual](https://docs.mongodb.com/manual/)
- [MongoDB Atlas Documentation](https://docs.atlas.mongodb.com/)
- [MongoDB University](https://university.mongodb.com/) - Free courses
