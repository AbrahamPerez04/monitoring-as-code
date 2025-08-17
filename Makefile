up:
	docker compose up -d

down:
	docker compose down

logs:
	docker compose logs -f --tail=200

reload-prom:
	curl -X POST http://localhost:9090/-/reload || true

test:
	@echo "Probing endpoints..."
	curl -sf http://localhost:9115/ >/dev/null || echo "Blackbox no responde"
	curl -sf http://localhost:9090/ >/dev/null || echo "Prometheus no responde"
	curl -sf http://localhost:3000/ >/dev/null || echo "Grafana no responde"
