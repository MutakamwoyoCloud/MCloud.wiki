
# Arquitectura cliente

Como ya hemos comentado el cliente esta montado sobre Frameworks Javascript (explicaremos mas detalladamente las distintas partes de la zona cliente mas adelante), el siguiente diagrama [figura 5] nos muestra de forma general como funciona el flujo de llamadas y los distintos componentes que lo forman:

![esquema_cliente_soft](DocsMCloud/images/client_soft_architecture.png)
<p class="footer_image">Figura 5</p>

En este esquema podemos apreciar:

#### GUI

Proceso (3000) creado con el bundler webpack que actúa como interfaz de la aplicación, los usuarios clientes del sistema cloud podrán lanzar peticiones HTTP (GET) sobre este proceso. En esta parte del código encontramos un router para el proceso 3000 y módulos de interfaz gráfica que desarrollaremos según la necesidad.

Las peticiones recibidas por el puerto GUI 3000 son reenviadas de inmediato para el core o aceptadas en caso de que sea una petición de cambiar de vista a el router (routes.js)

#### Core

Proceso (3001) corriendo el motor nodejs que actúa como backend de la aplicación, recibirá peticiones reenviadas de la GUI o peticiones normales HTTP. El core además de recibir peticiones tendrá una arquitectura modular con componentes que realizaran la lógica necesaria de la aplicación cloud, pueden ser modulos de cualquier forma (acceso de discos o File system, comunicación, manejo del so...).

Una vez sabido el comportamiento del sistema cliente vamos a explicar sus componentes de forma mas especifica.
