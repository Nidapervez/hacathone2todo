@echo off
REM Deploy TaskAPI to Kubernetes using kubectl (Windows)

echo 🚀 Deploying TaskAPI to Kubernetes with kubectl...
echo.

cd /d "%~dp0"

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
echo 📦 Applying Kubernetes manifests...

REM Apply secrets first
kubectl apply -f k8s\secrets.yaml

REM Apply network policy
kubectl apply -f k8s\network-policy.yaml

REM Apply backend resources
kubectl apply -f k8s\backend-deployment.yaml
kubectl apply -f k8s\backend-service.yaml

REM Apply frontend resources
kubectl apply -f k8s\frontend-deployment.yaml
kubectl apply -f k8s\frontend-service.yaml

echo.
echo ✅ Deployment complete!
echo.

REM Wait for deployments to be ready
echo ⏳ Waiting for deployments to be ready...
kubectl wait --for=condition=available --timeout=300s deployment/taskapi-backend
kubectl wait --for=condition=available --timeout=300s deployment/taskapi-frontend

echo.
echo 📊 Deployment Status:
kubectl get deployments
echo.
kubectl get pods
echo.
kubectl get services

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
echo    View logs: kubectl logs -f deployment/taskapi-backend
echo    View logs: kubectl logs -f deployment/taskapi-frontend
echo    Delete deployment: kubectl delete -f k8s\
