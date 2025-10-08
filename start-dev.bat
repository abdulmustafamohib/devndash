@echo off
echo 🛠️ Starting DevMetrics Dashboard in Development Mode...
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Python is not installed
    echo Please install Python 3.11+ and try again
    pause
    exit /b 1
)

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed
    echo Please install Node.js 18+ and try again
    pause
    exit /b 1
)

echo ✅ Python and Node.js detected
echo.

REM Install Python dependencies
echo 📦 Installing Python dependencies...
pip install -r requirements.txt

REM Install Node dependencies
echo 📦 Installing Node.js dependencies...
cd frontend
call npm install
cd ..

echo.
echo 🚀 Starting backend server...
start "FastAPI Backend" cmd /k "cd backend && python main.py"

echo 🚀 Starting frontend development server...
start "React Frontend" cmd /k "cd frontend && npm start"

echo.
echo 🎉 Development servers started!
echo Backend: http://localhost:8000
echo Frontend: http://localhost:3000
echo.
pause
