SHELL := /bin/bash

.PHONY: kind-up kind-down ingress stack app status clean

kind-up:
	./tools/kind-cluster.sh up

kind-down:
	./tools/kind-cluster.sh down

ingress:
	@echo "TODO: apply NGINX Ingress Controller manifest"

stack:
	@echo "TODO: deploy observability stack (Prometheus/Grafana/Tempo/Loki/Mimir)"

app:
	@echo "TODO: build and deploy Go demo app"

status:
	kubectl get nodes
	kubectl get pods -A
	kubectl get svc -A
	kubectl get ingress -A || true

clean: kind-down
	@echo "Cluster removed."
