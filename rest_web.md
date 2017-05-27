## Servidor HTTP (Server.js)

Dependencias: 
* **ExpressJS**
* fs de node

Path: ./MCloud/src/core

Clase principal del backend de la aplicación, en ella se encuentra el punto de entrada del motor node, y manejaremos todo lo relacionado a la infraestructura web, ayudandonos para ello de la libreria Express.

Es responsable de la creacion de los demas modulos pero sobre todo el modulo principal (petitionhandler.js) antes de ponerse a la escucha de peticiones

#### Ejemplo de uso

En server.js podemos escribir todo lo relacionado con la API web de una forma sencilla, una forma de hacer que nuestra aplicación respondiera a la petición get de nuestra aplicacion en la ruta /api seria:


```javascript

const express = require('express');
const app = express();

app.get('/api', (req, res) => {
    alert("Hola mundo");
});

```
**req** es un objeto que contiene información sobre las peticiones HTTP generadas en ese evento, **res** Es el objeto que vas a construir en respuesta a esa petición.

### Puntos de entrada del servidor:
##### [/api/search](https://github.com/MutakamwoyoCloud/MCloud/wiki/search)
Realiza una peticion de una nueva descarga sobre el sistema, esta llamada necesita un json de busqueda.
* Type: POST
* json: ``` {search : "busqueda", num : "modulo" } ```
```javascript
app.get('/api/search', (req, res, next) => {
  const param = req.query.data;
  const type = req.query.type;

  if (!param) {
    res.json({
      error: 'Missing required parameter `data`',
    });
    return;
  }
  petition_handler.search(function(dataRes){
    res.send(dataRes);
    next();
  },param, type);
});

```

##### [/api/form](https://github.com/MutakamwoyoCloud/MCloud/wiki/form)
Realiza una peticion de una nueva descarga sobre el sistema, esta llamada necesita un json de busqueda.
* Type: POST
* json: ``` {search : "busqueda", num : "modulo" } ```
```javascript
app.post('/api/form', (req, res) => {
    console.log("generando peticion...");
    petition_handler.add_petition((req.body));
    return true;
});

```

##### LLamadas API TEST
Tambien tenemos entradas para probar las funcionalidades de MCloud o arreglar bugs en el que caso de que ocurrieran:
* /api/
   * push
   * pull
   * fetch
   * flush
   * generate

Son de tipo Get para su acceso a traves de URL, sirven para comunicarse con el modulo principal de forma manual.


