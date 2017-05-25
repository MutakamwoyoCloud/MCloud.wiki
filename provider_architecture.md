## Esquema principal
![](https://github.com/MutakamwoyoCloud/DocsMCloud/blob/master/images/inet_side%20(1).png)

## Componentes
### iside
Este componente es el punto de entrada del sistema en la parte del cliente, este componente se encuentra escuchando en una carpeta `../received/` cuando se produce algún cambio dentro de esta carpeta, el sistema se activa y comunica al componente `scheduler.py` el cambio con el path del archivo introducido.

### scheduler
Este componente es el manejador principal del sistema, realiza las tareas de encolado y desencolado de las peticiones de descarga sobre un array de elementos, posteriormente permite procesar estas peticiones de una en una, en este proceso, realiza una serie de comprobaciones y tratamientos sobre el path del archivo, para posteriormente pasar a descomprimir el archivo, solicitar los datos necesarios al modulo especificado en el nombre del archivo y volver a comprimir los resultados en la carpeta `../out/`.

### utils
Este componente es simplemente un componente de utilidad que nos permite descomprimir y comprimir archivos.

### wiki
El modulo wiki nos permite realizar una busqueda sobre el Api `wikipedia` y devuelve los resultados de esa busqueda.

### youtube
El modulo youtube realiza una busqueda a traves de unas palabras clave, posteriormente realiza la descarga de los videos con esas palabras clave y devuelve los resultados