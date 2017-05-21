# Introducción
.![Mutokamwoyo](http://mutokamwoyo.org/wp-content/uploads/2014/09/mutokaMowoyo-Logo_v1-e1411895212905.png)


Internet, una de las herramientas más populares y de mayor capacidad de comunicación e información que existen. La riqueza de Internet en contenidos es mucho mayor que la de cualquier bilioteca del mundo, además de estar actualizándose continuamente y lo mejor de todo al alcance de nuestra mano, lo único que necesitamos es un ordenador con conexión.
Pero quién hoy en día no da por supuesto algo así, tener conexión a Internet se considera igual de necesario que la electricidad o el consumo de agua en nuestras casas.

Pero como siempre sucede lo que nosotros damos por sentado y consideramos esencial en nuestro día a día no es así para las personas que viven en países con recursos limitados o subdesarrollados, en los que ni siquiera las necesidades realmente básicas y esenciales como la comida o el agua pueden garantizarse.

«Mutoka Mwoyo Cloud» es un proyecto de voluntariado coordinado por varios estudiantes de la Facultad de Informática de la Universidad Complutense de Madrid que cursan su último año académico de Ingeniería informática (2016-2017). Tiene como objetivo implementar una red Intranet en el pueblo congoleño de Ngandanjika para poder abastecer de información básica a su población y, en especial, a los médicos del hospital «Virgen de Guadalupe» y a los estudiantes y profesores del colegio «La Robertanna».

La red Intranet se provisionara gracias a un sistema de Cloud Computing, con Mcloud pretendemos diseñar, implementar y desplegar ese sistema.

### ¿Quiénes somos?
Los estudiantes que trabajan de forma voluntaria en el proyecto «Mutoka Mwoyo Cloud son los siguientes:

* Sergio Alfonso Semedi Barranco (4º de Grado en Ingeniería Informática).
* Alba María Montero Monte (4º de Grado en Ingeniería Informática).
* Adrián Martínez Jiménez (4º de Grado en Ingeniería Informática).
* Juan José Montiel Cano (4º de Grado en Ingeniería Informática).

Contamos con la asistencia y asesoramiento de los siguientes profesores universitarios para ejecutar el proyecto:

* [José Luis Vázquez Poletti](http://dsa-research.org/jlvazquez/) 
* [José Manuel Velasco Cabo](https://www.ucm.es/dacya/directorio?id=9690)

_Departamento de Arquitectura de Computadores y Automática en la Universidad Complutense de Madrid_.

## Motivaciones

Actualmente en el poblado _Ngandanjika_ consiguen un acceso a Internet muy limitado y caro, accesible solo desde un edificio aislado, en el que debido al alto precio de la conexión, el acceso a Internet solo puede estar activo a altas horas de la madrugada. Esto hace que la conexión además de ser mala no sea muy útil debido a que solo funciona en las horas de sueño.

.![charity](http://2ctksw85dcap3jo52b29rxwf.wpengine.netdna-cdn.com/wp-content/uploads/2015/12/family-money-charity.jpg)


[_Projet Ditunga_](http://mutokamwoyo.org/about/projet-ditunga/) es una Organización no gubernamental que intenta ayudar con pequeñas acciones de ayuda al Congo que contribuyan a mejorar la delicada situación que vive el país. ha sido la encargada de implantar y gestionar las instalaciones mencionadas anteriormente. Contamos con su colaboración para poner en marcha nuestra udea y conocer las condiciones del entorno donde implantar nuestro sistema.

_MUTOKA MWOYO_   significa “hola blanco” y son las primeras palabras que aprende cada nuevo viajero al pisar por primera vez la tierra donde se habla tshiluba. Todos los niños lo gritan en cuanto nos ven pasar cerca de ellos, es su primera forma de dirigirse ante esos extranjeros que han venido a visitarles. Y eso es lo primero que nosotros queremos también hacer, saludar a todo el mundo occidental!

## Objetivos

Con este proyecto se pretende implementar un servicio a disposición de todos que ayude a gran escala en ámbitos culturales, educativos médicos y de entretenimiento. La principal herramienta para este propósito será Internet, pretendemos entonces que gracias a nuestro proyecto todos los niños, profesores, médicos y cualquier ciudadano pueda tener acceso a cualquier hora del día.

El escenario principal es el cibercafé, en que instaremos nuestro sistema para proporcionar servicio a los ciudadanos de la zona, con la posibilidad de extenderlo más adelante al hospital de la zona y a la escuela.

## Medios utilizados

Debido a las circunstancias que nos encontramos en el poblado de _Ngandanjika_ y más concretamente en la zona del cibercafé recurriremos a los siguientes medios:

* **Conexión satélite a Internet**: con un ancho de banda de 128 a 384 kbps, lo cual dificulta el acceso a Internet así como la obtención de grandes archivos.
* **Servidor en el Congo**: que gestione las peticiones de los usuarios de la red de una manera útil debido a las limitaciones que nos encontramos. Para ello recurrimos al diseño de uno propio buscando optimizar el consumo y la gestión de los recursos a nuestro alcance.
* **Servidor en España**: que se encargará de recibir y resolver las peticiones del servidor en el Congo con el fin de optimizar el uso de la red y de los recursos.

## Funcionamiento

Explicado el problema y la situación, el proyecto es el siguiente, dado el gran problema de capacidad que tiene la red proporcionada por el satélite, el sistema se dedicará a guardar, durante el día, todas las peticiones que realicen los usuarios del sistema, de esta forma, todas las peticiones que no sean urgentes, podrán guardarse y no saturarán el sistema, dejando así todo el ancho de red a las peticiones urgentes que puedan surgir durante el dia. Al llegar una hora determinada de la noche, cuando se calcule que el uso de la red está disponible, será cuando el sistema desencadenará todo su potencial, procesando todas las peticiones realizadas durante el día, para ello el sistema comprime lo máximo posible las peticiones y, a través del satélite, envía una petición con el paquete comprimido a Madrid, donde se encontrará el servidor encargado de procesar y gestionar estas peticiones para transformarlas en el contenido solicitado, posteriormente toda esa información se separará por contenido, asignando además un formato acorde con el mismo y se enviará con la máxima comprensión posible de vuelta al sistema instalado en el Congo. Cuando los paquetes comprimidos lleguen al Congo, el sistema los separará por contenido y se procederá a la descompresión del mismo, de esta forma, todas las peticiones solicitadas por los usuarios durante el día, se convertirán en información la cual se presentará en un sistema que actúa como repositorio en el cual se podrá gestionar, consultar, y acceder al contenido que estará debidamente separado por categorías dependiendo del mismo.









