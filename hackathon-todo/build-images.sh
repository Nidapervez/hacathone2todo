#!/bin/bash
# Build Docker images for TaskAPI application

set -e

echo "🐳 Building Docker Images for TaskAPI..."
echo ""

# Navigate to project root
cd "$(dirname "$0")"

# Build backend image
echo "📦 Building backend image..."
cd backend
docker build -t taskapi-backend:latest .
echo "✅ Backend image built successfully!"
echo ""

# Build frontend image
echo "📦 Building frontend image..."
cd ../frontend
docker build -t taskapi-frontend:latest .
echo "✅ Frontend image built successfully!"
echo ""

# List images
echo "📋 Docker Images:"
docker images | grep taskapi

echo ""
echo "🎉 All images built successfully!"
echo ""
echo "Next steps:"
echo "  1. Update secrets in k8s/secrets.yaml or helm/taskapi/values.yaml"
echo "  2. Run deploy-kubectl.sh (for kubectl) or deploy-helm.sh (for Helm)"
