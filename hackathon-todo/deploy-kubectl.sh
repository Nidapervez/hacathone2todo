#!/bin/bash
# Deploy TaskAPI to Kubernetes using kubectl

set -e

echo "🚀 Deploying TaskAPI to Kubernetes with kubectl..."
echo ""

# Navigate to project root
cd "$(dirname "$0")"

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl not found. Please install kubectl first."
    exit 1
fi

# Check if Minikube is running
if command -v minikube &> /dev/null; then
    if ! minikube status &> /dev/null; then
        echo "⚠️  Minikube is not running. Starting Minikube..."
        minikube start
    fi
    
    # Use Minikube's Docker daemon
    echo "🔧 Using Minikube Docker environment..."
    eval $(minikube docker-env)
else
    echo "⚠️  Minikube not detected. Using local Kubernetes cluster."
fi

echo ""
echo "📦 Applying Kubernetes manifests..."

# Apply secrets first
kubectl apply -f k8s/secrets.yaml

# Apply network policy
kubectl apply -f k8s/network-policy.yaml

# Apply backend resources
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/backend-service.yaml

# Apply frontend resources
kubectl apply -f k8s/frontend-deployment.yaml
kubectl apply -f k8s/frontend-service.yaml

echo ""
echo "✅ Deployment complete!"
echo ""

# Wait for deployments to be ready
echo "⏳ Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/taskapi-backend
kubectl wait --for=condition=available --timeout=300s deployment/taskapi-frontend

echo ""
echo "📊 Deployment Status:"
kubectl get deployments
echo ""
kubectl get pods
echo ""
kubectl get services

echo ""
echo "🎉 TaskAPI is now running on Kubernetes!"
echo ""

# Get service URL for Minikube
if command -v minikube &> /dev/null; then
    echo "🌐 Access the application:"
    echo "   Frontend: http://$(minikube ip):30000"
    echo ""
    echo "To open in browser, run: minikube service taskapi-frontend-service"
else
    echo "🌐 Access the application via NodePort 30000"
fi

echo ""
echo "📝 Useful commands:"
echo "   View logs: kubectl logs -f deployment/taskapi-backend"
echo "   View logs: kubectl logs -f deployment/taskapi-frontend"
echo "   Delete deployment: kubectl delete -f k8s/"
