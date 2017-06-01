
##### FTP

Dependencia: modulo FTP.

Funcionalidad de la parte backend del servidor (node) que se encargará de la parte cliente-servidor relativa al protocolo de comunicaciones necesario para enviar los paquetes con peticiones.

Es el responsable de la implementación de las distintas funcionalidades de nuestro protocolo de comunicacones sobre ftp:
```javascript
var action = {
    idle : 0,
    push : 1,
    pull : 2,
    fetch : 3,
    flush : 4
};

```
###### Métodos principales

**make_operations**
```javascript
function make_operations(list){
  console.log("estoy dentro del directorio");
  console.dir(list);
}
```
Función que se llamará una vez la petición de **entrada** ftp tenga éxito, en este caso lo único que haría es listar el contenido del sistema de ficheros de entrada de nuestro servidor ftp.

**Evento ready**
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
Una vez que la conexión ftp se ha realizado con éxito (cliente->servidor) la librería ftp dispara un evento llamado "ready", esta es la definición de ese evento que ejecutara un callback pasado por parámetro a list(callback), ese es el motivo de que la siguiente función que llamemos sea make_operations (solo se ejecutará una vez se realize la conexión), c.list() recibe como parámetro el objeto list que contiene la lista de archivos/carpetas dentro del sistema de ficheros que se ha accedido

**send_info**
```javascript
function send_info(){
  var options = {
    user:"",
    password:""
  };
  c.connect(options);
}
```
Esta es la función principal que enviara un objeto con los datos de conexión que requiere el servidor para conectarse tales como la password, el usuario...


###### Implementación del protocolo de comunicaciones

Las principales acciones de nuestro protocolo de comunicaciones son: push, fetch, pull, flush
Todas ellas se encargan de hacer llegar datos al otro extremo, básicamente se conectan por ftp al directorio remoto y acceden al sistema de ficheros del proveedor para hacer comprobaciones.

A continuación pasaremos a describir cada una de ellas por separado:

* **Push**
```javascript
              case action.push:
                fs.readdir(pushFolder, (err, files) => {
                  if (err)
                    console.log("provider not reached\n");
                  files.forEach(file => {
                    console.log(file);
                    c.put(..., function(err) {
                      if (err) //throwable -> throw err
                        throw err;
                      fs.unlinkSync(pushFolder+file);
                      c.end();
                    });
                  });//foreach
                });
              break;
```

* **Flush**
``` javascript
              case action.flush:
              console.log("flush");
                fs.readdir(flushFolder, (err, files) => {
                  console.log(files);
                  files.forEach(file => {
                    console.log(file);
                    c.put(...) {
                      if (err) //throwable -> throw err
                        throw err;
                      fs.unlinkSync(flushFolder+file);
                      c.end();
                    });
                  });//foreach
                });
              break;
```

* **Pull**
``` javascript
             case  action.pull:
                  if (handler){
                      handler.emitter.on('pull', function(item){
                        if (item.ready){
                          var name = ...;
                          c.get(fetchFolder+name , function(err, stream) {
                            if (err) throw err;
                            console.log(name);
                            stream.once('close', function() { c.end(); });
                            stream.pipe(fs.createWriteStream(pullFolder+name));
                            handler.pull();
                          });
                        }
                      });
                      handler.data.do(...);
                    }
                  break;
```

* **Fetch**
``` javascript
              case action.fetch:
                  c.list(fetchFolder, function(err, list) {
                    console.log(list);
                    if (err) throw err;
                      list.forEach(function(elem){
                        console.log(elem.name.split("_")[0]);
                        if (...) {
                          handler.data.do(...)
                        }
                        else if(...) {
                          handler.data.do(...);
                        }
                      });
                    c.end();
                  });
                  break;
```