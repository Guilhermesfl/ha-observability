# HA Observability Demo Plan

Goal: showcase high-availability observability stack (Grafana, Tempo, Loki, Mimir) with Prometheus metrics on a Kind multi-node cluster, plus a Go demo app and NGINX ingress. Emphasize HA knobs (replicas>=2, anti-affinity, PDBs), local storage (hostPath/PVs), and end-to-end signals (metrics, logs, traces).

## Components
- Kind multi-node cluster with ingress capability and default storage class (local hostPath)
- Prometheus for metrics collection
- Grafana for dashboards and UI
- Tempo for traces
- Loki for logs
- Mimir for long-term metrics storage (demo-grade, HA-configured)
- NGINX Ingress Controller as the gateway
- Go demo app emitting metrics, logs, traces

## HA guidelines
- Replicas: >=2 for all control-plane workloads (where supported)
- Scheduling: podAntiAffinity + topologySpread to split across nodes
- Disruption: PodDisruptionBudgets for critical components
- Storage: PVCs using local-path/hostPath (Kind-friendly)
- Services: ClusterIP inside; Ingress for external access

## Networking
- IngressClass: nginx
- Hosts: demo.local (adjustable), with subpaths for Grafana and app
- TLS: optional self-signed for demo; start plaintext for simplicity

## Data paths
- Metrics: app -> Prometheus -> (remote_write) Mimir -> Grafana queries Prometheus/Mimir
- Logs: app -> Loki push/Promtail -> Grafana explores
- Traces: app -> Tempo -> Grafana explores

## Delivery steps (sequential)
1) Cluster tooling
- Script Kind multi-node cluster (control-plane + 2 workers), pre-create ingress-ready config
- Apply NGINX Ingress Controller manifest
- Verify storage class

2) Observability stack (HA values/manifests)
- Prometheus: 2 replicas, PVC, scrape configs; optional remote_write to Mimir
- Grafana: 2 replicas, PVC (or emptyDir), admin creds from Secret, datasources for Prometheus/Mimir/Tempo/Loki
- Tempo: 2+ replicas, PVC for WAL/blocks
- Loki: 2+ ingesters/queriers, PVC for chunks/boltdb-shipper
- Mimir: minimal HA deployment (distributor/ingester/querier/store-gateway) with PVCs
- NGINX ingress rules for Grafana and app

3) Go demo app
- Instrumentation: Prometheus metrics (histogram/counter), structured logs, Tempo traces via OTLP
- K8s manifests: Deployment (2 replicas), Service, ServiceAccount

4) Verification
- Port-forward or ingress access to Grafana
- Confirm targets up in Prometheus, traces visible in Tempo UI via Grafana, logs in Loki, metrics persisted to Mimir

5) Docs and polish
- Walkthrough in docs/post.md
- Contributor/operator notes in README.md and copilot.md

## Open choices (for later)
- TLS enablement for ingress
- Alerting targets (webhook/Slack)
- Auth hardening (OIDC)