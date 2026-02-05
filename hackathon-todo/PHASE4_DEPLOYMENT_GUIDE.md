# 🚀 Phase 4 - Kubernetes Deployment Guide

## ✅ Phase 4 Status: **COMPLETE**

All Phase 4 tasks (T-012 through T-016) have been implemented and are ready for deployment.

---

## 📋 What Was Implemented

### ✅ T-012: Dockerize Backend
- **File:** `backend/Dockerfile`
- Multi-stage build for optimization
- Health checks configured
- Exposes port 8000
- Security best practices (non-root user, minimal base image)

### ✅ T-013: Dockerize Frontend
- **File:** `frontend/Dockerfile`
- Multi-stage build for Next.js
- Production-optimized
- Exposes port 3000
- Health checks configured

### ✅ T-014: Kubernetes Manifests
- **Directory:** `k8s/`
- Backend deployment with 2 replicas
- Frontend deployment with 2 replicas
- ClusterIP service for backend
- NodePort service for frontend (port 30000)
- Secrets management
- Network policies
- Health probes (liveness & readiness)

### ✅ T-015: Helm Chart
- **Directory:** `helm/taskapi/`
- Complete Helm chart with templates
- Configurable via `values.yaml`
- Supports all Kubernetes resources
- Production-ready configuration

### ✅ T-016: Local Deployment Scripts
- Build scripts for Docker images
- Deployment scripts for kubectl
- Deployment scripts for Helm
- Both Linux/Mac (.sh) and Windows (.bat) versions

---

## 🎯 Prerequisites

Before deploying, ensure you have:

1. **Docker** - For building container images
   - Download: https://www.docker.com/get-started

2. **Minikube** - For local Kubernetes cluster
   - Install: https://minikube.sigs.k8s.io/docs/start/

3. **kubectl** - Kubernetes CLI tool
   - Install: https://kubernetes.io/docs/tasks/tools/

4. **Helm** (Optional, for Helm deployment)
   - Install: https://helm.sh/docs/intro/install/

5. **Database** - Neon PostgreSQL connection string
   - Get from: https://neon.tech

---

## 🔧 Configuration Steps

### Step 1: Update Database Credentials

**Option A: Using kubectl (k8s/secrets.yaml)**
```bash
# Edit k8s/secrets.yaml
nano k8s/secrets.yaml
```

Update these values:
```yaml
stringData:
  database-url: "postgresql://user:password@your-neon-host/dbname?sslmode=require"
  jwt-secret: "your-secure-jwt-secret-key-change-this"
```

**Option B: Using Helm (helm/taskapi/values.yaml)**
```bash
# Edit helm/taskapi/values.yaml
nano helm/taskapi/values.yaml
```

Update these values:
```yaml
secrets:
  databaseUrl: "postgresql://user:password@your-neon-host/dbname?sslmode=require"
  jwtSecret: "your-secure-jwt-secret-key-change-this"
```

### Step 2: Start Minikube

```bash
# Start Minikube cluster
minikube start

# Verify it's running
minikube status

# Enable required addons (optional)
minikube addons enable metrics-server
```

---

## 🚀 Deployment Methods

You have **two deployment options**:

### Option A: Deploy with kubectl (Simpler)
### Option B: Deploy with Helm (Production-ready)

Choose the one that fits your needs.

---

## 📦 Option A: Deploy with kubectl

### Windows Users:

#### Step 1: Build Images
```cmd
cd hackathon-todo
build-images.bat
```

#### Step 2: Use Minikube Docker Environment
```cmd
@FOR /f "tokens=*" %i IN ('minikube docker-env --shell cmd') DO @%i
```

#### Step 3: Rebuild Images in Minikube
```cmd
build-images.bat
```

#### Step 4: Deploy to Kubernetes
```cmd
deploy-kubectl.bat
```

### Linux/Mac Users:

#### Step 1: Build Images
```bash
cd hackathon-todo
chmod +x build-images.sh
./build-images.sh
```

#### Step 2: Use Minikube Docker Environment
```bash
eval $(minikube docker-env)
```

#### Step 3: Rebuild Images in Minikube
```bash
./build-images.sh
```

#### Step 4: Deploy to Kubernetes
```bash
chmod +x deploy-kubectl.sh
./deploy-kubectl.sh
```

---

## 🎩 Option B: Deploy with Helm

### Windows Users:

#### Step 1: Build Images
```cmd
cd hackathon-todo
build-images.bat
```

#### Step 2: Use Minikube Docker Environment
```cmd
@FOR /f "tokens=*" %i IN ('minikube docker-env --shell cmd') DO @%i
```

#### Step 3: Rebuild Images in Minikube
```cmd
build-images.bat
```

#### Step 4: Deploy with Helm
```cmd
deploy-helm.bat
```

### Linux/Mac Users:

#### Step 1: Build Images
```bash
cd hackathon-todo
chmod +x build-images.sh
./build-images.sh
```

#### Step 2: Use Minikube Docker Environment
```bash
eval $(minikube docker-env)
```

