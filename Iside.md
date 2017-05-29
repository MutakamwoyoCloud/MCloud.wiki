## Iside server

La clase iside es una de las mas importantes de la zona proovedor de MCloud, en ella esta el punto de entrada de el programa que se encargara de estar escuchando a posibles eventos del protocolo de comunicaciones de Mcloud.

Para poder crear esta especie de servidor, hemos utilizado una libreria llamado Watchdog.

### Script WatchDog con Python.

Watchdog es un API de Python y una utilidad de Shell para monitorizar los eventos de un sistema de archivos.



### Como utilizarlo
Para crear un script sencillo de monitorización de directorio simple necesitaremos:

* Crear un instancia de la clase watchdog.observers.Observer para monitorizar cualquier cambio.
* Implementar una subclase de watchdog.events.FileSystemEventHandler o utilizar una ya implementada como      [watchdog.events.LoggingEventHandler](https://pythonhosted.org/watchdog/api.html#watchdog.events.LoggingEventHandler).
* Si queremos un manejador personalizado utilizaremos watchdog.events.PatterMatchingHandler que es una clase que hereda de FileSystemEventHandler y nos proporciona algunos métodos útiles:
 *  on_any_event
 2. on_created
 3. on_modified
 4. on_moved
 5. on_deleted


### Estructura de la clase

Iside esta pensado para que sea un servidor de escucha en el sistema de ficheros, el proceso python se dedicara a escuchar en una ruta esperando a recibir nuevos archivos (en nuestro caso peticiones de MCloud), una vez recibe cualquier tipo de cambio en el sistema de ficheros, Watchdog tiene preparados una serie de eventos que podemos utilizar para activar las funcionalidades:



```python
  def on_created(self, event):
        print event.src_path
        scheduler.enqueue(event.src_path)
```

```python
def start_server(path):
    observer = Observer()
    observer.schedule(MyHandler(), path, recursive=True)
    observer.start()


    try:
        while True:
            time.sleep(1)
            if not scheduler.isEmpty():
                scheduler.process()

    except KeyboardInterrupt:
            observer.stop()

    observer.join()

```

```python
def check_directory(path):
    print "check_directory"
    print path
    print os.getcwd()
    for filename in os.listdir(path):
        scheduler.enqueue(path+filename)
scheduler.process()
```

### Documentación complementaria.
[Documentación](https://pythonhosted.org/watchdog/) sobre la última versión liberada.
