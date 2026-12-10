# Monitoreo de seguridad e infraestructura

**Fecha:** Oct 2026 (Wazuh) y May 2025 (Nagios)

## Qué hice
Wazuh (manager + agente en Ubuntu Server) con auditd y 27 reglas personalizadas hechas con apoyo de IA, como pidió el curso: fuerza bruta SSH (5 fallos en 60 s desde la misma IP), accesos fuera de horario, cuentas de servicio, escalada, borrado de logs, persistencia, exfiltración y túneles. Proyecto final de monitoreo (may 2025): Nagios Core 4.5.4 con NRPE vigilando un cliente Linux remoto, 6 plugins propios (check_disk, check_load, check_memory, check_uptime, check_ping_client y check_ssh_logins), simulación de fallas para comprobar las alertas y comparativa con Zabbix, Prometheus, PRTG e Icinga.

## Herramientas
Wazuh, auditd, listas CDB, XML de reglas, Bash, Nagios Core, NRPE, Kali Linux

## Resultado
Reglas operando y alertas generadas con ataques simulados (5–26 oct 2026).

## Evidencia
- [`proyecto-final-nagios.md`](evidencia/proyecto-final-nagios.md): proyecto final de Nagios (texto saneado)
- [`aplicar_reglas.sh`](evidencia/aplicar_reglas.sh)
- [`actualizar_agente.sh`](evidencia/actualizar_agente.sh)
- [`ver_ip_wazuh.sh`](evidencia/ver_ip_wazuh.sh)
- [`local_rules.xml`](evidencia/local_rules.xml): las 27 reglas personalizadas

### Pendiente de agregar a `evidencia/`
- [ ] Captura de una alerta de Wazuh
- [ ] Captura del panel de Nagios
