@echo off
REM Deploy TaskAPI using Docker Compose (Windows)

echo 🐳 Deploying TaskAPI with Docker Compose...
echo.

cd /d "%~dp0"

REM Check if docker is available
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker not found. Please install Docker Desktop first.
    exit /b 1
)

REM Check if docker-compose is available
docker-compose --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker Compose not found. Please install Docker Desktop first.
    exit /b 1
)

echo 📦 Starting services...
docker-compose up -d

if %errorlevel% neq 0 (
    echo ❌ Deployment failed!
    exit /b 1
)

echo.
echo ✅ Deployment successful!
echo.

REM Wait for services to be healthy
echo ⏳ Waiting for services to be ready...
timeout /t 5 /nobreak

REM Check status
echo.
echo 📊 Service Status:
docker-compose ps

echo.
echo 🎉 TaskAPI is now running!
echo.
echo 🌐 Access the application:
echo    Frontend: http://localhost:3000
echo    Backend API: http://localhost:8000
echo    API Docs: http://localhost:8000/docs
echo.
echo 📝 Useful commands:
echo    View logs: docker-compose logs -f
echo    Backend logs: docker-compose logs -f backend
echo    Frontend logs: docker-compose logs -f frontend
echo    Stop services: docker-compose down
echo    Remove volumes: docker-compose down -v
echo.
