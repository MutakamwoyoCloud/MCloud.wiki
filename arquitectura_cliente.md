
#### 3.3.2.1 Arquitectura cliente

Como ya hemos comentado, el cliente esta montado sobre _Frameworks_ _JavaScript_ (explicaremos más detalladamente las distintas partes de la zona cliente en las próximas secciones), el siguiente diagrama [figura 10] nos muestra de forma general como funciona el flujo de llamadas y los distintos componentes que lo forman:

![image8]
<p class="footer_image">Figura 10: Diagrama clases zona cliente</p>

En este esquema podemos apreciar:

##### GUI

Proceso (3000) creado con el bundler webpack que actúa como interfaz de la aplicación, los usuarios clientes del sistema cloud podrán lanzar peticiones HTTP (GET) sobre este proceso. En esta parte del código encontramos un router para el proceso 3000 y módulos de interfaz gráfica que desarrollaremos según la necesidad.

Las peticiones recibidas por el puerto _GUI_ 3000 son reenviadas de inmediato para el core o aceptadas en caso de que sea una petición de cambiar de vista a el router (routes.js)

##### Core

Proceso (3001) corriendo el motor _Nodejs_ que actúa como _back-end_ de la aplicación, recibirá peticiones reenviadas de la GUI o peticiones normales HTTP. El core además de recibir peticiones, tendrá una arquitectura modular con componentes que realizaran la lógica necesaria de la aplicación cloud, pueden ser módulos de cualquier forma (acceso de discos o File system, comunicación, manejo del so...).

Una vez conocido el comportamiento del sistema cliente vamos a explicar sus componentes de forma más específica.
