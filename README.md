# Proyecto 01 – Monitoring-as-Code (Prometheus + Grafana + Alertmanager)

##  Descripción
Este proyecto implementa un **stack de monitorización reproducible** con Docker Compose utilizando herramientas estándar de la industria: **Prometheus, Grafana y Alertmanager**, junto con distintos exporters.  

Permite:
- Monitorizar recursos del servidor (CPU, RAM, disco, red).
- Obtener métricas de contenedores Docker mediante **cAdvisor**. 
- Verificar la disponibilidad de servicios con **Blackbox Exporter (HTTP/TCP)**. 
- Configurar **alertas automáticas** en Prometheus, centralizadas en Alertmanager. 
- Visualizar métricas en **dashboards de Grafana provisionados automáticamente**. 

---

##  Arquitectura

```
[ Host Ubuntu ] ─┬─ Prometheus
                 ├─ Alertmanager
                 ├─ Grafana
                 ├─ Node Exporter
                 ├─ cAdvisor
                 └─ Blackbox Exporter
```

---

## ⚙️ Requisitos

- Ubuntu Server 22.04/24.04 
- Docker 20.10+ 
- Docker Compose Plugin V2 
- Recursos mínimos: 2 vCPU, 4 GB RAM, 20 GB libres (8 GB RAM recomendado). 

---

##  Instalación

### 1. Clonar el repositorio
```bash
git clone https://github.com/AbrahamPerez04/monitoring-as-code.git
cd monitoring-as-code
```

### 2. Levantar el stack
```bash
docker compose up -d
```

### 3. Verificar servicios
```bash
docker compose ps
```

---

##  Servicios disponibles

- **Prometheus** → [http://localhost:9090](http://localhost:9090) 
- **Grafana** → [http://localhost:3000](http://localhost:3000) (usuario: `admin`, contraseña: `admin123`) 
- **Alertmanager** → [http://localhost:9093](http://localhost:9093) 

---

##  Dashboards incluidos

Provisionados automáticamente en Grafana (carpeta **Homelab**):
- Overview 
- Host Health 
- Containers 

---

##  Alertas configuradas

- **HighCPULoad** → CPU > 70% durante 1m 
- **LowDiskSpace** → Disco < 10% libre 
- **EndpointDown** → Servicio HTTP/TCP caído > 2m 
- **InstanceDown** → Exporter no responde > 2m 

---

##  Roadmap / Mejoras futuras

- Añadir exporters específicos (PostgreSQL, Nginx, Redis). 
- Integrar Alertmanager con Slack, Teams o email. 
- Configurar TLS y autenticación en Grafana y Prometheus. 
- Extender el laboratorio a Kubernetes con kube-prometheus. 
- Integración con logging centralizado (Loki o ELK). 
- Automatizar despliegue con Ansible o Terraform. 

---

##  Autor

**Abraham Pérez Bernal** 
[LinkedIn](http://www.linkedin.com/in/abraham-p%C3%A9rez-bernal-5b3082332) | [GitHub](https://github.com/AbrahamPerez04)
