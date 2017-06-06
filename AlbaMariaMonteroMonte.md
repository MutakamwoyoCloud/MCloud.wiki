
<div style="page-break-after: always;"></div>
## Alba Mária Montero Monte

<br>
<br>
<br>
<br>
<br>

### Investigación

Durante la fase inicial del proyecto, Alba al igual que el resto de sus compañeros, tuvieron que reunirse en varias ocasiones para concretar el diseño inicial del proyecto, al ser un proyecto en el que empezamos desde cero, necesitábamos dejar bien definidas tanto las funcionalidades principales como la arquitectura, una vez hecho esto decidimos dividir la investigación en las dos partes principales que hoy conforman nuestro proyecto, el lado del cliente, y el lado del servidor. 

También tuvimos una reunión con los miembros de la ONG _Project Ditunga_ en la que nos explicaron las características físicas y los medios estructurales de los que disponíasmos, a partir de esto Alba investigó sobre los posibles compoenentes hardware que necesitaríamos para poder cubir las necesidades de la implantación básica del sistema.

Alba junto a su compañero Juan empezaron a investigar la parte correspondiente al front-end, ella se centró en estudiar las posibilidades que ofrecía Angular 2, debido a su popularidad y las funcionalidades que ofrecía gracias a su diseño basado en componentes. Aunque finalmente decidimos optar por ReactJS, (investigado por Juan) ya que la release de Angular 2 habia salido apenas un mes antes y no aún no disponía de mucha documentación para poder trabajar con ella.

Una vez que decidimos que el lenguaje que utilizaríamos sería JavaScript Alba comenzó a investigar Unit Testing (test unitarios) que son pequeñas porciones de código ailados dentro de la aplicación utilizados para asegurar que el código JavaScript de esta funciona correctamente, por ejemplo Jasmine. 

También realizó investigaciones por parte de la zona del servidor, más concretamente sobre Python para poder crear un script que monitorizara cambios en una carpeta perteneciente al explorador de archivos, decidió utilizar Watchdog una API de Phyton que proporcionaba las funcionalidades que necesitabamos.

<br>
<br>
<br>

## Desarrollo

Después de nuestra fase de investigación, y una vez definidas las tecnologías que ibamos a utilizar en el proyecto, Alba comenzó a implementar funcionalidades dentro de la zona del proveedor, diseñando el script WatchDog que utilizaríamos en la zona cliente para detectar cuando se había recibido una petición nueva, también comenzó a desarrollar la idea del manejador encargado de gestionar las peticiones que llegaban a la zona del servidor aunque finalmente pasó esta tarea a su compañero Juan y ella se dedicó por entero a la parte del desarrollo front-end de la aplicación.

Cuando Alba comenzó con el desarrollo de la parte del front-end de la aplicación su compañero Juan ya había implementado la parte que se encargaba de la comunicación back-end con el lado del cliente, así que ella se dedicó a diseñar toda la parte de la interfaz gráfica diviéndola en los 4 módulos que componen el proyecto (Wikipedia, Vademecum, Youtube y el módulo de correo).

La parte más complicada llegó en el momento del routing para definir el flujo de trabajabo de cada módulo, ya que al tratarse de un modelo de SPA, no existen páginas físicas a las que asignar una url y así poder redirigir el contenido si no que, sobre una misma página dependiendo del contenido, la url tenía que ser distinta. 

Para poder llevar a cabo esta fase del desarrollo, Alba decidió instalar varios módulos que proporcionasen las funcionalidades necesarias, en el caso del enrutado react-router fue una pieza fundamental, también se han de destacar los módulos re react-fundation y reac-bootstrap para la creación de tablas y estilos.

Una vez terminado el diseño se encargó de realizar pruebas para comprobar que todo funcionaba correctamente antes de pasar a la fase de documentación.

<br>
<br>
<br>

<div style="page-break-after: always;"></div>

## Documentación

Durante la fase de investigación e implementación Alba recopiló mucha información que después se utilizaría para el desarrollo de la memoria y de la documentación perteneciente a la Wiki del Proyecto. 

Alba fue la encargada de gestionar la participación del proyecto en el concurso de software libre, lo cual le hizo recopilar gran cantidad de información y documentación sobre el proyecto ya que uno de los requisitos era el desarrollo de un blog, (https://mutakamwoyocloud.wordpress.com/) en el que se describieran las características principales del proyecto, motivación, objetivos, tecnologías utilizadas...

Para Alba esto fue muy beneficioso a la hora de ponerse a redactar la memoria del proyecto ya que gran parte del trabajo ya estaba realizado. 

En cuanto a la memoria, se encargó de toda la documentación relacionada con la tecnología utilizada en el front-end y la explicación de la interfaz gráfica de usuario, ya que es la parte del proyecto a la que ha dedicado la fase de implementación. 

Utilizando la información que recopiló anteriormente también realizó la introducción del proyecto, el resumen, las conclusiones, estado del arte, manual de usuario, capturas y diagramas varios, también en colaboración con el resto de compañeros la estructura del documento y aportaciones varias según iban surgiendo necesidades.
<<<<<<< 7f86f8ba8dcdb0854f4792a6c61dba6e399ed9d2


<div style="page-break-after: always;"></div>