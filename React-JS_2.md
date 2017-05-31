## Cliente

## Estructura de la aplicación.

La aplicación corre sobre el puerto 3000, React se encarga de dejarnos una arquitectura que nos permite definir módulos visuales para poder representar la interfaz de la aplicación.

Su desarrollo es imprescindible ya que es la manera que tiene el usuario de mandar instrucciones al core de MCloud como podemos ver en el diagrama que se nos muestra en la [figura 6], tiene un diseño muy básico que satisfaga a pantallas de baja resolución.

![architecture](http://i.imgur.com/3fe2Q4k.png)
<p class="footer_image">Figura 6</p>

* **Index**: Punto de entrada de la aplicación. (SPA)
* **Principal**: Pantalla principal donde se encuentran los botones iniciales.
* **Peticiones**: Pantalla de solicitud de una nueva búsqueda en el sistema o al servidor, esta pantalla esta compuesta de dos componentes:
  1. **NameForm**: Componente donde se encuentra el formulario de petición de nuevas búsquedas.

  2. **Table**: Componente que muestra los datos almacenados en el sistema en referencia al elemento que se esta buscando.
     
  3. **Result**: Pantalla que muestra el contenido de resultado seleccionado de la tabla.
     
* **Correo**: Pantalla en la que podemos visualizar la bandeja de correos y enviar uno nuevo.
     
## Componentes externos utilizados

* React-Foundation
* React-Fa
* React-Router
* React-DOM
* React_Notification-System
* Fixed-data-table
* jQuery