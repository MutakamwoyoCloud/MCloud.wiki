# Zona cliente

Por si no ha quedado claro al dividir nuestro sistema cloud la **zona cliente** es la parte de nuestro sistema que tiene que ser instalada en una zona sin acceso a internet, ya sea por problemas geofraficos, ecomomicos o de no tener la tecnologia suficiente. La zona cliente funcionara a su vez a modo de **Intranet** proporcionando asi ademas del servicio primario de la aplicacion otro servicio cloud **privado** que actuara sobre esa intranet de modo que cualquiera pueda tener acceso a esos recursos.

Organizar el Stack de la aplicación utilizando frameworks como React o Node no es tarea facil, una de las formas que hemos utilizado para organizar el proyecto es usar la conocida librería create-react-app, con ella podemos organizar la estructura de react de una forma muy simple, además de que nos vienen los scripts preparados tanto como para desarrollar la aplicación, para testearla, pasarla a modo producción e incluso un servidor montado sobre el que organizar todo el front-end con Webpack.

![](http://i.imgur.com/15qu4FC.png)


Esto nos facilita mucho las cosas, sin embargo existe un **problema**.
* Nuestra aplicación además de la parte visual, requiere un gran modelo por detrás (backend) creado con node, pero nuestra aplicación ya tiene webpack por defecto y no habría forma de comunicar las dos partes.



Para resolver esto, finalmente se ha optado por una arquitectura en la que el usuario al interactuar con el frontend de la aplicación manda proxy requests al sistema backend funcionando en otro proceso del servidor.
Una vez solucionada esta parte requeriremos de otro ordenador con banda ancha que pueda recibir peticiones y procesarla entre otras cosas.

Algunos de los aspectos principales de MCloud son:

* **Maquina situada en el congo**
  * Ejecutara dos servicios concurrentemente usando Javascript como lenguaje principal
  * Para organizar los distintos tipos de peticiones y consultas se usará mongodb
* **Maquina con conexión banda ancha**
  * Estará a la escucha de peticiones
  * Ejecutará python para el procesado
* La **comunicación** se realizará enviando paquetes mediante **FTP**


### Esquema Basico

***


![](http://i.imgur.com/HLYUJVc.png)

***
