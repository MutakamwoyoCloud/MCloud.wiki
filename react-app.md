# REACT-APP
El frontend se realizará en _ReactJS_ este librería de diseño basada en componentes nos proporciona una forma sencilla y rapida de realizar una aplicación web a traves del lenguaje _JavaScript_, para poder trabajar con esta librería de forma comoda, es conveniente tener instalado:
* Lo primero, un sistema de gestión de paquetes, en este caso hemos instalado [_npm_](https://www.npmjs.com/), este gestionador de paquetes nos permitirá instalar tanto librerías externas, como componentes externos de React.

* Por otro lado, para poder gestionar el enrutado de paquetes, hemos decidido instalar [_Browserify_](http://browserify.org/), este paquete nos permite realizar _require_ de cualquier modulo que tengamos instalado de forma rapida.

    `var [nombre] = require('nombreModulo');`
    `var [nombreComponente] = require('[nombreModulo]').[componente];`

* Por ultimo, como compilador, es necesario instalar [_Babel_](http://babeljs.io/), esto nos permitirá gestionar de forma eficiente nuestro codigo JavaScript.

## Componentes externos utilizados

* React-Foundation
* React-Fa
* Fixed-data-table
* jQuery

##Estructura de la aplicacion.

* **index**: Punto de entrada de la aplicacion.
* **Principal**: Pantalla principal donde se encuentran los botones iniciales.
* **Peticiones**: Pantalla de solicitud de una nueva busqueda en el sistema o al servidor, esta pantalla esta compuesta de dos paneles:
  1. **NameForm**: Panel donde se encuentra el formulario de peticion de nuevas busquedas.
      * Metodos: 
          1. `Render`: Devuelve el codigo HTML relacionado con el panel.
          2. `handleSubmit`:Realiza la peticion post de una nueva busqueda.
          3. `Constructor`: Realiza la creacion de la clase del panel.
  2. **Table**: Panel que muestra los datos almacenados en el sistema en referencia al elemento que se esta buscando.
      * Métodos:
          1. `Render`: Devuelve el codigo HTML relacionado con el panel.
          2. `Constructor`: Realiza la creacion de la clase del panel.

