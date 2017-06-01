
##### Vademecum enfermedades
El siguiente módulo es el encargado de realizar la extracción de datos de las enfermedades registradas en Vademecum. Es un módulo implementado en python con una única función que se encarga de realizar toda la tarea. Debido al escaso ancho de bando solo se descargará una categoría de enfermedades de Vademecum cada vez que se invoque a la función, de esta manera se irán descargando las diferentes categorías periódicamente. Para hacer esto hemos recurrido a la clasificación alfabética que utiliza Vademecum.

```python
import goslate
import requests
from bs4 import BeautifulSoup
ABECEDARIO='abcdefghijkmnopqrstuvwxyz'
url = "http://www.vademecum.es"
entrada = "/enfermedades-"
def enfermedades():
    f = open("config.txt", 'r')
    num = int(f.read())
    f.close()        
    req = requests.get(url+entrada+ABECEDARIO[num]+"_1")
    html = BeautifulSoup(req.text, "html.parser")
    ref = html.find('ul', {'class': 'no-bullet'})
    entradas = ref.find_all('a')
    for i in entradas:
        pagina = requests.get(url+i.get('href'))
        gs = goslate.Goslate()
        pagina = gs.translate(pagina, 'fr')
        f = open(i +".html", 'w')
        f.write(pagina)
        f.close()
```