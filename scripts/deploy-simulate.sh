#!/usr/bin/env bash
set -euo pipefail

echo "=== SaaS Deployment Simulation ==="

echo "[1/5] Validating IaC..."
cd terraform || exit 1
terraform init -backend=false
terraform validate
terraform plan -out=plan.tfplan > /dev/null

echo "[2/5] IaC plan created (no apply - local only)"

echo "[3/5] Building container..."
cd ../app || exit 1
docker build -t saas-hello-api:latest .

echo "[4/5] Starting local simulation..."
cd .. || exit 1
docker-compose up -d --build

echo "[5/5] Summary"
echo "Local API available at: http://localhost:8080"
echo "Curl test: curl http://localhost:8080"
echo "IaC planned but not applied. Cluster: saas-fargate-cluster (stub)"
echo "Done."
