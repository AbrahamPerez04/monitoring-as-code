# Proyecto 01 – Monitoring-as-Code (Prometheus + Grafana + Alertmanager + Exporters)

Plataforma de **monitorización** de host y contenedores como **código** usando Docker Compose.
Incluye Prometheus, Grafana, Alertmanager, Node Exporter, cAdvisor y Blackbox Exporter.

## TL;DR
```bash
docker compose up -d
# Grafana: http://localhost:3000  (admin / admin123)
# Prometheus: http://localhost:9090
# Alertmanager: http://localhost:9093
```

> Los dashboards se aprovisionan automáticamente en Grafana (carpeta *Homelab*).
> Los probes de Blackbox apuntan por defecto a `prometheus:9090` y `grafana:3000` para que arranquen en verde.

## Estructura
```
.
├─ compose.yaml
├─ grafana/
│  └─ provisioning/...
├─ prometheus/
│  ├─ prometheus.yml
│  └─ rules/general.rules.yml
├─ alertmanager/alertmanager.yml
├─ blackbox/blackbox.yml
├─ docs/
│  ├─ arquitectura.md
│  ├─ casos-uso.md
│  └─ verificaciones.md
└─ Makefile
```

## Makefile
```bash
make up        # levanta todo
make down      # derriba
make logs      # logs agregados
make reload-prom # recarga Prometheus
make test      # comprobaciones rápidas
```

## Próximos pasos
- Añadir exporters específicos (PostgreSQL, Nginx).
- Integrar alertas a Slack/Email.
- Endurecer exposición (reverse proxy + TLS).
```

