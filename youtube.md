
##### 3.3.3.5.4 Módulo Youtube

Este es el módulo encargado de facilitar el acceso a vídeos de la plataforma digital _YouTube_, este módulo nos permite descargar los vídeos a través de la búsqueda de unas palabras clave, como en el módulo de la wikipedia, podemos decidir el número de vídeos que queremos descargar, este número indicará el número de vídeos en la lista de la búsqueda a los que quieres acceder, descargará los videos en orden.
Como el sistema est´s pensado para una conexión de baja velocidad, este módulo descargará los vídeos en una calidad baja, para que estos sean del menor tamaño posible sin perder mucha calidad de vídeo, las calidades escogidas son:
* 240p con formato de video 3gp.
* 480p con formato de video flv.

###### Funciones
**Search**

Parámetros:
* name: nombre del archivo a leer en el que se encuentran los términos a buscar.
* dir: path donde se encuentra el archivo a leer.
* dirOut: path donde almacenará los resultados.
* hash: hash de la peticion

Esta función realiza el siguiente proceso, empieza leyendo el archivo proporcionado, a través de este archivo, consigue todos los términos que debe buscar, posteriormente, a través de la url del sistema de búsqueda de la pagina YouTube, recibimos todas las urls de vídeos asociadas a los términos de búsqueda. Seleccionamos sólo las `num` primeras urls de la búsqueda, esta variable `num` nos la proporciona el usuario en la búsqueda.
Con todas las urls almacenadas, pasamos a crear objectos del tipo YouTube con cada una de las urls, a través de una sistemas de filtros accedemos a la calidad del video que nosotros buscamos, si no existen las dos calidades de video que nosotros queremos, la función no descargará el video. Por último, almacenaremos los videos en la carpeta indicada.

**Finish**

Esta función es llamada cuando la descarga ha sido completada, posteriormente realiza la compresión del archivo y almacena este archivo comprimido en la carpeta `out/`.
``` python
def finish(self, path):
        compress_file = self.hash+"_out.tar.gz"
        compress([self.name],self.dirOut, self.dirFinish+compress_file)
        os.chdir(self.path)
        os.remove(self.dirOut+self.name)
```

###### Liberías externas
* Pytube

<div style="page-break-after: always;"></div>