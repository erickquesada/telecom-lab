#!/usr/bin/env bash
set -euo pipefail

echo "[1/4] Checking kubectl..."
if ! command -v kubectl >/dev/null 2>&1; then
  echo "kubectl não encontrado no PATH" >&2
  exit 1
fi
kubectl version --client=true >/dev/null

echo "[2/4] Checking helm..."
if ! command -v helm >/dev/null 2>&1; then
  echo "helm não encontrado no PATH" >&2
  exit 1
fi
helm version >/dev/null

echo "[3/4] Verifying chart files..."
test -f charts/telecom-lab/Chart.yaml
test -f charts/telecom-lab/values.yaml
test -d charts/telecom-lab/templates

echo "[4/4] Rendering chart (dry-run template)..."
helm template telecom-lab ./charts/telecom-lab >/dev/null

echo "Preflight Kubernetes/Helm completed."
