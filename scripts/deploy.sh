#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="${1:-devops-platform}"

echo "Creating namespace: ${NAMESPACE}"
kubectl get namespace "${NAMESPACE}" >/dev/null 2>&1 || kubectl create namespace "${NAMESPACE}"

echo "Applying Kubernetes manifests"
kubectl apply -n "${NAMESPACE}" -f k8s/deployment.yaml
kubectl apply -n "${NAMESPACE}" -f k8s/service.yaml
kubectl apply -n "${NAMESPACE}" -f k8s/hpa.yaml

echo "Applying monitoring manifests"
kubectl apply -n "${NAMESPACE}" -f monitoring/prometheus-configmap.yaml
kubectl apply -n "${NAMESPACE}" -f monitoring/prometheus-deployment.yaml
kubectl apply -n "${NAMESPACE}" -f monitoring/prometheus-service.yaml
kubectl apply -n "${NAMESPACE}" -f monitoring/grafana-deployment.yaml
kubectl apply -n "${NAMESPACE}" -f monitoring/grafana-service.yaml
kubectl apply -n "${NAMESPACE}" -f monitoring/alertmanager-configmap.yaml
kubectl apply -n "${NAMESPACE}" -f monitoring/alertmanager-deployment.yaml
kubectl apply -n "${NAMESPACE}" -f monitoring/alertmanager-service.yaml

echo "Deployment completed"
kubectl get pods -n "${NAMESPACE}"
kubectl get svc -n "${NAMESPACE}"
