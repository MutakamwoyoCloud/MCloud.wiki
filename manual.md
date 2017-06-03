
 ## Manual de usuario

 ### Requerimientos

Zona proveedor:

 * Minimo
    * Maquina con Linux como sistema operativo
       * Servicio FTP 
       * Python 2.7.8
       * Pip
    * Conexion a internet estable
    * Direccion ip publica estatica

 * Recomendado
    * Ubuntu 16.04 Virtualizado
    * Conexion Fibra optica
      * Velocidad simetrica de mas de 10 mb/s

Zona Cliente:
  * Minimo
    * Maquina con Windows o Linux
       * Acceso a la red de alto coste
       * Acceso a la red bajo coste
       * Espacio de disco (el que desee segun necesidades)
       * Node y npm instalados

  * Recomendado
    * Ubuntu 14.04
       * 2 o mas tarjetas de red
       * Disco duro por cada modulo
       * Ancho de banda de la LAN alto (almacenamiento de archivos)
       


 ### Zona cliente

 #### Dependencias
 
Instalar o tener pre-instalados los siguientes paquetes:


##### [Npm](https://www.npmjs.com/) y [NodeJs](https://nodejs.org/es/) **Version 7.0+**
Lo utilizaremos tanto para realizar la conexion y la transmision de datos entre las maquinas del Congo y Madrid a traves del satelite.

##### [Mongodb](https://www.mongodb.com/) **Version 3.0+**

```
$ sudo apt-get install npm
$ sudo apt-get install node
$ sudo apt-get install mongodb
```



 **_Consideraciones:_**
_Todas las librerias que utilizemos, deberan ser instaladas y compiladas en el sistema, de tal forma que no necesiten conexion a internet para funcionar.


Una vez tenemos las dependencias resueltas procedemos a descargar o clonar el repositorio:

* Para la descarga directa haz click [aqui](https://github.com/MutakamwoyoCloud/MCloud/archive/development.zip)
* Puedes clonar el repositorio tu mismo: $ git clone https://github.com/MutakamwoyoCloud/MCloud.git


#### Instalando la zona cliente

Dentro del repositorio viene un instalador que nos sirve para ambas zonas, esta en la raiz del repositorio y su nombre es install.sh.

A continuacion explicaremos su uso:

```
Uso: ${0##*/} [-hvd] [-t TYPE]
Instala Mcloud de diferentes maneras


    -h          muestra la ayuda
    -t TYPE     elige que parte de MCloud vas a instalar
    -v          modo verbose
    -d          modo desarrollador

    TIPO -t OPCIONES:
    
    client:     instala zona cliente
    provider:   instala zona proveedor
    

```

![image7]

 ### Entorno de desarrollo de github.
Como ya se ha comentado anteriormente el código del proyecto se encuenta alojado en el repositorio [https://github.com/MutakamwoyoCloud/MCloud](https://github.com/MutakamwoyoCloud/MCloud) de github, para poder empezar a contribuir en el desarrollo de la herramienta deben seguirse los pasos que se describen el la siguiente sección.

 ### Instalación
**Paso 1. Clonar el repositorio.**

```
    $ git clone https://github.com/MutakamwoyoCloud/MCloud.git
    $ cd Mcloud
    $ sudo chmod +x install.sh    
```
**Paso 2. Zona cliente (con conexión a internet).**

2.1 Instala los paquetes utilizando la opción provider.

2.2 Asegurate de tener un servidor ftp instalado y corriendo (por ejemplo _proftpd_).

2.3. Ejecuta el demonio watchdog.

```
    $ sudo ./install.sh provider
    $ (sudo service proftpd start)
    $ su mcloud 
    $ (cd ~/MCloud/inet_side/mcloud_iside && python iside.py)
```
**Paso 3. Zona cliente.**

3.1. Instala los paquetes utilizando la opción cliente.

3.2  Asegurate de tener mongodb server instalado (con su correspondiente ruta de almacenamiento) y corriendo.

3.3. Arranca el servidor.

```
    $ sudo ./install.sh client
    $ sudo nohup mongod &
    & npm start
``` 
### Configurando el entorno de trabajo.

Haz un _fork_ del proyecto desde el repositorio de github.


**_Opcional_** : _puedes bajar te el siguiente script (https://drive.google.com/file/d/0B3U8mjzmUP4dZzhmNjZrOUNVX3M/view?usp=sharing) si eres usuario de Linux y quieres que se configure todo automaticamente._

##### _Script de arranque del repositorio._
Este script pedirá al desarrollador que introduzca la url de su repositorio de git tras hacer el fork, posteriormente realizará la clonación del mismo y la unión al repositorio original a traves del comando `git remote`, para este proceso, se le preguntará al usuario como quiere que se llame el repositorio remoto.

El script creará a continuación las siguientes ramas:
   * **development**: Esta será la rama final de desarrollo donde se unirán todas las tecnologías para poder ser probadas antes de pasarse a la rama **master**
   * **react**: Esta rama contendrá todo lo relativo al desarrollo del frontend, el cual se realizará en react.js
   * **node**: Esta rama contendrá todo lo relativo al desarrollo del backend, el cual se realizará en node.js
   * **inetside**: Esta rama contendrá el desarrollo realizado tanto para los servicios (wikipedia, youtube,...) como para el script de watchdog, todos ellos serán realizados en python.

 **Para hacerlo de forma manual** debes seguir describimos a continuación los pasos que realiza el script:

```
git clone ${repositorio} 
git remote add ${nombre_remoto} https://github.com/MutakamwoyoCloud/MCloud.git 
git fetch --all
git branch development ${nombre_remoto}/development
git branch react ${nombre_remoto}/react 
git branch node ${nombre_remoto}/node 
git branch inetside ${nombre_remoto}/inetside 

```
 ##### **_Aclaración con variables del ejemplo:_**

     **repositorio:** tu _fork_ https://github.com/[Nombre de tu usuario]/MCloud.git

     **nombre_remoto:** nombre que quieras utilizar para identificar al remoto. _(por ejemplo: upstream)_

