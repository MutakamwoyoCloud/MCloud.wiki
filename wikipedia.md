## Wikipedia
Este es uno de los módulos de acceso a contenidos que tiene el sistema, en concreto, este modulo permite la descarga de información de la wikipedia, en nuestro caso, debido a las necesidades del proyecto, el modulo esta configurado para realizar las descargas de información en Francés, esto se realiza a través de la llamada `wikipedia.set_lang("fr")`.
Este modulo únicamente tiene una función a la cual debemos llamar con los siguientes parámetros:
* name : Nombre del archivo a leer.
* dir : path del archivo.
* dirOut : path de destino donde guardará los resultados.

### search
``` python
def search(self, name, dir, dirOut):
        try:
            archivo = open("../out/"+dir+"/"+name)
            archivo = archivo.read()
            links = json.loads(archivo)
            wikipedia.set_lang("fr")
            options = wikipedia.search(links['search'],  
                        results=links['num'], suggestion=True)
            print options
            params = {}
            nombres = []
            for i in range(int(links['num'])):
                data = wikipedia.page(options[i])
                params['name'] = options[i]
                params['content'] = data.content
                params['url'] = data.url
                params['links'] = data.links
                nombres.append("wiki_"+links['search']+str(i+1)+".json")
                archivo = open(dirOut+nombres[i], "w")
                archivo.write(json.dumps(params))
            return nombres
        except wikipedia.exceptions.DisambiguationError as e:
            options = wikipedia.search(e.options)
        except IndexError:
            return []
```
En esta función, el modulo leerá el archivo de entrada, realizará una búsqueda en la wikipedia del termino y por ultimo almacenará los resultados obtenidos en un array de parámetros en los que cada parámetro contiene el nombre de la búsqueda, el contenido de la wikipedia, la url de la búsqueda y los links asociados.

Modulo externo utilizado: [wikipedia API](https://wikipedia.readthedocs.io/en/latest/code.html)