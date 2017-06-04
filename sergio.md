### Sergio Semedi Barranco

#### Investigacion

La primera parte de un sistema software como puede ser MCloud tiene una carga muy pesada de investigacion.
En este dificil comienzo, Sergio y los demas integrantes del grupo tuvieron que hacer un trabajo conjunto a base de reuniones para decidir la primera parte de diseño inicial y ver como se iba a empezar la investiacion.

Sergio despues de tener claro el diseño de alto nivel se decico sobre todo a la parte de el cliente, su tarea fue la de investigar a grandes rasgos todo lo relacionado con la tecnologia backend de la zona cliente, que en este caso fue Node.

En esta parte sobre todo se dedico a el descubrimiento de nuevas librerias escritas en Javascript y Nodejs que nos sirvieran para integrarlas en MCloud, este tipo de tecnologias son: librerias ftp, librerias de almacenamiento (mongo), librerias de generacion de identificadores...

Una de las partes mas importantes ademas fue la dedicacion de tiempo a pensar como hacer que interactuen las partes de MCloud juntas, un ejemplo puede ser la forma en la que el frontend se comunica con el backend a traves de un proceso corriendo en otro puerto, Sergio tambien se encargo de hacer la especificacion inicial de el protocolo de comunicaciones de MCloud que se tradujo en un modelo muy basico de push y pullademas de pensar junto a los demas compañeros de equivo la arquitectura inicial del directorio.

#### Desarrollo

Una realizado el trabajo de investigacion, Sergio se siguio dedicando en su mayor parte a la Zona cliente y mas especificamente el core.
Sergio se encargo de la parte de diseño del core ademas de su implementacion mas basica, construyo entre otras cosas el modelo basico del core: un servidor web que responda peticiones, un planificador que encolaba peticiones basicas de solo un tipo, un envoltorio sobre ftp para conseguir que funcionara el protocolo de comunicaciones, el modulo de almacenamiento y su especificacion inicial, que nos permitiria guardar datos de forma permanente en la aplicacion.

En la implementacion de todas estas clases hubo un arduo trabajo de ingenieria del software y arquitectura sobre el core, Sergio consiguio poner todo lo que habia implementado en funcionamiento.

En la parte de proveedor Sergio colaboro con sus compañeros en los primeros bloques de codigo que se basaban solo en la primera ejecucion de Watchdog y Python sobre el sistema de ficheros del sistema operativo, el objetivo era comprobar el funcionamiento de la comunicacion del core con la otra parte del sistema.

<div style="page-break-after: always;"></div>
Para lograr esta parte del desarrollo, Sergio fue el encargado de la parte de Sistemas, a parte de la ya investigada parte FTP tuvo que hacer las pruebas pertinentes para lograr la configuracion adecuada del ya nombrado servidor FTP y que todo funcionase correctamente en MCloud.

Despues de todo esto Sergio se dedico a colaborar con el resto de sus compañeros en las demas partes del proyecto, colaborando por ejemplo en la intregacion del frontend final-core junto con su sistema de rutas y la resolucion de bugs de forma general en todo el proyecto.

Por ultimo Sergio fue el encargado de desarrollar el script de instalacion del proyecto completo.

Resumen:

* Encargado principal del core en la parte cliente
* Desarrollo de utilidades para MCloud
* Mantenedor de repositorio
* Resolucion de bugs
* Script de instalacion


#### Documentacion

En esta parte, Sergio junto con el mantenimiento del repositorio se dedico a la construccion de la wiki y su diseño inicial.
En el inicio de MCloud hubo que decidir la forma de trabajo y el sistema, Sergio se dedico en esta parte a ser co-mantenedor del repositorio de Github junto con Juan, establecer la arquitectura de ramas y metodologia de trabajo ademas de la redaccion de unos tutoriales destinados a todo aquel que quiera colaborar con el proyecto, en ellos se habla de git y de como se trabaja en MCloud.
Participo junto con el resto de sus compañeros en construir los documentos iniciales del nacimiento del proyecto (Concurso Mutua, Concurso Software libre...).


Sergio al igual que en desarrollo fue el encargado principal de encargarse de la documentacion y explicacion de de la arquitectura del core, redacto un documento por cada clase que mostrara el uso de los componentes en cuestion.

En la ultima fase del proyecto se dedico a construir esquemas que describieran la arquitectura de la aplicacion con su correspondiente redaccion de documentos, su ultima tarea fue la escritura de el manual de usuario de la aplicacion de MCloud.




   
