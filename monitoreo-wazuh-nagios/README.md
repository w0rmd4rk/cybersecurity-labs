# Monitoreo de seguridad e infraestructura

**Fecha:** Oct 2026 (Wazuh) y May 2025 (Nagios)

## Qué hice
Wazuh (manager + agente en Ubuntu Server) con auditd y 27 reglas personalizadas hechas con apoyo de IA, como pidió el curso: fuerza bruta SSH (5 fallos en 60 s desde la misma IP), accesos fuera de horario, cuentas de servicio, escalada, borrado de logs, persistencia, exfiltración y túneles. Después, análisis de bitácoras para armar la cronología de un incidente simulado y ajustar las reglas. Nagios Core con NRPE y plugins para recursos e inicios de sesión SSH.

## Herramientas
Wazuh, auditd, listas CDB, XML de reglas, Bash, Nagios Core, NRPE, Kali Linux

## Resultado
Reglas operando y alertas generadas con ataques simulados (5–26 oct 2026).

## Evidencia
- [`aplicar_reglas.sh`](evidencia/aplicar_reglas.sh)
- [`actualizar_agente.sh`](evidencia/actualizar_agente.sh)
- [`ver_ip_wazuh.sh`](evidencia/ver_ip_wazuh.sh)

### Pendiente de agregar a `evidencia/`
- [ ] Captura de una alerta de Wazuh
- [ ] Captura del panel de Nagios
