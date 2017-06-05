
#### 3.3.2.2 GUI

##### Funcionamiento básico

El front-end de una aplicación suele ser muy característico, en nuestro caso hemos tenido que usar alguna librería externa que se encargue del análisis de código para poder hacer todo correctamente.

Para poder gestionar el enrutado de paquetes, hemos decidido instalar [_Browserify_](http://browserify.org/), este paquete nos permite realizar _require_ de cualquier modulo que tengamos instalado de forma rápida.
```javascript
    var [nombre] = require('nombreModulo');
    var [nombreComponente] = require('[nombreModulo]').[componente];
```
* Por último, como compilador, es necesario instalar [_Babel_](http://babeljs.io/), como se mencionó en la _sección 3.1_ más concretamente en el apartado de _ReactJS_ necesitamos traducir el código JSX a JavaScript para que pueda ser interpretado por el navegador.


##### Estructura de la aplicación.

La aplicación corre sobre el puerto 3000, React se encarga de dejarnos una arquitectura que nos permite definir módulos visuales para poder representar la interfaz de la aplicación.

Su desarrollo es imprescindible ya que es la manera que tiene el usuario de mandar instrucciones al core de MCloud, como podemos ver en el diagrama que se nos muestra en la [figura 10], hemos escogido un diseño muy básico que satisfaga a pantallas de baja resolución.

![image9]
<p class="footer_image">Figura 10: Estructura Zona cliente</p>

* **Index**: Punto de entrada de la aplicación. (SPA)
* **Principal**: Pantalla principal donde se encuentran los botones iniciales.
* **Peticiones**: Pantalla de solicitud de una nueva búsqueda en el sistema o al servidor, esta pantalla esta compuesta de dos componentes:
  1. **NameForm**: Componente donde se encuentra el formulario de petición de nuevas búsquedas.

  2. **Table**: Componente que muestra los datos almacenados en el sistema en referencia al elemento que se esta buscando.
     
  3. **Result**: Pantalla que muestra el contenido de resultado seleccionado de la tabla.
     
* **Correo**: Pantalla en la que podemos visualizar la bandeja de correos y enviar uno nuevo.
     
<div style="page-break-after: always;"></div>
##### Componentes externos utilizados

* React-Foundation
* React-Fa
* React-Router
* React-DOM
* React_Notification-System
* Fixed-data-table
* jQuery
