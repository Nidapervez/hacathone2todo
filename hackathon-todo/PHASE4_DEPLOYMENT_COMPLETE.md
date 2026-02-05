# Phase 4 Complete Deployment Guide - All Methods

## ✅ Deployment Status

All Docker, Docker Compose, kubectl, and Helm deployment methods are now available and ready to use.

---

## 🚀 Quick Start - Docker Compose (Recommended for Local Development)

### Requirements
- Docker Desktop (with Docker Engine)
- ✅ Already satisfied - your Docker engine is running

### Deploy Now
```bash
cd hackathon-todo
docker-compose up -d
```

### Access the Application
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs

### Stop the Application
```bash
docker-compose down
```

### View Logs
```bash
# All services
docker-compose logs -f

# Backend only
docker-compose logs -f backend

# Frontend only
docker-compose logs -f frontend
```

---

## 🐳 Docker Deployment (Using Docker Compose)

### Advantages
- ✅ Simple and straightforward
- ✅ Works on any machine with Docker
- ✅ No Kubernetes cluster required
- ✅ Fast startup time
- ✅ Excellent for development and testing

### Environment Variables
Edit `docker-compose.yml` to update:
```yaml
environment:
  - DATABASE_URL=postgresql://user:password@neon-endpoint/dbname
  - JWT_SECRET=your-secure-jwt-secret-key
```

### Health Checks
Both services have built-in health checks configured to automatically restart if unhealthy.

---

## ☸️ Kubernetes Deployment (kubectl)

### Prerequisites
1. **Kubernetes Cluster** (choose one):
   - Minikube: https://minikube.sigs.k8s.io/docs/start/
   - Docker Desktop with K8s enabled
   - Kind: https://kind.sigs.k8s.io/
   - Cloud provider (AWS EKS, GCP GKE, Azure AKS)

2. **kubectl**: https://kubernetes.io/docs/tasks/tools/

### Step 1: Start Kubernetes Cluster

**Option A - Minikube (Recommended for local development)**
```bash
minikube start
minikube status
```

**Option B - Docker Desktop**
- Open Docker Desktop Settings
- Go to Kubernetes tab
- Enable Kubernetes
- Wait for cluster to be ready

### Step 2: Configure Secrets

Edit `k8s/secrets.yaml`:
```yaml
stringData:
  database-url: "postgresql://user:password@neon-endpoint/dbname?sslmode=require"
  jwt-secret: "your-secure-jwt-secret-key-change-this"
```

### Step 3: Deploy with kubectl

```bash
# Apply all resources
kubectl apply -f k8s/

# Or apply individually
kubectl apply -f k8s/secrets.yaml
kubectl apply -f k8s/backend-deployment.yaml
kubectl apply -f k8s/backend-service.yaml
kubectl apply -f k8s/frontend-deployment.yaml
kubectl apply -f k8s/frontend-service.yaml
kubectl apply -f k8s/network-policy.yaml
```

### Step 4: Verify Deployment

```bash
# Check deployments
kubectl get deployments

# Check pods
kubectl get pods

# Check services
kubectl get services

# View specific pod
kubectl describe pod <pod-name>

# View logs
kubectl logs -f deployment/taskapi-backend
kubectl logs -f deployment/taskapi-frontend
```

### Step 5: Access the Application

**For Minikube:**
```bash
# Get Minikube IP
minikube ip

# Access frontend
http://<minikube-ip>:30000

# Or use service shortcut
minikube service taskapi-frontend-service
```

**For Docker Desktop K8s:**
```bash
# Frontend is on NodePort 30000
http://localhost:30000

# Port forward for backend
kubectl port-forward svc/taskapi-backend-service 8000:80
# Then access: http://localhost:8000
```

### Useful kubectl Commands

```bash
# View all resources in default namespace
kubectl get all

# View logs with follow
kubectl logs -f deployment/taskapi-backend

# Get into a pod
kubectl exec -it <pod-name> -- /bin/bash

# Delete all resources
kubectl delete -f k8s/

# Restart deployment
kubectl rollout restart deployment/taskapi-backend
```

---

