#!/bin/bash

# Check if helm is installed
if ! command -v helm &> /dev/null; then
    echo "Helm is not installed. Please install it first."
    exit 1
fi

# Create namespace if it doesn't exist
kubectl create namespace n8n --dry-run=client -o yaml | kubectl apply -f -

# Install or Upgrade the chart
echo "Deploying n8n..."
helm upgrade --install n8n ./n8n-chart --namespace n8n

echo "Waiting for pod to be ready..."
kubectl wait --namespace n8n --for=condition=ready pod -l app.kubernetes.io/name=n8n --timeout=120s

echo "n8n is deployed!"
echo "To access n8n via Ingress:"
echo "1. Add the following line to your /etc/hosts file:"
echo "   127.0.0.1 n8n.local.com"
echo "2. Open http://n8n.local.com"
echo ""
echo "Alternatively, you can still use port-forwarding:"
echo "kubectl port-forward svc/n8n 5679:5678 -n n8n"
echo "Then open http://localhost:5679"
