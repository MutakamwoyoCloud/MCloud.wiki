# Tecnologias base del servicio
## [NodeJs](https://nodejs.org/es/) 
###**Version 7.0**
Lo utilizaremos tanto para realizar la conexion y la transmision de datos entre las maquinas del Congo y Madrid a traves del satelite.
## [ReactJS](https://facebook.github.io/react/) 
###**Version 15.3.***
Lo utilizaremos como libreria para crear el frontend en las maquina del congo y en la maquina de Madrid

# Consideraciones
Todas las librerias que utilizemos, deberan ser instaladas y compiladas en el sistema, de tal forma que no necesiten conexion a internet para funcionar.

# Entorno de desarrollo de github
Para poder empezar a desarrollar para la herramienta, se ha creado un script de descarga e configuracion de un repositorio, de tal forma que el desarrollador realize un fork del repositorio y posteriormente realize los pasos detallados en el documento README.
### Script de arranque del repositorio
Este script pedirá al desarrollador que introduzca la url de su repositorio de git tras hacer el fork, posteriormente realizará la clonacion del mismo y la union al repositorio original a traves del comando `git remote`, para este proceso, se le preguntará al usuario como quiere que se llame el repositorio remoto.
El script creará a continuación las siguientes ramas:
   * **Development**: Esta será la rama final de desarrollo donde se unirán todas las tecnologías para poder ser probadas antes de pasarse a la rama **master**
   * **react**: Esta rama contendrá todo lo relativo al desarrollo del frontend, el cual se realizará en react.js
   * **node**: Esta rama contendrá todo lo relativo al desarrollo del backend, el cual se realizará en node.js
   * **inetside**: Esta rama contendrá el desarrollo realizado tanto para los servicios (wikipedia, youtube,...) como para el script de watchdog, todos ellos serán realizados en python.

# Entorno de pruebas
Para el entorno de pruebas utilizaremos **VirtualBox** en el cual crearemos 3 maquinas virtuales.
* Maquina del Congo:
   * Xubuntu 16.04 con 1024 MB de RAM.
* Maquina de Madrid:
   * Xubuntu 16.04 con 2048 MB de RAM.
* Maquina Router (Satélite):
   * Xubuntu 16.04 con 512 MB de RAM.
   * Se le aplicará una reducción del ancho de banda para simular la velocidad del satelite

# Pasos a realizar
## NodeJS
1. Crear un servidor de prueba donde podramos comprobar la conexion entre la maquina del congo y la maquina de madrid a traves del satelite.
2. Tratar de enviar paquetes de un tamaño mayor entre las dos maquina.
3. Descargar algun contenido desde la maquina de madrid a traves de `wget` , parsear el contenido y comprimir el mismo lo maximo posible.
4. Enviar el contenido parseado y comprimido a la maquina del Congo.
5. Prueba de recepcion del paquete en el Congo y posterior descompresion y almacenamiento.

## ReactJS
1. Realizar una primera interfaz visual de envio de peticiones.
2. Realizar una segunda interfaz visual de recepcion de datos y mostrado.
   * Incluir la libreria datatable para mostrar los datos recibidos.
3. Realizar la interfaz visual global que contendra todos los accesos a los modulos.
4. Realizar los modulos necesarios:
   * Wikipedia.
   * Vademecum.
   * Youtube.
   * Mensajeria.
