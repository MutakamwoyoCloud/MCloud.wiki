<h1 id="titulo_principal" align="center"> Mutokamwoyo Cloud </h1>

<p align="center"> Juan Jose Montiel Cano </p>
<p align="center"> Sergio Alfonso Semedi Barranco </p>
<p align="center"> Alba Maria Montero Monte </p>
<p align="center"> Adrian Martinez Jimenez </p>

<p align="center">
<img src=https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/Escudo_de_la_Universidad_Complutense_de_Madrid.svg/296px-Escudo_de_la_Universidad_Complutense_de_Madrid.svg.png />
</p>


<h3 align="center"> <b>TRABAJO FIN DE GRADO EN ESPECIALIDAD EN INGENIERÍA INFORMÁTICA</b> </h3>
<p align="center"> 12/05/2017 </p>
<p align="center">Director: José Luis Vázquez Poletti </p>
<p align="center">Codirector: José Manuel Velasco Cabo </p>

<div style="page-break-after: always;"></div>
<div style="page-break-after: always;"></div>
# Autorización

Los abajo firmantes, Sergio Alfonso Semedi Barranco, Alba María Montero Monte, Adrián Martínez Jiménez y Juan Jose Montiel Cano, autorizan a la Universidad Complutense de Madrid (UCM) a difundir y utilizar con fines académicos, no comerciales y mencionando expresamente a sus autores, tanto la presente memoria: “Mutakamwoyo Cloud”, como los contenidos audiovisuales y la documentación desarrollados durante el curso académico 2016-2017 bajo la dirección de los profesores José Luis Vázquez-Poletti y Jose Manuel Velasco Cabo en el Departamento de Ingeniería del Software e Inteligencia Artificial, y a la Biblioteca de la UCM a depositarlo en el Archivo Institucional E-Prints Complutense con el objeto de incrementar la difusión, uso e impacto del trabajo en Internet y garantizar su preservación y acceso a largo plazo.

<br></br>

                    Sergio Alfonso Semedi Barranco                                     Alba María Montero Monte

<br></br>
<br></br>
<br></br>
<br></br>
<br></br>
<br></br>

                    Adrián Martinez Jimenez                                             Juan Jose Montiel Cano

<br></br>
<br></br>
<br></br>
<br></br>
<br></br>
<br></br>


Madrid, 16 de Junio de 2017
<div style="page-break-after: always;"></div>
# **Índice**
***

* Agradecimientos                                                   <p class="num_pag">1</p>
* Resumen                                                           <p class="num_pag">1</p>
* Abstract                                                          <p class="num_pag">1</p>
* Motivación e introduccion                                         <p class="num_pag">1</p>
* Estado del arte                                                   <p class="num_pag">1</p>
* Descripcion                                                       <p class="num_pag">1</p>
    * Software                                                      <p class="num_pag">1</p>
    * Hardware                                                      <p class="num_pag">1</p>
        * Material y consideraciones                                <p class="num_pag">1</p>
        * Intranet                                                  <p class="num_pag">1</p>
    * Sistema                                                       <p class="num_pag">1</p>
        * comunicación                                              <p class="num_pag">1</p>
        * zona cliente                                              <p class="num_pag">1</p>
            * Arquitectura                                          <p class="num_pag">1</p>
            * Gui                                                   <p class="num_pag">1</p>
                * Modulo Peticiones                                 <p class="num_pag">1</p>
                * Modulo Resultados                                 <p class="num_pag">1</p>
                * Modulo Correo                                     <p class="num_pag">1</p>
            * Core                                                  <p class="num_pag">1</p>
                * Servidor web                                      <p class="num_pag">1</p>
                * Modulo principal                                  <p class="num_pag">1</p>
                * Modulo ftp                                        <p class="num_pag">1</p>
                * Modulo almacenamiento                             <p class="num_pag">1</p>
        * zona proveedor                                            <p class="num_pag">1</p>
            * Arquitectura básica                                   <p class="num_pag">1</p>
            * Modelo de ejecución                                   <p class="num_pag">1</p>
            * Iside                                                 <p class="num_pag">1</p>
            * Manejador                                             <p class="num_pag">1</p>
            * Modulos                                               <p class="num_pag">1</p>
                * Modulo Wikipedia                                  <p class="num_pag">1</p>
                * Modulo Vademecum medicamentos                     <p class="num_pag">1</p>
                * Modulo Vademecum enfermedades                     <p class="num_pag">1</p>
                * Modulo Youtube                                    <p class="num_pag">1</p>
* Casos de uso                                                      <p class="num_pag">1</p>
* Resultados                                                        <p class="num_pag">1</p>
* Conclusiones y Repercusiones                                      <p class="num_pag">1</p>
* Conclusion && Discussions                                         <p class="num_pag">1</p>
* Bibliografía                                                      <p class="num_pag">1</p>
* Anexos                                                            <p class="num_pag">1</p>
<div style="page-break-after: always;"></div>

# Agradecimientos

En primer lugar, agradecer como no a Jose Luis Vázquez Poletti y Jose Manuel Velasco Cabo por apoyarnos y guiarnos a lo largo del desarrollo de este proyecto, por haber llevado nuestra idea más allá, convirtiendo nuestro proyecto en una gran iniciativa para llevar recursos donde no los hay.

Agradecer también a la ONG _Mutoka Mwoyo_ por haberse reunido con nosotros para facilitarnos información, sobre los medios y los recursos necesarios para poder convertir este proyecto en una realidad. 

Finalmente, nuestro más sincero agradecimiento a la organización del Concurso de Software Libre de Sevilla, por haber apoyado nuestro proyecto y considerarnos ganadores del premio al mejor proyecto cloud.

A todos vosotros gracias, por haber creído en nosotros.

<div style="page-break-after: always;"></div>
# Resumen

Internet, una de las herramientas más populares y de mayor capacidad de comunicación e información que existen. La riqueza de Internet en contenidos es mucho mayor que la de cualquier biblioteca del mundo, además de estar actualizándose continuamente y lo mejor de todo al alcance de nuestra mano,de manera inmediata, lo único que necesitamos es un ordenador con conexión. Su contenido es tan diverso que podríamos afirmar que si buscamos algo en ella y no lo encontramos, es que no existe. 
Uno de los impactos más significativos de Internet es el que tiene sobre la educación, proporciona aprender con libertad, colaborar de forma interactiva con otros usuarios o estudiantes y compartir los recursos. Si a todo esto le añadimos la computación en la nube descubrimos un nuevo mundo de posibilidades. Las plataformas de educación como por ejemplo aulas virtuales para universidades a distancia han facilitado el acceso a la educación a nivel mundial.

Hoy en día tener conexión a Internet se considera igual de necesario que la electricidad o el consumo de agua en nuestras casas.Pero como siempre sucede lo que nosotros damos por sentado y consideramos esencial en nuestro día a día no es así para las personas que viven en países con recursos limitados o subdesarrollados, en los que ni siquiera las necesidades realmente básicas y esenciales como la comida o el agua pueden garantizarse.
_Mutokamwoyo Cloud_ pretende solventar esta falta de recursos educativos gracias a estas dos herramientas: Internet y la nube.

## *Palabras clave*: 

* Computación en la nube
* Educación
* SaaS (Software como servicio)
* Voluntariado
* Software Libre
* Proveedor de servicios
* Cliente
* Servidor
* ASP

<div style="page-break-after: always;"></div>
# Abstract

The Internet, one of the most popular and powerful communication tool and information provider of the world. Internet's content wealth is much bigger than any library in the world, besides it is continuously updating and best of all, it's on the reach of our hands, immediately, all you need is just a computer with network connection. Its content is so diverse that we could say, "if we're looking for some kind of information and we are unable to find it, it will probably not exist".

Internet usage in education has seen tremendous growth, not only because of the freedom learning, but the faster interacton with another users and sharing resources. If we add Cloud computing to the mix it opens up a whole new world of possibilities. Learning platforms such as virtual classrooms for distance universities have provided an easier and worldwide way access to education.

Nowadays have an Internet connetion is considered as needed as electricity or current water in our homes. However, as always happens, things we take for granted or required, (from our point of view) are not for people who live in underdeveloped and limited resources countries, in witch even the truly and most basic essential needs like food or water can't be granted.

_Mutokamwoyo Cloud_ tries to solve these lack of education resorces thanks to these two tools: The Internet and Cloud Computing.

## *Keywords*:

* Cloud Computing
* Education
* SaaS (Software as a Service)
* Charity
* Content Provider
* Free Sofware
* Client
* Server
* ASP

