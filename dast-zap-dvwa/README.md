# Análisis dinámico (DAST) con OWASP ZAP sobre DVWA (Auditoría en TI)

## Qué hice
Actividad 3, unidad 1 de Auditoría en TI (ITM). Escaneé DVWA, corriendo en mi propia máquina (localhost), con OWASP ZAP (spider + escaneo activo) el 17 de septiembre de 2026.

## Herramientas
OWASP ZAP, DVWA.

## Resultado
20 tipos de alerta: 1 alta (Path Traversal), 9 medias (falta de tokens anti-CSRF, sin CSP, sin anti-clickjacking, listado de directorios…), 7 bajas y 3 informativas.

## Notas
- El reporte HTML completo no se publica porque trae direcciones de la red local.
- El escaneo de ZAP a Moodle no se incluye porque quedó incompleto.

## Evidencia
- `evidencia/resumen-zap.md`
