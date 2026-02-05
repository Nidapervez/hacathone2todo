#!/usr/bin/env bash
set -euo pipefail

# Phase 5 verification script — checks health, logs, failure recovery and scaling
# Usage: ./scripts/verify-phase5.sh [--all] [--ns NAMESPACE]

NAMESPACE=${KUBE_NAMESPACE:-default}
BACKEND_DEPLOYMENT=${BACKEND_DEPLOYMENT:-taskapi-backend}
FRONTEND_DEPLOYMENT=${FRONTEND_DEPLOYMENT:-taskapi-frontend}

usage(){
  cat <<EOF
Usage: $0 [--all] [--ns NAMESPACE]
  --all        Run all checks (non-destructive parts). Destructive actions require interactive confirmation.
  --ns N       Kubernetes namespace (default: ${NAMESPACE})
Environment variables supported: KUBE_NAMESPACE, BACKEND_DEPLOYMENT, FRONTEND_DEPLOYMENT
EOF
}

if [[ ${1:-} == "--help" || ${1:-} == "-h" ]]; then
  usage
  exit 0
fi

while [[ $# -gt 0 ]]; do
  case "$1" in
    --all) RUN_ALL=true; shift ;;
    --ns) NAMESPACE="$2"; shift 2 ;;
    *) echo "Unknown arg: $1"; usage; exit 2 ;;
  esac
done

check_kubectl(){
  command -v kubectl >/dev/null 2>&1 || { echo "kubectl not found in PATH"; exit 2; }
  echo "Current kubectl context: $(kubectl config current-context 2>/dev/null || echo '(none)')"
  kubectl get namespace "$NAMESPACE" >/dev/null 2>&1 || echo "Namespace $NAMESPACE may not exist"
}

list_pods(){
  echo
  echo "--- Pods in namespace: $NAMESPACE ---"
  kubectl get pods -n "$NAMESPACE" -o wide || true
}

describe_backend_pod(){
  POD=$(kubectl get pods -n "$NAMESPACE" -l app=${BACKEND_DEPLOYMENT} -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || true)
  if [[ -z "$POD" ]]; then
    POD=$(kubectl get pods -n "$NAMESPACE" --no-headers | awk '/taskapi-backend|taskapi/ {print $1; exit}') || true
  fi
  if [[ -z "$POD" ]]; then
    echo "No backend pod found to describe."
    return
  fi
  echo
  echo "--- Describe pod $POD ---"
  kubectl describe pod "$POD" -n "$NAMESPACE" || true
}

show_logs(){
  echo
  echo "--- Backend logs (last 200 lines) ---"
  kubectl logs -n "$NAMESPACE" deployment/${BACKEND_DEPLOYMENT} --tail=200 || true
  echo
  echo "--- Frontend logs (last 200 lines) ---"
  kubectl logs -n "$NAMESPACE" deployment/${FRONTEND_DEPLOYMENT} --tail=200 || true
}

simulate_failure(){
  read -p "Destructive: delete one backend pod to simulate failure? (y/N) " yn
  if [[ "$yn" =~ ^[Yy]$ ]]; then
    POD=$(kubectl get pods -n "$NAMESPACE" -l app=${BACKEND_DEPLOYMENT} -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || true)
    if [[ -z "$POD" ]]; then
      POD=$(kubectl get pods -n "$NAMESPACE" --no-headers | awk '/taskapi-backend|taskapi/ {print $1; exit}') || true
    fi
    if [[ -z "$POD" ]]; then
      echo "No backend pod found to delete."
      return
    fi
    echo "Deleting pod $POD..."
    kubectl delete pod "$POD" -n "$NAMESPACE"
    echo "Watch replacement pod start:"; kubectl get pods -n "$NAMESPACE" -w --selector=app=${BACKEND_DEPLOYMENT}
  else
    echo "Skipping destructive failure simulation."
  fi
}

scale_check(){
  read -p "Scale backend deployment to 3 replicas for test? (y/N) " yn
  if [[ "$yn" =~ ^[Yy]$ ]]; then
    kubectl scale deployment ${BACKEND_DEPLOYMENT} -n "$NAMESPACE" --replicas=3
    echo "Scaled. Current pods:"; kubectl get pods -n "$NAMESPACE" -l app=${BACKEND_DEPLOYMENT}
    read -p "Restore replicas to 1 when done? (y/N) " restore
    if [[ "$restore" =~ ^[Yy]$ ]]; then
      kubectl scale deployment ${BACKEND_DEPLOYMENT} -n "$NAMESPACE" --replicas=1
      echo "Restored to 1 replica."
    else
      echo "Remember to restore replica count later."
    fi
  else
    echo "Skipping scale test."
  fi
}

main(){
  check_kubectl
  list_pods
  describe_backend_pod
  show_logs
  if [[ ${RUN_ALL:-false} == true ]]; then
    simulate_failure
    scale_check
  else
    echo
    echo "To run destructive checks interactively use: $0 --all"
  fi
}

main
