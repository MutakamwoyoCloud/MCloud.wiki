# Software

Al consistir en un proyecto cloud podría decirse que la parte software y la parte hardware son las dos de igual importancia. Sin embargo, como en este proyecto de fin de grado estamos **implementando nosotros mismos** el software que vamos a utilizar y escribiéndolo de cero, supone una carga de trabajo mucho mayor.

Para ello, un controlador de versiones es indispensable, nosotros hemos utilizado **GIT** y hemos alojado todo el código en [https://github.com/MutakamwoyoCloud](https://github.com/MutakamwoyoCloud) y hemos aprovechado las diferentes herramientas que proporciona GitHub y el poderoso controlador de versiones GIT para organizar todo el desarrollo.

Una vez elegido el hosting, y el sistema controlador de versiones nos toca pensar en Frameworks y lenguajes, en MCloud nos hemos decidido por usar Python y JavaScript como lenguajes principales:


### Javascript
![](https://www.javatpoint.com/images/javascript/javascript_logo.png)

Por lo popular que es y la facilidad que tiene para el desarrollo open source, nos permite tener una fuente de documentación muy amplia ademas de una variedad de frameworks muy buena.

Con el hemos decidido usar famosos frameworks como pueden ser **Node** o **React**, hablaremos sobre ellos en las secciones correspondientes de la _zona cliente_.

### Python
![](http://computerfloss.com/wp-content/uploads/2012/05/python-logo.png)

Elegimos Python por ser un lenguaje simple, muy fácil de leer, algo muy relevante en un proyecto de software libre. Ademas al ser un lenguaje tan popular como JS nos da la posibilidad de tener una fuente de documentación muy amplia.

Con el hemos usado librerías como Watchdog, o APIs para poder sacar información mas fácilmente de Wikipedia, hablaremos de ellas en sus correspondientes secciones.

### Software Libre y gestión de librerías externas

En Mutokamwoyo Cloud creemos en el modelo de software libre, y sobre todo para un tipo de proyecto donde la caridad y ayudar a los demás es lo mas importante. Este paradigma comunitario encaja totalmente con nuestro proyecto y nos ayuda a la hora de trabajar, ya que podemos aprovechar todas las características de github y dejamos el código libre para que cualquier persona pueda colaborar en el proyecto de la forma que quiera.

Otra de las características mas importantes del software libre que hemos podido aprovechar es la compartición de código, gracias a gente que tiene la misma vision que nosotros a la hora de construir software, hemos podido usar alguna librería externa junto con dos gestores de paquetes principales:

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

Pip es el gestor de paquetes de python, ofrece una facilidad parecida de uso y es de gran ayuda a la hora de instalar módulos externos y no tener problemas con dependencias.

Los paquetes que hemos usado con pip son:

```
watchdog==0.8.3
wikipedia==1.4.0
pytube==6.2.2
scrapy==1.4.0

```

### Directorio
Organizar el directorio de trabajo de este sistema no es tarea fácil como podemos ver en la __figura 2__, usamos varios lenguajes y en cada uno tiene que quedar bien separada cada parte correspondiente. Para poder agilizar esta tarea hemos usado la aplicación **Create-React-App** que nos brinda una arquitectura base para la parte de la **GUI**, esta organizado con web pack y nos permite tener separadas algunas zonas importantes como la carpeta public.

Una vez teniendo la base, hemos adaptado nosotros nuestra arquitectura creando las carpetas para los demás sistemas que queremos conectar como pueden ser el back End o la parte proveedor, todo organizado de una forma en la que se intenta que nunca tengas problema en reconocer la zona en la que estas y su código.

![esquema_principal](http://i.imgur.com/vCjKuwz.png)
<p class="footer_image">Figura 2</p>