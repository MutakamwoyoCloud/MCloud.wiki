<div style="page-break-after: always;"></div>

### Comunicacion

#### Abstraccion de FTP
![](http://asir.maristak.com/wp-content/uploads/2016/12/unnamed.png)

Ninguno de las dos zonas serviría para nada si no diseñamos un protocolo de comunicación para poder mantener el flujo de funcionamiento de MCloud.

En MCloud hemos optado por elegir FTP como la tecnología que se encuentra debajo nuestra que se encargue de transferir el mínimo numero de bytes de extremo a extremo.


Cita de Wikipedia:

_FTP (siglas en inglés de File Transfer Protocol, 'Protocolo de Transferencia de Archivos') en informática, es un protocolo de red para la transferencia de archivos entre sistemas conectados a una red TCP (Transmission Control Protocol), basado en la arquitectura cliente-servidor. Desde un equipo cliente se puede conectar a un servidor para descargar archivos desde él o para enviarle archivos, independientemente del sistema operativo utilizado en cada equipo._


#### Encapsulando la información
![](https://www.percona.com/sites/default/files/json-logo.png)



Desde que hemos hablado de hacer toda la parte cliente en el lenguaje javascript y con mongodb es evidente que un objeto de encapsulación como puede ser JSON era la respuesta evidente en cuanto a cualquier tipo de planteamiento que haga referencia a la forma de el envio de información.

En MCloud transmitiremos todo a base de JSON con la mínima información necesaria que sea posible. Finalmente para poder enviar la información de la manera mas optima posible se decidió empaquetar todo en el formato tar.gz, esta decision de diseño es debida a la escasa subida y bajada del que disponen las zonas clientes de MCloud.

#### Reglas

El conjunto de reglas que define nuestro protocolo es el siguiente:

##### Push

Operación de escritura sobre el proveedor, itera en orden sobre toda las peticiones que se encuentran disponibles y las envía al Proveedor para que este las pueda almacenar y posteriormente procesar.


##### Fetch
Operación que pregunta al proveedor por paquetes listos para descargar, nos asegura mantener el orden de peticiones según su relevancia a la hora de descargar paquetes.

##### Pull
Operación de bajada de datos, nos permite descargar del proveedor los distintos paquetes con toda la información necesaria, es necesario realizar antes la operación fetch para saber que paquetes y en que orden hay que descargar.

##### Flush
Final de la transacción MCloud de extremo a extremo, una vez que se ha hecho correctamente el intercambio de paquetes esta acción realiza un borrado de todos las peticiones o paquetes que sobran del protocolo de comunicación.

<div style="page-break-after: always;"></div>