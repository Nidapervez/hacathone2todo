@echo off
REM Deploy TaskAPI to Kubernetes using kubectl (Windows) - Updated for easier setup

echo 🚀 Deploying TaskAPI to Kubernetes with kubectl...
echo.

cd /d "%~dp0"

REM Check if kubectl is available
kubectl version --client >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ kubectl not found. Please install kubectl first.
    echo.
    echo To install kubectl:
    echo   - Windows: https://kubernetes.io/docs/tasks/tools/
    echo   - Or: choco install kubernetes-cli
    exit /b 1
)

REM Check if Kubernetes cluster is available
echo 🔍 Checking for Kubernetes cluster...
kubectl cluster-info >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  No Kubernetes cluster detected.
    echo.
    echo 💡 Available options:
    echo    1. Minikube (local): https://minikube.sigs.k8s.io/docs/start/
    echo    2. Docker Desktop: Enable Kubernetes in Docker Desktop settings
    echo    3. Kind: https://kind.sigs.k8s.io/
    echo    4. Cloud: AWS EKS, GCP GKE, Azure AKS
    echo.
    echo Please set up a Kubernetes cluster first, then run this script again.
    exit /b 1
)

echo ✅ Kubernetes cluster detected!
echo.

REM Show cluster info
echo 📊 Cluster Info:
kubectl cluster-info
echo.

REM Configure secrets
echo 🔐 Configuring secrets...
echo.
echo ⚠️  IMPORTANT: Update credentials in k8s/secrets.yaml before continuing!
echo    Edit the DATABASE_URL and JWT_SECRET values.
echo.
pause

REM Apply configuration
echo.
echo 📦 Applying Kubernetes manifests...

REM Apply secrets first
echo   - Creating secrets...
kubectl apply -f k8s\secrets.yaml
if %errorlevel% neq 0 (
    echo ❌ Failed to apply secrets!
    exit /b 1
)

REM Apply network policy
echo   - Creating network policies...
kubectl apply -f k8s\network-policy.yaml
if %errorlevel% neq 0 (
    echo ⚠️  Warning: Network policy may not be supported in your cluster
)

REM Apply backend
echo   - Deploying backend...
kubectl apply -f k8s\backend-deployment.yaml
kubectl apply -f k8s\backend-service.yaml
if %errorlevel% neq 0 (
    echo ❌ Failed to deploy backend!
    exit /b 1
)

REM Apply frontend
echo   - Deploying frontend...
kubectl apply -f k8s\frontend-deployment.yaml
kubectl apply -f k8s\frontend-service.yaml
if %errorlevel% neq 0 (
    echo ❌ Failed to deploy frontend!
    exit /b 1
)

echo.
echo ✅ All manifests applied successfully!
echo.

REM Wait for deployments
echo ⏳ Waiting for deployments to be ready (this may take a minute)...
echo    Press Ctrl+C to skip waiting...
timeout /t 3 /nobreak

kubectl wait --for=condition=available --timeout=300s deployment/taskapi-backend --ignore-not-found=true
kubectl wait --for=condition=available --timeout=300s deployment/taskapi-frontend --ignore-not-found=true

echo.
echo 📊 Deployment Status:
echo.
echo Deployments:
kubectl get deployments
echo.
echo Pods:
kubectl get pods
echo.
echo Services:
kubectl get services
echo.

REM Get service info
for /f "tokens=*" %%i in ('kubectl get svc taskapi-frontend-service -o jsonpath={.spec.ports[0].nodePort} 2^>nul') do set FRONTEND_PORT=%%i

if "%FRONTEND_PORT%"=="" (
    echo ℹ️  Frontend service type: ClusterIP (internal only)
) else (
    echo ℹ️  Frontend service type: NodePort (port %FRONTEND_PORT%)
)

echo.
echo 🎉 TaskAPI is now running on Kubernetes!
echo.
echo 🌐 Access the application:
echo.

if "%FRONTEND_PORT%"=="" (
    echo   Frontend: Use port-forward
    echo     kubectl port-forward svc/taskapi-frontend-service 3000:3000
    echo   Then access: http://localhost:3000
) else (
    echo   Frontend: http://localhost:%FRONTEND_PORT%
)

echo.
echo   Backend: Use port-forward for external access
echo     kubectl port-forward svc/taskapi-backend-service 8000:80
echo   Then access: http://localhost:8000
echo.

echo 📝 Useful commands:
echo    View backend logs: kubectl logs -f deployment/taskapi-backend
echo    View frontend logs: kubectl logs -f deployment/taskapi-frontend
echo    Get pod shell: kubectl exec -it ^<pod-name^> -- /bin/sh
echo    Delete deployment: kubectl delete -f k8s\
echo    Restart deployment: kubectl rollout restart deployment/taskapi-backend
echo.
echo 💡 For Minikube users:
echo    Get dashboard: minikube dashboard
echo    Get IP: minikube ip
echo    Open service: minikube service taskapi-frontend-service
echo.
