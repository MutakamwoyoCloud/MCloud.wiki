# Scheduler

Este componente es el manejador principal del sistema, realiza las tareas de encolado y desencolado de las peticiones de descarga sobre un array de elementos, posteriormente permite procesar estas peticiones de una en una, en este proceso, realiza una serie de comprobaciones y tratamientos sobre el path del archivo, para posteriormente pasar a descomprimir el archivo, solicitar los datos necesarios al modulo especificado en el nombre del archivo y volver a comprimir los resultados en la carpeta ../out/.

## Funciones
### Enqueue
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

### dequeue
Desencola la ultima peticion almacenada en el array de peticiones
``` python
def dequeue(self):
        try:
            return self.items.pop(0)
        except:
            raise ValueError("there are no petitions!")
```