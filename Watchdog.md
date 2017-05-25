## Script WatchDog con Python.

Watchdog es un API de Python y una utilidad de Shell para monitorizar los eventos de un sistema de archivos.

### Instalación.

Para el uso de Watchdog se requiere  la versión Python 2.5 o superior, que suele venir instalada en el sistema. Sin embargo se recomienda actualizar al menos a la versión  Python 2.7, ya que esta incluye actualizaciones que pueden reducir problemas de compatibilidad.
Véase la lista de [dependencias](http://pythonhosted.org/watchdog/installation.html#installation-dependencies). 

### Instalación rápida.

Podemos instalar watchdog de forma rápida y sencilla usando pip.

> $pip install watchdog.

Para crear un script sencillo de monitorización de directorio simple necesitaremos:

* Crear un instancia de la clase watchdog.observers.Observer para monitorizar cualquier cambio.
* Implementar una subclase de watchdog.events.FileSystemEventHandler o utilizar una ya implementada como      [watchdog.events.LoggingEventHandler](https://pythonhosted.org/watchdog/api.html#watchdog.events.LoggingEventHandler).
* Si queremos un manejador personalizado utilizaremos watchdog.events.PatterMatchingHandler que es una clase que hereda de FileSystemEventHandler y nos proporciona algunos métodos útiles:
 *  on_any_event
 2. on_created
 3. on_modified
 4. on_moved
 5. on_deleted

Un [ejemplo](https://pythonhosted.org/watchdog/quickstart.html#a-simple-example) sencillo de watchdog.

### Documentación complementaria.
[Documentación](https://pythonhosted.org/watchdog/) sobre la última versión liberada.