#### Step 3: Rebuild Images in Minikube
```bash
./build-images.sh
```

#### Step 4: Deploy with Helm
```bash
chmod +x deploy-helm.sh
./deploy-helm.sh
```

---

## 🌐 Accessing the Application

### Get Minikube IP
```bash
minikube ip
```

### Access Frontend
Open your browser and navigate to:
```
http://<minikube-ip>:30000
```

Example: `http://192.168.49.2:30000`

### Quick Access (Minikube Service)
```bash
minikube service taskapi-frontend-service
```
This automatically opens the app in your browser.

### Access Backend API
The backend is accessible internally at:
```
http://taskapi-backend-service
```

For external access (testing):
```bash
kubectl port-forward svc/taskapi-backend-service 8000:80
```
Then access: `http://localhost:8000`

---

## 📊 Monitoring & Verification

### Check Deployment Status
```bash
kubectl get deployments
kubectl get pods
kubectl get services
```

### View Pod Logs

**Backend logs:**
```bash
kubectl logs -f deployment/taskapi-backend
```

**Frontend logs:**
```bash
kubectl logs -f deployment/taskapi-frontend
```

**Specific pod logs:**
```bash
# List pods
kubectl get pods

# View logs
kubectl logs -f <pod-name>
```

### Check Pod Health
```bash
kubectl describe pod <pod-name>
```

### Check Events
```bash
kubectl get events --sort-by='.lastTimestamp'
```

---

## 🔍 Troubleshooting

### Issue: Pods in ImagePullBackOff

**Cause:** Images not found in Minikube's Docker daemon

**Solution:**
```bash
# Use Minikube Docker environment
eval $(minikube docker-env)   # Linux/Mac
# OR
@FOR /f "tokens=*" %i IN ('minikube docker-env --shell cmd') DO @%i   # Windows

# Rebuild images
./build-images.sh  # or build-images.bat on Windows

# Restart deployment
kubectl rollout restart deployment/taskapi-backend
kubectl rollout restart deployment/taskapi-frontend
```

### Issue: Pods in CrashLoopBackOff

**Cause:** Application errors (often database connection)

**Solution:**
```bash
# Check logs
kubectl logs <pod-name>

# Common fix: Update database URL in secrets
kubectl delete secret taskapi-secrets
kubectl apply -f k8s/secrets.yaml

# Restart deployments
kubectl rollout restart deployment/taskapi-backend
kubectl rollout restart deployment/taskapi-frontend
```

### Issue: Health Check Failing

**Cause:** Backend `/api/health` endpoint not responding

**Solution:**
```bash
# Check if backend is running
kubectl logs -f deployment/taskapi-backend

# Verify health endpoint
kubectl exec -it <backend-pod-name> -- curl localhost:8000/api/health
```

### Issue: Frontend Can't Reach Backend

**Cause:** Service name or environment variable misconfigured

**Solution:**
Check frontend environment in deployment:
```bash
kubectl describe deployment taskapi-frontend | grep NEXT_PUBLIC_API_URL
```

Should be: `http://taskapi-backend-service`

### Issue: Database Connection Failed

**Cause:** Invalid database URL or network issues

**Solution:**
1. Verify database URL format:
   ```
   postgresql://user:password@host.neon.tech/dbname?sslmode=require
   ```

2. Test connection from pod:
   ```bash
   kubectl exec -it <backend-pod-name> -- /bin/sh
   # Inside pod:
   pip install psycopg2-binary
   python -c "import psycopg2; psycopg2.connect('your-db-url')"
   ```

---

## 🔄 Updating the Application

### Update Code and Redeploy

#### kubectl Method:
```bash
# Rebuild images
./build-images.sh

# Restart deployments to pull new images
kubectl rollout restart deployment/taskapi-backend
kubectl rollout restart deployment/taskapi-frontend

# Watch rollout status
kubectl rollout status deployment/taskapi-backend
kubectl rollout status deployment/taskapi-frontend
```

#### Helm Method:
```bash
# Rebuild images
./build-images.sh

# Upgrade Helm release
helm upgrade taskapi ./helm/taskapi --wait
```

### Update Configuration Only

#### kubectl Method:
```bash
# Edit manifests
nano k8s/backend-deployment.yaml

# Apply changes
kubectl apply -f k8s/backend-deployment.yaml
```

#### Helm Method:
```bash
# Edit values
nano helm/taskapi/values.yaml

# Upgrade release
helm upgrade taskapi ./helm/taskapi --wait
```

---

## 🧹 Cleanup & Uninstall

### kubectl Method:
```bash
# Delete all resources
kubectl delete -f k8s/

# Verify deletion
kubectl get all
```

### Helm Method:
```bash
# Uninstall Helm release
helm uninstall taskapi

# Verify deletion
helm list
kubectl get all
```

### Stop Minikube:
```bash
# Stop cluster (preserves state)
minikube stop

# Delete cluster (removes everything)
minikube delete
```

---

## 📈 Scaling

### Scale Deployments

