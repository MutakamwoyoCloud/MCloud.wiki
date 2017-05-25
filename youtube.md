## YouTube
Este es el modulo encargado de facilitar el acceso a videos de la plataforma digital YouTube, este modulo nos permite descargar los videos a través de la búsqueda de unas palabras clave, como en el modulo de la wikipedia, podemos decidir el numero de video que queremos descargar, este numero indicará el numero de videos en la lista de la búsqueda a los que quieres acceder, descargará los videos en orden.
Como el sistema esta pensado para una conexión de baja velocidad, este modulo descargará los videos en una calidad baja, para que estos sean del menor tamaño posible sin perder mucha calidad de video, las calidades escogidas son:
* 240p con formato de video 3gp.
* 480p con formato de video flv.

### Funciones
#### search
**Parámetros**:
* name: nombre del archivo a leer en el que se encuentran los términos a buscar.
* dir: path donde se encuentra el archivo a leer.
* dirOut: path donde almacenará los resultados.
* hash: hash de la peticion
``` python
def search(self, name, dir, dirOut, hash):
        self.hash = hash
        os.chdir(self.path)
        archivo = open("../out/"+dir+"/"+name)
        archivo = archivo.read()
        links = json.loads(archivo)
        query_string = urlencode({"search_query" : links["search"]})
        html_content = urlopen("http://www.youtube.com/results?" + query_string)
        search_results = re.findall(r'href=\"\/watch\?v=(.{11})', html_content.read())
        listurls = []
        video_num = 0
        if len(search_results) > 0:
            for u in search_results:
                if video_num >= links["num"]:
                    break
                listurls.append("http://www.youtube.com/watch?v=" + u)
                video_num += 1
            print listurls
            if len(listurls) > 0:
                for urlVideo in listurls: 
                    yt = YouTube(urlVideo)
                    yt.set_filename(links["search"]+"_youtube"+str(self.i+1))
                    self.i += 1
                    video = -1
                    ext = ""
                    if len(yt.filter(resolution="240p")) > 0 and len(yt.filter("3gp")) > 0:
                        video = yt.get("3gp", "240p")
                        ext = ".3gp"
                    elif len(yt.filter(resolution="480p")) > 0 and len(yt.filter("flv")) > 0:
                        video = yt.get("flv", "420p")
                        ext = ".flv"
                    if video != -1:
                        print 
                        self.dirOut = "./youtube/"
                        self.name = links["search"]+"_youtube"+str(self.i+1)+ext
                        self.dirFinish = "../out/"
                        if not os.path.exists("./youtube/"+links["search"]+"_youtube"+str(self.i+1)+ext):
                            video.download("./youtube/", on_finish=self.finish)
```
Esta función realiza el siguiente proceso, empieza leyendo el archivo proporcionado, a través de este archivo, consigue todos los términos que debe buscar, posteriormente, a través de la url del sistema de búsqueda de la pagina YouTube, recibimos todas las urls de videos asociadas a los términos de búsqueda. Seleccionamos solo las `num` primeras urls de la búsqueda, esta variable `num` nos la proporciona el usuario en la búsqueda.
Con todas las urls almacenadas, pasamos a crear objectos del tipo YouTube con cada una de las urls, a través de una sistemas de filtros accedemos a la calidad del video que nosotros buscamos, si no existen las dos calidades de video que nosotros queremos, la función no descargará el video. Por último, almacenaremos los videos en la carpeta indicada.

#### finish
Esta función es llamada cuando la descarga ha sido completada, posteriormente realiza la compresión del archivo y almacena este archivo comprimido en la carpeta `out/`.
``` python
def finish(self, path):
        compress_file = self.hash+"_out.tar.gz"
        compress([self.name],self.dirOut, self.dirFinish+compress_file)
        os.chdir(self.path)
        os.remove(self.dirOut+self.name)
```

### Liberías externas
* [Pytube](https://github.com/nficano/pytube) 