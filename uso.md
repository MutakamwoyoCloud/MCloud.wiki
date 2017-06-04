## Anexo I: Manual de usuario.

Dado que el uso de nuestra aplicación va dedicado a un grupo de usuarios que no tienen mucha relación con la tecnología optamos por un diseño de interfaz de usuario que fuera muy simple e intuitivo, donde las funcionalidades básicas que pretendemos proporcionar sean sencillas y la navegación a través de la aplicación sea rápida de manera que no sea necesario tener un amplio conocimiento de la misma.

A continuación pasamos a describir el flujo completo para realizar una petición al módulo Wikipedia.

Primero entramos en la página principal de la aplicación.

<img class="pag_ppal" src="DocsMCloud/images/principal.jpg"/>  
<p class="footer_image">Figura AII.1 </p>

Seleccionamos el icono que corresponde a la Wikipedia y acto seguido nos redirigirá a la página que contiene el formulario para solicitar las peticiones del contenido.

<img class="pag_ppal" src="DocsMCloud/images/principal.jpg"/>  
<p class="footer_image">Figura AII.2 </p>

Una vez en la página del formulario simplemente tendremos que escribir en el campo search la información que queramos obtener, teniendo la posibilidad de elegir el número de resultados distintos que queremos que se descarguen (por defecto 1) introduciéndolo en el campo proporcionado. 

A medida que escribirmos en el campo de búsqueda, si existen resultados relacionados apaparecerá en la parte inferior de la página una tabla mostrando dichos contenidos [Figura AII.3], si no es el caso, simplemente basta con pulsar el botón de envío para que se procese la petición, cuando esto ocurra, se mostrará un mensaje de confirmación al usuario.

<img class="pag_ppal" src="DocsMCloud/images/react/busqueda_tabla.png"/>  
<p class="footer_image">Figura AII.3 </p>

Junto a cada fila de la tabla de resultados relacionados que contiene la descripción encontramos un botón "leer", si el usuario lo pulsa será redirigido a la página que contiene el resultado seleccionado.

<img class="pag_ppal" src="DocsMCloud/images/react/resultado_wiki.png"/>  
<p class="footer_image">Figura AII.4 </p>

Como el funcionamiento de los módulos Youtube y Vademecum es prácticamente el mismo, vamos a pasar a decribir el módulo correo, ya que su funcionamiento en nada se asemeja con el resto.

Partiendo otra vez de la pantalla principal en la que se muestran los cuatro módulos [Figura AII.1] esta vez pulsaremos sobre el icono del módulo de correo. 

Una vez en el módulo, lo que se nos presenta, es la bandeja de entrada de correos del usuario. [Figura AII.5].

<img class="pag_ppal" src="DocsMCloud/images/react/noSelected.png"/>  
<p class="footer_image">Figura AII.5 </p>

Si seleccionamos un correo de la lista,por ejemplo el primero,  aparecerá en la parte inferior el correo seleccionado junto con los datos del del emisor, receptor y asunto.

<img class="pag_ppal" src="DocsMCloud/images/react/selected.png"/>  
<p class="footer_image">Figura AII.6 </p>

Si observamos la parte superior de la página, justo encima de la tabla de correos recibidos, encontramos un botón que pone "Nuevo correo", si lo pulsamos, aparecerá en la parte inferior de la página un formulario para enviar un nuevo correo.

<img class="pag_ppal" src="DocsMCloud/images/react/nuevo_correo.png"/>  
<p class="footer_image">Figura AII.7 </p>

Simplemente tenemos que rellenar los campos del formulario y pulsar el botón "Enviar" que se encuentra al final del mismo para enviar el nuevo correo.



