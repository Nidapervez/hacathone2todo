#!/bin/bash
# Deploy TaskAPI to Kubernetes using Helm

set -e

echo "🚀 Deploying TaskAPI to Kubernetes with Helm..."
echo ""

# Navigate to project root
cd "$(dirname "$0")"

# Check if helm is available
if ! command -v helm &> /dev/null; then
    echo "❌ Helm not found. Please install Helm first."
    exit 1
fi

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
echo "📦 Installing/Upgrading TaskAPI with Helm..."

# Install or upgrade the Helm chart
helm upgrade --install taskapi ./helm/taskapi \
    --create-namespace \
    --wait \
    --timeout 5m

echo ""
echo "✅ Deployment complete!"
echo ""

# Display deployment status
echo "📊 Deployment Status:"
kubectl get deployments -l app.kubernetes.io/name=taskapi
echo ""
kubectl get pods -l app.kubernetes.io/name=taskapi
echo ""
kubectl get services -l app.kubernetes.io/name=taskapi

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
echo "   View Helm release: helm list"
echo "   View values: helm get values taskapi"
echo "   View logs: kubectl logs -f -l app.kubernetes.io/component=backend"
echo "   View logs: kubectl logs -f -l app.kubernetes.io/component=frontend"
echo "   Uninstall: helm uninstall taskapi"
