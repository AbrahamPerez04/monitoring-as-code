# Arquitectura

```
[ Host Linux ]  ─┬─ Docker Engine
                  │
                  ├─ prometheus         (raspa métricas de todo)
                  ├─ alertmanager       (gestiona alertas)
                  ├─ grafana            (dashboards)
                  ├─ node-exporter      (métricas del host)
                  ├─ cadvisor           (métricas de contenedores)
                  └─ blackbox-exporter  (probes HTTP/TCP)
```

- Red Docker dedicada `monitoring_net`.
- Persistencia en `prometheus-data` y `grafana-data`.
- Provisioning de Grafana para **datasource** y **dashboards**.
