# Endurecimiento y monitoreo de un servidor Linux

**Fecha:** 3 – 23 nov 2026

## Qué hice
SSH y Apache sin login de root, con acceso por llave pública (la autenticación por contraseña sigue activa) y UFW. Autoauditoría con Lynis, ssh-audit, Nmap NSE, Nikto y feroxbuster. Logs de sshd exportados de journald a JSON.

## Herramientas
OpenSSH, Apache, UFW, Lynis, ssh-audit, Nikto, journald

## Resultado
Configuración endurecida y reportes de autoauditoría.

## Evidencia
- [`00-auditoria.conf`](evidencia/00-auditoria.conf)

### Pendiente de agregar a `evidencia/`
- [x] Salida de ssh-audit: `evidencia/ssh-audit.md`
- [ ] Salida de Lynis (puntaje): requiere correr `sudo lynis audit system` en la Kali
