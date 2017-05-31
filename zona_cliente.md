# Zona cliente

Por si no ha quedado claro al dividir nuestro sistema cloud la **zona cliente** es la parte de nuestro sistema que tiene que ser instalada en una zona sin acceso a internet, ya sea por problemas geográficos, económicos o de no tener la tecnología suficiente. La zona cliente funcionara a su vez a modo de **Intranet** proporcionando así ademas del servicio primario de la aplicación otro servicio cloud **privado** que actuara sobre esa intranet de modo que cualquiera pueda tener acceso a esos recursos.

Organizar el Stack de la aplicación cliente utilizando frameworks como React o Node no es tarea facil, una de las formas que hemos utilizado para organizar el proyecto es usar la conocida librería create-react-app, con ella podemos organizar la estructura de react de una forma muy simple, además de que nos vienen los scripts preparados tanto como para desarrollar la aplicación, para testearla, pasarla a modo producción e incluso un servidor montado sobre el que organizar todo el front-end con Webpack.

![](http://i.imgur.com/15qu4FC.png)


Esto nos facilita mucho las cosas, sin embargo existe un **problema**.
* Nuestra aplicación además de la parte visual de **React**, requiere un gran modelo por detrás (backend) creado con **Node**, pero nuestra aplicación ya tiene webpack por defecto y no habría forma de comunicar las dos partes.


Para resolver esto, como podemos ver en la __figura 3__ finalmente se ha optado por una arquitectura en la que el usuario al interactuar con el frontend de la aplicación manda proxy requests al sistema backend funcionando en otro proceso del servidor.

![esquema01](http://i.imgur.com/HLYUJVc.png)
<p class="footer_image">Figura 3</p>

Una vez solucionada esta parte requeriremos de otro ordenador con banda ancha que pueda recibir peticiones y procesarla entre otras cosas.

Algunos de los aspectos principales del cliente de MCloud son:

  * Necesidad de una maquina situada en la zona cliente(congo)
  * Ejecuta dos servicios concurrentemente usando JavaScript como lenguaje principal
  * Para organizar los distintos tipos de peticiones, consultas y almacenamiento de datos se este sistema usa **Mongodb**
  * Es aconsejable que tenga al menos dos tarjetas de red si es un entorno grande
  * Se crea un protocolo de comunicación MCloud alrededor de ftp
  * En nuestros esquemas mostrados en la __figura_ 4__ se usa el satélite como el medio de conexión de alto coste y bajo rendimiento

***
![esquema02](DocsMCloud/images/client_scheme.png)
<p class="footer_image">Figura 4</p>

***


