# Arquitectura cliente

Como ya hemos comentado el cliente esta montado sobre Frameworks Javascript (explicaremos mas detalladamente las distintas partes de la zona cliente mas adelante), el siguiente diagrama nos muestra de forma general como funciona el flujo de llamadas y los distintos componentes que lo forman:

![esquema_cliente_soft](https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/client_soft_architecture.png)

En este esquema podemos apreciar:

#### GUI

Proceso (3000) creado con el bundler webpack que actua como interfaz de la aplicación, los usuarios clientes del sistema cloud podran lanzar peticiones HTTP (GET) sobre este proceso. En esta parte del código encontramos un enrutador para el proceso 3000 y modulos de interfaz grafica que desarrollaremos segun la necesidad.

Las peticiones recibidas por el puerto GUI 3000 son reenviadas de inmediato para el core o aceptadas en caso de que sea una peticion de cambiar de vista a el enrutador (routes.js)

#### Core

Proceso (3001) corriendo el motor nodejs que actua como backend de la aplicación, recibira peticiones reenviadas de la gui o peticiones normales HTTP. El core además de recibir peticiones tendra una arquitectura modular con componentes que realizaran la lógica necesaria de la aplicación cloud, pueden ser modulos de cualquier forma (acceso de discos o File system, comunicacion, manejo del so...).



Una vez sabido el comportamiento del sistema cliente vamos a explicar sus componentes de forma mas especifica.