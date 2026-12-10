# Máquinas CTF: baseme y twisted

**Fecha:** Nov 2026

## Qué hice
baseme: reconocimiento de 65 535 puertos, fuerza bruta y escalada hasta root. twisted: credenciales ocultas en una imagen (stegseek), acceso por SSH y escalada a un segundo usuario.

## Herramientas
Nmap, Hydra, ffuf, gobuster, stegseek, Python

## Resultado
Flags de usuario y root en baseme; bitácora de cada comando.

## Evidencia
- [`bitacora-baseme.md`](evidencia/bitacora-baseme.md)

### Pendiente de agregar a `evidencia/`
- [x] Informe de baseme sin contraseñas, IPs ni hashes: `evidencia/informe-baseme.md`
