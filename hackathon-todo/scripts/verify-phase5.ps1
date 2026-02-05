<#
Phase 5 verification PowerShell script — checks health, logs, failure recovery and scaling
Usage: .\scripts\verify-phase5.ps1 [-All] [-Namespace <string>]
#>

param(
  [switch]$All,
  [string]$Namespace = $env:KUBE_NAMESPACE -or 'default',
  [string]$BackendDeployment = $env:BACKEND_DEPLOYMENT -or 'taskapi-backend',
  [string]$FrontendDeployment = $env:FRONTEND_DEPLOYMENT -or 'taskapi-frontend'
)

function Check-Kubectl {
  if (-not (Get-Command kubectl -ErrorAction SilentlyContinue)) { Write-Error "kubectl not found in PATH"; exit 2 }
  kubectl config current-context
  kubectl get namespace $Namespace -ErrorAction SilentlyContinue | Out-Null
}

function List-Pods {
  Write-Host "--- Pods in namespace: $Namespace ---"
  kubectl get pods -n $Namespace -o wide
}

function Describe-BackendPod {
  $pod = kubectl get pods -n $Namespace -l "app=$BackendDeployment" -o jsonpath='{.items[0].metadata.name}' 2>$null
  if (-not $pod) { $pod = (kubectl get pods -n $Namespace --no-headers | Select-String 'taskapi-backend|taskapi' | Select-Object -First 1).ToString().Split()[0] }
  if (-not $pod) { Write-Host "No backend pod found"; return }
  kubectl describe pod $pod -n $Namespace
}

function Show-Logs {
  Write-Host "--- Backend logs (tail 200) ---"
  kubectl logs -n $Namespace deployment/$BackendDeployment --tail=200
  Write-Host "--- Frontend logs (tail 200) ---"
  kubectl logs -n $Namespace deployment/$FrontendDeployment --tail=200
}

function Simulate-Failure {
  $confirm = Read-Host "Destructive: delete one backend pod to simulate failure? (y/N)"
  if ($confirm -match '^[Yy]') {
    $pod = kubectl get pods -n $Namespace -l "app=$BackendDeployment" -o jsonpath='{.items[0].metadata.name}' 2>$null
    if (-not $pod) { $pod = (kubectl get pods -n $Namespace --no-headers | Select-String 'taskapi-backend|taskapi' | Select-Object -First 1).ToString().Split()[0] }
    if (-not $pod) { Write-Host "No backend pod found to delete."; return }
    kubectl delete pod $pod -n $Namespace
    Write-Host "Watching replacement pods..."; kubectl get pods -n $Namespace -w --selector=app=$BackendDeployment
  } else { Write-Host "Skipping destructive failure simulation." }
}

function Scale-Check {
  $confirm = Read-Host "Scale backend to 3 replicas for test? (y/N)"
  if ($confirm -match '^[Yy]') {
    kubectl scale deployment $BackendDeployment -n $Namespace --replicas=3
    kubectl get pods -n $Namespace -l "app=$BackendDeployment"
    $restore = Read-Host "Restore replicas to 1 when done? (y/N)"
    if ($restore -match '^[Yy]') { kubectl scale deployment $BackendDeployment -n $Namespace --replicas=1; Write-Host "Restored to 1" }
    else { Write-Host "Remember to restore replica count later." }
  } else { Write-Host "Skipping scale test." }
}

Check-Kubectl
List-Pods
Describe-BackendPod
Show-Logs
if ($All) { Simulate-Failure; Scale-Check } else { Write-Host "Run with -All to run interactive destructive checks." }
