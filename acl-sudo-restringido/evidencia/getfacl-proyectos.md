# ACL del directorio compartido (salida de getfacl, 10 dic 2026)

```
# file: /srv/proyectos
# owner: root
# group: proyectos
user::rwx
user:revisor:r-x
group::rwx
mask::rwx
other::---
default:user::rwx
default:user:revisor:r-x
default:group::rw-
default:mask::rwx
default:other::---

```

El grupo `proyectos` tiene lectura y escritura; el usuario auditor `revisor` solo lectura (r-x), también por defecto para archivos nuevos; otros no tienen acceso.
