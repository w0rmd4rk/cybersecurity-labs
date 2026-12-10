# Cybersecurity Labs

Laboratorios y prácticas de ciberseguridad que hice en la Ingeniería en TI y Comunicaciones (Tecnológico de Morelia, 2024–2026). Todo se hizo en entornos de laboratorio autorizados o en máquinas propias.

> La evidencia está saneada: no incluye direcciones IP reales, contraseñas, hashes, llaves ni flags.

## Ofensivo (pentest y auditoría)

| Laboratorio | Qué incluye |
|---|---|
| [Pentest de Mercury y alcance a Issabel PBX](pentest-mercury-y-alcance/) | SQLi UNION en Django con DEBUG activo, contraseñas reutilizadas, acceso SSH; alcance y reglas de compromiso (PTES) |
| [Auditoría de aplicación web](auditoria-app-web/) | SQL injection manual y con sqlmap, XSS, falta de rate limiting; reportes ejecutivo y técnico |
| [Máquinas CTF: baseme y twisted](ctf-baseme-twisted/) | Enumeración, explotación y escalada de privilegios con bitácora |
| [PortSwigger y Metasploit](labs-web-y-metasploit/) | CSRF, XSS reflejado, clickjacking, control de acceso roto; explotación de Metasploitable |
| [DAST con OWASP ZAP sobre DVWA](dast-zap-dvwa/) | 20 tipos de alerta clasificados por riesgo |
| [Análisis de tráfico con Wireshark](analisis-de-trafico-wireshark/) | DNS, HTTP, TCP y credenciales FTP en texto claro |
| [Kit de pentesting para Moodle](moodle-pentest-scripts/) | Script Bash que integra 7 escáneres (Nmap, ffuf, Nuclei, droopescan…) |
| [Ataque de diccionario distribuido](john-diccionario-distribuido/) | John the Ripper repartido entre 16 equipos; 11 de 20 contraseñas recuperadas |

## Defensivo (monitoreo, hardening y gobierno)

| Laboratorio | Qué incluye |
|---|---|
| [Monitoreo con Wazuh y Nagios](monitoreo-wazuh-nagios/) | Wazuh + auditd con 27 reglas personalizadas; Nagios Core con NRPE |
| [Endurecimiento de servidor Linux](hardening-servidor-linux/) | SSH sin root y por llave pública, UFW; autoauditoría con Lynis, ssh-audit y Nikto |
| [ACL y sudo restringido](acl-sudo-restringido/) | Mínimo privilegio con grupos, ACL y sudoers limitado |
| [Gestión de proyectos y riesgos](gestion-proyectos-y-riesgos/) | Matriz de riesgos, STRIDE, plan de alta disponibilidad con Gantt y ruta crítica |
| [Servidores y redes](servidores-y-redes/) | Correo, web y FTP en Ubuntu Server; VLANs en Cisco |
| [Ingeniería del Conocimiento](ingenieria-del-conocimiento/) | Ontología de ciberseguridad en Protégé (OWL, SWRL) y grafos en Neo4j |

## Proyectos en su propio repositorio

- [vpn-ipsec-sitio-a-sitio](https://github.com/w0rmd4rk/vpn-ipsec-sitio-a-sitio): VPN IPsec IKEv2 con strongSwan, CA propia y firewall nftables.
- [citas-medicas-v3](https://github.com/w0rmd4rk/citas-medicas-v3): API segura con CI/CD (Jest, Supertest, Semgrep, Render).
- [rolas](https://github.com/w0rmd4rk/rolas): PWA con Supabase, RLS y CSP.