```bash
# Scale backend to 3 replicas
kubectl scale deployment taskapi-backend --replicas=3

# Scale frontend to 4 replicas
kubectl scale deployment taskapi-frontend --replicas=4

# Verify scaling
kubectl get deployments
kubectl get pods
```

### Auto-scaling (Optional)

Enable Horizontal Pod Autoscaler:
```bash
# Backend autoscaling
kubectl autoscale deployment taskapi-backend \
  --min=2 --max=10 --cpu-percent=80

# Frontend autoscaling
kubectl autoscale deployment taskapi-frontend \
  --min=2 --max=10 --cpu-percent=80

# Check HPA status
kubectl get hpa
```

---

## 🔐 Security Best Practices

### 1. Change Default Secrets
Always update `jwt-secret` before production:
```yaml
jwt-secret: "use-a-strong-random-secret-at-least-32-chars"
```

Generate secure secret:
```bash
openssl rand -base64 32
```

### 2. Use External Secrets (Production)
Consider using Kubernetes External Secrets or HashiCorp Vault for production.

### 3. Network Policies
Network policies are already configured in `k8s/network-policy.yaml` to:
- Restrict backend access to frontend only
- Block unnecessary ingress/egress

### 4. Resource Limits
Resource limits are configured to prevent:
- Memory exhaustion
- CPU hogging
- Pod sprawl

---

## 📝 Useful kubectl Commands

```bash
# Get all resources
kubectl get all

# Describe a resource
kubectl describe pod <pod-name>
kubectl describe svc <service-name>

# Exec into pod
kubectl exec -it <pod-name> -- /bin/sh

# Port forward for local testing
kubectl port-forward svc/taskapi-backend-service 8000:80
kubectl port-forward svc/taskapi-frontend-service 3000:80

# View resource usage
kubectl top nodes
kubectl top pods

# Get pod YAML
kubectl get pod <pod-name> -o yaml

# Edit resource live
kubectl edit deployment taskapi-backend

# Rollback deployment
kubectl rollout undo deployment/taskapi-backend

# View rollout history
kubectl rollout history deployment/taskapi-backend
```

---

## 🎓 Architecture Overview

```
┌─────────────────────────────────────────────────┐
│              User's Browser                      │
└──────────────────┬──────────────────────────────┘
                   │ http://<minikube-ip>:30000
                   ▼
┌─────────────────────────────────────────────────┐
│    Frontend Service (NodePort 30000)            │
│    Type: NodePort                                │
└──────────────────┬──────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────┐
│    Frontend Deployment (2 replicas)             │
│    - Container: taskapi-frontend:latest         │
│    - Port: 3000                                  │
│    - Health checks enabled                       │
└──────────────────┬──────────────────────────────┘
                   │
                   │ http://taskapi-backend-service
                   ▼
┌─────────────────────────────────────────────────┐
│    Backend Service (ClusterIP)                  │
│    Type: ClusterIP (internal only)              │
└──────────────────┬──────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────┐
│    Backend Deployment (2 replicas)              │
│    - Container: taskapi-backend:latest          │
│    - Port: 8000                                  │
│    - Health checks enabled                       │
│    - Secrets: DB_URL, JWT_SECRET                │
└──────────────────┬──────────────────────────────┘
                   │
                   │ postgresql://...
                   ▼
┌─────────────────────────────────────────────────┐
│    Neon PostgreSQL (External)                   │
│    - Managed database service                   │
│    - SSL/TLS connection                          │
└─────────────────────────────────────────────────┘
```

---

## ✅ Phase 4 Completion Checklist

- [x] T-012: Backend Dockerized
- [x] T-013: Frontend Dockerized
- [x] T-014: Kubernetes manifests created
- [x] T-015: Helm chart created
- [x] T-016: Deployment scripts created
- [x] Health endpoint added to backend
- [x] Build scripts (Linux/Mac + Windows)
- [x] Deploy scripts for kubectl (Linux/Mac + Windows)
- [x] Deploy scripts for Helm (Linux/Mac + Windows)
- [x] Comprehensive deployment guide

---

## 🎉 Next Steps

1. **Deploy locally** using this guide
2. **Test all functionality** (login, tasks, AI chat)
3. **Monitor logs** for any issues
4. **Scale as needed** for your use case
5. **Prepare for production** deployment (see security section)

---

## 📚 Additional Resources

- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [Helm Documentation](https://helm.sh/docs/)
- [Minikube Documentation](https://minikube.sigs.k8s.io/docs/)
- [Docker Documentation](https://docs.docker.com/)
- [FastAPI Deployment](https://fastapi.tiangolo.com/deployment/)
- [Next.js Deployment](https://nextjs.org/docs/deployment)

---

## 🆘 Getting Help

If you encounter issues:

1. Check the logs: `kubectl logs <pod-name>`
2. Check pod status: `kubectl describe pod <pod-name>`
3. Review this troubleshooting section
4. Check Kubernetes events: `kubectl get events`
5. Verify all prerequisites are installed and configured

---

**🎊 Congratulations! Phase 4 is complete and ready for deployment!**
