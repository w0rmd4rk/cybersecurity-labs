# Actividad 4 — Auditoría TI
## Inyección SQL (sqlmap) y prueba de carga L7 sobre la app del profesor

**Fecha:** 2 de diciembre de 2026
**App objetivo (autorizada):** Node/Express + SQLite + Nginx, expuesta por túnel tunnelmole.
**Parámetro vulnerable:** `GET /aut/perfil?usuario=`

---

## 1. Resumen ejecutivo

Se auditó la aplicación web del profesor en dos frentes:

1. **Inyección SQL (SQLi)** en el parámetro `usuario` de la ruta `/aut/perfil`, que permitió
   extraer el esquema completo de la base de datos y volcar la tabla de credenciales.
2. **Prueba de carga / DoS de capa 7 (autorizada)** con `autocannon` desde 3 instancias de
   nube distintas a la vez, para medir la disponibilidad de la app bajo estrés.

Resultado: la SQLi es **crítica** (exposición total de credenciales). La prueba de carga mostró
que la app **se degrada y deja de responder** bajo ~1500 conexiones concurrentes distribuidas.

> **Nota metodológica importante:** durante la prueba de carga el **túnel tunnelmole se cayó**
> (no la app). A partir de ese momento las mediciones devolvieron `404` de la infraestructura del
> túnel, **no de la aplicación**. Esos `404` se excluyen del análisis. La ventana de datos válida
> es **19:19:45 – 19:22:29** (ver sección 3).

---

## 2. Inyección SQL

### 2.1 Detección y técnica
- **Tipo:** UNION query (Generic UNION query, 4 columnas).
- **DBMS:** SQLite.
- **Herramienta:** sqlmap 1.10.10 + verificación manual con `curl`.

### 2.2 Prueba manual (UNION) — extracción de credenciales
```
curl -s ".../aut/perfil?usuario=-1' UNION ALL SELECT NULL,NULL,(SELECT group_concat(usuario||':'||password_hash) FROM credenciales),NULL-- -"
```
Respuesta de la app (los dos hashes salen en el campo `password_hash`):
```
usuario1:[hash bcrypt omitido]
admin :[hash bcrypt omitido]
```

### 2.3 Volcado con sqlmap
```
sqlmap -u ".../aut/perfil?usuario=admin" --technique=U --dbms=sqlite -T credenciales -C usuario,password_hash --dump
```
| usuario | password_hash (bcrypt) |
|---------|--------------------------------|
| usuario1  | [hash bcrypt omitido] |
| admin   | [hash bcrypt omitido] |

### 2.4 Credenciales recuperadas (crackeo offline con rockyou)
| usuario | contraseña | notas |
|---------|------------|-------|
| admin   | `[omitida]` | trivial |
| usuario1  | `[omitida]` | crackeada con rockyou (~11 s) |

### 2.5 Enumeración adicional (tabla `cursos`)
Se extrajo el esquema y las filas de la tabla `cursos` por el mismo vector UNION,
confirmando lectura arbitraria de toda la base de datos, no solo de credenciales.

### 2.6 Impacto
- **Confidencialidad:** total — cualquier atacante no autenticado lee toda la BD.
- **Integridad:** el endpoint `POST /productos` crea registros **sin autenticación**.
- **Severidad:** **Crítica** (CVSS alto). Permite tomar la cuenta `admin`.

### 2.7 Recomendaciones
1. Usar **consultas parametrizadas / prepared statements**; nunca concatenar el input.
2. Validar y tipar el parámetro `usuario`.
3. No devolver columnas internas (`password_hash`) en respuestas de la API.
4. Exigir autenticación y autorización en endpoints de escritura (`POST /productos`).

---

## 3. Prueba de carga / DoS de capa 7 (autorizada)

### 3.1 Montaje
- **Herramienta:** autocannon.
- **Origen distribuido:** 3 instancias AWS propias, disparando a la vez contra el mismo link
  (la carga se suma desde 3 IP y 3 CPU distintos). Orquestado con `disparar_nodos.sh`.
- **Vector:** `POST /aut/login` (agotamiento de CPU por `bcrypt`) y `GET /`.
- **Monitoreo:** sondeo de disponibilidad cada ~3 s registrado en
  `carga_autocannon/monitor_disponibilidad.txt`.

### 3.2 Resultados (ventana válida 19:19:45 – 19:22:29, ~2 min 44 s)
| Hora | Observación |
|------|-------------|
| 19:19:45 – 19:20:08 | App normal, `200`, latencia 0.36–3.9 s |
| 19:20:15 en adelante | Aparecen **timeouts** (`000`, corte a los 5 s) intercalados con `200` lentos |
| 19:20:15 – 19:22:29 | Alternancia constante DISPONIBLE / SIN_RESPUESTA |
| 19:22:29 | Último `200` real de la app |

**Disponibilidad en la ventana de ataque:** ~14 respuestas `200` frente a ~15 timeouts `000`
→ la app quedó **respondiendo aproximadamente la mitad del tiempo** bajo la carga distribuida.
Los timeouts coinciden con las rondas de mayor concurrencia (desde ~1500 conexiones).

**Conclusión del ataque L7:** la app **no tiene rate limiting** y el login con `bcrypt` es un
punto de agotamiento de CPU: con carga distribuida moderada el servicio se degrada hasta dejar
de responder. Severidad **Media-Alta** (disponibilidad).

### 3.3 Caída del túnel (aclaración para la evidencia)
A las **19:22:32** el monitor registró un `502` y después `404` de forma constante (209 lecturas).
El profesor confirmó que **la app seguía viva**; lo que se cayó fue el **túnel tunnelmole**
(URL del túnel omitida). Por tanto:
- Los `404` posteriores a las 19:22:32 **NO** representan caída de la aplicación.
- Las URL de tunnelmole cambian al reiniciarse, así que ese link quedó inválido.
- Las corridas lanzadas después de esa hora (p. ej. autocannon c=500 de las 19:28) pegaron al
  túnel muerto y **se descartan**.

### 3.4 Recomendaciones (disponibilidad)
1. **Rate limiting** por IP/usuario en `/aut/login` (p. ej. 429 tras N intentos).
2. Coste de `bcrypt` razonable + protección anti-fuerza-bruta (lockout/captcha).
3. WAF / reverse-proxy con límites de conexiones concurrentes.

---

## 4. Cierre de la prueba
Al confirmarse que la medición ya solo golpeaba un túnel caído, se **detuvo el ataque** en los
3 nodos AWS y en la laptop local (autocannon, orquestador y monitor). Verificación posterior:
sin procesos `autocannon`/`node`/`prueba_carga.sh` activos en ningún origen.

## 5. Evidencias en el proyecto
- `evidencia_texto/` — SQLi manual, tablas, dump de credenciales, cursos.
- `sqlmap_30nov/`, `sqlmap_aut/` — salidas de sqlmap.
- `capturas/` — capturas de pantalla (detección, dump, login, XSS, fingerprint).
- `carga_autocannon/monitor_disponibilidad.txt` — log de disponibilidad.
- `comandos_autocannon.txt`, `prueba_carga.sh`, `disparar_nodos.sh` — montaje de la prueba.
