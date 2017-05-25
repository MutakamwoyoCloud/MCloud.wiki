# Software

Al consistir en un proyecto cloud podria decirse que la parte software y la parte hardware son las dos de igual importancia. Sin embargo, como en este proyecto de fin de grado estamos **implementando nosotros mismos** el software que vamos a utilizar y escribiendolo de cero, supone una carga de trabajo mucho mayor.

Para ello, un controlador de versiones es indispensable, nosotros hemos utilizado **GIT** y hemos alojado todo el codigo en [https://github.com/MutakamwoyoCloud](https://github.com/MutakamwoyoCloud) y hemos aprovechado las diferentes herramientas que proporciona GitHub y el poderoso controlador de versiones GIT para organizar todo el desarrollo.

Una vez elegido el hosting, y el sistema controlador de versiones nos toca pensar en Frameworks y lenguajes, en MCloud nos hemos decidido por usar Python y Javascript como lenguajes principales:


### Javascript
![](https://www.javatpoint.com/images/javascript/javascript_logo.png)

Por lo popular que es y la facilidad que tiene para el desarrollo open source, nos permite tener una fuente de documentacion muy amplia ademas de una variedad de frameworks muy buena.

Con el hemos decidido usar famosos frameworks como pueden ser **Node** o **React**, hablaremos sobre ellos en las secciones correspondientes de la _zona cliente_.

### Python
![](http://computerfloss.com/wp-content/uploads/2012/05/python-logo.png)

Elegimos Python por ser un lenguaje simple, muy facil de leer, algo muy relevante en un proyecto de software libre. Ademas al ser un lenguaje tan popular como js nos da la posibilidad de tener una fuente de documentacion muy amplia.

Con el hemos usado librerias como Watchdog, o apis para poder sacar informacion mas facilmente de Wikipedia, hablaremos de ellas en sus correspondientes secciones.

### Software Libre y gestion de librerias externas

En Mutokamwoyo Cloud creemos en el modelo de software libre, y sobre todo para un tipo de proyecto donde la caridad y ayudar a los demas es lo mas importante. Este paradigma comunitario encaja totalmente con nuestro proyecto y nos ayuda a la hora de trabajar, ya que podemos aprovechar todas las caracteristicas de github y dejamos el codigo libre para que cualquier persona pueda colaborar en el proyecto de la forma que quiera.

Otra de las caracteristicas mas importantes del software libre que hemos podido aprovechar es la comparticion de codigo, gracias a gente que tiene la misma vision que nosotros a la hora de construir software, hemos podido usar alguna libreria externa junto con dos gestores de paquetes principales:

#### NPM
![](http://arunoda.me/images/blog/npm-love-github-thumb.png)

Node package manager, es el gestor de paquetes por defecto de nodeJS, y seguramente el gestor mas utilizado por la facilidad que tienes para implementar cualquier proyecto sobre el tuyo.

Los paquetes principales que hemos usado con este gestor:

```
    "archiver": "^1.2.0",
    "babel-core": "^6.18.2",
    "body-parser": "^1.16.0",
    "concurrently": "^3.1.0",
    "decompress": "^4.0.0",
    "express": "^4.14.0",
    "fixed-data-table": "^0.6.3",
    "foundation-sites": "^6.3.0-rc1",
    "fs": "0.0.1-security",
    "ftp": "^0.3.10",
    "jquery": "^3.1.1",
    "mongodb": "^2.2.24",
    "node-schedule": "^1.2.0",
    "node-uuid": "^1.4.7",
    "react": "^15.4.0",
```

#### PIP

Pip es el gestor de paquetes de python, ofrece una facilidad parecida de uso y es de gran ayuda a la hora de instalar modulos externos y no tener problemas con dependencias.

Los paquetes que hemos usado con pip son:

```
watchdog==0.8.3
wikipedia==1.4.0
pytube==6.2.2
scrapy==1.4.0

```


 

### Directorio
Organizar el directorio de trabajo de este sistema no es tarea facil, usamos varios lenguajes y en cada uno tiene que quedar bien separada cada parte correspondiente. Para poder agilizar esta tarea hemos usado la aplicacion **Create-React-App** que nos brinda una arqutectura base para la parte de la **GUI**, esta organizado con webpack y nos permite tener separadas algunas zonas importantes como la carpeta public.

Una vez teniendo la base, hemos adaptado nosotros nuestra arquitectura creando las carpetas para los demas sistemas que queremos conectar como pueden ser el backEnd o la parte proovedor, todo organizado de una forma en la que se intenta que nunca tengas problema en reconocer la zona en la que estas y su codigo.

![esquema_principal](http://i.imgur.com/vCjKuwz.png)
