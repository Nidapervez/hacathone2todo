# Phase 4 CLI Reference Guide

## Quick Commands

### Docker Compose (Simplest - Start Here)

```bash
# Deploy
./deploy-compose.sh          # Linux/Mac
.\deploy-compose.bat         # Windows
docker-compose up -d         # Alternative

# Check status
docker-compose ps

# View logs
docker-compose logs -f

# Stop
docker-compose down

# Clean up
docker-compose down -v
```

### Docker Direct

```bash
# Build images
docker build -t taskapi-backend:latest ./backend
docker build -t taskapi-frontend:latest ./frontend

# Run containers
docker run -d \
  -e DATABASE_URL="postgresql://..." \
  -e JWT_SECRET="secret" \
  -p 8000:8000 \
  --name taskapi-backend \
  taskapi-backend:latest

docker run -d \
  -p 3000:3000 \
  --name taskapi-frontend \
  taskapi-frontend:latest

# Check logs
docker logs -f taskapi-backend
docker logs -f taskapi-frontend

# Stop containers
docker stop taskapi-backend taskapi-frontend
docker rm taskapi-backend taskapi-frontend
```

---

## Kubernetes (kubectl)

### Prerequisites

```bash
# Install kubectl
brew install kubectl              # macOS
choco install kubernetes-cli      # Windows
apt install kubectl              # Ubuntu/Debian

# Start a cluster (choose one)
minikube start                    # Minikube
docker desktop                    # Docker Desktop - enable in settings
kind create cluster              # Kind
```

### Deployment

```bash
# Update secrets first
edit k8s/secrets.yaml

# Deploy all
kubectl apply -f k8s/

# Deploy individual components
kubectl apply -f k8s/secrets.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/backend-service.yaml
kubectl apply -f k8s/frontend-deployment.yaml
kubectl apply -f k8s/frontend-service.yaml
kubectl apply -f k8s/network-policy.yaml
```

### Monitoring

```bash
# Get status
kubectl get all
kubectl get deployments
kubectl get pods
kubectl get svc

# Detailed information
kubectl describe deployment taskapi-backend
kubectl describe pod <pod-name>

# Logs
kubectl logs -f deployment/taskapi-backend
kubectl logs -f <pod-name>

# Access pod shell
kubectl exec -it <pod-name> -- /bin/bash
kubectl exec -it <pod-name> -- /bin/sh
```

### Port Forwarding

```bash
# Backend
kubectl port-forward svc/taskapi-backend-service 8000:80

# Frontend
kubectl port-forward svc/taskapi-frontend-service 3000:3000

# Specific pod
kubectl port-forward pod/<pod-name> 8000:8000
```

### Scaling

```bash
# Scale deployment
kubectl scale deployment taskapi-backend --replicas=3

# Auto-scale
kubectl autoscale deployment taskapi-backend --min=2 --max=5 --cpu-percent=80
```

### Troubleshooting

```bash
# Get events
kubectl get events

# Describe pod (shows why it's not starting)
kubectl describe pod <pod-name>

# Restart deployment
kubectl rollout restart deployment/taskapi-backend

# View rollout history
kubectl rollout history deployment/taskapi-backend

# Rollback to previous version
kubectl rollout undo deployment/taskapi-backend

# Get into pod
kubectl exec -it <pod-name> -- /bin/bash
kubectl debug pod/<pod-name> -it --image=busybox
```

### Cleanup

```bash
# Delete all
kubectl delete -f k8s/

# Delete specific resource
kubectl delete deployment taskapi-backend
kubectl delete svc taskapi-frontend-service

# Delete namespace (everything in it)
kubectl delete namespace default
```

---

## Helm

### Installation

```bash
# Install Helm
brew install helm              # macOS
choco install kubernetes-helm  # Windows
apt install helm              # Ubuntu/Debian
```

### Deployment

```bash
# Update values first
edit helm/taskapi/values.yaml

# Install
helm install taskapi ./helm/taskapi

# Install with namespace
helm install taskapi ./helm/taskapi --create-namespace --namespace taskapi

# Upgrade (if already installed)
helm upgrade --install taskapi ./helm/taskapi

# Install with custom values
helm install taskapi ./helm/taskapi \
  --set secrets.databaseUrl="postgresql://..." \
  --set secrets.jwtSecret="your-secret"
```

### Management

```bash
# List releases
helm list
helm list -A                  # All namespaces

# View release info
helm get values taskapi
helm get manifest taskapi
helm status taskapi

# View template output
helm template taskapi ./helm/taskapi

# History
helm history taskapi

# Rollback
helm rollback taskapi 1       # To first release
helm rollback taskapi         # To previous release

# Upgrade
helm upgrade taskapi ./helm/taskapi
helm upgrade taskapi ./helm/taskapi --set key=value

# Uninstall
helm uninstall taskapi
```

---

## Docker Compose Detailed

### Configuration

