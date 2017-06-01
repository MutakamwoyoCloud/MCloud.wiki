
##### Modulo almacenamiento

Dependencia: Driver mongo js

Este modulo sirve como modelo de nuestro sistema, se encarga de manejar datos y enviárselos al servicio mongodb que es en el que delegamos el almacenamiento de información.

Contiene una serie de métodos que nos permiten comunicarnos con estancias mongo que pueden estar en otros servidores y discos.

###### Funcionamiento

El funcionamiento del modulo de almacenamiento es bastante simple se dedica a ejecutar código sobre una suite de operaciones y llamadas que define este propio modulo para el core de MCloud:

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
Este método es el encargado de ejecutar operaciones y llamadas en el core de MCloud, a continuación veremos las implementaciones.

###### Interfaces de almacenamiento

* **operation**
```javascript
var operation = {
    insert: function(db,query, toInsert, type, emitter){
        db.collection(type).insert(toInsert, function(err, res){
            emitter.emit('newPackage', res.ops[0]._id);

        });
    },

    insertData: function(db,query, toInsert, type, emitter){
        db.collection(type).insert(toInsert, function(err, res){
            emitter.emit('pulled');
        });
    },

    update: function(db, query, toModify, type, emmiter){
        console.log(query);
        db.collection(type).findAndModify(
            query, // query
            [['_id','asc']],  // sort order
            {$set: toModify}, 
            {}, // options
            function(err, object) {

                if (err){
                    console.warn(err.message); 
                }else{
                    console.dir(object);
                }
        });
    },

    remove: function(db, query, toModify,type, emmiter){
        console.log("remove:'"+query+"'")
        db.collection(type).deleteOne({ "_id" : new mongodb.ObjectID(query) });
    }
}

```
Namespace que almacena los métodos con acceso de escritura en el servicio de almacenamiento, en el encontramos operaciones como insertar, modificar o borrar.

* **content**
```javascript
var content = {

    getAll : function(db, query, data, type, emitter){
        db.collection(type).find().forEach(function(item, err) {
                    emitter.emit('pull', item);
                });
    },
    getSome : function(db, query, data, type, emitter){
        var data_reg = new RegExp(".*"+data+".*", "i");
        db.collection(type).find({ name : data_reg}).toArray(...) {
            emitter.emit('findSomeone', results);
        });
    },
    get : function(db, query, data, type, emitter){
        console.log("data: "+data);
        db.collection(type).findOne({name : data}, function(...){
            emitter.emit('findOne', result);
        });
    }


}

```

Namespace en el que residen los métodos con acceso de lectura a nuestro servicio de almacenamiento. Este conjunto de métodos están dedicados para servir información a la aplicación que lo requiera.