## [Wikipedia](memoria_principal.pdf#Modulo_Wikipedia)
Este es uno de los módulos de acceso a contenidos que tiene el sistema, en concreto, este modulo permite la descarga de información de la Wikipedia, en nuestro caso, debido a las necesidades del proyecto, el modulo esta configurado para realizar las descargas de información en Francés, esto se realiza a través de la llamada `wikipedia.set_lang("fr")`.
Este modulo únicamente tiene una función a la cual debemos llamar a la función search con los siguientes parámetros:
* name : Nombre del archivo a leer.
* dir : path del archivo.
* dirOut : path de destino donde guardará los resultados.

### search
En esta función, el modulo leerá el archivo de entrada, realizará una búsqueda en la Wikipedia del termino y por ultimo almacenará los resultados obtenidos en un array de parámetros en los que cada parámetro contiene el nombre de la búsqueda, el contenido de la Wikipedia, la url de la búsqueda y los links asociados.

Modulo externo utilizado: [wikipedia API](https://wikipedia.readthedocs.io/en/latest/code.html)