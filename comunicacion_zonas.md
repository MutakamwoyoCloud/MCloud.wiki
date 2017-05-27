## Comunicacion

#### Abstraccion de FTP
![](https://serv3.raiolanetworks.es/wp-content/uploads/filezillamanual1.jpg)

Ninguno de las dos zonas serviria para nada si no diseñamos un protocolo de comunicacion para poder mantener el flujo de funcionamiento de MCloud.

En MCloud hemos optdao por elegir FTP como la tecnologia que se encuentra debajo nuestra que se encargue de transferir el minimo numero de bytes de extremo a extremo.


Cita de Wikipedia:

_FTP (siglas en inglés de File Transfer Protocol, 'Protocolo de Transferencia de Archivos') en informática, es un protocolo de red para la transferencia de archivos entre sistemas conectados a una red TCP (Transmission Control Protocol), basado en la arquitectura cliente-servidor. Desde un equipo cliente se puede conectar a un servidor para descargar archivos desde él o para enviarle archivos, independientemente del sistema operativo utilizado en cada equipo._


#### Encapsulando la informacion
![](https://www.percona.com/sites/default/files/json-logo.png)



Desde que hemos hablado de hacer toda la parte cliente en el lenguaje javascript y con mongodb es evidente que un objeto de encapsulacion como puede ser JSON era la respuesta evidente en cuanto a cualquier tipo de planteamiento que haga referencia a la forma de el envio de informacion.

En MCloud transmitiremos todo a base de JSON con la minima informacion necesaria que sea posible. Finalmente para poder enviar la informacion de la manera mas optima posible se decidio empaquetar todo en el formato tar.gz, esta decision de diseño es debida a la escasa subida y bajada del que disponen las zonas clientes de MCloud.

### Reglas

El conjunto de reglas que define nuestro protocolo es el siguiente:

#### Push

Operacion de escritura sobre el proovedor, itera en orden sobre toda las peticiones que se encuentran disponibles y las envia al Proovedor para que este las pueda almacenar y posteriormente procesar.


#### Fetch
Operacion que pregunta al proovedor por paquetes listos para descargar, nos asegura mantener el orden de peticiones segun su relevancia a la hora de descargar paquetes.

#### Pull
Operacion de bajada de datos, nos permite descargar del proovedor los distintos paquetes con toda la informacion necesaria, es necesario realizar antes la operacion fetch para saber que paquetes y en que orden hay que descargar.

#### Flush
Final de la transaccion MCloud de extremo a extremo, una vez que se ha hecho correctamente el intercambio de paquetes esta accion realiza un borrado de todos las peticiones o paquetes que sobran del protocolo de comunicacion.

####