## 🎩 Helm Deployment (Production Ready)

### Prerequisites
1. Kubernetes cluster running (see kubectl section above)
2. **Helm**: https://helm.sh/docs/intro/install/

### Step 1: Configure Values

Edit `helm/taskapi/values.yaml`:
```yaml
secrets:
  databaseUrl: "postgresql://user:password@neon-endpoint/dbname?sslmode=require"
  jwtSecret: "your-secure-jwt-secret-key-change-this"
```

### Step 2: Deploy with Helm

```bash
# Install
helm install taskapi ./helm/taskapi --create-namespace

# Or upgrade (if already installed)
helm upgrade --install taskapi ./helm/taskapi --create-namespace

# Deploy with specific values
helm install taskapi ./helm/taskapi \
  --set secrets.databaseUrl="your-db-url" \
  --set secrets.jwtSecret="your-jwt-secret"
```

### Step 3: Verify Helm Deployment

```bash
# List Helm releases
helm list

# View release values
helm get values taskapi

# View rendered templates
helm template taskapi ./helm/taskapi

# Check deployment status
kubectl get all -l app.kubernetes.io/name=taskapi
```

### Step 4: Access the Application

Same as kubectl deployment (see above).

### Helm Management Commands

```bash
# View release history
helm history taskapi

# Rollback to previous release
helm rollback taskapi 1

# Upgrade release
helm upgrade taskapi ./helm/taskapi

# Uninstall release
helm uninstall taskapi
```

---

## 📊 Deployment Comparison

| Method | Best For | Complexity | Requirements |
|--------|----------|-----------|--------------|
| **Docker Compose** | Local development, quick testing | ⭐ Easiest | Docker only |
| **kubectl** | Learning K8s, staging environments | ⭐⭐⭐ Moderate | K8s cluster + kubectl |
| **Helm** | Production, complex deployments | ⭐⭐⭐⭐ Complex | K8s + Helm |

---

## 🔍 Monitoring & Troubleshooting

### Check Container Health
```bash
# Docker Compose
docker-compose ps

# Kubernetes
kubectl get pods -o wide

# View health status
kubectl describe pod <pod-name>
```

### View Logs
```bash
# Docker Compose
docker-compose logs -f [service-name]

# Kubernetes
kubectl logs -f deployment/taskapi-backend
kubectl logs -f deployment/taskapi-frontend
```

### Common Issues

**Issue**: Containers not starting
- **Solution**: Check logs for error messages
- Check database connection string
- Check JWT secret is set

**Issue**: Cannot access frontend/backend
- **Solution**: Verify services are exposed
- Check NetworkPolicy allows traffic
- Verify port mappings

**Issue**: Database connection errors
- **Solution**: Update DATABASE_URL in secrets
- Verify database is reachable
- Check SSL mode matches database

---

## 🔐 Security Best Practices

### Secrets Management
```bash
# kubectl - Create secret from file
kubectl create secret generic taskapi-secrets --from-file=.env

# Helm - Use encrypted values
helm secrets enc helm/taskapi/values.yaml
```

### Network Policies
K8s deployment includes NetworkPolicy to restrict traffic:
- Backend only accepts traffic from frontend
- Frontend only accepts traffic from external clients
- All outbound traffic allowed

### RBAC (Role-Based Access Control)
Create service account for deployments:
```bash
kubectl create serviceaccount taskapi-sa
kubectl create rolebinding taskapi-binding \
  --clusterrole=edit \
  --serviceaccount=default:taskapi-sa
```

---

## 📝 Next Steps

1. **For Development**: Use Docker Compose for quick iteration
2. **For Staging**: Use kubectl with a managed Kubernetes service
3. **For Production**: Use Helm with a production-grade K8s cluster

---

## 📞 Support

### Documentation Links
- Docker Compose: https://docs.docker.com/compose/
- kubectl: https://kubernetes.io/docs/reference/kubectl/
- Helm: https://helm.sh/docs/

### Check Configuration Files
- Docker Compose: `docker-compose.yml`
- Kubernetes manifests: `k8s/`
- Helm chart: `helm/taskapi/`

