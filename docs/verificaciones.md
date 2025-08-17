# Verificaciones
1) **Targets UP**: en Prometheus → *Status → Targets* todos en UP.
2) **Dashboards**: en Grafana, carpeta *Homelab*.
3) **Alertas**: fuerza CPU alta (p. ej. `stress-ng`) o baja el espacio libre <10% para disparar `LowDiskSpace`.
4) **Probes**: cambia un objetivo de Blackbox a una URL inválida y observa `EndpointDown`.
