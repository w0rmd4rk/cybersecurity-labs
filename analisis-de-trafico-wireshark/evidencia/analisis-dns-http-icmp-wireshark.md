# Práctica: análisis de tráfico DNS, HTTP, ICMP y FTP con Wireshark

**Práctica de laboratorio** (ITM)

> Texto extraído del PDF original y saneado: sin IPs reales, contraseñas ni nombres de terceros. Las capturas de pantalla no se incluyen porque muestran direcciones de la red.

```text
Análisis DNS, HTTP, ICMP

Se inicio la captura de paquetes en la red y se pudo apreciar lo siguiente

Aplica los siguientes filtros: DNS, HTTP, ICMP

1. Inspecciona un paquete HTTP:

   •   ¿Cuál fue la IP destino? [IP]
   •   ¿Qué puerto se utilizó?

Puerto de origen:60340

Puerto de destino:80

Para acceder a este apartado se tuvo que hacer doble click en el paquete HTTP
seleccionado y desglosamos en el apartado donde menciona los puertos y con ello se
puede encontrar los puertos de nuestro paquete HTTP

   •   ¿Qué método de HTTP usó (GET, POST, etc.)? GET
   •   ¿Qué cabeceras HTTP contiene?

Indagando mas en la información del paquete,encontramos las Trasferencias del
protocolo y con ello las cabeceras.

Las cabeceras del paquete HTTP son:

   •   Host: example.com
   •   User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:128.0) Gecko/20100101
       Firefox/128.0
   •   Accept:
       image/avif,image/webp,image/png,image/svg+xml,image/*;q=0.8,*/*;q=0.5
   •   Accept-Language: en-US,en;q=0.5
   •   Accept-Encoding: gzip, deflate
   •   Connection: keep-alive
   •   Referer: http://example.com/
   •   Priority: u=6

2. Inspecciona un paquete DNS:

   •   ¿Cuál fue la consulta de DNS? www.google.com
   •   ¿Qué IP resolvió? [IP]

3. Inspecciona un paquete TCP:

   •   ¿Cuál es el número de puerto de origen? 80
   •   ¿Hay banderas activas? ACK       Reconocimiento de datos recibidos

Para poder acceder a este apartado accedemos a la información del paquete
TPC(doble click sobre el paquete) y con ello podemos encontrar toda la información.

4. Realizar una conexión a un servidor F

Se realizo la conexión a un servidor FTP y se logro apreciar en la info que el
usuario y contraseñas fueron vulnerados

TP y capturar las credenciales con Wireshark.
Entramos a los paquetes que tienen nuestras credenciales para saber mas
información.
```
