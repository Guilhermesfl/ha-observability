# Copilot Guide

How to collaborate with the assistant on this repo.

## Scope
- Stack: Prometheus, Grafana, Tempo, Loki, Mimir on Kind
- Ingress: NGINX Ingress Controller
- App: Go demo emitting metrics/logs/traces

## Conventions
- Shell over Terraform for Kind
- YAML/Helm values kept under deploy/
- Go code in app/
- Keep HA: replicas>=2, anti-affinity, PDBs where relevant
- Storage: local PV/hostPath (Kind-friendly)
- Auth: local admin for Grafana

## How to ask for changes
- Specify files/areas to touch
- Prefer small, sequential steps (docs -> tooling -> stack -> app -> ingress -> polish)
- If unsure, ask for a short proposal before edits

## Deliverables to keep updated
- docs/plan.md for architecture/sequence
- README.md for quick start
- docs/post.md for the final walkthrough (to be written later)

## Testing/validation expectations
- Kind cluster creation works via tools/kind-cluster.sh
- Basic kubectl checks for pods/services/ingress
- Grafana reachable via ingress once stack is deployed