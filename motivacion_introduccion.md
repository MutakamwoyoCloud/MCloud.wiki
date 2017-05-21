# Introducción

Internet, una de las herramientas más populares y de mayor capacidad de comunicación e información que existen. La riqueza de Internet en contenidos es mucho mayor que la de cualquier bilioteca del mundo, además de estar actualizándose continuamente y lo mejor de todo al alcance de nuestra mano, lo único que necesitamos es un ordenador con conexión.
Pero quién hoy en día no da por supuesto algo así, tener conexión a Internet se considera igual de necesario que la electricidad o el consumo de agua en nuestras casas.

Pero como siempre sucede lo que nosotros damos por sentado y consideramos esencial en nuestro día a día no es así para las personas que viven en países con recursos limitados o subdesarrollados, en los que ni siquiera las necesidades realmente básicas y esenciales como la comida o el agua pueden garantizarse.

_Mutoka Mwoyo Cloud_ es un proyecto de voluntariado que tiene como objetivo implementar una red intranet en el pueblo congoleño de _Ngandanjika_ para poder abastecer de información básica a un hospital y a un colegio.

## Motivaciones

Actualmente en el poblado _Ngandanjika_ consiguen un acceso a Internet muy limitado y caro, accesible solo desde un edificio aislado, en el que debido al alto precio de la conexión, el acceso a Internet solo puede estar activo a altas horas de la madrugada. Esto hace que la conexión además de ser mala no sea muy útil debido a que solo funciona en las horas de sueño.

La ONG congoleña [_Projet Ditunga_](http://mutokamwoyo.org/about/projet-ditunga/) ha sido la encargada de implantar y gestionar las instalaciones mencionadas anteriormente. Contamos con su colaboración para poner en marcha nuestra udea y conocer las condiciones del entorno donde implantar nuestro sistema.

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

## Concepto de _Cloud Computing_

A pesar de ser una concepto que cada vez se está haciendo más popular la idea del _Cloud Computing_ sigue siendo, para algunos, una "tecnología" difícil de comprender. Para dejar claro este concepto empecemos con la definición, _Cloud Computing_ *no es una tecnología*.Es nuevo paradigma informático que permite ofrecer distintos servicios a través de la red. 

_<<There is NO CLOUD, just other people's computers>>_ (No hay nube, sólo ordenadores de otras personas), es una frase que explica muy bien el funcionamiento del _Cloud Computing_. La información se almacena de forma permanente en servidores de Internet repartidos por todo el mundo y son los que se encargan de atender las peticiones en cualquier momento.

Dentro del concepto _Cloud_, podemos distinguir tres tipos según el tipo de servicio que ofrecen: 
* **_SaaS_** (Software as a Service). Por ejemplo _Google Drive_.
* **_IaaS_** (Infrastructure as a Service). Por ejemplo _Microsoft Azure_.
* **_PaaS_** (Platform as a Service ). Por ejemplo _ec2_.









