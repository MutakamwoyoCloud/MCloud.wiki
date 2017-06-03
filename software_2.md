
## 3.1 Software

Al consistir en un proyecto cloud podría decirse que la parte software y la parte hardware son las dos de igual importancia. Sin embargo, como en este proyecto de fin de grado estamos **implementando nosotros mismos** el software que vamos a utilizar y escribiéndolo de cero, supone una carga de trabajo mucho mayor.

Para ello, un controlador de versiones es indispensable, nosotros hemos utilizado **GIT** hemos alojado todo el código en [https://github.com/MutakamwoyoCloud](https://github.com/MutakamwoyoCloud) y hemos aprovechado las diferentes herramientas que proporciona GitHub y el poderoso controlador de versiones GIT para organizar todo el desarrollo.

Una vez elegido el hosting, y el sistema controlador de versiones nos toca pensar en Frameworks y lenguajes, en MCloud nos hemos decidido por usar Python y JavaScript como lenguajes principales:


### Javascript
![](https://www.javatpoint.com/images/javascript/javascript_logo.png)
<p class="footer_image">Imagen 7</p>

Por lo popular que es y la facilidad que tiene para el desarrollo open source, nos permite tener una fuente de documentación muy amplia ademas de una variedad de frameworks muy buena.

Con él hemos decidido usar famosos frameworks como pueden ser **Node** o **React**, hablaremos sobre ellos desde un punto de vista más técnico en las secciones correspondientes de la _zona cliente_.

#### ReactJS.
                         
.![React](http://enriquev.github.io/images/react.png)         
<p class="footer_image">Imagen 8</p>


El frontend está desarrollado con _ReactJS_ una librería  _JavaScript_ para el diseño de interfaces de usuario con un diseño modular basado en componentes. En lugar de escribir densos archivos de código podemos escribir varios trozos más pequeños y reutilizables, esto nos proporciona una forma sencilla y rápida de desarrollar aplicaciones de una sola página (SPA).

##### Características principales de ReactJS.

**JSX** es una extensión de _JavaScript_ que fue escrita para ser utilizada con React. Su sintaxis muy parecida a HTML. Cuando decimos que _JSX_ es una extensión de _JavaScript_ quiere decir que no es un _JavaScript_ válido, los navegadores no pueden leerlo. Si un fichero _JavaScript_ contiene _JSX_ entonces este debe compilarse. Esto significa que antes de llegar al navegador un compilador traduce el JSX a JavaScript.

**SPA**(aplicaciones de una sola página). Como su propio nombre indica es una aplicación en la que todo el contenido y las vistas son cargadas en la misma página. Esto rompe con la arquitectura y la forma de construir aplicaciones web a la que estábamos acostumbrados en las que por cada cambio que se hacía el navegador mostraba un página diferente.
Las [_SPA_](https://es.wikipedia.org/wiki/Single-page_application) no sólo permiten mejorar la experiencia de usuario si no que permiten un mantenimiento más sencillo y una reducción significativa en cuanto al almacenamiento de datos.

**VIRTUAL DOM** La manipulación del [_DOM_](https://es.wikipedia.org/wiki/Document_Object_Model) (Document Object Model) es la arteria principal de las web interactivas. Desgraciadamente es también mucho más lento que la mayoría de las operaciones _JavaScript_ ya que la mayoría de _frameworks_ lo actualizan más de lo necesario. Aquí es donde React hace su magia. Podríamos considerar el _DOM VIRTUAL_ de React como una copia ligera del _DOM_. Cuando un elemento se renderiza el VIRTUAL DOM se actualiza completamente y React lo compara con el DOM real actualizando únicamente los elementos del _DOM_ que han cambiado.

**ROUTING** Cuando desarrollamos una _SPA_ la parte difícil llega cuando hablamos del enrutado ya que sólo existe una página y lo único que cambia es el contenido, debemos asegurarnos de que la url que mostramos en barra de direcciones se corresponde con el contenido y el botón de atrás de la navegación funciona correctamente. Necesitamos mapear las url a páginas que no son físicas, si no a componentes de vista. Para ello hacemos uso de _ReactRouer_ librería de _JavaScript_.

#### Nodejs
![](http://thisdavej.com/wp-content/uploads/2016/02/nodejs-logo.png)
<p class="footer_image">Imagen 9</p>

Una vez explicada la interfaz de nuestra aplicación falta el núcleo de esta. Al núcleo que procesa todo y es el corazón de la zona cliente lo llamamos Core.

El core de MCloud como ya sabemos también esta construido en _JavaScript_ y debido al alto populismo y la cantidad de artículos que existen sobre el, el framework utilizado es _NodeJS_ que nos deja unas nuevas librerías pontentes y fiables para trabajar con _JavaScript_ del lado del servidor.


##### Que es?

Node.js® es un entorno de ejecución para JavaScript construido con el motor de JavaScript V8 de Chrome. Node.js usa un modelo de operaciones E/S sin bloqueo y orientado a eventos, que lo hace liviano y eficiente. El ecosistema de paquetes de Node.js, npm, es el ecosistema mas grande de librerías de código abierto en el mundo.

### Python
![](http://computerfloss.com/wp-content/uploads/2012/05/python-logo.png)
<p class="footer_image">Imagen 10</p>

Elegimos Python por ser un lenguaje simple, muy fácil de leer, algo muy relevante en un proyecto de software libre. Además al ser un lenguaje tan popular al igual que  _JavaScript_ nos da la posibilidad de tener una fuente de documentación muy amplia.

Con él hemos usado librerías como Watchdog, o APIs para poder sacar información mas fácilmente de Wikipedia, hablaremos de ellas en sus correspondientes capítulos.

### Software Libre y gestión de librerías externas

En Mutokamwoyo Cloud creemos en el modelo de software libre, y sobre todo para un tipo de proyecto donde la caridad y ayudar a los demás es lo mas importante. Este paradigma comunitario encaja totalmente con nuestro proyecto y nos ayuda a la hora de trabajar, ya que podemos aprovechar todas las características de github y dejamos el código libre para que cualquier persona pueda colaborar en el proyecto de la forma que quiera.

Otra de las características mas importantes del software libre que hemos podido aprovechar es la compartición de código, gracias a gente que tiene la misma visión que nosotros a la hora de construir software, hemos podido usar alguna librería externa junto con dos gestores de paquetes principales:

#### NPM
![](http://arunoda.me/images/blog/npm-love-github-thumb.png)
<p class="footer_image">Imagen 11</p>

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