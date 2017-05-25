## Modulo FTP (FTwrapper.js)

Dependencia: modulo FTP.
localizacion: ./MCloud/src/core

Funcionalidad de la parte backend del servidor (node) que se encargará de la parte cliente-servidor relativa al protocolo FTP necesario para enviar los paquetes con peticiones.


## Reference

### make_operations
```javascript
function make_operations(list){
  console.log("estoy dentro del directorio");
  console.dir(list);
}
```
Función que se llamará una vez la petición de **entrada** ftp tenga exito, en este caso lo único que haría es listar el contenido del sistema de ficheros de entrada de nuestro servidor ftp.

### Evento ready
```javascript
c.on('ready', function() {
  c.list(function(err, list) {
    if (err) throw err;
    make_operations(list);
    c.end();
  });
});
}
```
c es el objeto sacado de la dependencia ftp donde guardamos la estancia del cliente que accede al servidor.
Una vez que la conexion ftp se ha realizado con exito (cliente->servidor) la libreria ftp dispara un evento llamado "ready", esta es la definición de ese evento que ejecutara un callback pasado por parametro a list(callback), ese es el motivo de que la siguiente funcion que llamemos sea make_operations (solo se ejecutará una vez se realize la conexion), c.list() recibe como parametro el objeto list que contiene la lista de archivos/carpetas dentro del sistema de ficheros que se ha accedido

### send_info
```javascript
function send_info(){
  var options = {
    user:"",
    password:""
  };
  c.connect(options);
}
```
Esta es la funcion principal que enviara un objeto con los datos de conexión que requiere el servidor para conectarse tales como la password, el usuario...
