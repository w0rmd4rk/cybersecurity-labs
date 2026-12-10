# Proyecto final: sistema de monitoreo con Nagios

**Materia:** Administración y Seguridad de Redes (ITM) | 28 may 2025 | En equipo de 2

> Texto extraído del PDF original y saneado: sin IPs reales, contraseñas ni nombres de terceros. Las capturas de pantalla no se incluyen porque muestran direcciones de la red.

```text
Introducción

Día a día se realizan miles de procesos en un dispositivo electrónico, actividades,
laborales, escolares, de distinta índole. El no repudio es un concepto que hemos
aprendido en Administración y Seguridad de Redes, que se refiere a que una persona
no puede deslindarse de una acción cometida cuando existen registros que
comprueban dicha acción. Es difícil que una persona diga la verdad siempre, y nos
podemos equivocar al creer o no, por ello debemos actuar con la filosofía Zero Trust.
Para facilitar nuestra labor, es preciso usar sistemas de monitoreo para analizar,
verificar, comprobar y dar seguimiento a todo lo que ocurra en los dispositivos. En el
proyecto final enfocado en Nagios, realizaremos la instalación, configuración, creación
de comandos y plugins, simulaciones y una documentación de todo el proceso

Nagios

Nagios es un sistema de monitoreo que permite a las organizaciones identificar y
resolver problemas de infraestructura de TI antes de que afecten los procesos
comerciales. Está diseñado para crecer y adaptarse según las necesidades de
cualquier organización, brindando la confianza de que sus operaciones no se verán
afectadas por fallas imprevistas. Es una herramienta muy útil que ofrece información
inmediata sobre los sistemas más importantes del área de TI. Con Nagios, una
organización puede:

   •   Planear con anticipación las actualizaciones de infraestructura antes de que los
       equipos se vuelvan obsoletos.

   •   Atender los problemas desde el primer aviso de fallo.

   •   Aplicar soluciones automáticas cuando se detecta una falla.

   •   Coordinar mejor al equipo técnico ante cualquier situación.

   •   Cumplir con los acuerdos de nivel de servicio (SLA).

   •   Minimizar el impacto que puedan tener las interrupciones de TI en los resultados
       del negocio.

   •   Supervisar de forma centralizada toda la infraestructura y los procesos
       empresariales.

¿Cómo funciona Nagios?

Escucha: El equipo de TI configura Nagios para que esté al pendiente de los
componentes más importantes de la infraestructura tecnológica, como el rendimiento
del sistema, redes, servicios, aplicaciones y servidores.

Alerta: Cuando algo importante falla o se recupera, Nagios lanza una alerta para que
los administradores se enteren. Estas notificaciones pueden llegar por correo
electrónico, mensaje SMS o mediante un script hecho a la medida.

Respuesta: El personal puede confirmar que recibió la alerta y empezar a resolver el
problema en ese momento. Si nadie atiende la alerta, Nagios puede escalarla y avisar
a otro grupo de responsables.

Informes: Nagios guarda registros con todo lo que ha pasado: fallas, avisos,
notificaciones y cómo se atendieron. También genera reportes de disponibilidad para
comprobar que se están cumpliendo los acuerdos de servicio (SLA).

Mantenimiento: Se pueden programar ventanas de mantenimiento para que durante
esas horas no se generen alertas, evitando interrupciones innecesarias.

Planificación: Los gráficos y reportes de tendencias ayudan a anticiparse a futuros
problemas, permitiendo que se hagan mejoras o reemplazos en la infraestructura antes
de                       que                         algo                      falle.

Instalación de Nagios y Configuraciones Necesarias

   1. sudo apt update && sudo apt upgrade
Actualiza la lista de paquetes (update) y luego actualiza todos los paquetes instalados
(upgrade) a sus últimas versiones disponibles.

    2. sudo apt install autoconf bc gawk dc build-essential unzip apache2 php
       libapache2-mod-php libgd-dev libmcrypt-dev make libssl-dev snmp libnet-snmp-
       perl gettext monitoring-plugins nagios-nrpe-plugin git
Instala todas las dependencias necesarias para compilar e instalar Nagios (Apache,
PHP, librerías, plugins y utilidades).

  3. wget
     https://github.com/NagiosEnterprises/nagioscore/releases/download/nagios-
     4.5.4/nagios-4.5.4.tar.gz
Descarga el archivo comprimido del código fuente de Nagios Core versión 4.5.4.

  4. tar xzvf nagios-4.5.4.tar.gz
Descomprime el archivo .tar.gz descargado. Una vez que se ha descomprimido se
muestran las opciones generales y ubicaciones más relevantes.

   5. cd nagios-4.5.4/
Entra al directorio del código fuente de Nagios.

   6. ./configure --with-httpd-conf=/etc/apache2/sites-available
Prepara el sistema para compilar Nagios e indica dónde colocar el archivo de
configuración para Apache.

  7. make all
Compila todo el código fuente de Nagios.

   8. sudo make install-groups-users
Crea los usuarios y grupos necesarios para Nagios (nagios y www-data).

   9. sudo usermod -a -G nagios www-data
Agrega el usuario de Apache (www-data) al grupo nagios, para que tenga permisos
de lectura y ejecución.

    10. sudo make install
Instala los binarios principales de Nagios.

    11. sudo make install-daemoninit
Instala el servicio para iniciar Nagios como demonio (servicio de sistema).

   12. sudo make install-commandmode
Establece los permisos correctos para que Nagios ejecute comandos externos.

    13. sudo make install-config
Instala los archivos de configuración por defecto de Nagios.

    14. sudo make install-webconf
Instala el archivo de configuración de Nagios para Apache (nagios.conf).

    15. sudo make install-exfoliation
Instala la interfaz web “Exfoliation”, una plantilla visual para Nagios.

  16. sudo a2enmod rewrite cgi
Habilita los módulos rewrite y cgi de Apache, necesarios para que funcione la interfaz
web de Nagios.

  17. sudo a2ensite nagios.conf
Habilita el sitio de Apache para Nagios.

  18. systemctl reload apache2
Recarga la configuración de Apache sin reiniciar completamente el servicio.
Aquí se muestra que Apache funciona correctamente

   19. ip a
Muestra las interfaces de red y sus direcciones IP. Te sirve para saber qué IP usar
para acceder a Nagios.

  20. sudo a2dissite 000-default.conf
Desactiva el sitio web por defecto de Apache para evitar conflictos con el de Nagios.

   21. sudo systemctl restart apache2
Reinicia Apache para aplicar todos los cambios.

   22. sudo systemctl status apache2
Verifica que Apache esté funcionando correctamente.

  23. sudo systemctl enable apache2
Configura Apache para que inicie automáticamente al arrancar el sistema.

    24. sudo htpasswd -c /usr/local/nagios/etc/htpasswd.users nagiosadmin
Crea un archivo de autenticación HTTP y el usuario nagiosadmin para acceder a la
interfaz web.

   25. sudo ufw allow apache
Permite el tráfico HTTP (puerto 80) en el firewall UFW para Apache.

   26. sudo ufw allow ssh
Asegura que SSH quede habilitado en el firewall.

   27. sudo ufw enable
Activa el firewall UFW.

   28. sudo ufw status
Verifica el estado del firewall y las reglas activas.

   29. sudo mkdir -p /usr/local/nagios/etc/servers
Crea un directorio donde colocar configuraciones de hosts y servicios organizadas por
archivo.

  30. sudo chown nagios:nagios /usr/local/nagios/etc/servers
Cambia la propiedad del directorio al usuario y grupo nagios.

   31. cd /usr/local/nagios/etc
Entra al directorio de configuración de Nagios.

  32. ls -la
Muestra los archivos y permisos dentro del directorio actual.

   33. sudo nano nagios.cfg
Edita el archivo principal de configuración de Nagios.

   34. sudo nano resource.cfg
Edita variables como rutas a los plugins (ejemplo: $USER1$).

   35. sudo nano objects/contacts.cfg
Edita los contactos (usuarios) que recibirán las alertas de Nagios.

   36. sudo nano objects/commands.cfg
Edita los comandos usados por los servicios para ejecutar chequeos.

  37. sudo systemctl enable nagios
Habilita Nagios para que se inicie automáticamente con el sistema.

    38. sudo systemctl start nagios
Inicia el servicio de Nagios.

   39. sudo systemctl status nagios
Verifica si Nagios está corriendo correctamente.

   40. sudo systemctl restart apache2
Reinicia Apache, normalmente después de un cambio de configuración.

  41. sudo systemctl status apache2
Revisa el estado actual del servicio Apache.

42. Para verificar que funciona correctamente se ingresa la IP en el navegador, pide
    crear           un         usuario         y           una           contraseña.

43. Así se muestra la interfaz principal del programa

44. Se   verifica   el   estatus   del   localhost   que   funcione   correctamente

   45. Se puede visualiza el estado de los servicios

Instalación de Plugins

Esta fue la parte más difícil de toda la instalación del programa, se instalaron plugins
adicionales al plugin de monitoreo por ping y por carga del sistema.

Cliente (monitoreado)

   •   Dirección IP: [IP]
   •   Servicio NRPE: nagios-nrpe-server
   •   Ruta de plugins: /usr/lib/nagios/plugins/

Plugins implementados
Se han creado y verificado los siguientes plugins personalizados:

   •   check_disk Verifica espacio en /      DISK OK - ...
   •   check_load Carga promedio (load average) LOAD OK - ...
   •   check_memory      Muestra memoria libre     OK - Memoria libre: ...
   •   check_uptime      Tiempo encendido del sistema OK - Tiempo activo ...
   •   check_ping_client Hace ping a 8.8.8.8 desde el cliente    OK - Cliente tiene
       acceso
   •   check_ssh_logins Cuenta intentos fallidos en /var/log/auth.log OK - Intentos
       fallidos: 0

Permisos requeridos
   • sudo chmod +x /usr/lib/nagios/plugins/check_*
   • sudo chown root:nagios /usr/lib/nagios/plugins/check_*

 Archivos modificados
1. /etc/nagios/nrpe.cfg (en el cliente)

2. /usr/local/nagios/etc/objects/commands.cfg (en el servidor)
Cada plugin se define así:

3. /usr/local/nagios/etc/servers/cliente1.cfg (en el servidor)
Estructura por plugin:

Validaciones realizadas
Todos los plugins fueron probados manualmente vía NRPE:
/usr/lib/nagios/plugins/check_nrpe -H [IP] -c check_memory

   •   El acceso desde la web muestra todos los servicios en estado OK.

   •   Se corrigió el error Unable to read output agregando salida explícita a los scripts.

   •   Se corrigió el error Permission denied limitando el chequeo a / en check_disk.

Servicios reiniciados
Cada cambio fue aplicado con:

sudo systemctl restart nagios-nrpe-server # Cliente
sudo systemctl restart nagios          # Servidor

Resultado final
✅ Todos los servicios fueron reconocidos por Nagios:
OK para uso de CPU, disco, RAM, ping, intentos fallidos SSH, uptime.
Visualización web confirmada como exitosa.

Simulación de fallas
Cuando un plugin no funciona correctamente o está corrompido, Nagios lo detecta, y
muestra su estado.

Host monitoreado: cliente1 (IP: [IP])
Todos los servicios monitoreados vía NRPE entraron en estado CRITICAL.

Mensaje común en todos: CHECK_NRPE: Error - Could not connect to [IP]:
Connection reset by peer

Esto simula una caída total del NRPE o un bloqueo de conexión entre Nagios y el
cliente.

Posibles causas: Se detuvo el servicio NRPE en el cliente:

sudo systemctl stop nagios-nrpe-server

El firewall en el cliente bloqueó el puerto 5666:
sudo ufw deny 5666

   •   Se cortó la red (por desconexión, VLAN, NAT, etc.)
   •   El binario check_nrpe fue eliminado o movido.
   •   El cliente cambió su IP o fue mal resuelto en /etc/hosts.

Resultado en la interfaz web

Cada servicio (CPU, RAM, disco, uptime, ping, intentos SSH) aparece como:
Esto confirma que:

   •   Nagios detectó que no puede ejecutar los comandos vía NRPE.
   •   Los servicios monitoreados son marcados como fallidos.
   •   Se generó una alerta automática por cada uno.

¿Cómo arreglarlo?
En el cliente, simplemente ejecuta:
sudo systemctl start nagios-nrpe-server
Luego, en el servidor Nagios:
sudo systemctl restart nagios
En menos de 1 minuto, los servicios cambiarán de CRITICAL a OK.

Esta simulación es muy útil para validar que:

   •   El monitoreo por NRPE está correctamente configurado.
   •   Las caídas de NRPE o del cliente son detectadas en tiempo real.
   •   Se genera una alerta visual y de estado crítica.

Nagios frente a otras herramientas

Nagios
Fortalezas:
   • Software maduro y ampliamente conocido.
   • Gran ecosistema de plugins.
   • Configuración básica sencilla.

Debilidades:
  • Configuración avanzada compleja y manual.
  • Interfaz web anticuada y poco usable.
  • Difícil de mantener en grandes entornos.
  • Funciones de visualización y reporte limitadas.
  • Soporte SNMP básico.

Zabbix
Fortalezas:
   • Totalmente libre y de código abierto.
   • Interfaz moderna y amigable.
   • Funciones integradas (mapas, gráficos, alertas, autodetección).
   • Comunidad activa y buena documentación.

Debilidades:
  • El rendimiento disminuye con más de ~1000 nodos.
  • Configuración de plantillas e informes puede ser compleja.
  • Soporte limitado para traps SNMP.

Pandora FMS
Fortalezas:
   • Diseñada para entornos a gran escala.
   • Monitoriza decenas de miles de nodos incluso en su edición gratuita.
   • Funciones empresariales avanzadas.
   • Interfaz web centralizada e intuitiva.
   • Soporte para muchos tipos de agentes.

Debilidades:
  • Puede tener complejidad interna elevada.
  • La versión Enterprise es de pago.
  • Comunidad menor (especialmente en español).
  • Mayor consumo de recursos por su rica funcionalidad.

Prometheus
Fortalezas:
   • Arquitectura moderna, ideal para cloud y Kubernetes.
   • Excelente para métricas en tiempo real (series temporales).
   • Proyecto open source con amplio soporte (CNCF).

Debilidades:
  • Requiere múltiples componentes externos (Alertmanager, Grafana).
  • No tiene GUI completa propia.
  • No cuenta con alta disponibilidad nativa.
  • Fuerte enfoque en configuración manual vía CLI.

PRTG Network Monitor
Fortalezas:
   • Instalación y configuración automática.
   • Interfaz gráfica atractiva con dashboards integrados.
   • Gran variedad de sensores preconfigurados.
   • Soporte profesional de Paessler.
   • Escalable según licencias.

Debilidades:
  • Solo disponible en Windows.
  • Versión gratuita limitada a 100 sensores.
  • Licenciamiento por sensor puede resultar costoso.
  • No es open-source ni multiplataforma.

Icinga
Fortalezas:
    • Compatible con plugins y configuración de Nagios.
    • Interfaz moderna (Icinga Web2).
    • Arquitectura modular con soporte para alta disponibilidad.

Debilidades:
  • Requiere conocimientos previos de Nagios.
  • Curva de aprendizaje similar a Nagios sin GUI.
  • Algunas funciones requieren módulos adicionales.

Cacti
Fortalezas:
   • Muy fácil de instalar.
   • Ideal para gráficos detallados de tráfico y rendimiento.
   • Usa RRDTool de forma efectiva.

Debilidades:
  • Solo crea gráficos (sin gestión de alertas ni eventos).
  • No detecta estados “up/down”.
  • Mala escalabilidad.
  • Interfaz muy básica y desactualizada.

Conclusión
La implementación completa de Nagios Core junto con NRPE y plugins personalizados
representa uno de los aprendizajes más valiosos y prácticos en la formación de un
estudiante de Tecnologías de la Información. A través de este proceso, se empiezan a
formar las bases del dominio técnico de herramientas de monitoreo, como habilidades
en administración de sistemas, scripting, seguridad, y diagnóstico de fallos en tiempo
real.

Resumen de lo aprendido
  • Se instaló y configuró Nagios Core 4.5.4 en un servidor Linux.
  • Se integró NRPE en el cliente remoto ([IP]), permitiendo la ejecución
     de comandos desde el servidor Nagios.
  • Se desarrollaron y validaron plugins personalizados para monitorear:
  • Se configuraron correctamente los archivos:

   ✓ /usr/local/nagios/etc/objects/commands.cfg

   ✓ /etc/nagios/nrpe.cfg

   ✓ /usr/local/nagios/etc/servers/cliente1.cfg

   •   Se simularon y detectaron fallas de red, carga, espacio y NRPE, probando la
       capacidad de alerta de Nagios.

   1. Gracias por la materia profe, de verdad valoramos todo su trabajo y esfuerzo
      para lograr un correcto aprendizaje, sufrimos en cada comando, configuración,
      error, cuando tronaba la máquina virtual, pero todo vale la pena para ser buenos
      ingenieros en Tecnologías de la Información y Comunicaciones.

   2. Agradecemos sinceramente al profesor por sus excelentes clases y por
      compartirnos todas las herramientas y material adecuados para nuestra
      formación, lo cual ha sido de gran ayuda para ampliar nuestro conocimiento y
      habilidades en el área de administración y seguridad de redes.

Referencias

Nagios. (2025, 21 mayo). Nagios | Open Source Monitoring and Network Management.
Nagios Open Source. https://www.nagios.org/

Manuel Cabrera Caballero. (2024, 16 agosto). Guía de instalación de Nagios Core en Ubuntu
Server 24.04 - Paso a paso en Español [Vídeo]. YouTube.
https://www.youtube.com/watch?v=2krm5Ef7vyQ

Team, P. F. (2025b, mayo 27). Las 16 mejores herramientas de monitoreo de Redes.
Pandora FMS - The Monitoring Blog. https://pandorafms.com/blog/es/herramientas-de-
monitoreo-de-redes/

Team, P. F. (2023, 17 mayo). Alternativa a Nagios: ¿Cansado de ellos? A examen vs
Pandora       FMS.      Pandora       FMS        -   The      Monitoring    Blog.
https://pandorafms.com/blog/es/alternativa-a-nagios/

Chirinos, J., & Chirinos, J. (2020, January 23). 10 alternativas a nagios. Unisalia.
https://unisalia.com/10-alternativas-a-nagios/

Alternativas a Nagios - Aplicaciones y páginas web parecidas. (s. f.). Alternativas.
https://www.alternativas.io/nagios
Frequently        asked        questions     |    Prometheus.          (s.       f.).
https://prometheus.io/docs/introduction/faq/

License. (s. f.). https://www.zabbix.com/la/license
PRTG Network Monitor – monitoreo de redes fácil. (2018, 23 julio). Paessler - The
Monitoring Experts. https://www.paessler.com/es/prtg/prtg-network-monitor

Team, P. F. (2024, 19 marzo). Prometheus monitoring: una nueva generación de código
abierto.       Pandora         FMS       -        The        Monitoring       Blog.
https://pandorafms.com/blog/es/prometheus-monitoring/
```