```yaml
# Edit docker-compose.yml
version: '3.8'
services:
  backend:
    image: taskapi-backend:latest
    ports:
      - "8000:8000"
    environment:
      - DATABASE_URL=postgresql://...
      - JWT_SECRET=your-secret
    networks:
      - taskapi-network

  frontend:
    image: taskapi-frontend:latest
    ports:
      - "3000:3000"
    depends_on:
      - backend
```

### Commands

```bash
# Start services
docker-compose up
docker-compose up -d           # Background
docker-compose up -d --scale backend=3

# Stop services
docker-compose stop
docker-compose down            # Remove containers
docker-compose down -v         # Remove volumes

# View logs
docker-compose logs
docker-compose logs -f         # Follow
docker-compose logs backend    # Specific service
docker-compose logs -f --tail=100

# Status
docker-compose ps
docker-compose ps -a

# Execute command
docker-compose exec backend bash
docker-compose exec backend python -c "import sys; print(sys.version)"

# Build
docker-compose build
docker-compose build --no-cache

# Restart
docker-compose restart
docker-compose restart backend

# Remove
docker-compose rm
docker-compose rm -f           # Force
```

---

## Minikube Commands (For Local K8s Testing)

```bash
# Start/Stop
minikube start
minikube stop
minikube delete

# Status
minikube status
minikube ip

# Dashboard
minikube dashboard

# Access service
minikube service taskapi-frontend-service

# SSH into cluster
minikube ssh

# Logs
minikube logs

# Config
minikube config set memory 4096
minikube config set cpus 4

# Addons
minikube addons list
minikube addons enable metrics-server
minikube addons enable dashboard
```

---

## Debugging

### Container Not Starting?

```bash
# Docker Compose
docker-compose logs backend
docker ps -a                   # Check status
docker inspect <container-id>

# Kubernetes
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl logs <pod-name> --previous  # If crashed
kubectl get events --sort-by='.lastTimestamp'
```

### Connection Issues?

```bash
# Test connectivity
kubectl run test-pod --image=busybox -it -- /bin/sh
ping taskapi-backend-service
wget -O- http://taskapi-backend-service:80

# DNS resolution
kubectl run test-pod --image=busybox -it -- nslookup taskapi-backend-service
```

### Resource Issues?

```bash
# Check resource usage
kubectl top nodes
kubectl top pods
kubectl top deployment taskapi-backend

# Describe node
kubectl describe node <node-name>

# Check resource requests
kubectl get pod <pod-name> -o yaml
```

---

## Environment Variables

### Backend
- `DATABASE_URL`: PostgreSQL connection string
- `JWT_SECRET`: Secret key for JWT tokens

### Frontend
- `NEXT_PUBLIC_API_URL`: Backend API endpoint

---

## Access Methods

### Local Development
```
Frontend: http://localhost:3000
Backend: http://localhost:8000
API Docs: http://localhost:8000/docs
```

### Kubernetes (Port Forward)
```bash
kubectl port-forward svc/taskapi-frontend-service 3000:3000
kubectl port-forward svc/taskapi-backend-service 8000:80
# Then access localhost:3000 and localhost:8000
```

### Kubernetes (NodePort)
```bash
FRONTEND_PORT=$(kubectl get svc taskapi-frontend-service -o jsonpath='{.spec.ports[0].nodePort}')
BACKEND_PORT=$(kubectl get svc taskapi-backend-service -o jsonpath='{.spec.ports[0].nodePort}')
# Access via node IP + port
```

### Kubernetes (LoadBalancer)
```bash
kubectl get svc taskapi-frontend-service
# Use the EXTERNAL-IP shown
```

---

## Tips & Tricks

### Quickly View Logs
```bash
# All logs
kubectl logs -f -l app=taskapi
docker-compose logs -f

# Last N lines
kubectl logs --tail=50 pod/taskapi-backend-abc123
```

### Execute in Container
```bash
# Docker Compose
docker-compose exec backend bash

# Kubernetes
kubectl exec -it pod/taskapi-backend-abc123 -- bash

# Run one-off command
kubectl exec pod/taskapi-backend-abc123 -- curl localhost:8000/health
```

### Copy Files
```bash
# From container to local
docker cp taskapi-backend:/app/logs /local/path

# Kubernetes
kubectl cp pod/taskapi-backend-abc123:/app/logs ./local/path
```

### Environment Debug
```bash
# See all environment variables
kubectl exec pod/name -- env | sort

# See actual config
kubectl get secret taskapi-secrets -o yaml
```

---

## Performance

### Monitor Resources
```bash
# Real-time monitoring
watch 'kubectl get pods -o wide'
watch 'docker stats'

# Detailed metrics
kubectl top pod
kubectl describe node
```

### Optimize
- Reduce replica count for less resource usage
- Increase limits if pods are OOMKilled
- Use resource requests and limits
- Enable horizontal pod auto-scaling

