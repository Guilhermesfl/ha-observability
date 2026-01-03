#!/usr/bin/env bash
set -euo pipefail

# Simple helper to create/delete a multi-node Kind cluster with ingress-ready config.
# Usage: ./tools/kind-cluster.sh up|down

NAME="ha-observability"
KIND_CONFIG="$(dirname "$0")/kind-config.yaml"

up() {
  if kind get clusters | grep -qx "${NAME}"; then
    echo "Cluster '${NAME}' already exists; skipping create." >&2
    return 0
  fi

  cat >"${KIND_CONFIG}" <<'EOF'
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
name: ha-observability
nodes:
- role: control-plane
  kubeadmConfigPatches:
  - |
    kind: InitConfiguration
    nodeRegistration:
      kubeletExtraArgs:
        node-labels: "ingress-ready=true"
  extraPortMappings:
  - containerPort: 80
    hostPort: 8080
    protocol: TCP
  - containerPort: 443
    hostPort: 8443
    protocol: TCP
- role: worker
- role: worker
EOF

  kind create cluster --name "${NAME}" --config "${KIND_CONFIG}" --wait 120s
  kubectl cluster-info
}

down() {
  kind delete cluster --name "${NAME}" || true
  rm -f "${KIND_CONFIG}"
}

case "${1:-}" in
  up) up ;;
  down) down ;;
  *) echo "usage: $0 {up|down}" >&2; exit 1 ;;
esac