<div style="page-break-after: always;"></div>
# Introducción
.![Mutokamwoyo](http://mutokamwoyo.org/wp-content/uploads/2014/09/mutokaMowoyo-Logo_v1-e1411895212905.png)
<p class="footer_image">Imagen 2</p>

«Mutoka Mwoyo Cloud» es un proyecto de voluntariado coordinado por varios estudiantes de la Facultad de Informática de la Universidad Complutense de Madrid que cursan su último año académico de Ingeniería informática (2016-2017). Tiene como objetivo implementar una red Intranet en el pueblo congoleño de Ngandanjika para poder abastecer de información básica a su población y, en especial, a los médicos del hospital «Virgen de Guadalupe» y a los estudiantes y profesores del colegio «La Robertanna».

La red Intranet se provisionara gracias a un sistema de Cloud Computing, con Mcloud pretendemos diseñar, implementar y desplegar ese sistema.

## ¿Quiénes somos?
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
<p class="footer_image">Imagen 3</p>


[_Projet Ditunga_](http://mutokamwoyo.org/about/projet-ditunga/) es una Organización no gubernamental que intenta ayudar con pequeñas acciones que contribuyan a mejorar la delicada situación que vive el país. Ha sido la encargada de implantar y gestionar las instalaciones mencionadas anteriormente. Contamos con su colaboración para poner en marcha nuestra idea y conocer las condiciones del entorno donde implantar nuestro sistema.

_MUTOKA MWOYO_   significa “hola blanco” y son las primeras palabras que aprende cada nuevo viajero al pisar por primera vez la tierra donde se habla _tshiluba_. Todos los niños lo gritan en cuanto nos ven pasar cerca de ellos, es su primera forma de dirigirse ante esos extranjeros que han venido a visitarles. Y eso es lo primero que nosotros queremos también hacer, saludar a todo el mundo occidental!

## Objetivos

Con este proyecto se pretende implementar un servicio a disposición de todos que ayude a gran escala en ámbitos culturales, educativos médicos y de entretenimiento. La principal herramienta para este propósito será Internet, pretendemos entonces que gracias a nuestro proyecto todos los niños, profesores, médicos y cualquier ciudadano pueda tener acceso a cualquier hora del día.

El escenario principal es el cibercafé, en que instalaremos nuestro sistema para proporcionar servicio a los ciudadanos de la zona, con la posibilidad de extenderlo más adelante al hospital de la zona y a la escuela.

Ademas Mutokamwoyo Cloud sera un proyecto de codigo libre, con el objetivo de crear un sistema moderno Cloud que pueda ser reutilizable para casos de uso similiares al que se situa nuestro proyecto, hablaremos de esto en la seccion Estado del arte.

## Medios utilizados

Debido a las circunstancias que nos encontramos en el poblado de _Ngandanjika_ y más concretamente en la zona del cibercafé recurriremos a los siguientes medios:

* **Conexión satélite a Internet**: con un ancho de banda de 128 a 384 kbps, lo cual dificulta el acceso a Internet así como la obtención de grandes archivos.
* **Servidor en el Congo**: que gestione las peticiones de los usuarios de la red de una manera útil debido a las limitaciones que nos encontramos. Para ello recurrimos al diseño de uno propio buscando optimizar el consumo y la gestión de los recursos a nuestro alcance.
* **Servidor en España**: que se encargará de recibir y resolver las peticiones del servidor en el Congo con el fin de optimizar el uso de la red y de los recursos.

## Funcionamiento

Explicado el problema y la situación, el proyecto es el siguiente, dado el gran problema de capacidad que tiene la red proporcionada por el satélite, el sistema se dedicará a guardar, durante el día, todas las peticiones que realicen los usuarios del sistema, de esta forma, todas las peticiones que no sean urgentes, podrán guardarse y no saturarán el sistema, dejando así todo el ancho de red a las peticiones urgentes que puedan surgir durante el día. Al llegar una hora determinada de la noche, cuando se calcule que el uso de la red está disponible, será cuando el sistema desencadenará todo su potencial, procesando todas las peticiones realizadas durante el día, para ello el sistema comprime lo máximo posible las peticiones y, a través del satélite, envía una petición con el paquete comprimido a Madrid, donde se encontrará el servidor encargado de procesar y gestionar estas peticiones para transformarlas en el contenido solicitado, posteriormente toda esa información se separará por contenido, asignando además un formato acorde con el mismo y se enviará con la máxima comprensión posible de vuelta al sistema instalado en el Congo. Cuando los paquetes comprimidos lleguen al Congo, el sistema los separará por contenido y se procederá a la descompresión del mismo, de esta forma, todas las peticiones solicitadas por los usuarios durante el día, se convertirán en información la cual se presentará en un sistema que actúa como repositorio en el cual se podrá gestionar, consultar, y acceder al contenido que estará debidamente separado por categorías dependiendo del mismo.

<div style="page-break-after: always;"></div>









# Estado del arte

## Concepto de _Cloud Computing_

A pesar de ser una concepto que cada vez se está haciendo más popular la idea del _Cloud Computing_ sigue siendo, para algunos, una "tecnología" difícil de comprender. Para dejar claro este concepto empecemos con la definición, _Cloud Computing_ *no es una tecnología*.Es nuevo paradigma informático que permite ofrecer distintos servicios a través de la red. 

_<<There is NO CLOUD, just other people's computers>>_ (No hay nube, sólo ordenadores de otras personas), es una frase que explica muy bien el funcionamiento del _Cloud Computing_. La información se almacena de forma permanente en servidores de Internet repartidos por todo el mundo y son los que se encargan de atender las peticiones en cualquier momento.

Dentro del concepto _Cloud_, podemos distinguir tres tipos según el tipo de servicio que ofrecen: 
* **_SaaS_** (Software as a Service). Por ejemplo _Google Drive_.
* **_IaaS_** (Infrastructure as a Service). Por ejemplo _Microsoft Azure_.
* **_PaaS_** (Platform as a Service ). Por ejemplo _ec2_.


## internet.org o Free Basics
Este proyecto fue lanzado por Facebook el 20 de agosto 2013, su principal finalidad es llevar ciertos servicios de internet a países en vías de desarrollo, estos países no tiene la posibilidad de acceder a servicios básicos de internet. Entrando mas en detalle de lo que pretende hacer este proyecto, es llevar una aplicación móvil que permita acceder a ciertos servicios a estos países, la forma de transportarla no es mas que por redes móviles, para ello el proyecto se unió con ciertos proveedores de internet móvil para poder hacer llegar estos servicios a los países anteriormente nombrados. Para poder realizar este servicio se decidió lanzar un satélite que proporcionase esa conexión, SpaceX fue la empresa encargada de realizar esta tarea, por desgracia, este satélite nunca llego a estar en órbita ya que tuvo un accidente.

![](http://img01.ibnlive.in/ibnlive/uploads/2015/12/free-basics-vs-say-no-to-free-basics.jpg)

Ahora bien, este sistema no ha sido muy bien aceptado en estos países, ya que aunque proporciona acceso a ciertas aplicaciones de forma gratuita, no es gratuito de forma completa, ya que Facebook puede acceder a todos los datos que pasen por su sistema y vender esta información. Este es el motivo principal de su rechazo en varios países del mundo, por ello algunos países como Egipto o India ya han bloqueado el uso de este sistema en sus países.

## Outernet

La empresa neoyorquina MDIF (Media Development Investment Fund) lanzó el proyecto Outernet Inc. cuya idea era permitir el acceso gratuito a Internet vía satélite. Colocaron varios microsatélites CubeSats que orbitan la Tierra para dar acceso público al ciberespacio,(de ahí el nombre de outernet). Su idea era permitir que internet llegara a paises con recursos limitados o en los que la censuda impide el acceso libre a Internet, como Cora del Norte o China, mediante una constelación de satélites de bajo coste.

![](https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/How+outernet+works+4.png?raw=true)

Sudebut fue en 2015 y aunque ofrecer la web vía satélite a lugares a los que no llegan las líneas de comunicación habituales no es una idea nueva, por el momento es una solución cara y que en muchos casos tampoco asegura una gran velocidad. Mantener outernet en funcionamiento tendría unos costes que habría que seguir sufragando año a año.

[https://www.mdif.org/outernet-providing-information-to-the-world-from-outer-space](https://www.mdif.org/outernet-providing-information-to-the-world-from-outer-space)

## Project Loon (by Google)

Project Loon es un proyecto que se conoce hace tiempo que fue ideado por Google a través del cual, usando globos, pretenden darle Internet gratuita a todo el mundo, centrandose sobre todo en zonas remotas o rurales donde no hay cobertura y, también, para que las personas puedan volver a tener Internet después de una catástrofe.

Los globos, pueden dar conectividad a un área terrestre de aproximadamente 40km de diámetro, flotan en la estratósfera, por encima del nivel que utiliza el tráfico aéreo comercial y por encima de donde se producen los fenómenos meteorológicos. Entre 18 y 27km de altura. Desde Google se asociaron con empresas de telecomunicaciones para compartir el espectro celular y así permitir que las personas se conecten a la red del globo directamente desde sus teléfonos y cualquier dispositivo que tenga conectividad móvil 4G/LTE.

![](https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/projectLoon.jpg?raw=true)
 
La energía usada por los dispositivos de los globos es impulsada a través de sus dos paneles solares que están en sus costados, posicionados en un ángulo empinado para que puedan capturar de forma efectiva la luz solar, en horas de sol pueden alcanzar los 100W de eergía permitiendo que sigan siendo funcionales durante la noche.

Google comenzó el 17 de junio de 2013 un programa piloto en Nueva Zelanda, donde lanzaron a la estratosfera 12 globos.

<div style="page-break-after: always;"></div>

# Descripción

Con Mutokamwoyo Cloud pretendemos llevar a cabo un proyecto basado en el nuevo y famoso paradigma de Cloud Computing que sea capaz de hacer llegar recursos necesarios en sitios donde seria imposible conseguirlos de otra manera.

Para poder llevar a cabo este proyecto hemos tenido que separar el proyecto en varias zonas, separadas geográficamente con un rol que interpretar en nuestro sistema Cloud y diseñar un protocolo de comunicaciones para ese sistema que nos sea válido.

Es importante añadir que además de separar las distintas zonas del sistema Mutokamwoyo Cloud también planifica el diseño hardware y la arquitectura básica de la red donde se implementara por lo que el trabajo del proyecto a su vez tiene dos partes:

* **Software:** El sistema operativo y el código de la aplicación que realizará la interacción con las distintas zonas y la definición del protocolo de comunicación.
* **Hardware:** Maquinas, servidores que harán de host del sistema operativo junto con el código ya mencionado, además de los dispositivos necesarios para que sea posible la comunicación entre las zonas.

Para empezar a describir nuestro proyecto hemos decidido separar la descripcion en dos secciones pricipales:

* **Software**: Donde se describen todas las tecnologías utilizadas para la realizacion de este proyecto.
* **Hardware**: Donde se describen cuales son los dispositivos hardware que se han decidido utilizar para la implantación del proyecto.
* **Sistema**: Donde se describe en detalle los aspectos tecnicos del proyecto.

## Software

Al consistir en un proyecto cloud podría decirse que la parte software y la parte hardware son las dos de igual importancia. Sin embargo, como en este proyecto de fin de grado estamos **implementando nosotros mismos** el software que vamos a utilizar y escribiéndolo de cero, supone una carga de trabajo mucho mayor.

Para ello, un controlador de versiones es indispensable, nosotros hemos utilizado **GIT** y hemos alojado todo el código en [https://github.com/MutakamwoyoCloud](https://github.com/MutakamwoyoCloud) y hemos aprovechado las diferentes herramientas que proporciona GitHub y el poderoso controlador de versiones GIT para organizar todo el desarrollo.

Una vez elegido el hosting, y el sistema controlador de versiones nos toca pensar en Frameworks y lenguajes, en MCloud nos hemos decidido por usar Python y JavaScript como lenguajes principales:


### Javascript
![](https://www.javatpoint.com/images/javascript/javascript_logo.png)

Por lo popular que es y la facilidad que tiene para el desarrollo open source, nos permite tener una fuente de documentación muy amplia ademas de una variedad de frameworks muy buena.

Con el hemos decidido usar famosos frameworks como pueden ser **Node** o **React**, hablaremos sobre ellos en las secciones correspondientes de la _zona cliente_.

#### ReactJS.
                         
.![React](http://enriquev.github.io/images/react.png)         


El frontend está desarrollado con _ReactJS_ una librería  _JavaScript_ para el diseño de interfaces de usuario con un diseño modular basado en componentes. En lugar de escribir densos archivos de código podemos escribir varios trozos más pequeños y reutilizables, esto nos proporciona una forma sencilla y rápida de desarrollar aplicaciones de una sola página (SPA).

##### Características principales de ReactJS.

**JSX** es una extensión de _JavaScript_ que fue escrita para ser utilizada con React. Su sintaxis muy parecida a HTML. Cuando decimos que _JSX_ es una extensión de _JavaScript_ quiere decir que no es un _JavaScript_ válido, los navegadores no pueden leerlo. Si un fichero _JavaScript_ contiene _JSX_ entonces este debe compilarse. Esto significa que antes de llegar al navegador un compilador traduce el JSX a JavaScript.

**SPA**(aplicaciones de una sola página). Como su propio nombre indica es una aplicación en la que todo el contenido y las vistas son cargadas en la misma página. Esto rompe con la arquitectura y la forma de construir aplicaciones web a la que estábamos acostumbrados en las que por cada cambio que hacía que el navegador mostrara un página diferente.
Las [_SPA_](https://es.wikipedia.org/wiki/Single-page_application) no sólo permiten mejorar la experiencia de usuario si no que permiten un mantenimiento más sencillo y una reducción significativa en cuanto al almacenamiento de datos.

**VIRTUAL DOM** La manipulación del [_DOM_](https://es.wikipedia.org/wiki/Document_Object_Model) (Document Object Model) es la arteria principal de las web interactivas. Desgraciadamente es también mucho más lento que la mayoría de las operaciones _JavaScript_ ya que la mayoría de _frameworks_ lo actualizan más de lo necesario. Aquí es donde React hace su magia. Podríamos considerar el _DOM VIRTUAL_ de React como una copia ligera del _DOM_. Cuando un elemento se renderiza el VIRTUAL DOM se actualiza completamente y React lo compara con el DOM real actualizando únicamente los elementos del _DOM_ que han cambiado.

**ROUTING** Cuando desarrollamos una _SPA_ la parte difícil llega cuando hablamos del enrutado ya que sólo existe una página y lo único que cambia es el contenido, debemos asegurarnos de que la url que mostramos en barra de direcciones se corresponde con el contenido y el botón de atrás de la navegación funciona correctamente. Necesitamos mapear las url a páginas que no son físicas, si no a componentes de vista. Para ello hacemos uso de _ReactRouer_ librería de _JavaScript_.

#### Nodejs
![](http://thisdavej.com/wp-content/uploads/2016/02/nodejs-logo.png)

Una vez explicada la interfaz de nuestra aplicación falta el núcleo de esta. A el núcleo que proceso todo y es el corazón de la zona cliente lo llamamos Core.

El core de MCloud como ya sabemos también esta construido en javascript y debido al alto populismo y la cantidad de artículos que existen sobre el, el framework utilizado es NODEJS que nos deja unas nuevas librerías pontentes y fiables para trabajar con javascript de el lado del servidor.


##### Que es?

Node.js® es un entorno de ejecución para JavaScript construido con el motor de JavaScript V8 de Chrome. Node.js usa un modelo de operaciones E/S sin bloqueo y orientado a eventos, que lo hace liviano y eficiente. El ecosistema de paquetes de Node.js, npm, es el ecosistema mas grande de librerías de código abierto en el mundo.

### Python
![](http://computerfloss.com/wp-content/uploads/2012/05/python-logo.png)

Elegimos Python por ser un lenguaje simple, muy fácil de leer, algo muy relevante en un proyecto de software libre. Ademas al ser un lenguaje tan popular como JS nos da la posibilidad de tener una fuente de documentación muy amplia.

Con el hemos usado librerías como Watchdog, o APIs para poder sacar información mas fácilmente de Wikipedia, hablaremos de ellas en sus correspondientes secciones.

### Software Libre y gestión de librerías externas

En Mutokamwoyo Cloud creemos en el modelo de software libre, y sobre todo para un tipo de proyecto donde la caridad y ayudar a los demás es lo mas importante. Este paradigma comunitario encaja totalmente con nuestro proyecto y nos ayuda a la hora de trabajar, ya que podemos aprovechar todas las características de github y dejamos el código libre para que cualquier persona pueda colaborar en el proyecto de la forma que quiera.

Otra de las características mas importantes del software libre que hemos podido aprovechar es la compartición de código, gracias a gente que tiene la misma vision que nosotros a la hora de construir software, hemos podido usar alguna librería externa junto con dos gestores de paquetes principales:

#### NPM
![](http://arunoda.me/images/blog/npm-love-github-thumb.png)

Node package manager, es el gestor de paquetes por defecto de nodeJS, y seguramente el gestor mas utilizado por la facilidad que tienes para implementar cualquier proyecto sobre el tuyo.

Los paquetes principales que hemos usado con este gestor:

```
    "archiver": "^1.2.0",
    "babel-core": "^6.18.2",
    "body-parser": "^1.16.0",
    "concurrently": "^3.1.0",
    "decompress": "^4.0.0",
    "express": "^4.14.0",
    "fixed-data-table": "^0.6.3",
    "foundation-sites": "^6.3.0-rc1",
    "fs": "0.0.1-security",
    "ftp": "^0.3.10",
    "jquery": "^3.1.1",
    "mongodb": "^2.2.24",
    "node-schedule": "^1.2.0",
    "node-uuid": "^1.4.7",
    "react": "^15.4.0",
```

#### PIP

Pip es el gestor de paquetes de python, ofrece una facilidad parecida de uso y es de gran ayuda a la hora de instalar módulos externos y no tener problemas con dependencias.

Los paquetes que hemos usado con pip son:

```
watchdog==0.8.3
wikipedia==1.4.0
pytube==6.2.2
scrapy==1.4.0

```

<div style="page-break-after: always;"></div>
## Hardware

Debido a las circunstancias que nos encontramos en el poblado de Ngandanjika, más concretamente en la zona del cibercafé, zona designada para las labores relacionadas con internet, recurrimos a utilizar los siguientes medios:

* Conexión vía satélite a internet, con un ancho de banda de 128 a 384 kbps, lo cual dificulta el acceso a internet así como la obtención de grandes archivos.

* Un servidor que gestione las peticiones de la red de una manera útil con los medios que disponemos. Para ello recurriremos al diseño de uno propio buscando optimizar el consumo y la gestión de los recursos a nuestro alcance.

* Antenas WiFi de baja frecuencia para conectar redes a grandes distancias, ya que debemos plantear una etapa del proyecto en la que conectaremos el cibercafé al hospital.
Un servidor alojado en España que se encargaría de realizar las peticiones del servidor en el Congo con el fin de optimizar el uso de la red y de los recursos.

### Material y consideraciones
Debido a las dificultades a las que se tiene que enfrentar el proyecto, como la escasez de electricidad y el bajo presupuesto, optamos por la construcción de la intranet mediante miniordenadores de bajo coste y repetidores tipo Airfiber Wireless.

Para elegir el modelo de miniordenador, buscamos la opción más ajustada en relación potencia-precio del mercado. Elegimos la Odroid-XU4 ya que satisface las necesidades de potencia del proyecto teniendo un precio ajustado.
Las bondades de la Odroid-XU4 han sido demostradas en numerosos benchmarks, donde consigue resultados superiores a la Rapsberry Pi 2 y la Odroid-U3.
![](http://www.hardkernel.com/main/_Files/prdt/2016/201602/201506301905569693.jpg)
<p class="footer_image">Figura 1: Benchmarks entre miniordenadores</p>

Especificaciones Odroid-XU4:  
```
Procesador: Samsung Exynos5422 Cortex™-A15 2Ghz and Cortex™-A7 Octa core CPUs
GPU: Mali-T628 MP6
Memoría RAM: 2Gbyte LPDDR3 RAM (750Mhz, 12GB/s de ancho de banda, 2x32 bit bus)
Periféricos: 
 2 x USB 3.0, 1 x USB 2.0 
 Gigabit Ethernet port
 HDMI 1.4a for display
Toma de corriente: 5V - 4A
Sistema operativo: Ubuntu 15.4
Dimensiones: 82 x 58 x 22 mm approx. (peso: 60 g incluyendo ventilador / 38 g sin ventilador)
```
Especificaciones AirFiber Wireless Adapter:
```
Tasas de transferencía mayores a 1.4 Gbps
Álcance mayor de 13 Km.
```
 
A la hora de construir cada uno de los servidores utilizaremos 4 Odroid-XU4 por cada uno, de tal manera que cada Odroid se encargue de diferentes módulos del sistema. Con esto tratamos de aliviar la carga de trabajo que tiene que soportar el servidor, juntando los servicios menos demandados y dando prioridad a los servicios que más se usan.


Distinguimos dos etapas para la implementación _Hardware_:
1. **Implantación en el cibercafé**: Modelo básico de componentes mostrados en la [Figura 1] con un solo puesto montado en el cibercafé con todos los servicios disponibles, sin utilizar repetidores ni estar conectado a otro lugar.

![image1]
<p class="footer_image">Figura 2: Presupuesto cibercafé</p>

2. **Extensión del servicio**: Ampliación de la intranet a más lugares, lo que conllevaría el montaje de más mini ordenadores y de repetidores, nombrados en la [Figura 2], en cada uno de los puestos de la intranet. 
A continuación presentamos una lista con los componentes _Hardware_ necesarios para llevar a cabo este despliegue:

![image2]
<p class="footer_image">Figura 3: Presupuesto extension</p>
           






### Intranet del proyecto
![image3]
<p class="footer_image">Figura 4: Mapa poblado(República democrática del Congo)</p>

La intranet inicial estará situada en el cibercafé como podemos ver en el mapa de la [Figura 3], desde donde se podrá acceder a todos los servicios y se dispone de la conexión satélite. 

En la fase de ampliación se pretende dar mayor cobertura a la zona, para ello se utilizarán repetidores Airfiber colocados según las características del terreno. Mediante estos repetidores se formará una intranet cuyo punto de conexión a internet se encuentre en el cibercafé. Las localizaciones a las que se pretende dar acceso en esta fase son:
* Cibercafé
* Colegio
* Hospital

<div style="page-break-after: always;"></div>










## Sistema

En esta sección de la memoria se procederá a explicar en detalle todo lo relacionado con el sistema que se ha desarrollado, para empezar, este sistema esta separado en dos secciones principales como podemos ver en la [figura 5]:

![image4]
<p class="footer_image">Figura 5: Esquema del sistema</p>

* Zona cliente

En nuestro sistema, esta sera la zona que no disponga de banda ancha y su población no tenga acceso a internet, en nuestro caso esa zona es el Congo, en ella dispondremos como mínimo de una maquina con acceso a datos a través del satélite de una forma muy lenta con alto coste y a unas horas determinadas del día.

El sistema operativo utilizado sera una distribución GNU/Linux como Ubuntu, la maquina correrá dos procesos para nuestra zona cliente, uno de interfaz gráfica que permite a otros clientes conectarse remotamente a la GUI de la aplicación y el proceso core que ejecutara las distintas acciones necesarias del sistema que corren por debajo (demonio).

Para desarrollar el software de la zona cliente como ya hemos dicho Javascript sera nuestro lenguaje principal, la zona cliente ademas deberá de tener algún tipo de conexión exterior por mala que sea, en nuestro caso usamos un satélite que ya se encuentra disponible y dispositivos hardware inalámbricos que nos permitan extender una intranet de la capacidad deseada.

* Zona Proovedor

Esta parte del sistema se instalara en una zona que tenga disponible banda ancha a internet como puede ser ADSL, VDSL o fibra optica, en nuestro caso la zona proovedor se encontrara en una empresa de Madrid con disponibilidad de internet, el despliegue en fase de produccion es recomendable de que se haga en una maquina virtual o container para conseguir una capa de abstraccion portable de esta parte de la aplicacion.

El sistema operativo utilizado sera una distribucion de GNU/Linux como puede ser Debian o Ubuntu, sobre ella correremos un proceso de Python que se encargara de manejar el acceso real a los recursos solicitados por la zona cliente, aunque la zona cliente tenga una mala conexion y solo pueda acceder a internet a determinadas horas del dia, la zona proovedor sin embargo estara activa las 24h y no tendra ninguna restriccion a la hora de acceder al contenido.

### Directorio
Organizar el directorio de trabajo de este sistema no es tarea fácil como podemos ver en la [figura 5], usamos varios lenguajes y en cada uno tiene que quedar bien separada cada parte correspondiente. Para poder agilizar esta tarea hemos usado la aplicación **Create-React-App** que nos brinda una arquitectura base para la parte de la **GUI**, esta organizado con web pack y nos permite tener separadas algunas zonas importantes como la carpeta public.

Una vez teniendo la base, hemos adaptado nosotros nuestra arquitectura creando las carpetas para los demás sistemas que queremos conectar como pueden ser el back End o la parte proveedor, todo organizado de una forma en la que se intenta que nunca tengas problema en reconocer la zona en la que estas y su código.

![image5]
<p class="footer_image">Figura 6: Esquema del directorio</p><div style="page-break-after: always;"></div>

### Comunicacion

#### Abstraccion de FTP
![](http://asir.maristak.com/wp-content/uploads/2016/12/unnamed.png)

Ninguno de las dos zonas serviría para nada si no diseñamos un protocolo de comunicación para poder mantener el flujo de funcionamiento de MCloud.

En MCloud hemos optado por elegir FTP como la tecnología que se encuentra debajo nuestra que se encargue de transferir el mínimo numero de bytes de extremo a extremo.


Cita de Wikipedia:

_FTP (siglas en inglés de File Transfer Protocol, 'Protocolo de Transferencia de Archivos') en informática, es un protocolo de red para la transferencia de archivos entre sistemas conectados a una red TCP (Transmission Control Protocol), basado en la arquitectura cliente-servidor. Desde un equipo cliente se puede conectar a un servidor para descargar archivos desde él o para enviarle archivos, independientemente del sistema operativo utilizado en cada equipo._


#### Encapsulando la información
![](https://www.percona.com/sites/default/files/json-logo.png)



Desde que hemos hablado de hacer toda la parte cliente en el lenguaje javascript y con mongodb es evidente que un objeto de encapsulación como puede ser JSON era la respuesta evidente en cuanto a cualquier tipo de planteamiento que haga referencia a la forma de el envio de información.

En MCloud transmitiremos todo a base de JSON con la mínima información necesaria que sea posible. Finalmente para poder enviar la información de la manera mas optima posible se decidió empaquetar todo en el formato tar.gz, esta decision de diseño es debida a la escasa subida y bajada del que disponen las zonas clientes de MCloud.

#### Reglas

El conjunto de reglas que define nuestro protocolo es el siguiente:

##### Push

Operación de escritura sobre el proveedor, itera en orden sobre toda las peticiones que se encuentran disponibles y las envía al Proveedor para que este las pueda almacenar y posteriormente procesar.


##### Fetch
Operación que pregunta al proveedor por paquetes listos para descargar, nos asegura mantener el orden de peticiones según su relevancia a la hora de descargar paquetes.

##### Pull
Operación de bajada de datos, nos permite descargar del proveedor los distintos paquetes con toda la información necesaria, es necesario realizar antes la operación fetch para saber que paquetes y en que orden hay que descargar.

##### Flush
Final de la transacción MCloud de extremo a extremo, una vez que se ha hecho correctamente el intercambio de paquetes esta acción realiza un borrado de todos las peticiones o paquetes que sobran del protocolo de comunicación.

<div style="page-break-after: always;"></div>
### Zona cliente

Por si no ha quedado claro al dividir nuestro sistema cloud la **zona cliente** es la parte de nuestro sistema que tiene que ser instalada en una zona sin acceso a internet, ya sea por problemas geográficos, económicos o de no tener la tecnología suficiente. La zona cliente funcionara a su vez a modo de **Intranet** proporcionando así ademas del servicio primario de la aplicación otro servicio cloud **privado** que actuara sobre esa intranet de modo que cualquiera pueda tener acceso a esos recursos.

Organizar el Stack de la aplicación cliente utilizando frameworks como React o Node no es tarea facil, una de las formas que hemos utilizado para organizar el proyecto es usar la conocida librería create-react-app, con ella podemos organizar la estructura de react de una forma muy simple, además de que nos vienen los scripts preparados tanto como para desarrollar la aplicación, para testearla, pasarla a modo producción e incluso un servidor montado sobre el que organizar todo el front-end con Webpack.

![](http://i.imgur.com/15qu4FC.png)


Esto nos facilita mucho las cosas, sin embargo existe un **problema**.
* Nuestra aplicación además de la parte visual de **React**, requiere un gran modelo por detrás (backend) creado con **Node**, pero nuestra aplicación ya tiene webpack por defecto y no habría forma de comunicar las dos partes.


Para resolver esto, como podemos ver en la [figura 6] finalmente se ha optado por una arquitectura en la que el usuario al interactuar con el frontend de la aplicación manda proxy requests al sistema backend funcionando en otro proceso del servidor.

![image6]
<p class="footer_image">Figura 7: Peticiones Cliente <-> Proveedor</p>

Una vez solucionada esta parte requeriremos de otro ordenador con banda ancha que pueda recibir peticiones y procesarla entre otras cosas.

Algunos de los aspectos principales del cliente de MCloud son:

  * Necesidad de una maquina situada en la zona cliente(congo)
  * Ejecuta dos servicios concurrentemente usando JavaScript como lenguaje principal
  * Para organizar los distintos tipos de peticiones, consultas y almacenamiento de datos se este sistema usa **Mongodb**
  * Es aconsejable que tenga al menos dos tarjetas de red si es un entorno grande
  * Se crea un protocolo de comunicación MCloud alrededor de ftp
  * En nuestros esquemas mostrados en la [figura 7] se usa el satélite como el medio de conexión de alto coste y bajo rendimiento

![image7]
<p class="footer_image">Figura 8: Estructura cliente</p>




#### Arquitectura cliente

Como ya hemos comentado el cliente esta montado sobre Frameworks Javascript (explicaremos mas detalladamente las distintas partes de la zona cliente mas adelante), el siguiente diagrama [figura 9] nos muestra de forma general como funciona el flujo de llamadas y los distintos componentes que lo forman:

![image8]
<p class="footer_image">Figura 9: Diagrama clases zona cliente</p>

En este esquema podemos apreciar:

##### GUI

Proceso (3000) creado con el bundler webpack que actúa como interfaz de la aplicación, los usuarios clientes del sistema cloud podrán lanzar peticiones HTTP (GET) sobre este proceso. En esta parte del código encontramos un router para el proceso 3000 y módulos de interfaz gráfica que desarrollaremos según la necesidad.

Las peticiones recibidas por el puerto GUI 3000 son reenviadas de inmediato para el core o aceptadas en caso de que sea una petición de cambiar de vista a el router (routes.js)

##### Core

Proceso (3001) corriendo el motor nodejs que actúa como backend de la aplicación, recibirá peticiones reenviadas de la GUI o peticiones normales HTTP. El core además de recibir peticiones tendrá una arquitectura modular con componentes que realizaran la lógica necesaria de la aplicación cloud, pueden ser modulos de cualquier forma (acceso de discos o File system, comunicación, manejo del so...).

Una vez sabido el comportamiento del sistema cliente vamos a explicar sus componentes de forma mas especifica.

#### GUI

##### Estructura de la aplicación.

La aplicación corre sobre el puerto 3000, React se encarga de dejarnos una arquitectura que nos permite definir módulos visuales para poder representar la interfaz de la aplicación.

Su desarrollo es imprescindible ya que es la manera que tiene el usuario de mandar instrucciones al core de MCloud como podemos ver en el diagrama que se nos muestra en la [figura 10], tiene un diseño muy básico que satisfaga a pantallas de baja resolución.

![image9]
<p class="footer_image">Figura 10: Estructura Zona cliente</p>

* **Index**: Punto de entrada de la aplicación. (SPA)
* **Principal**: Pantalla principal donde se encuentran los botones iniciales.
* **Peticiones**: Pantalla de solicitud de una nueva búsqueda en el sistema o al servidor, esta pantalla esta compuesta de dos componentes:
  1. **NameForm**: Componente donde se encuentra el formulario de petición de nuevas búsquedas.

  2. **Table**: Componente que muestra los datos almacenados en el sistema en referencia al elemento que se esta buscando.
     
  3. **Result**: Pantalla que muestra el contenido de resultado seleccionado de la tabla.
     
* **Correo**: Pantalla en la que podemos visualizar la bandeja de correos y enviar uno nuevo.
     
##### Componentes externos utilizados

* React-Foundation
* React-Fa
* React-Router
* React-DOM
* React_Notification-System
* Fixed-data-table
* jQuery
#### Peticiones

Este es el componente principal en el cual se representa el formulario para solicitar las nuevas peticiones de búsqueda y una tabla con los resultados (si los hubiera).
Como se comentó en la sección ReactJs del capítulo de Software una de las ventajas más destacadas es que los componentes que lo forman son reutilizables y muy fáciles de mantener al estar divididos en porciones pequeñas, por este hecho en concreto nos sirve para manejar tanto las peticiones del módulo de _Wikipedia_ como las de _YouTube_.
Este componente está formado por otros dos _NameForm_ y _Table_ que veremos más en detalle en la siguiente sección.

#### Métodos.

###### Constructor

Crea el componente, hereda las propiedades (props) del componente desde el cual es llamado y define los atributos propios del componente.

``` javascript
      constructor(props)
```

###### solicitaDatos

Se encargada de realizar las peticiones (POST) para obtener los datos que el usuario ha solicitado durante su búsqueda, a continuación podremos ver como esta función será pasada al componente _NameForm_ que será el encargado de recoger dichos parámetros para poder ser procesados y enviados.

``` javaScript
     solicitaDatos(data, resource, path, myThis){
    var urlpath = path;
    $.ajax({
        url: urlpath,
        type: "POST",
        data: JSON.stringify(data),
        contentType: "application/json",
        success: function(response) {
          console.log(response);
        },
        error: function(response) {
          console.log("error");
        }
    });
  }
```

###### handleChange

Este método es el encargado de indicar si hay datos relacionados con los parámetros de búsqueda introducidos por el usuario,diferenciando si la búsqueda se está realizando desde el módulo de _Wikipedia_ o de _Youtube_ esta función será utilizada en el componente _Table_ que hará que la tabla se muestre o no en función de si existen coincidencias entre los datos introducidos y los previamente almacenados.

``` javaScript

handleChange(event)

``` 

###### render

Este es el método que hace visible el componente, puede apreciarse como se llama al componente _NameForm_ y el componente _Table_ pasándola como atributo los métodos mencionadas anteriormente para que ellos, como componente de forma independiente, realicen las funciones necesarias correspondientes.

``` javaScript
    render() {
       return (
         <div>
          <form onSubmit={this.handleSubmit}>
           <Row>
            <Col sm={10} large={8}>
             <h1 className="texto_principal_peticiones App-header">
                   {this.name}
             </h1>
            </Col>
           </Row>
          </form>
          <Row>
           <div className="search">
            <fieldset>
             <legend><h3>{"Nueva Peticion"}</h3></legend>
             <NameForm Change={this.handleChange} 
                        solicitaDatos={this.solicitaDatos} 
                        that={this.thisPrincipal} 
                        name={this.name}/>
            </fieldset>
           </div>
           <div className="search">
            <fieldset>
             <legend>Resultados</legend>
             <Table rows={this.table} type={this.name}/>
            </fieldset>
           </div>
          </Row>
        </div>
    );
  }
``` 



#### Subcomponente NameForm
Este componente está incluido en el anterior, más concretamente es la parte que corresponde al formulario de búsqueda de nuevas peticiones. Pasamos a analizar los métodos principales que hemos comentado en el apartado anterior.

#### Métodos

###### constructor

Método que crea el componente, en este caso las propiedades(props) que recibe el constructor del componente son las que hemos utilizado en el método _render()_ de _Peticiones_ entre ellos el método _solicitaDatos_ que habíamos comentado en el apartado anterior.

``` javaScript
    constructor(props) 
```


###### handleSubmit

Este método se encarga de recoger los datos introducidos en el formulario cuando el usuario hace click en el botón correspondiente al envío del formulario. Utilizando la función _solicitarDatos_ realiza las peticiones, se muestra un mensaje de confirmación en caso de que la petición se haya realizado con éxito o de error si por el contrario, no se ha introducido ningún criterio de búsqueda en el formulario.

``` javaScript
    handleSubmit(event) 
```


###### render

Pinta el componente teniendo en cuenta, en primer lugar que no se trate del módulo vademécum ya que este no tendrá una opción de búsqueda en el que se especifiquen el número de resultados que se desea recibir. El resto del método muestra el formulario que podemos apreciar en la [figura 10].

``` javaScript
   render() {
    var numAndSearch = "";
    if (this.name !== "Vademecum") {
      numAndSearch =  <Row className="search">
                        <Column small={5} large={3}>
                          <label>{"Numero de coincidencias"}</label>
                          <input placeholder="3" 
                                 ref="number" 
                                 type="number"/>
                        </Column>
                        <Column small={2} large={3}>
                          <Button type="submit">
                                 <Send size={Sizes.small} />
                          </Button>
                          <NotificationSystem ref="notificationSystem" />
                        </Column>
                      </Row>;
    }
        
    return (
      <div className="grid_form_request">
       <form onSubmit={this.handleSubmit}>
        <Row className="search">
          <Column small={12} large={12}>
            <label>search:</label> 
            <input 
                  placeholder={"introduce la busqueda"} 
                  onChange={this.props.Change} 
                  ref="search" 
                  type="text"/>
          </Column>
        </Row>
        {numAndSearch}
       </form>
      </div>
    );
  }
```

![image10]

<p class="footer_image">Figura 10: Componente peticiones</p>

#### Subcomponente Table

Este es el otro componente que se incluye en _Peticiones_. Su finalidad es mostrar la tabla con los resultados de búsquedas que ya se han realizado previamente, mostrando en cada una de las filas los distintos contenidos relacionados con la misma.
Cuando pulsemos en alguna de ellas el sistema nos reaccionará al componente _Result_ que es encargado de mostrar el contenido.

#### Métodos

###### constructor

Crea el componente.

``` javaScript
    constructor(props) 
```

###### handleSubmit

Cuando seleccionamos una fila de la tabla, este método nos trae el contenido con el que esta relacionado, si todo funciona correctamente se redirige al componente _Result_ por medio del _browserHistory.push_ añadiendo el salto a esa "ruta" (componente _Result_) y pasándole la información del contenido.

``` javaScript
    handleSubmit(event) {
    var params = {};
    params.success = function(request,response){
      browserHistory.push({
        pathname: '/result',
        state: { data: response }
      });
    }
    params.error = function(response){
      console.log(response);
    }
    params.data = event.target['id'];
    params.type = "wiki";
    if(params.data !== "")
      CommonActions.list(params, "getData");
    event.preventDefault();
  }
```


###### render

Esta método muestra la tabla de resultados en caso de que los haya, si no, en luegar de la tabla simplemente mostrará un texto indicando al usuario que introduzca una nueva búsqueda. 

``` javaScript
    render()
``` 
    
<p class="footer_image">Figura 11: Tabla resultados busqueda</p>
#### Result

Este es el componente más sencillo de todos, podríamos decir que es el componente mínimo que podemos crear en _ReactJS_, ya que su única funcionalidad es mostrar información los únicos métodos que tiene son el _constructor_ y el render para mostrar la información en formato _HTML_.

#### Métodos

###### constructor

El componente se crea y recibe una array con los datos que deberá mostrar en su método render.

``` javaScript
    constructor(props){
    super(props);
    if (Array.isArray(props.location.state.data))
      this.datos = props.location.state.data[0].data;
    else
      this.datos = props.location.state.data.data;
  }
```

###### render

Este método render simplemente muestra el título del contenido que se está visualizando y a continuación el desarrollo del mismo.
En la [figura 12] se refleja la vista del componente, siguiendo con el ejemplo de la [figura 10] del componente peticiones donde se mostraba una tabla con los resultados de la búsqueda.

``` javaScript
    render() {
    return (
      <div>
        <Row isColumn>
         <h1 className="texto_principal_peticiones">{this.datos.name}</h1>
        </Row>
        <Row isColumn>
          <div className="search">
            <fieldset>
              <legend><h3>Contenido</h3></legend>
                {this.datos.content}
            </fieldset>
          </div>
        </Row>
      </div>
    );
  }
```

![image12]
<p class="footer_image">Figura 12: Muestra datos wikipedia</p>

 <div style="page-break-after: always;"></div>
#### Core

##### Estructura

Gracias a nuestro ecosistema nodeJS podemos hacer un desarrollo ligero y directo con un flujo de ejecución controlado.

Las principales características de nuestro core son:

###### Servidor Rest HTTP: server.js

Lo primero que buscamos en el cliente de este sistema es un proceso o servicio que atienda peticiones de los usuarios, lo mas sencillo para lograr esto es el ya bien conocido servidor HTTP, estas palabras en nodejs nos llevaron a Express una gran librería que nos da justamente eso, los métodos necesarios para tener un servicio de escucha atendiendo peticiones de la manera mas ligera posible.

Este entonces es el primer modulo de nuestro core a partir de el funciona todo el sistema, este proceso escuchara por el puerto 3001 y se comunicara automáticamente con el puerto 3000 reservado para la GUI. 

El modulo consiste en un servicio de escucha http con los métodos para contestar a todas las posibles peticiones, al ser el comienzo de la ejecución de el core se encargara también de crear el resto de módulos ademas de cargar posibles configuraciones.


###### Modulo principal:

El modulo principal encargado de la funcionalidad de la parte cliente de MCloud es el manejador de peticiones.
Se encargara del manejo de peticiones, su orden, el encapsulamiento de estas dentro de paquetes... El manejador de peticiones se dedicara a recoger la información brindada por nuestro servidor y convertirla en paquetes que almacenara en el sistema de ficheros de nuestro so.

En el también podremos definir el horario de envío de peticiones de MCloud y se encargara de todas las operaciones con archivos binarios como puede ser la compression o descompresión de archivos.

Este modulo es el encargado de ejecutar los demás programas módulos para MCloud.

###### Modulo comunicación:

El modulo de comunicación es ftpwrapper, es un programa estático que envuelve el protocolo normal File Transmission Protocol y agrega el código de el propio protocolo que usamos en MCloud para la transferencia de peticiones.

Como ya hemos dicho, el se dedicara de hacer llegar las peticiones al proveedor el que tendrá que tener un servidor ftp en escucha para atender las peticiones de este cliente.

###### Modulo Almacenamiento:

Este seria el ultimo modulo principal de el core de el cliente, el se encargara de la tarea de almacenar todos los datos obtenidos delegando su almacenamiento final en disco a un servicio Mongodb personalizado para MCloud.

Contiene los métodos necesarios para guardar información con mongodb y también la de su acceso o modificación.








##### Servidor HTTP

Dependencias: 
* ExpressJS
* fs de node

Clase principal del backend de la aplicación, en ella se encuentra el punto de entrada del motor node, y manejaremos todo lo relacionado a la infraestructura web, ayudándonos para ello de la librería Express.

Es responsable de la creación de los demás módulos, pero sobre todo el módulo principal (petitionhandler.js) antes de ponerse a la escucha de peticiones, para ello realiza una carga del código de los demás basándose en un archivo de configuración que se utiliza para parametrizar la parte cliente en función de sus necesidades:


```javascript
const app = express();

var ph = require('./PetitionHandler');
var ftpw = require('./FTPwrapper');
var tools = require('./utils');

var config = require('../../config.json')
console.log(config);

var petition_handler = new ph(config.packet_limit);
ftpw.init(petition_handler, config.provider);


app.set('port', (process.env.PORT || 3001));
app.use(bodyParser.json());

if (process.env.NODE_ENV === 'production') {
  app.use(express.static('client/build'));
}
```

Express nos permite con sus métodos manejar un servidor que responda a peticiones web, en MCloud hemos creado una interfaz minimalista que reciba las peticiones de la parte GUI e interactúe con el corem a continuación exponemos un ejemplo de uso que describe a grandes rasgos la manera que tenemos de responder las peticiones por parte del cliente.

###### Ejemplo de uso

En server.js podemos escribir todo lo relacionado con la API web de una forma sencilla, una forma de hacer que nuestra aplicación respondiera a la petición get de nuestra aplicacion en la ruta /api seria:


```javascript

const express = require('express');
const app = express();

app.get('/api', (req, res) => {
    alert("Ejemplo de llamada");
});

```
**req** es un objeto que contiene información sobre las peticiones HTTP generadas en ese evento, **res** Es el objeto que vas a construir en respuesta a esa petición.


A continuación, vamos a enumerar los distintos puntos que tiene el servidor para contestar a las peticiones: 

##### Puntos de entrada del servidor:
###### Search

Esta función se dedica a interactuar con el módulo principal del core para enviarle una petición de búsqueda.

   * Type: POST
   * json: ``` {search : "búsqueda", num : "modulo" } ```

```javascript
app.get('/api/search', (req, res, next) => { code });
```

###### Form
Esta función interactúa con el módulo principal para que envíe una petición y la procese:

* Type: POST
* json: ``` {search : "búsqueda", num : "modulo" } ```
```javascript
app.post('/api/form', (req, res) => { code });
```

###### LLamadas API TEST
También tenemos entradas para probar las funcionalidades de MCloud o arreglar fallos en el que caso de que ocurrieran, estas distintas llamadas del formato /api/llamada interactúan con las principales funciones del módulo de comunicación:
* /api/
```
   * push:  realiza una llamada push del protocolo de comunicación
   * pull: realiza una llamada pull del protocolo de comunicación
   * fetch: realiza una llamada fetch del protocolo de comunicación
   * flush: realiza una llamada flush del protocolo de comunicación
   * generate: genera una batería de peticiones de prueba
```
Son de tipo Get para su acceso a través de URL, sirven para comunicarse con el módulo principal de forma manual.



##### Modulo Principal

Dependencias: 
* modulo Archiver.
* fs de node

Clase de la parte backend de la aplicación que se encargará de manejar las peticiones que se van a enviar al otro extremo y comprimirlas en paquetes.

Es el modulo principal del core, se encargara de manejar otros módulos al igual de atender a las peticiones que le pase nuestro servidor.

**Constructor**

Usado para instanciar un objeto manejador de peticiones.
El parámetro package_size sirve para determinar el tamaño que va a tener en peticiones cada paquete comprimido.
packa_size = 3 significa que cada paquete va a tener 3 peticiones.

qoldix y qnewidx son indices que nos sirven para saber el estado o el número de elementos de nuestra cola, qstorage será la memoria que guarde las preparadas en la cola preparadas para ser encoladas mientras que _petitions se encargará de tener guardadas en memoria las peticiones hasta que se alcance el número de paquetes deseado.

La relación del modulo principal con el modulo de almacenamiento es 1:1 por lo tanto sera también el encargado de crearlo y su control.

```javascript
var PH = module.exports = function(package_size){
  Inicializadores:
                  Modelo
                  options
                  _qoldidx
                  _qnewidx 
                  _qstorage
                  _package_size
                  _petitionsObj
                  _petitionsNum 
};
```

##### Mecanica Principal del modulo

###### Crear Paquete

Función privada de la clase que se encarga de generar un paquete con el identificador (id) de la petición pasado por parámetros y la referencia a memoria (petitions) donde se encuentren nuestras peticiones almacenadas.

En su funcionamiento:
* Crea un evento para inyectar codigo una vez de que el paquete se haya creado:
   * comprueba posibles errores
   * crea un stream de escritura en el que escribirá dentro de los binarios
   * Cerramos el stream
   * Juntamos todas las peticiones para la compresión
* Insertamos en la colección fetch del modelo de datos nuestro package id 

```javascript
//this function create a package and enqueue
function create_package(self, type){

  self.emitter.on("newPackage", function(id){
    var archive = archiver("tar",options); 

    //good practice to catch this error explicitly
    archive.on("error", function(err) { ... });

    // write stream
    var output = fs.createWriteStream( ... );

    // listen for all archive data to be written
    output.on("close", function() { ... });
    archive.pipe(output);
    self.enqueue(id);

    //Creating the package
    for (var i = 0, len = self._petitionsObj[type].length; i < len; i++){
      archive.append();
    }
    archive.finalize();
    self.reset(type);
  });
//Data model need to process the data required for fetch operation
self.data.do();  
}
```

###### Recepción de paquete

Función privada de la clase que se encarga de descomprimir todo lo que se encuentre en la ./pull/ y almacenar todos los json resultantes con los datos en la base de datos. Elimina todos los archivos descargados y descomprimidos cuando estos se han guardado en la base de datos.

En su funcionamiento:
* Compramos el sistema de ficheros (carpeta pull)
* Iteramos sobre los paquetes que encontremos dentro:
  * Descomprimíos cada paquete
  * Leemos el contenido de cada paquete:
     * Según cada tipo de peticiones procesamos la información y la metemos al modelo
  * Creamos un observador que se encarga de meter los ids tratados en una lista (remove) para poder realizar la operación flush una vez acabado el proceso.
```javascript
function receive_package(self){
  //we check in pull folder if we have receive_packages to process
  fs.readdir(pull_folder, (err, files) => {

    //we iterate over the files checking the petition type
    files.forEach(file => { 

      //tar is in charge to access binary data and call the function to process
      tar.x({ ... }).then(_=> {
         fs.readdirSync(distFolder).forEach(function(file_decompress,index){ ... }
       }); 

      //Observer dedicated to check pull folder
      self.emitter.on("pulled", function(){ 
          fs.append(remove) //needed for flush
          self.data.do( ... ); //model operations
      });   
    });
  });

```

##### Funciones

###### Añadir petición

Esta función se encarga de almacenar una petición en memoria (data) y de crear un paquete en caso de que se haya alcanzado package_size, el paquete se encolara para respetar su orden y su tipo ya que al ser MCloud un sistema modular de conocimientos podremos tener distintos tipos de peticiones.

```javascript
PH.prototype.add_petition= function(data){ ... };
```


###### Seccion Zona horaria

Conjunto privado de objetos y funciones de nuestro moduló principal, se encarga de planificar el horario de comunicación con el otro extremo del sistema y programar trabajos.
Puede almacenar objetos time que sirven entre otras cosas para indicar tiempos de activación del sistema o de desactivación.
La función de scheduleJob es un bloque en el que podemos escribir codigo que se ejecutara cuando llegue la hora y minutos indicados por el objeto time.

En MCloud gracias a esta interfaz podemos programar que se ejecuten operaciones de tipo push flush o pull a determinadas horas del día, ya que lo único que habría que hacer es llamar a las funciones que activan el módulo FTP.
```javascript

//att
object time

schedule.scheduleJob(time, function(){ ... });
```
###### search
Función al que pasados un dato a buscar comprueba en el modelo de datos su existencia y la retorna en caso de éxito.
Nos da la opción de pasar un callback para ejecutar codigo junto con la búsqueda.
Podemos interactuar con un conjunto de resultados.
javascript
```
PH.prototype.search= function(callback, data, type){ ... }
```
###### reset
Funcion que se dedica a resetear la cola de peticiones dado un tipo.
javascript
```
PH.prototype.reset = function(type){ ... }
```

###### searchOne
Función al que pasados un dato a buscar comprueba en el modelo de datos su existencia y la retorna en caso de éxito.
Nos da la opción de pasar un callback para ejecutar codigo junto con la búsqueda.
A diferencia de search en esta función podemos interactuar solo sobre 1 elemento y no un conjunto.
javascript
```
PH.prototype.searchOne= function(callback, data, type){ ... }
```
##### Funciones relacionadas a la cola de peticiones
###### Size 

Nos devuelve el numero de elementos.

```javascript
PH.prototype.size = function(){ ... };
```

###### enqueue

Encola el elemento data, normalmente un identificador para respetar el orden.

```javascript
PH.prototype.enqueue = function(data) { ... };
```

###### dequeue 

Quita un elemento de la cola y lo devuelve

```javascript
PH.prototype.dequeue = function(){ };
```

##### Ejemplo de uso

En el siguiente ejemplo vamos a crear un manejador que cree paquetes cada dos peticiones y después vamos a recorrer un bucle guardando "prueba" en cada petición.

```javascript
var n = 2;
var petition_hander = new PH(n);

for (var i = 0, len = 10; i < len; i++){
  var prueba = "prueba";
  petition_hander.add_petition(prueba);

}
```
Resultado:

nPaquetes= len/n = 5 paquetes de dos peticiones, len%n = 0 por lo tanto se han empaquetado todas las peticiones.

#### FTP

Dependencia: modulo FTP.

Funcionalidad de la parte backend del servidor (node) que se encargará de la parte cliente-servidor relativa al protocolo de comunicaciones necesario para enviar los paquetes con peticiones.

Es el responsable de la implementación de las distintas funcionalidades de nuestro protocolo de comunicacones sobre ftp:
```javascript
var action = {
    idle : 0,
    push : 1,
    pull : 2,
    fetch : 3,
    flush : 4
};

```




##### Implementación del protocolo de comunicaciones

Las principales acciones de nuestro protocolo de comunicaciones son: push, fetch, pull, flush
Todas ellas se encargan de hacer llegar datos al otro extremo, básicamente se conectan por ftp al directorio remoto y acceden al sistema de ficheros del proveedor para hacer comprobaciones.

En esta sección se comentara los detalles de implementación que tiene el protocolo de comunicación de Mcloud, para comprobar los detalles de diseño que tiene este protocolo visite la sección anterior comunicación dentro del apartado Sistema.

A continuación pasaremos a describir cada bloque de codigo por separado:

###### Push
Este bloque se dedica a iterar sobre todos los paquetes almacenados en la carpeta de push, en cada iteración y a través de un socket FTP envía la información a la zona proveedora.
```javascript
              case action.push:
                fs.readdir(pushFolder, (err, files) => {
                  files.forEach(file => {
                    c.put(function(err) { ... });
                  });
                });
              break;
```

###### Flush
Esta operación es la encargada de borrar los paquetes de peticiones que ya tengamos procesados por el proveedor y almacenados en nuestro modelo.

Principalmente lo que hace es iterar sobre la carpeta borrando todo lo que no necesitemos.
``` javascript
              case action.flush:
                fs.readdir(flushFolder, (err, files) => {
                  files.forEach(file => {
                    c.put(...) { ... });
                  });
                });
              break;
```

###### Pull
La operación pull tiene el papel de descargar del proovedor los paquetes procesados necesarios, una vez recogida toda la información tenemos que decirle a nuestro modelo de datos que se ha efectuado dicha descarga.
``` javascript
             case  action.pull:
                  if (handler){
                      handler.emitter.on('pull', function(item){
                          c.get(fetchFolder+name , function(err, stream) {
                            stream.once('close', function() { c.end(); });
                            stream.pipe(fs.createWriteStream(pullFolder+name));
                            handler.pull();
                          });
                        }
                      });
                      handler.data.do(...);
                    }
                  break;
```
###### Fetch
Este bloque de código es el encargado de consultar si esta disponible un dato para la descarga, apoyándose en el manejador que consulta el modelo, básicamente consulta en unos datos cacheados los paquetes pendientes de descarga y marca una flag cuando están preparados.

Entre otras cosas también nos sirve para mantener un orden a la hora de descargar todos los paquetes.
``` javascript
              case action.fetch:
                  c.list(fetchFolder, function(err, list) {
                      list.forEach(function(elem){
                        if (...) {
                          handler.data.do(...)
                        }
                        else if(...) {
                          handler.data.do(...);
                        }
                      });
                    c.end();
                  });
                  break;
```
##### Métodos principales

###### make_operations
Función que se llamará una vez la petición de **entrada** ftp tenga éxito, en este caso lo único que haría es listar el contenido del sistema de ficheros de entrada de nuestro servidor ftp.
```javascript
function make_operations(list){ ... }
```


###### Evento ready
c es el objeto sacado de la dependencia ftp donde guardamos la estancia del cliente que accede al servidor.
Una vez que la conexión ftp se ha realizado con éxito (cliente->servidor) la librería ftp dispara un evento llamado "ready", esta es la definición de ese evento que ejecutara un callback pasado por parámetro a list(callback), ese es el motivo de que la siguiente función que llamemos sea make_operations (solo se ejecutará una vez se realize la conexión), c.list() recibe como parámetro el objeto list que contiene la lista de archivos/carpetas dentro del sistema de ficheros que se ha accedido
```javascript
c.on('ready', function() { ... });

```
###### send_info
Esta es la función principal que enviara un objeto con los datos de conexión que requiere el servidor para conectarse tales como la password, el usuario...
```javascript
function send_info(){ ... }
```
#### Modulo almacenamiento

Dependencia: Driver mongo js

Este modulo sirve como modelo de nuestro sistema, se encarga de manejar datos y enviárselos al servicio mongodb que es en el que delegamos el almacenamiento de información.

Contiene una serie de métodos que nos permiten comunicarnos con estancias mongo que pueden estar en otros servidores y discos.

##### Funcionamiento

El funcionamiento del modulo de almacenamiento es bastante simple se dedica a ejecutar código sobre una suite de operaciones y llamadas que define este propio modulo para el core de MCloud:

###### Do operation
Este método es el encargado de ejecutar operaciones y llamadas en el core de MCloud, a continuación veremos las implementaciones.

```javascript
_Data.prototype.do = function(callback, query, data, emitter, type){

    var default_col = 'fetch';

    if (type)
        default_col =_sys.get(type);

    MongoClient.connect(url, function(err,db){
        assert.equal(null, err);

        // see cursor example above 
        var cursor = callback(db, query, data, default_col, emitter);

        db.close();
    } );
}

```


#####  Interfaces de almacenamiento

**operation:**

Namespace que almacena los métodos con acceso de escritura en el servicio de almacenamiento, en el encontramos operaciones como insertar, modificar o borrar.


Las cabeceras de las funciones de este namespace siguen siempre el mismo patrón:
* db: La base de datos a la que apunta MCloud.
* query: El objeto hash que contiene las tuplas del criterio de búsqueda
* [data]: Dependiendo de lo que haga la función especifica, contiene el objeto de datos con el que se va a realizar la operación
* type: El tipo de modelo con el que interactuamos.
* emitter: Este objeto observador se encarga de avisar al módulo principal de que ha terminado la operación

Algunas de las funciones principales de este namespace son:

###### Insert
Esta función nos permite insertar un objeto _toInsert_ en el _type_ modelo que deseemos.
```javascript
    insert: function(db,query, toInsert, type, emitter){ ... }
```

######  InsertData
Función homologa a insert con la diferencia de que nos permite insertar un conjunto de objetos.

``` javascript
    insertData: function(db,query, toInsert, type, emitter){},
```

###### Update
Este método toma por parametro un objeto quera y otro toModify, modificar en el modelo de un tipo los objetos que coincidan con el parametro query y remplazará lo que dicte toModify.
```javascript
    update: function(db, query, toModify, type, emmiter){ ... }
```
###### Remove
Función que dada una query, buscará el objeto que coincida y lo borrará de el modelo.
```javascript
    remove: function(db, query, toModify,type, emmiter){ ... }
```


**content:**

Namespace en el que residen los métodos con acceso de lectura a nuestro servicio de almacenamiento. Este conjunto de métodos está dedicado para servir información a la aplicación que lo requiera.

* db: La base de datos a la que apunta MCloud.
* query: El objeto hash que contiene las tuplas del criterio de búsqueda por el que filtraremos
* type: El tipo de modelo con el que interactuamos.
* emitter: Este objeto observador transpasara la información consultada al modulo principal una vez acabada la operación.

Algunas de las funciones principales de este namespace son:
###### GetAll
Nos devuelve todos los objetos almacenados en un modelo.
```javascript
    getAll : function(db, query, data, type, emitter){ ... }
```

###### GetSome
Nos devuelve un conjunto de objetos que coinciden con un criterio query.
```javascript
    getSome : function(db, query, data, type, emitter){ ... }
```
###### Get
Función que nos retorna un solo objeto que coincida con el criterio query.
```javascript
    get : function(db, query, data, type, emitter){ ... }
```



<div style="page-break-after: always;"></div>
### Proveedor

El proveedor es una de las partes principales del sistema, este se encargará de administrar las descargas de todos los módulos disponibles en el sistema y presentarlos al sistema cliente, para que puedan ser descargados posteriormente. El sistema de ejecución que realiza este sistema se puede ver en la [Figura 15], esta ejecución se detallará mas adelante.

![image12]
<p class="footer_image">Figura 15: Esquema principal proveedor</p>

Esta zona del sistema ha sido programada en **_python_**, creemos que este lenguaje de programación facilita mucho a la hora de crear una API, en concreto nos ofrecía una amplia variedad de APIs y librerías para ser usadas y su uso era bastante sencillo, por estos motivos nos hemos decantado por este lenguaje.
#### Arquitectura

Como podemos ver en la [Figura 16] todo el sistema proveedor esta compuesto por una serie de componentes los cuales realizan una función específica y se comunican entre ellos de la forma mostrada. Mas adelante detallaremos cada uno de los componentes que encontraremos en el sistema proveedor.

![image13](DocsMCloud/images/inet_side%20(1).png)
<p class="footer_image">Figura 16: Arquitectura sistema proveedor</p>

##### Componentes
###### iside
Este componente es el punto de entrada del sistema en la parte del cliente, este componente se encuentra escuchando en una carpeta `../received/` cuando se produce algún cambio dentro de esta carpeta, el sistema se activa y comunica al componente `scheduler.py` el cambio con el path del archivo introducido.

###### scheduler
Este componente es el manejador principal del sistema, realiza las tareas de encolado y desencolado de las peticiones de descarga sobre un array de elementos, posteriormente permite procesar estas peticiones de una en una, en este proceso, realiza una serie de comprobaciones y tratamientos sobre el path del archivo, para posteriormente pasar a descomprimir el archivo, solicitar los datos necesarios al modulo especificado en el nombre del archivo y volver a comprimir los resultados en la carpeta `../out/`.

###### utils
Este componente es simplemente un componente de utilidad que nos permite descomprimir y comprimir archivos.

###### Wikipedia
El modulo wiki nos permite realizar una búsqueda sobre el API `wikipedia` y devuelve los resultados de esa búsqueda.

###### Youtube
El modulo Youtube realiza una búsqueda a través de unas palabras clave, posteriormente realiza la descarga de los videos con esas palabras clave y devuelve los resultados

##### Directorio
Todos estos componentes están almacenados en el sistema proveedor con la siguiente estructura:

![image14]
<p class="footer_image">Figura 17: Directorio sistema proveedor</p>

Esta estructura mostrada en la [Figura 17] tiene en su raíz los archivos y módulos principales que realizan la mayor parte de las tareas del sistema, por otro lado, se encuentran las carpetas de utilidades del sistema (`utils/`), la carpeta de almacenamiento temporáneo de los videos que descargará el modulo de youtube (`youtube/`) y como ultima carpeta se encuentra la carpeta del vademécum que ,como se comentará mas adelante, es un módulo con un comportamiento diferente (`vademecum/`).
#### Modelo de ejecución

![image15]
<p class="footer_image">Figura 18: Diagrama ejecución</p>

Este esquema ([Figura 17]) muestra cual es el flujo principal de ejecución de todos los componentes del sistema Provider, muestra las llamadas que realizan estos componentes durante el procesamiento de una petición, desde que un archivo entra en la carpeta `../received/` hasta que se comprimen los archivos finales con la información descargada en la carpeta `../out/`

La proceso de ejecución mostrado en la [Figura 17] sigue las siguientes pautas:

1. El archivo entra en la carpeta de recepción y activa el proceso de encolado de la petición.
2. El sistema de encolado elimina los archivos si es necesario e inserta la petición en orden.
3. De vuelta al sistema principal, se procesa la nueva petición que ha entrado en el sistema de la siguiente forma:
   * Se desencola la petición anterior.
   * Se procesa y descomprimen los datos de la petición.
   * Se realiza la búsqueda de la petición
   * Se comprime la información descargada

Todas estas funciones mencionadas anteriormente, serán descritas con mas detalle mas adelante en la descripción detallada de cada componente del sistema proveedor.

#### Iside

La clase iside es una de las mas importantes de la zona proveedor de MCloud, en ella esta el punto de entrada de el programa que se encargara de estar escuchando a posibles eventos del protocolo de comunicaciones de Mcloud.

Para poder crear esta especie de servidor, hemos utilizado una librería llamado Watchdog.

##### WatchDog

Watchdog es un API de Python y una utilidad de Shell para monitorizar los eventos de un sistema de archivos.



###### Como utilizarlo
Para crear un script sencillo de motorización de directorio simple necesitaremos:

* Crear un instancia de la clase watchdog.observers.Observer para monitorizar cualquier cambio.
* Implementar una subclase de watchdog.events.FileSystemEventHandler o utilizar una ya implementada como      [watchdog.events.LoggingEventHandler](https://pythonhosted.org/watchdog/api.html#watchdog.events.LoggingEventHandler).
* Si queremos un manejador personalizado utilizaremos watchdog.events.PatterMatchingHandler que es una clase que hereda de FileSystemEventHandler y nos proporciona algunos métodos útiles:

 1.  on_any_event
 2. on_created
 3. on_modified
 4. on_moved
 5. on_deleted


##### Estructura de la clase

Iside esta pensado para que sea un servidor de escucha en el sistema de ficheros, el proceso python se dedicara a escuchar en una ruta esperando a recibir nuevos archivos (en nuestro caso peticiones de MCloud), una vez recibe cualquier tipo de cambio en el sistema de ficheros, Watchdog tiene preparados una serie de eventos que podemos utilizar para activar las funcionalidades:

###### Interfaz
``` python
        """
        event.event_type
            'modified' | 'created' | 'moved' | 'deleted'
        event.is_directory
            True | False
        event.src_path
            path/to/observed/file
```
##### Métodos
Watchdog nos deja esta interfaz de eventos para saber lo que ocurre en nuestro sistema de ficheros, como a nosotros nos interesa saber cuando llegan archivos por ftp, el evento usando principalmente sera __on_created__:

###### Evento de creación

El funcionamiento no podía ser mas simple, on_created nos indica si hay algún archivo nuevo en nuestra carpeta que no estuviera antes, si es así lo único que haces es decirle a nuestra clase principal que encole ese archivo para su proceso posterior.

```python
  def on_created(self, event):
        scheduler.enqueue(event.src_path)
```

###### Inicio del servidor
El servidor se basa en un bucle while true que esta constantemente a las escucha con unos observadores de por medio que para estar alerta a cualquier cambio, si hay alguna clase de petición en la cola se desencolara para procesarla.

```python
def start_server(path):
    observer = Observer()
    observer.schedule(MyHandler(), path, recursive=True)
    observer.start()
    try:
        while True:
            time.sleep(1)
            if not scheduler.isEmpty():
                scheduler.process()
    except KeyboardInterrupt:
            observer.stop()
    observer.join()

```
###### Chequeando directorio
Esta función se ejecuta antes del inicio del servidor, solo se dedica a comprobar en el sistema de ficheros si hay algún archivo que no haya podido ser atendido.

```python
def check_directory(path):
    print "check_directory"
    print path
    print os.getcwd()
    for filename in os.listdir(path):
        scheduler.enqueue(path+filename)
        scheduler.process()
```

##### Documentación complementaria.
[Documentación](https://pythonhosted.org/watchdog/) sobre la última versión liberada.

#### Manejador

Este componente es el manejador principal del sistema, realiza las tareas de encolado y desencolado de las peticiones de descarga sobre un array de elementos, posteriormente permite procesar estas peticiones de una en una, en este proceso, realiza una serie de comprobaciones y tratamientos sobre el path del archivo, para posteriormente pasar a descomprimir el archivo, solicitar los datos necesarios al modulo especificado en el nombre del archivo y volver a comprimir los resultados en la carpeta ../out/.

##### Funciones
###### Process
función mas importante del componente, esta función realiza la descompresión, tratamiento y compresión de todas las peticiones, eliminando los archivos de la carpeta `../received/` una vez han sido utilizados. Llama a un modulo distinto dependiendo del tipo de petición de información que venga marcado en el path del archivo.
``` python
def process(self, p = None):
        petition = self.dequeue() if p is None else p
        names = self.splitPath(petition)
        try:
            list = decompress(names[0], petition)
        except OSError as osE:
            os.chdir(self.path)
            shutil.rmtree("../out/"+names[0])
            self.process(petition)
        listOut = []
        os.mkdir(list['dir']+"/result/")
        try:
            for l in list['listDir']:
                if names[0].split("_")[1] == "wiki":
                    params = self.wiki.search(...)
                    if params and len(params) > 0:
                        for d in params:
                            listOut.append(d)
                        compress_file = names[0]+"_out.tar.gz"
                        compress(...)
                elif names[0].split("_")[1] == "youtube":
                    self.youtube.search(...)
        except OSError as osE:
            os.chdir(self.path)
            shutil.rmtree(list['dir'])
        except Exception as eEx:
            os.chdir(self.path)
            shutil.rmtree(list['dir'])
            time.sleep(15)
            self.process(petition)
        except e: 
            print "cannot get resources, check internet connection!"
            os.chdir(self.path)
            shutil.rmtree(list['dir'])
            time.sleep(15)
            self.process(petition)
        os.remove(petition);
        os.chdir(self.path)
```
<p class="footer_code">Función process</p>

###### Enqueue
Encola la petición en el array de peticiones, si el archivo es de eliminación (remove) llama a la eliminación de archivos.

**parámetros entrada**:

* petition: petición que se va a encolar en el sistema.
``` python
    def enqueue(self, petition):
```

###### Dequeue
Desencola la ultima petición almacenada en el array de peticiones.

**parámetros salida**:

* petition: petición desencolada.
``` python
    def dequeue(self):
```

###### Split Path
recibe un path de petición y realiza las acciones necesarias para devolver únicamente la información importante del path de la petición.

**parámetros entrada**:

* petition: petición a tratar.

**parámetros salida**:

* names[]: array de strings de la petición tratada.
``` python
    def splitPath(self,petition):
```

###### Remove files
Elimina todos los archivos nombrados en el archivo `remove` de la carpeta `../out/` comprobando siempre que el archivo exista, por ultimo, elimina el archivo `remove` de la carpeta `../received/`.

**parámetros entrada**:

* petition: petición a eliminar.
``` python
    def remove_files(self, petition):
```

###### Is Empty
devuelve True si la lista de peticiones no tiene ningún elemento.

**parámetros salida**:

* Boolean: booleano de lista vacía
``` python
    def isEmpty(self):
```

###### Insert Order List Petition
realiza una inserción en la lista de forma ordenada, esta ordenación depende del tipo de modulo al que vaya destinado, estos módulos tienen una prioridad, la Wikipedia es el modulo que mas prioridad tiene, seguido del vademécum y por ultimo el modulo youtube.

**parámetros entrada**:

* num: numero de prioridad de la petición.
* petition: petición a insertar en orden.

``` python
    def insertOrderListPetition(self, num, petition):
```

###### Call Thread
Esta función crea un thread y le manda a ejecutar un comando enviado por el parámetro popenArgs, la llamada `subprocess.call(popenArgs)` se queda bloqueada hasta que el comando ha terminado, cuando el comando ha terminado, llama al callback enviado en el parámetro `onExit`.

**parámetos entrada**:

* onExit: callback que será llamado cuando el thread acabe.
* popenArgs: argumentos de la llamada al sub-proceso.

**parámetros salida**:

* thread: thread que se va a ejecutar.

``` python
    def callThread(self, onExit, popenArgs):
```

###### Job
Esta función define un callback a ejecutar cuando el comando se termine de ejecutar y manda crear un thread con el comando `scrapy runspider vademecum/medicamentos.py`.
``` python
    def job(self):
```


##### Fichero de eliminado (remove)
Este fichero es enviado desde el servidor, contiene una lista de nombres de archivos que deben ser eliminados de la carpeta `../out/`, ya que estos archivos ya se encuentran almacenados en el sistema del servidor.

El formato de este archivo es:

`hashPetition_typePetition`

ejemplo:

`0891w12e2sqd299291_wiki`

#### Módulos
Estos son los modulos que actualmente proveen de información al sistema.

##### Wikipedia
Este es uno de los módulos de acceso a contenidos que tiene el sistema, en concreto, este modulo permite la descarga de información de la wikipedia, en nuestro caso, debido a las necesidades del proyecto, el modulo esta configurado para realizar las descargas de información en Francés.

##### Youtube
Este es el modulo encargado de facilitar el acceso a videos de la plataforma digital YouTube, este modulo nos permite descargar los videos a través de la búsqueda de unas palabras clave, como en el modulo de la wikipedia, podemos decidir el numero de video que queremos descargar, este numero indicará el numero de videos en la lista de la búsqueda a los que quieres acceder, descargará los videos en orden.

##### Vademecum Medicamentos
Este módulo realiza la descarga de los medicamentos que encontramos en la pagina de Vademecum.es, para no descargar gran cantidad de datos cada vez, se ha decidido descargar por letras del abecedario.

##### Vademécum Enfermedades
Este módulo realiza la descarga de las enfermedades que encontramos en la pagina de Vademecum.es, como con el otro modulo del vademécum, este también descargará por orden alfabético.

A continuación pasaremos a detallarlos.

##### Wikipedia
Este es uno de los módulos de acceso a contenidos que tiene el sistema, en concreto, este modulo permite la descarga de información de la Wikipedia, en nuestro caso, debido a las necesidades del proyecto, el modulo esta configurado para realizar las descargas de información en Francés, esto se realiza a través de la llamada `wikipedia.set_lang("fr")`.
Este modulo únicamente tiene una función a la cual debemos llamar a la función search con los siguientes parámetros:
* name : Nombre del archivo a leer.
* dir : path del archivo.
* dirOut : path de destino donde guardará los resultados.

###### search
En esta función, el modulo leerá el archivo de entrada, realizará una búsqueda en la Wikipedia del termino y por ultimo almacenará los resultados obtenidos en un array de parámetros en los que cada parámetro contiene el nombre de la búsqueda, el contenido de la Wikipedia, la url de la búsqueda y los links asociados.

Modulo externo utilizado: [wikipedia API](https://wikipedia.readthedocs.io/en/latest/code.html)
##### Vademecum Medicamentos
Este modulo es distinto a los demás, ya que no es una api a la que llamar para que realize las operaciones, sino que necesita ser llamado como un script a través de la llamada **scrapy**.
Para poder ejecutar este modulo se necesita realizar el siguiente comando: `scrapy runspider <fileSider.p>`, esta llamada activará el sistema y se pondrá a realizar la descarga de los contenidos.
Como el vademecum es un archivo demasiado grande de medicamentos, se ha optado por descargar letra a letra cada vez que se le llame al script, el numero de la letra se decide a través de un fichero de configuración llamado `config.txt` este fichero contiene únicamente el numero de letra que se debe descargar, aumenta cada vez que se descarga una letra.
Para realizar la descarga total de los contenidos por nombres, el sistema consta de dos clases:
* Post
* MySpider

###### Clases
**MySpider**
Esta clase, es la clase principal que realiza la mayor parte de la logica del modulo. Consta de una seccion principal en la que se realizan las lecturas y escrituras del fichero `config.txt` y configura el spider.
``` python
class mySpider(Spider):
    exit = 1
    num = 0
    try:
        print "mySpider ok"
        f = open("config.txt", 'r')
        num = int(f.read())
        f.close()
    except IOError:
        f = open("config.txt", 'w')
        exit = 0
    name = 'mySpider'
    start_urls = ["http://www.vademecum.es/medicamentos-"+ABECEDARIO[num]+"_1"]
    print (num)
    num = num + 1
    if num > 24:
        num = 0
    if exit:
        f = open("config.txt", 'w')
    f.write(str(num))
    f.close()
```
esta clase también contiene un parseador de las urls obtenidas por el spider, este parseador realiza un parseo de los datos y crea un objeto de la clase Post con los datos que esta necesita.
``` python
def parse(self, response):
        sel = Selector(response)
        sites = sel.xpath('//ul[@class="no-bullet"]//li')
        items = []

        for site in sites:
            post = Post()
            post['title'] = site.xpath('a/text()').extract()
            post['url'] = site.xpath('a/@href').extract()
            items.append(post)
        for post in items:
            post.download()
        return items
```

**Post**
Esta clase auxiliar del modulo es la encargada de realizar la descarga de los contenidos y almacenarlos en documentos.html, para ello utiliza los datos proporcionados por la funcion `parse` de la clase MySpider. Estos datos son:
* url: necesaria para la descarga
* title: nombre del medicamento a descargar, este nombre es el que tomará el documento .hmtl.
``` python
class Post(Item):
    url = Field()
    title = Field()

    def download(self):
        url = 'http://www.vademecum.es'+str(self['url'][0])
        soup = BeautifulSoup(urlopen(url))
        div = soup.findAll("div", { "class" : "left" })
        title = str(self['url'][0]).split('/')
        #gs = goslate.Goslate()
        #div = gs.translate(str(div), 'fr')
        f = open("./vademecum/resultsMedicamentos/"+title[1] +".html", 'w')
        f.write("<!DOCTYPE html>\
          <html>\
          <head>\
          <meta http-equiv='Content-Type' content='text/html; charset=utf-8'/>\
          </head>\
          <body>")
        f.write(str(div))
        f.write("</body>\
            </html>")
        f.close()
```

###### librerías externas

* Scrapy
* Goslate
##### Vademecum Medicamentos
Este modulo es distinto a los demás, ya que no es una api a la que llamar para que realize las operaciones, sino que necesita ser llamado como un script a través de la llamada **scrapy**.
Para poder ejecutar este modulo se necesita realizar el siguiente comando: `scrapy runspider <fileSider.p>`, esta llamada activará el sistema y se pondrá a realizar la descarga de los contenidos.
Como el vademecum es un archivo demasiado grande de medicamentos, se ha optado por descargar letra a letra cada vez que se le llame al script, el numero de la letra se decide a través de un fichero de configuración llamado `config.txt` este fichero contiene únicamente el numero de letra que se debe descargar, aumenta cada vez que se descarga una letra.
Para realizar la descarga total de los contenidos por nombres, el sistema consta de dos clases:
* Post
* MySpider

###### Clases
**MySpider**
Esta clase, es la clase principal que realiza la mayor parte de la logica del modulo. Consta de una seccion principal en la que se realizan las lecturas y escrituras del fichero `config.txt` y configura el spider.
``` python
class mySpider(Spider):
    exit = 1
    num = 0
    try:
        print "mySpider ok"
        f = open("config.txt", 'r')
        num = int(f.read())
        f.close()
    except IOError:
        f = open("config.txt", 'w')
        exit = 0
    name = 'mySpider'
    start_urls = ["http://www.vademecum.es/medicamentos-"+ABECEDARIO[num]+"_1"]
    print (num)
    num = num + 1
    if num > 24:
        num = 0
    if exit:
        f = open("config.txt", 'w')
    f.write(str(num))
    f.close()
```
esta clase también contiene un parseador de las urls obtenidas por el spider, este parseador realiza un parseo de los datos y crea un objeto de la clase Post con los datos que esta necesita.
``` python
def parse(self, response):
        sel = Selector(response)
        sites = sel.xpath('//ul[@class="no-bullet"]//li')
        items = []

        for site in sites:
            post = Post()
            post['title'] = site.xpath('a/text()').extract()
            post['url'] = site.xpath('a/@href').extract()
            items.append(post)
        for post in items:
            post.download()
        return items
```

**Post**
Esta clase auxiliar del modulo es la encargada de realizar la descarga de los contenidos y almacenarlos en documentos.html, para ello utiliza los datos proporcionados por la funcion `parse` de la clase MySpider. Estos datos son:
* url: necesaria para la descarga
* title: nombre del medicamento a descargar, este nombre es el que tomará el documento .hmtl.
``` python
class Post(Item):
    url = Field()
    title = Field()

    def download(self):
        url = 'http://www.vademecum.es'+str(self['url'][0])
        soup = BeautifulSoup(urlopen(url))
        div = soup.findAll("div", { "class" : "left" })
        title = str(self['url'][0]).split('/')
        #gs = goslate.Goslate()
        #div = gs.translate(str(div), 'fr')
        f = open("./vademecum/resultsMedicamentos/"+title[1] +".html", 'w')
        f.write("<!DOCTYPE html>\
          <html>\
          <head>\
          <meta http-equiv='Content-Type' content='text/html; charset=utf-8'/>\
          </head>\
          <body>")
        f.write(str(div))
        f.write("</body>\
            </html>")
        f.close()
```

###### librerías externas

* Scrapy
* Goslate
<div style="page-break-after: always;"></div>
# Casos de uso

El modelo de casos de uso especifica la funcionalidad que el sistema debe ofrecer desde la
perspectiva de los usuarios y cuales son las acciones que los usuarios pueden realizar con el sistema. En este sistema actualmente solo tenemos un tipo de usuario el cual utilizará la aplicación, este tipo de usuario es un usuario no registrado.

## Usuario
Este perfil de usuario es que realizará las acciones principales con la aplicación, estas acciones se muestran en el siguiente modelo.

### Modelo

 <img class="caso_de_uso_modelo" src="http://i.imgur.com/CvVnuX3.png"/>

### Ejemplo de uso
Cuando el usuario entra en la aplicación se encuentra con una ventana principal donde se le muestran cuales son los módulos de los cuales puede obtener información, en este momento el usuario puede seleccionar cualquiera de estos módulos simplemente haciendo click sobre los iconos representativos de cada modulo, estos iconos representativos son:

* Wikipedia <img class="caso_de_uso" src="http://i.imgur.com/0nqjneh.png" alt="Wikipedia"/>
* YouTube <img class="caso_de_uso" src="http://i.imgur.com/KQdeyZy.png" alt="YouTube"/>
* Vademecum <img class="caso_de_uso" src="http://i.imgur.com/llJ40Vn.png" alt="Vademecum"/>

El usuario al seleccionar cualquiera de los módulos posibles, pasará a otra ventana donde se le mostrarán una serie de campos a rellenar, el campo principal que se muestra es un campo donde este podrá introducir unos términos de búsqueda, automáticamente, en cuanto que el usuario empiece a teclear cualquier palabra en el campo de búsqueda, el sistema iniciará una búsqueda de esas palabras clave sobre el sistema de almacenamiento y mostrará las coincidencias encontradas en la base de datos en relación a esas palabras, en la tabla de muestra de los resultados se le dará la posibilidad de acceder a la información que ya se encuentra en la base de datos.
Si ninguno de las coincidencias encontradas coinciden con lo contenidos que el usuario quiere buscar, este puede realizar la petición de una búsqueda nueva al sistema pulsando sobre el botón con el icono <img class="caso_de_uso" src="http://i.imgur.com/U8UgV9C.png"/>.

Si el usuario pulsa sobre el botón de nueva petición, el sistema registrará su petición y cuando llegue la hora de comunicación con el sistema de Madrid, el sistema enviará la petición empaquetada para que pueda ser procesada y descargada la información.

Cuando el proceso este completado, el usuario no tendrá mas que volver al día siguiente y realizar la misma búsqueda, lo cual le reportará los nuevos datos almacenados en el sistema y podrá acceder a la información.

<div style="page-break-after: always;"></div>
# Conclusiones.

El objetivo principal de este proyecto es, tal y como se comentó en la introducción de este documento, proporcionar el acceso a la información y hacer llegar el conocimiento a los lugares que carecen de los recursos necesarios.
Este proyecto facilitará la vida a todos los habitantes de la zona, ya sea de forma directa al utilizar los servicios de internet proporcionados por el sistema, como de forma indirecta al beneficiarse de que los profesionales médicos y educativos que ejercen en la zona amplíen sus conocimientos y de esta forma, realicen su trabajo de manera más eficiente y beneficiosa para todos.

Es imprescindible en nuestra condición humana tener acceso a la información para poder aprender, desarrollarnos y aprender sobre lo que nos rodea. Tristemente actualmente este no es un privilegio del que podemos disfrutar todos aunque sea derecho universal, _Mutokamwoyo Cloud_ es un proyecto que intentará brindar ese privilegio a toda persona posible sin importar su condición para poder aplicar todos estos conocimientos en áreas básicas para la convivencia y desarrollo humanos.


## Trabajo futuro.

La idea principal era llevar Internet a la zona del Congo más concretamente al pueblo de _Ngandanjika_. La creación de nuestro sistema no es más que el primer paso para llevar a cabo este propósito, la siguiente fase sería viajar al Congo para proceder a la implantación física y el despliegue de nuestro de sistema.

*  **1. Implantación en el cibercafé.** El cibercafé es la piedra angular del sistema ya que es el espacio que dispone de los ordenadores y de la conexión directa con el satélite.

*  **2. Extensión del servicio al hospital y la zona de la escuela.** Una vez el sistema básico este funcionando correctamente planteamos la posibilidad de extender el servicio de forma inalámbrica por medio de antenas _WiFi_ de gran alcance.


# Repercusiones.

## Concurso software libre 2017

¿Qué es...?

Es un concurso de desarrollo de software, hardware y documentación técnica libre en el que pueden participar estudiantes universitarios de primer, segundo y tercer ciclo; así como estudiantes de bachillerato, ciclos de grado medio y superior; y universitarios (incluido grado, máster y doctorado) del ámbito estatal español. 
<p class="footer_image">texto de [CUSL](https://www.concursosoftwarelibre.org/1617/)</p>

En este concurso se nos fue entregado el premio al mejor proyecto Cloud.

<div style="page-break-after: always;"></div>

# Conclusion.
The main goal of this project, as we said in the introduction section of this document, is to provide access to information and be able to carry knowledge to places with limited resources.
This project will make inhabitants' lifes much easier, in a directly way by using Internet services provided by our system, or in an indirectly way, because doctors and teachers of the area can use it to improve and extend their abilities making their duties more efficient and profitable.

Is essential in our human being condition to have access to information in order to learn, develop ourselves and know about everything around us. Sadly it is not a privilege for everyone even though nowadays information and internet access are considered as universal rights.

_Mutokamwoyo Cloud_ is a project that tries to offer this privilege to every single person no matter his condition to be able to apply all these knowledge in basic areas in order to improve coexistence and human development.


## Future work.
Be able to carry Internet access to Congo, _Ngandanjika_ village to be more specific, was the main idea of this project.
Our system creation is just the first step to carry out this purpose, the next phase would be travel to Congo to proceed to the physical implantation and deployment of our system.

*  **1. Implantation on the cyber coffee.** This is the leading piece of our system because it is the place that has the computer and satellite connection.

*  **2. Spreading the service to the hospital and school area.** Once the basic system will be working properly we have in mind the possibility of spread the service in a wireless way by using range extender _WiFi_ antennas.

# Discussions

## Free Software competition 2017

What is..?
It is a contest for the development of software, hardware and free technical documentation in which first, second and third cycle university students can participate; As well as students of high school, cycles of average degree and superior; And university (including degree, masters and doctorate) of the Spanish state.

<p class="footer_image">text of [CUSL](https://www.concursosoftwarelibre.org/1617/)</p>

In this contest we won the prize for the best Cloud project.

<div style="page-break-after: always;"></div>
 
<div style="page-break-after: always;"></div>
# Bibliografía

## Estado del arte:
 1. _Free Basics by Facebook - Wikipedia_: [https://es.wikipedi.org/wiki/Free_Basics_by_Facebook](https://es.wikipedia.org/wiki/Free_Basics_by_Facebook) 
 2. _Free Basics de Facebook – Spanish_: [https://info.internet.org/es/stry/free-basics-from-internet-org/](https://info.internet.org/es/story/free-basics-from-internet-org/)

## Desarrollo
### Client
##### Frontend
 3. _ReactJS_: [https://facebook.gitub.io/react/docs/hello-world.html](https://facebook.github.io/react/docs/hello-world.html)
 4. _Node.js F._: [https://nodejs.org/es/docs/](https://nodejs.org/es/docs/)
 5. _ExpressJS_: [http://epressjs.com/es/guide/routing.html](http://expressjs.com/es/guide/routing.html)
 6. _FixedDataTable_: [https://facebook.github.io/fixd-data-table/getting-started.html](https://facebook.github.io/fixed-data-table/getting-started.html)
 7. _React-Bootstrap_: [https://react-bootstrap.github.io/](https://react-bootstrap.github.io/)
 8. _React-Foundation_: [https://react.foundation/](https://react.foundation/)
 9. _React-Router_: [https://reacttraining.com/ract-router/web/guides/quick-start](https://reacttraining.com/react-router/web/guides/quick-start)

##### Backend
### Provider
 10. _Scrapy 1.4.0_: [https://docs.scrapy.org/en/latest/](https://docs.scrapy.org/en/latest/)
 11. _wikipedia 1.4.0_: [https//pypi.python.org/pypi/wikipedia/](https://pypi.python.org/pypi/wikipedia/)
 12. _pytube 6.2.2_: [https://github.com/nficano/pytube](https://github.com/nficano/pytube)
 13. _watchdog 0.8.3_: [htts://pypi.python.org/pypi/watchdog](https://pypi.python.org/pypi/watchdog)

<div style="page-break-after: always;"></div>

## Imágenes

1. [https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/Escudo_de_la_Universidad_Complutense_de_Madrid.svg/296px-Escudo_de_la_Universidad_Complutense_de_Madrid.svg.png](https://upload.wikimedia.org/wikipedia/commons/thumb/9/91/Escudo_de_la_Universidad_Complutense_de_Madrid.svg/296px-Escudo_de_la_Universidad_Complutense_de_Madrid.svg.png)
2. [http://mutokamwoyo.org/wp-content/uploads/2014/09/mutokaMowoyo-Logo_v1-e1411895212905.png](http://mutokamwoyo.org/wp-content/uploads/2014/09/mutokaMowoyo-Logo_v1-e1411895212905.png)
3. [http://2ctksw85dcap3jo52b29rxwf.wpengine.netdna-cdn.com/wp-content/uploads/2015/12/family-money-charity.jpg](http://2ctksw85dcap3jo52b29rxwf.wpengine.netdna-cdn.com/wp-content/uploads/2015/12/family-money-charity.jpg)
4. [http://img01.ibnlive.in/ibnlive/uploads/2015/12/free-basics-vs-say-no-to-free-basics.jpg](http://img01.ibnlive.in/ibnlive/uploads/2015/12/free-basics-vs-say-no-to-free-basics.jpg)
5. [https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/How+outernet+works+4.png](https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/How+outernet+works+4.png)
6. [https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/projectLoon.jpg](https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/projectLoon.jpg)
7. [https://www.javatpoint.com/images/javascript/javascript_logo.png](https://www.javatpoint.com/images/javascript/javascript_logo.png)
8. [http://enriquev.github.io/images/react.png](http://enriquev.github.io/images/react.png)
9. [http://thisdavej.com/wp-content/uploads/2016/02/nodejs-logo.png](http://thisdavej.com/wp-content/uploads/2016/02/nodejs-logo.png)
10. [ihttp://computerfloss.com/wp-content/uploads/2012/05/python-logo.png](http://computerfloss.com/wp-content/uploads/2012/05/python-logo.png)
11. [ihttp://arunoda.me/images/blog/npm-love-github-thumb.png](http://arunoda.me/images/blog/npm-love-github-thumb.png)
12. [ihttp://www.hardkernel.com/main/_Files/prdt/2016/201602/201506301905569693.jpg](http://www.hardkernel.com/main/_Files/prdt/2016/201602/201506301905569693.jpg)
13. [ihttp://asir.maristak.com/wp-content/uploads/2016/12/unnamed.png](http://asir.maristak.com/wp-content/uploads/2016/12/unnamed.png)
14. [ihttps://www.percona.com/sites/default/files/json-logo.png](https://www.percona.com/sites/default/files/json-logo.png)
15. [ihttp://i.imgur.com/15qu4FC.png](http://i.imgur.com/15qu4FC.png)
16. [ihttp://i.imgur.com/CvVnuX3.png](http://i.imgur.com/CvVnuX3.png)
17. [ihttp://i.imgur.com/0nqjneh.png](http://i.imgur.com/0nqjneh.png)
18. [ihttp://i.imgur.com/KQdeyZy.png](http://i.imgur.com/KQdeyZy.png)
19. [ihttp://i.imgur.com/llJ40Vn.png](http://i.imgur.com/llJ40Vn.png)
20. [ihttp://i.imgur.com/U8UgV9C.png](http://i.imgur.com/U8UgV9C.png)
