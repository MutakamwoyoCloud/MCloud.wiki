
## Scheduler

Este componente es el manejador principal del sistema, realiza las tareas de encolado y desencolado de las peticiones de descarga sobre un array de elementos, posteriormente permite procesar estas peticiones de una en una, en este proceso, realiza una serie de comprobaciones y tratamientos sobre el path del archivo, para posteriormente pasar a descomprimir el archivo, solicitar los datos necesarios al modulo especificado en el nombre del archivo y volver a comprimir los resultados en la carpeta ../out/.

### Funciones
#### Process
función mas importante del componente, esta funcion realiza la descompresion, tratamiento y compresion de todas las peticiones, eliminando los archivos de la carpeta `../received/` una vez han sido utilizados. LLama a un modulo distinto dependiendo del tipo de meticion de informacion que venga marcado en el path del archivo.
``` python
def process(self, p = None):
        petition = self.dequeue() if p is None else p
        names = self.splitPath(petition)
        try:
            list = decompress(names[0], petition)
        except OSError as osE:
            os.chdir(self.path)
            shutil.rmtree("../out/"+names[0])
            self.process(petition)
        listOut = []
        os.mkdir(list['dir']+"/result/")
        try:
            for l in list['listDir']:
                if names[0].split("_")[1] == "wiki":
                    params = self.wiki.search(l, names[0], 
                                list['dir']+"/result/")
                    if params and len(params) > 0:
                        for d in params:
                            listOut.append(d)
                        compress_file = names[0]+"_out.tar.gz"
                        compress(listOut,list['dir']+"/result/", 
                           list['dir']+"/../"+compress_file)
                elif names[0].split("_")[1] == "youtube":
                    self.youtube.search(l, names[0], 
                       list['dir']+"/result/", names[0])
        except OSError as osE:
            os.chdir(self.path)
            shutil.rmtree(list['dir'])
        except Exception as eEx:
            os.chdir(self.path)
            shutil.rmtree(list['dir'])
            time.sleep(15)
            self.process(petition)
        except e: 
            print "cannot get resources, check internet connection!"
            os.chdir(self.path)
            shutil.rmtree(list['dir'])
            time.sleep(15)
            self.process(petition)
        os.remove(petition);
        os.chdir(self.path)
```

#### Enqueue
Encola la peticion en el array de peticiones, si el archivo es de eliminacion (remove) llama a la eliminación de archivos.
``` python
def enqueue(self, x):
        name = self.splitPath(x)[0]
        if(name == "remove"):
            self.remove_files(x)
        else:
            splitPetition = name.split("_")
            typePetition = splitPetition[len(splitPetition)-1]
            self.insertOrderListPetition(priority[typePetition], x)
```

#### Dequeue
Desencola la ultima peticion almacenada en el array de peticiones
``` python
def dequeue(self):
        try:
            return self.items.pop(0)
        except:
            raise ValueError("there are no petitions!")
```

#### Split Path
recibe un path de peticion y realiza las acciones necesarias para devolver unicamente la informacion importante del path de la peticion
``` python

    def splitPath(self,petition):
        names = petition.split("/")
        names = names[len(names)-1].split(".")
        return names
```

#### Remove files
Elimina todos los archivos nombrados en el archivo `remove` de la carpeta `../out/` comprobando siempre que el archivo exista, por ultimo, elimina el archivo `remove` de la carpeta `../received/`.
``` python
def remove_files(self, petition):
        with open(petition) as f:
            elem = f.readlines()
        for e in elem:
            if os.path.isfile("../out/"+e.strip()+"_out.tar.gz"):
                os.remove("../out/"+e.strip()+"_out.tar.gz");
        os.remove(petition);
```

#### Is Empty
devuelve True si la lista de peticiones no tiene ningun elemento.
``` python
def isEmpty(self):
        return self.items == []
```

#### Insert Order List Petition
realiza una inserccion en la lista de forma ordenada, esta ordenacion depende del tipo de modulo al que vaya destinado, estos modulos tienen una prioridad, la wikipedia es el modulo que mas prioridad tiene, seguido del vademecum y por ultimo el modulo youtube.
``` python
def insertOrderListPetition(self, num, petition):
        i = 0
        if(len(self.items)>0):
            name = self.splitPath(self.items[i])[0]
            splitPetition = name.split("_")
            typePetition = splitPetition[len(splitPetition)-1]
            numType = priority[typePetition]
            i+=1
            while i < len(self.items) and numType <= num:
                name = self.splitPath(self.items[i])[0]
                splitPetition = name.split("_")
                typePetition = splitPetition[len(splitPetition)-1]
                numType = priority[typePetition]
                i+=1

            lenA = len(self.items)
            for j, val in self.items:
                self.items.insert(lenA-j, self.items[lenA-j-1])

        self.items.insert(i, petition)
```

#### Call Thread
Esta funcion crea un thread y le manda a ejecutar un comando enviado por el parametro popenArgs, la llamada `subprocess.call(popenArgs)` se queda bloqueada hasta que el comando ha terminado, cuando el comando ha terminado, llama al callback enviado en el parámetro `onExit`.
``` python
def callThread(self, onExit, popenArgs):
        def runInThread(onExit, popenArgs):
            proc = subprocess.call(popenArgs)
            #proc.wait()
            onExit()
            return
        thread = threading.Thread(target=runInThread,args=(onExit, popenArgs))
        thread.start()
        return thread
```

#### Job
Esta funcion define un callback a ejecutar cuando el comando se termine de ejecutar y manda crear un thread con el comando `scrapy runspider vademecum/medicamentos.py`.
``` python
def job(self):
        print "executing job"
        def onExit():
            compress_file = "medicamentos_vademecum_out.tar.gz"
            listOut = os.listdir("./vademecum/resultsMedicamentos/")
            compress(listOut,"./vademecum/resultsMedicamentos/"
                      ,"./vademecum/resultsTar/"+compress_file)
            #shutil.rmtree("./vademecum/resultsMedicamentos/")
        self.callThread(onExit,["scrapy", "runspider"
                        , "vademecum/medicamentos.py"])
```


### Fichero de eliminado (remove)
Este fichero es enviado desde el servidor, contiene una lista de nombres de archivos que deben ser eliminados de la carpeta `../out/`, ya que estos archivos ya se encuentran almacenados en el sistema del servidor.

El formato de este archivo es:

`hashPetition_typePetition`

ejemplo:

`0891w12e2sqd299291_wiki`
