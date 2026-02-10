@echo off
echo ========================================
echo Expense Splitter - Startup Script
echo ========================================
echo.

REM Check if .env file exists
if not exist .env (
    echo ERROR: .env file not found!
    echo Please copy .env.example to .env and fill in your credentials.
    echo.
    pause
    exit /b 1
)

echo Step 1: Checking MongoDB connection...
echo Make sure MongoDB is running on localhost:27017
echo Or update MONGODB_URI in .env file
echo.

echo Step 2: Installing dependencies (if needed)...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo.

echo Step 3: Starting servers...
echo Backend will run on http://localhost:5000
echo Frontend will run on http://localhost:3000
echo.
echo Press Ctrl+C to stop the servers
echo.

REM Start both backend and frontend
call npm run dev

pause
