# Usuarios, permisos ACL y sudo restringido

**Fecha:** 9 – 11 sep 2026

## Qué hice
Directorio compartido para desarrolladores, auditor de solo lectura con ACL (incluida ACL por defecto) y regla de sudo que solo permite Node.js en la carpeta autorizada.

## Herramientas
groupadd, useradd, setfacl, getfacl, sudoers.d, visudo

## Resultado
Pruebas positivas y negativas superadas.

## Evidencia
- [`LEEME.md`](evidencia/LEEME.md)

### Pendiente de agregar a `evidencia/`
- [ ] `/etc/sudoers.d/proyectos` (copiar con sudo)
- [x] Salida de `getfacl`: `evidencia/getfacl-proyectos.md`
- [ ] Salida de `sudo -l -U` (requiere sudo)
