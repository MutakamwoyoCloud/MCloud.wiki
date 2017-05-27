## Modulo Principal (PetitionHandler.js)

Dependencias: 
* modulo Archiver.
* fs de node

localizacion: ./MCloud/src/core

Clase de la parte backend de la aplicación que se encargará de manejar las peticiones que se van a enviar al otro extremo y comprimirlas en paquetes.

Es el modulo principal del core, se encargara de manejar otros modulos al igual de atender a las peticiones que le pase nuestro servidor.

## Metodos Principales

### Constructor
```javascript
var PH = module.exports = function(package_size){

  this.data = new _model.Data();
  this.emitter = new events.EventEmitter();

  //console.log(_model);
  this._qoldidx =1;
  this._qnewidx =1;
  this._qstorage={};

  this._package_size = package_size;
  this._petitionsObj = {};
  this._petitionsNum = {};

  this.options = {
    gzip: true,
    store: true // Sets the compression method to STORE.
  };
};
```
Usado para instanciar un objeto manejador de peticiones.
El parametro package_size sirve para determinar el tamaño que va a tener en peticiones cada paquete comprimido.
packa_size = 3 significa que cada paquete va a tener 3 peticiones.

qoldix y qnewidx son indices que nos sirven para saber el estado o el número de elementos de nuestra cola, qstorage será la memoria que guarde las preparadas en la cola preparadas para ser encoladas mientras que _petitions se encargaŕa de tener guardadas en memoria las peticiones hasta que se alcance el número de paquetes deseado.

La relacion del modulo principal con el modulo de almacenamiento es 1:1 por lo tanto sera tambien el encargado de crearlo y su control.

### Funciones relacionadas a la cola de peticiones
```javascript

PH.prototype.size = function(){
  return this._qnewidx - this._qoldidx;
};

PH.prototype.enqueue = function(data) {
  this._qstorage[this._qnewidx] = data;
  this._qnewidx++;
};

PH.prototype.dequeue = function(){
  var oldIdx = this._qoldidx,
      newIdx = this._qnewidx,
      toDelete;

  if (oldIdx !== newIdx){
    toDelete = this._qstorage[oldIdx];
    delete this._qstorage[oldIdx];
    this._qoldidx++;

    return toDelete;
  }
};

```
Funciones standar de una cola:
* size: nos devuelve el numero de elementos
* enqueue: encola el elemento data, normalmente un identificador para respetar el orden.
* dequeue: quita un elemento de la cola y lo devuelve

### add_petition
```javascript
PH.prototype.add_petition= function(data){

  if (!this._petitionsObj[data.type]){
    this._petitionsObj[data.type] = [];
    this._petitionsNum[data.type] = 0;
  }

  this._petitionsObj[data.type][this._petitionsNum[data.type]] = data;
  this._petitionsNum[data.type]++;
  console.log(this._petitionsNum[data.type]);
  console.log(this._package_size);
  if (this._petitionsNum[data.type] === this._package_size){
    create_package(this, data.type);
  }
};

```

Esta funcion se encarga de almacenar una petición en memoria y de crear un paquete en caso de que se haya alcanzado package_size, el paquete se encolara para respetar su orden y su tipo ya que al ser MCloud un sistema modular de conocimientos podremos tener distintos tipos de peticiones.

### create_package
```javascript
//this function create a package and enqueue
function create_package(self, type){

  self.emitter.on("newPackage", function(id){

    var archive = archiver("tar", {
      gzip: true,
      store: true // Sets the compression method to STORE.
    });

    // good practice to catch this error explicitly
    archive.on("error", function(err) {
      throw err;
    });

    var output = fs.createWriteStream(...);

    // listen for all archive data to be written
    output.on("close", function() {

      console.log(archive.pointer() + " total bytes");
      console.log("archiver has been finalized and the output file descriptor has closed.");
    });

    archive.pipe(output);

    self.enqueue(id);

    for (var i = 0, len = self._petitionsObj[type].length; i < len; i++){
      archive.append(...);
    }
    archive.finalize();
    self.reset(type);
  });

self.data.do(...);

}

```
Función estatica de la clase que se encarga de generar un paquete con el identificador (id) de la petición pasado por parametros y la referencia a memoria (petitions) donde se encuentren nuestras peticiones almacenadas.

### receive_package
```javascript
function receive_package(self){
  var pull_folder = pullFolder;
  var myself = self;
  fs.readdir(pull_folder, (err, files) => {
    files.forEach(file => {
      var typePetition = ...
      var distFolder = ;...
      if (typePetition === "youtube"){
        distFolder = ...
      }
      fs.mkdirSync(distFolder);
      tar.x({
        file: pull_folder+file,
        cwd : distFolder
        }).then(_=> {
        fs.readdirSync(distFolder).forEach(function(file_decompress,index){
          var name_search = ...
          var json_insert = {};
          console.log(file.split("_")[0]);
          if(typePetition !== "youtube"){
            ...
          } else {
            ...
          }
          if (typePetition === "wiki"){
            ...
          } else if (typePetition === "vademecum"){
            ...
          }
        });
      });
      self.emitter.on("pulled", function(){
        fs.appendFile(...) {
            if(err) {
                return console.log(err);
            }
            console.log("The file was saved!");
        });
        if( fs.existsSync(...) ) {
          deleteFolderRecursive(...);
          self.data.do(...);
          console.log(file);
          fs.unlinkSync(__dirname+"/pull/"+file);
        }
      })
    });
  });
}

```
Función estatica de la clase que se encarga de descomprimir todo lo que se encuentre en la ./pull/ y almacenar todos los json resultantes con los datos en la base de datos. Elimina todos los archivos descargados y descomprimidos cuando estos se han guardado en la base de datos.


### Scheduler

```javascript
var executeJobTime = "";
var time = {};
  time.hour = 22;
  time.minute = 0;
var timeFinish = {};
  timeFinish.hour = 7;
  timeFinish.minute = 0;
schedule.scheduleJob(time, function(){
  ftpw.exec(ftpw.action.push);
  executeJobTime = setTimeout(function(){
    ftpw.exec(ftpw.action.pull);
  }, 1000*60*60);
});
schedule.scheduleJob(timeFinish, function(){
  if(executeJobTime !== ""){
    clearTimeout(executeJobTime);
  }
});

```
Conjunto privado de objetos y funciones de nuestro modulo principal, se encarga de planificar el horario de comunicacion con el otro extremo del sistema y programar trabajos.

### Prueba de uso

En el siguiente ejemplo vamos a crear un manejador que cree paquetes cada dos peticiones y despues vamos a recorrer un bucle guardando "prueba" en cada peticion.
 

```javascript
var n = 2;
var petition_hander = new PH(n);

for (var i = 0, len = 10; i < len; i++){
  var prueba = "prueba";
  petition_hander.add_petition(prueba);

}
```
Resultado:

nPaquetes= len/n = 5 paquetes de dos peticiones, len%n = 0 por lo tanto se han empaquetado todas las peticiones.