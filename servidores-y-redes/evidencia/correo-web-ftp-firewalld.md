# Proyecto final U2: correo (iRedMail), web (Caddy), FTP (vsftpd) y firewalld

**Materia:** Administración y Seguridad de Redes (ITM) | 3 abr 2025 | Individual

> Texto extraído del PDF original y saneado: sin IPs reales, contraseñas ni nombres de terceros. Las capturas de pantalla no se incluyen porque muestran direcciones de la red.

```text
1.Servidor de correos en Ubuntu
En esta actividad se utilizara el servidor “iRedMail”
Paso 1.Descargar el servidor y descomprimirlo
wget https://github.com/iredmail/iRedMail/archive/refs/tags/1.7.2.tar.gz
tar -xzvf 1.7.2.tar.gz
Esto dara este archivo.
iRedMail-1.7.2
Paso2.Acceder a la carpeta
cd iRedMail-1.7.2
Paso 3.Dar los privilegios necesarios a la carpeta
chmod 777 -R iRedMail-1.7.2
Esto cambiara de color los archivos y tendrán otros privilegios
Paso 4.Ejecutar el servidor
Bash iRedMail.sh
En este paso,deberás configurar el nombre de dominio(fue mi caso)
Se utiliza el comando
Sudo nano /etc/host
Esto abrirá un archivo en el cual añadimos lo siguiente:

La primer línea es el localhost por defecto de mi computadora
La segunda línea configuramos nuestro dominio
Guardamos y continuamos
Volvemos a ejecutar
Bash iRedMail.sh
Paso 5: Proceso de configuración
Después de que el proceso de instalación termine, se mostraran las siguientes pantallas de
configuración.
Seleccionamos “yes”

El directorio donde estará ubicado

Seleccionamos servidor web preferido

Seleecionamos la base de datos que usaremos

Asignar una contraseña a nuestra base de datos

Escogemos nuestro dominio(siguiendo la practica)

Contraseña para el correo postmaster

Componentes opcionales.

Después de esta configuración, saldrá lo siguiente, solo presionamos “y” y esperamos a que
se instale, después de que se instale, nos pedirá que reiniciemos la maquina virtual.

Paso 6: Buscamos nuestra dirección ip
Ip a
Seleccionamos la ip del adaptador puente

Paso 7:Accedemos al panel de configuración del servidor de correo en el navegador e
ingresamos con la ip de nuestro equipo
[IP]/iredadmin
Credenciales:
Username:postmaster@midominio.com(midominio.com es el dominio configurado)
Password: Password configurada en la instalación

Después de ingresar,nos aparecerá el siguiente dashboard

Paso 8:Añadir usuarios
Ir a la pestaña dominios y cuentas para ver nuestros dominios

Después,agregaremos los usuarios, presionamos en user para agregar un usuario.

Despues pedirá los siguientes datos para agregar un usuario(hacemos lo mismo para cada
usuario)

Ahora veremos que se agregaron correctamente los usuarios en la pestaña dominio y cuentas

Paso 9: Inicio de sesión

 ingresamos con la ip de nuestro equipo y la siguiente ruta
[IP]/mail
Ingresamos las credenciales que agregamos para cada usuario

Paso 10. Redactar un correo y enviarlo

Revisamos la bandeja de entrada de el otro correo y corroboramos que llego el correo

2.Se levantará un sitio web con Caddy,en el cual bloquearemos y permitiremos el acceso de
usuarios con sus ip.
Paso 1: instalación de Caddy
sudo apt install -y caddy
Paso 2: Editar el archivo de configuración de Caddy
sudo nano /etc/caddy/Caddyfile
Se añade la dirección ip de nuestra maquina virtual, la cual se está usando como servidor para
poder mostrar el sitio, seguida del puerto en el cual se mostrará.
Añadimos la ruta de la carpeta del sitio a mostrar

Paso 3:Creación de la carpeta del sitio web y su archivo index.html
Crear la carpeta:
sudo mkdir -p /var/www/misitio
Dentro de la carpeta que se creó, debemos crear el siguiente archivo:
nano index.html
líneas a poner en el index.html
<h1>Mi pagina <h1/>
Paso 4. Reiniciar Caddy para aplicar los cambios
sudo systemctl restart caddy
sudo systemctl enable caddy
Paso 5. Revisar el estado del servicio

sudo systemctl status Caddy
Paso 6. Revisar la visualización de nuestra web

En este punto, témenos nuestro servicio de Caddy funcionando, ahora haremos uso del firewall
“firewald”,con el cual daremos acceso a una dirección ip y denegaremos una dirección ip.
Paso 7. Instalacion de firewalld
sudo apt update
sudo apt install -y firewalld
Paso 8. Habilita y arranca el servicio:
sudo systemctl enable --now firewalld
Paso 9.Permitir acceso al puerto 81 solo a una IP específica (Mi celular)
sudo firewall-cmd --permanent --zone=public --add-rich-rule='rule family="ipv4" source
address="[IP]" port protocol="tcp" port="81" accept'

Paso 10.Bloquear acceso a una IP específica (Mi laptop)
sudo firewall-cmd --permanent --zone=public --add-rich-rule='rule family="ipv4" source
address="[IP]" port protocol="tcp" port="81" drop'

Paso 11. Aplicar cambios
sudo firewall-cmd –reload
Paso 12.Lista de reglas activas
sudo firewall-cmd --list-rich-rules

Levantar servidor FTP
Paso 1:Instalar el servidor FTP
sudo apt update
sudo apt install -y vsftpd
Paso 2: verificar el estado
sudo systemctl status vsftpd

Paso 3:Editar el archivo de configuración del vsftpd
sudo nano /etc/vsftpd.conf
revisar que la línea “write_enable=YES” este descomentada
Paso 4:Reiciar el servidor vsftpd para aplicar cambios.
sudo systemctl restart vsftpd
Paso 5. Configurar firewalld para FTP
Permitir el acceso a la ip : [IP]

sudo firewall-cmd --permanent --zone=public --add-rich-rule='rule family="ipv4" source
address="[IP]" port protocol="tcp" port="21" accept'
Denegar el acceso a la ip: [IP]
sudo firewall-cmd --permanent --zone=public --add-rich-rule='rule family="ipv4" source
address="[IP]" drop'
Paso 6: Aplicar cambios.
sudo firewall-cmd –reload
Paso 6. Lista de reglas activas
sudo firewall-cmd --list-rich-rules
```
