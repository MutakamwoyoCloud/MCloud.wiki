
<div style="page-break-after: always;"></div>

# Capítulo 4: Casos de uso 

El modelo de casos de uso especifica la funcionalidad que el sistema debe ofrecer desde la perspectiva de los usuarios y cuales son las acciones que los usuarios pueden realizar con el sistema. En este sistema actualmente sólo tenemos un tipo de usuario el cual utilizará la aplicación, este tipo de usuario es un usuario no registrado.

## Usuario
Este perfil de usuario es que realizará las acciones principales con la aplicación, estas acciones se muestran en el siguiente modelo.

### Modelo

 <img class="caso_de_uso_modelo" src="http://i.imgur.com/CvVnuX3.png"/>
 <p class=footer_image>Imagen 16</p>

### Ejemplo de uso
Cuando el usuario entra en la aplicación se encuentra con una ventana principal donde se le muestran cuales son los módulos de los cuales puede obtener información, en este momento el usuario puede seleccionar cualquiera de estos módulos simplemente haciendo click sobre los iconos representativos de cada módulo, estos iconos representativos son:

* Wikipedia <img class="caso_de_uso" src="http://i.imgur.com/0nqjneh.png" alt="Wikipedia"/>
* YouTube <img class="caso_de_uso" src="http://i.imgur.com/KQdeyZy.png" alt="YouTube"/>
* Vademecum <img class="caso_de_uso" src="http://i.imgur.com/llJ40Vn.png" alt="Vademecum"/>

El usuario al seleccionar cualquiera de los módulos posibles, pasará a otra ventana donde se le mostrarán una serie de campos a rellenar, el campo principal que se muestra es un campo donde este podrá introducir unos términos de búsqueda, automáticamente, en cuanto que el usuario empiece a teclear cualquier palabra en el campo de búsqueda, el sistema iniciará una búsqueda de esas palabras clave sobre el sistema de almacenamiento y mostrará las coincidencias encontradas en la base de datos en relación a esas palabras, en la tabla de muestra de los resultados se le dará la posibilidad de acceder a la información que ya se encuentra en la base de datos.
Si ninguno de las coincidencias encontradas coinciden con lo contenidos que el usuario quiere buscar, este puede realizar la petición de una búsqueda nueva al sistema pulsando sobre el botón con el icono <img class="caso_de_uso" src="http://i.imgur.com/U8UgV9C.png"/>.

Si el usuario pulsa sobre el botón de nueva petición, el sistema registrará su petición y cuando llegue la hora de comunicación con el sistema de Madrid, el sistema enviará la petición empaquetada para que pueda ser procesada y descargada la información.

Cuando el proceso este completado, el usuario no tendrá mas que volver al día siguiente y realizar la misma búsqueda, lo cual le reportará los nuevos datos almacenados en el sistema y podrá acceder a la información.

<div style="page-break-after: always;"></div>