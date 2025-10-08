@echo off
echo 🚀 Starting DevMetrics Dashboard Demo...
echo.

REM Check if Docker is running
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker is not installed or not running
    echo Please install Docker Desktop and try again
    pause
    exit /b 1
)

echo ✅ Docker detected
echo 🔨 Building and starting the dashboard...
echo.

docker-compose up --build

echo.
echo 🎉 Demo completed!
pause
