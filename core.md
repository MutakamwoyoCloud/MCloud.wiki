## Core
### Introduccion Nodejs
![](http://thisdavej.com/wp-content/uploads/2016/02/nodejs-logo.png)

Una vez explicada la interfaz de nuestra aplicacion falta el nucleo de esta. A el nucleo que proceso todo y es el corazon de la zona cliente lo llamamos Core.

El core de MCloud como ya sabemos tambien esta construido en javascript y debido al alto populismo y la cantidad de articulos que existen sobre el, el framework utilizado es NODEJS que nos deja unas nuevas librerias pontentes y fiables para trabajar con javascript de el lado del servidor.


#### Que es?

Node.js® es un entorno de ejecución para JavaScript construido con el motor de JavaScript V8 de Chrome. Node.js usa un modelo de operaciones E/S sin bloqueo y orientado a eventos, que lo hace liviano y eficiente. El ecosistema de paquetes de Node.js, npm, es el ecosistema mas grande de librerías de código abierto en el mundo.


### Estructura

Gracias a nuestro ecosistema nodeJS podemos hacer un desarrollo ligero y directo con un flujo de ejecucion controlado.

Las principales caracteristicas de nuestro core son:

##### Servidor Rest HTTP: server.js

Lo primero que buscamos en el cliente de este sistema es un proceso o servicio que atienda peticiones de los usuarios, lo mas sencillo para lograr esto es el ya bien conocido servidor HTTP, estas palabras en nodejs nos llevaron a Express una gran libreria que nos da justamente eso, los metodos necesarios para tener un servicio de escucha atendiendo peticiones de la manera mas ligera posible.

Este entonces es el primer modulo de nuestro core a partir de el funciona todo el sistema, este proceso escuchara por el puerto 3001 y se comunicara automaticamente con el puerto 3000 reservado para la GUI. 

El modulo consiste en un servicio de escucha http con los metodos para contestar a todas las posibles peticiones, al ser el comienzo de la ejecucion de el core se encargara tambien de crear el resto de modulos ademas de cargar posibles configuraciones.


#####








