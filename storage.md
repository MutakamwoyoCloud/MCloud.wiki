
#### 3.3.2.3.4 Módulo almacenamiento

Dependencia: Driver mongo js

Este módulo sirve como modelo de nuestro sistema, se encarga de manejar datos y enviárselos al servicio _mongodb_ que es en el que delegamos el almacenamiento de información.

Contiene una serie de métodos que nos permiten comunicarnos con estancias mongo que pueden estar en otros servidores y discos.

##### Funcionamiento

El funcionamiento del módulo de almacenamiento es bastante simple, se dedica a ejecutar código sobre una suite de operaciones y llamadas que define este propio módulo para el core de MCloud:

###### Do operation
Este método es el encargado de ejecutar operaciones y llamadas en el core de MCloud, a continuación veremos las implementaciones.

```javascript
_Data.prototype.do = function(callback, query, data, emitter, type){

    var default_col = 'fetch';

    if (type)
        default_col =_sys.get(type);

    MongoClient.connect(url, function(err,db){
        assert.equal(null, err);

        // see cursor example above 
        var cursor = callback(db, query, data, default_col, emitter);

        db.close();
    } );
}

```


#####  Interfaces de almacenamiento

**operation:**

Namespace que almacena los métodos con acceso de escritura en el servicio de almacenamiento, en el encontramos operaciones como insertar, modificar o borrar.


Las cabeceras de las funciones de este namespace siguen siempre el mismo patrón:
* db: La base de datos a la que apunta MCloud.
* query: El objeto hash que contiene las tuplas del criterio de búsqueda.
* [data]: Dependiendo de lo que haga la función especifica, contiene el objeto de datos con el que se va a realizar la operación.
* type: El tipo de modelo con el que interactuamos.
* emitter: Este objeto observador se encarga de avisar al módulo principal de que ha terminado la operación.

Algunas de las funciones principales de este namespace son:

###### Insert
Esta función nos permite insertar un objeto _toInsert_ en el _type_ modelo que deseemos.
```javascript
    insert: function(db,query, toInsert, type, emitter){ ... }
```

######  InsertData
Función homóloga a insert con la diferencia de que nos permite insertar un conjunto de objetos.

``` javascript
    insertData: function(db,query, toInsert, type, emitter){},
```

###### Update
Este método toma por parametro un objeto quera y otro toModify, modificar en el modelo de un tipo los objetos que coincidan con el parametro query y remplazará lo que dicte toModify.
```javascript
    update: function(db, query, toModify, type, emmiter){ ... }
```
###### Remove
Función que dada una query, buscará el objeto que coincida y lo borrará de el modelo.
```javascript
    remove: function(db, query, toModify,type, emmiter){ ... }
```


**content:**

Namespace en el que residen los métodos con acceso de lectura a nuestro servicio de almacenamiento. Este conjunto de métodos está dedicado para servir información a la aplicación que lo requiera.

* db: La base de datos a la que apunta MCloud.
* query: El objeto hash que contiene las tuplas del criterio de búsqueda por el que filtraremos
* type: El tipo de modelo con el que interactuamos.
* emitter: Este objeto observador transpasara la información consultada al modulo principal una vez acabada la operación.

Algunas de las funciones principales de este namespace son:
###### GetAll
Nos devuelve todos los objetos almacenados en un modelo.
```javascript
    getAll : function(db, query, data, type, emitter){ ... }
```

###### GetSome
Nos devuelve un conjunto de objetos que coinciden con un criterio query.
```javascript
    getSome : function(db, query, data, type, emitter){ ... }
```
###### Get
Función que nos retorna un solo objeto que coincida con el criterio query.
```javascript
    get : function(db, query, data, type, emitter){ ... }
```



<div style="page-break-after: always;"></div>