@echo off
REM Deploy TaskAPI to Kubernetes using Helm (Windows)

echo 🚀 Deploying TaskAPI to Kubernetes with Helm...
echo.

cd /d "%~dp0"

REM Check if helm is available
helm version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Helm not found. Please install Helm first.
    exit /b 1
)

REM Check if kubectl is available
kubectl version --client >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ kubectl not found. Please install kubectl first.
    exit /b 1
)

REM Check if Minikube is running
minikube status >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  Minikube is not running. Starting Minikube...
    minikube start
)

REM Use Minikube's Docker daemon
echo 🔧 Using Minikube Docker environment...
@FOR /f "tokens=*" %%i IN ('minikube docker-env --shell cmd') DO @%%i

echo.
echo 📦 Installing/Upgrading TaskAPI with Helm...

REM Install or upgrade the Helm chart
helm upgrade --install taskapi .\helm\taskapi --create-namespace --wait --timeout 5m

echo.
echo ✅ Deployment complete!
echo.

REM Display deployment status
echo 📊 Deployment Status:
kubectl get deployments -l app.kubernetes.io/name=taskapi
echo.
kubectl get pods -l app.kubernetes.io/name=taskapi
echo.
kubectl get services -l app.kubernetes.io/name=taskapi

echo.
echo 🎉 TaskAPI is now running on Kubernetes!
echo.

REM Get Minikube IP
for /f "tokens=*" %%i in ('minikube ip') do set MINIKUBE_IP=%%i
echo 🌐 Access the application:
echo    Frontend: http://%MINIKUBE_IP%:30000
echo.
echo To open in browser, run: minikube service taskapi-frontend-service

echo.
echo 📝 Useful commands:
echo    View Helm release: helm list
echo    View values: helm get values taskapi
echo    View logs: kubectl logs -f -l app.kubernetes.io/component=backend
echo    View logs: kubectl logs -f -l app.kubernetes.io/component=frontend
echo    Uninstall: helm uninstall taskapi
