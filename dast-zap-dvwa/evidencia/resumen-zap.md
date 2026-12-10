# Escaneo DAST con OWASP ZAP a DVWA (laboratorio local)

- **Fecha:** 17 de septiembre de 2026
- **Herramienta:** OWASP ZAP (spider + escaneo activo), reporte HTML
- **Objetivo:** DVWA (Damn Vulnerable Web Application) corriendo en la propia máquina (localhost)
- **Módulos recorridos:** login, SQL injection, XSS reflejado y almacenado, inyección de comandos, inclusión de archivos, CSP y CAPTCHA

## Resultado en la app local

20 tipos de alerta: **1 alta, 9 medias, 7 bajas y 3 informativas**.

| Riesgo | Alertas principales |
|---|---|
| Alta | Path Traversal |
| Media | Falta de tokens anti-CSRF, divulgación de errores de la aplicación, listado de directorios, cabecera CSP ausente, falta de protección anti-clickjacking, sitio solo HTTP |
| Baja | Cookies sin HttpOnly ni SameSite, versión del servidor expuesta en la cabecera Server, falta de X-Content-Type-Options y de HSTS, divulgación de timestamps |

El reporte completo no se incluye porque trae direcciones de la red local.
