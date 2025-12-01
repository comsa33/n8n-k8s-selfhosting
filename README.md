# n8n Self-Hosting on Local Kubernetes

This project contains a custom Helm chart and scripts to deploy [n8n](https://n8n.io/) on a local Kubernetes cluster (e.g., Docker Desktop).

## Prerequisites

- **Docker Desktop** (with Kubernetes enabled)
- **Helm** installed (`brew install helm`)
- **Ingress Controller** (optional, but recommended for domain access)
    - If using Docker Desktop, you can enable the NGINX Ingress Controller.

## Directory Structure

- `n8n-chart/`: The Helm chart source code.
- `deploy.sh`: Helper script to deploy or upgrade the chart.

## Quick Start

1.  **Deploy n8n:**
    Run the deployment script:
    ```bash
    ./deploy.sh
    ```

2.  **Access n8n:**

    **Option A: Via Ingress (Recommended)**
    Add the following to your `/etc/hosts` file:
    ```
    127.0.0.1 n8n.local.com
    ```
    Then visit: [http://n8n.local.com](http://n8n.local.com)

    **Option B: Via Port Forwarding**
    Run:
    ```bash
    kubectl port-forward svc/n8n 5679:5678 -n n8n
    ```
    Then visit: [http://localhost:5679](http://localhost:5679)

## Configuration

You can customize the deployment in `n8n-chart/values.yaml`:

- **Persistence**: Change storage size or class.
- **Environment Variables**: Add n8n configuration (e.g., `N8N_SECURE_COOKIE`, `TZ`).
- **Ingress**: Enable/disable ingress or change the hostname.

## Troubleshooting

- **Secure Cookie Error**: If you see a secure cookie error, ensure `N8N_SECURE_COOKIE` is set to `"false"` in `values.yaml` (already configured by default in this setup).
