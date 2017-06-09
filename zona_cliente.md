
### Zona cliente

Por si no ha quedado claro, a la hora de dividir nuestro sistema cloud, la **zona cliente** es la parte de nuestro sistema que tiene que ser instalada en una zona sin acceso a internet, ya sea por problemas geográficos, económicos o de no disponer de la tecnología suficiente. La zona cliente funcionará a su vez a modo de **Intranet** proporcionando así, además del servicio primario de la aplicación, otro servicio cloud **privado** que actuará sobre esa intranet de modo que cualquiera pueda tener acceso a esos recursos.

Organizar el Stack de la aplicación cliente utilizando frameworks como _React_ o _Node_ no es tarea facil, una de las formas que hemos utilizado para organizar el proyecto es usar la conocida librería _create-react-app_, con ella podemos organizar la estructura de _React_ de una forma muy simple, además de que nos proporciona los scripts preparados, tanto como para desarrollar la aplicación, para testearla, pasarla a modo producción e incluso un servidor montado sobre el que organizar todo el _front-end_ con _Webpack_.

![](http://i.imgur.com/15qu4FC.png)


Esto nos facilita mucho las cosas, sin embargo existe un **problema**.
* Nuestra aplicación además de la parte visual de **React**, requiere un gran modelo por detrás (_back-end_) creado con **_Node_**, pero nuestra aplicación ya tiene _Webpack_ por defecto y no habría forma de comunicar las dos partes.


Para resolver esto, como podemos ver en la [figura 8] finalmente se ha optado por una arquitectura en la que el usuario al interactuar con el _front-end_ de la aplicación manda proxy requests al sistema _back-end_ funcionando en otro proceso del servidor.

![image6]
<p class="footer_image">Figura 8: Peticiones Cliente <-> Proveedor</p>

Una vez solucionada esta parte requeriremos de otro ordenador con banda ancha que pueda recibir peticiones y procesarla entre otras cosas.

Algunos de los aspectos principales del cliente de MCloud son:

  * Necesidad de una máquina situada en la zona cliente(Congo).
  * Ejecuta dos servicios concurrentemente usando _JavaScript_ como lenguaje principal.
  * Para organizar los distintos tipos de peticiones, consultas y almacenamiento de datos se este sistema usa **_Mongodb_**.
  * Es aconsejable que tenga al menos dos tarjetas de red si es un entorno grande.
  * Se crea un protocolo de comunicación MCloud alrededor de _ftp_.
  * En nuestros esquemas mostrados en la [figura 9] se usa el satélite como el medio de conexión de alto coste y bajo rendimiento.

![image7]
<p class="footer_image">Figura 9: Estructura cliente</p>



