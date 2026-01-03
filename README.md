# HA Observability on Kind

Demo of a high-availability observability stack (Grafana, Tempo, Loki, Mimir, Prometheus) on a Kind multi-node cluster with a Go sample app and NGINX ingress.

## Status
Early scaffold. See docs/plan.md for the sequence.

## Quick start (planned)
- `./tools/kind-cluster.sh up` to create the cluster
- Apply NGINX Ingress Controller
- Deploy observability stack via manifests/Helm values
- Deploy the Go app and ingress routes

## Contents (expected)
- docs/plan.md — architecture and steps
- tools/kind-cluster.sh — Kind helper
- deploy/ — manifests/values for stack and ingress
- app/ — Go demo app
- docs/post.md — walkthrough (later)
- copilot.md — contributor instructions (later)
