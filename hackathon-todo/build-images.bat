@echo off
REM Build Docker images for TaskAPI application (Windows)

echo 🐳 Building Docker Images for TaskAPI...
echo.

cd /d "%~dp0"

REM Build backend image
echo 📦 Building backend image...
cd backend
docker build -t taskapi-backend:latest .
if %errorlevel% neq 0 (
    echo ❌ Backend build failed!
    exit /b 1
)
echo ✅ Backend image built successfully!
echo.

REM Build frontend image
echo 📦 Building frontend image...
cd ..\frontend
docker build -t taskapi-frontend:latest .
if %errorlevel% neq 0 (
    echo ❌ Frontend build failed!
    exit /b 1
)
echo ✅ Frontend image built successfully!
echo.

REM List images
echo 📋 Docker Images:
docker images | findstr taskapi

echo.
echo 🎉 All images built successfully!
echo.
echo Next steps:
echo   1. Update secrets in k8s\secrets.yaml or helm\taskapi\values.yaml
echo   2. Run deploy-kubectl.bat (for kubectl) or deploy-helm.bat (for Helm)
