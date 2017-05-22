# Introducción a ReactJS.
                         
.![React](http://enriquev.github.io/images/react.png)         


El frontend está desarrollado con _ReactJS_ una librería  _JavaScript_ para el diseño de interfaces de usuario con un diseño modular basado en componentes. En lugar de escribir densos archivos de código podemos escribir varios trozos más pequeños y reutilizables, esto nos proporciona una forma sencilla y rápida de desarrollar aplicaciones de una sola página (SPA).

## Características principales de ReactJS.

**_JSX_** es una extensión de _JavaScript_ que fue escrita para ser utilizada con React. Su sintaxis muy parecida a HTML. Cuando decimos que _JSX_ es una extensión de _JavaScript_ quiere decir que no es un _JavaScript_ válido, los navegadores no pueden leerlo. Si un fichero _JavaScript_ contiene _JSX_ entonces este debe compilarse. Esto significa que antes de llegar al navegador un compilador traduce el JSX a JavaScript.

**_SPA_**(aplicaciones de una sóla página). Como su propio nombre indica es una aplicación en la que todo el contenido y las vistas son cargadas en la misma página. Esto rompe con la arquitectura y la forma de construir aplicaciones web a la que estábamos acostumbrados en las que por cada cambio que hacía que el navegador mostrara un página diferente.
Las [_SPA_](https://es.wikipedia.org/wiki/Single-page_application) no sólo permiten mejorar la experiencia de usuario si no que permiten un mantenimiento más sencillo y una reducción significativa en cuanto al almacenamiento de datos.

**_VIRTUAL DOM_** La manipulación del [_DOM_](https://es.wikipedia.org/wiki/Document_Object_Model) (Document Object Model) es la arteria principal de las web interactivas. Desgraciadamente es también mucho más lento que la mayoría de las operaciones _JavaScript_ ya que la mayoría de _frameworks_ lo actualizan más de lo necesario. Aquí es donde React hace su magia. Podríamos considerar el _DOM VIRTUAL_ de React como una copia ligera del _DOM_. Cuando un elemento se renderiza el VIRUTAL DOM se actualiza completamente y React lo compara con el DOM real actualizando únicamente los elementos del _DOM_ que han cambiado.

**_ROUTING_** Cuando desarrollamos una _SPA_ la parte difícil llega cuando hablamos del enrutado ya que sólo existe una página y lo único que cambia es el contenido, debemos asegurarnos de que la url que mostramos en barra de direcciones se corresponde con el contenido y el botón de atrás de la navegación funciona correctamente. Necesitamos mapear las url a páginas que no son físicas, si no a componentes de vista. Para ello hacemos uso de _ReactRouer_ librería de _JavaScript_
 
## Instalaciones necesarias.

* Lo primero, un sistema de gestión de paquetes, en este caso hemos instalado [_npm_](https://www.npmjs.com/), este gestionador de paquetes nos permitirá instalar tanto librerías externas, como componentes externos de React.

* Por otro lado, para poder gestionar el enrutado de paquetes, hemos decidido instalar [_Browserify_](http://browserify.org/), este paquete nos permite realizar _require_ de cualquier modulo que tengamos instalado de forma rapida.
```javascript
    var [nombre] = require('nombreModulo');
    var [nombreComponente] = require('[nombreModulo]').[componente];
```
* Por ultimo, como compilador, es necesario instalar [_Babel_](http://babeljs.io/), como hemos mencionado anteriormente necesitamos traducir el código JSX a JavaScript para que pueda ser interpretado por el navegador.

## Componentes externos utilizados

* React-Foundation
* React-Fa
* React-Router
* React-DOM
* React_Notification-System
* Fixed-data-table
* jQuery

## Estructura de la aplicación.


![architecture](http://i.imgur.com/3fe2Q4k.png)



* **Index**: Punto de entrada de la aplicación. (SPA)
* **Principal**: Pantalla principal donde se encuentran los botones iniciales.
* **Peticiones**: Pantalla de solicitud de una nueva búsqueda en el sistema o al servidor, esta pantalla esta compuesta de dos componentes:
  1. **NameForm**: Panel donde se encuentra el formulario de petición de nuevas búsquedas.
      * Métodos: 
          1. `render`: Devuelve el codigo HTML relacionado con el componente.
          2. `handleSubmit`:Realiza la peticion post de una nueva búsqueda.
          3. `constructor`: Realiza la creacion de la clase del componente.
          4. `componentDidMount`: Muestra notificaciones sobre el éxito o fracaso de la solicitud de nuevas peticiones.
  2. **Table**: Panel que muestra los datos almacenados en el sistema en referencia al elemento que se esta buscando.
      * Métodos:
          1. `render`: Devuelve el codigo HTML relacionado con el componente.
          2. `constructor`: Realiza la creacion de la clase del componente.
          3. `handleSubmit`: Carga el contenido de la fila seleccionada de la tabla y direcciona a la ventana _Result_. 
  3. **Result**: Pantalla que muestra el contenido de resultado seleccionado de la tabla.
      * Métodos:
          1. `render`: Devuelve el codigo HTML relacionado con el componente.
          2. `constructor`:  Realiza la creación de la clase del componente.

* **Correo**: Pantalla en la que podemos visualizar la bandeja de correos y enviar uno nuevo.
     
  