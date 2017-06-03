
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
       

<div style="page-break-after: always;"></div>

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
* Puedes clonar el repositorio tu mismo: $git clone https://github.com/MutakamwoyoCloud/MCloud.git


<div style="page-break-after: always;"></div>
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

Ejecutamos el siguiente comando:
```
$ sudo ./install.sh -t client
```

<img class="caso_de_uso_modelo" src="DocsMCloud/images/manual/install1.png"/>
<p class="footer_image">Figura 16 </p>
<div style="page-break-after: always;"></div>

Una vez tenemos toda las dependencias y la instalacion es hora de ponerlo en marcha, inciamos la aplicacion:
```
$ sudo mongod &
$ npm start
```
<img class="caso_de_uso_modelo" src="DocsMCloud/images/manual/start1.png"/>
<p class="footer_image">Figura x </p>

La aplicacion cliente se encuentra corriendo, a partir de este momento los usuarios se podran conectar ala aplicacion a traves de navegador indicando url:puerto.

<div style="page-break-after: always;"></div>

### Zona Proveedor 

##### Dependencias

Instalar o tener pre-instalados los siguientes paquetes:

##### [Python2.7](https://www.python.org/) y [pip](https://pypi.python.org/pypi/pip?) **Version 9.0+**
Lo utilizaremos tanto para realizar la conexion y la transmision de datos entre las maquinas del Congo y Madrid a traves del satelite.

##### Servidor FTP 

Para poner Mcloud en funcionamiento tenemos que tener activo en la zona proveedor un servidor ftp que se encarge de atender a las peticiones.

Da igual el software que uses en este apartado siempre y cuando consigas un servidor ftp atendiendo, nosotros en MCloud recomendamos el uso de proftpd, por su facilidad de configuracion:
```
$ sudo apt-get install proftpd
```
A continuacion mostramos una configuracion muy basica para el funcionamiento adecuado con MCloud:

<img class="caso_de_uso_modelo" src="DocsMCloud/images/manual/ftpconf.png"/>
<p class="footer_image">Figura x </p>
<div style="page-break-after: always;"></div>



#### Instalando la zona proveedor

Al igual que con la zona cliente, podemos instalar todo lo necesario para el proveedor con el mismo repositorio y el mismo script, esta vez utilizaremos otra opcion diferente y elegiremos el tipo proveedor:

```
sudo ./install.sh -t provider
```
<img class="caso_de_uso_modelo" src="DocsMCloud/images/manual/ftpconf.png"/>
<p class="footer_image">Figura x </p>

Una vez instalado ya podemos iniciar nuestro servicio para que atienda a las peticiones, nos metemos con el usuario propietario del servicio (por defecto mcloud) y ejecutamos el servidor:

```
$ su mcoud
$ cd ~/MCloud/inet_side/mcloud_iside/
$ python iside.py
```
<img class="caso_de_uso_modelo" src="DocsMCloud/images/manual/start2.png"/>
<p class="footer_image">Figura x </p>
<div style="page-break-after: always;"></div>

### Configuracion

Mcloud es configurable, todo el proceso que hemos explicado esta hecho siguiend la configuracion por defecto creada para el modo desarrollo. Si quieres realizar otro tipo de instalacion es conveniente que edites Mcloud/config.js:

```
{
	"provider" : {
		"url" : "localhost",
		"port" : 21,
		"user" : "mcloud",
		"password" : "mcloud",
		"pull" : "MCloud/inet_side/out/",
		"push" : "MCloud/inet_side/received/"
	},

	"clk" : {
		"on" : {
			"hour" : 20,
			"minute" : 0
		},
		"off" : {
			"hour" : 4,
			"minute" : 0
		}
	},

	"packet_limit" : 2,
	"pullFolder" : "./src/core/pull/",
	"pushFolder" : "./src/core/push/"
}
```
<div style="page-break-after: always;"></div>
