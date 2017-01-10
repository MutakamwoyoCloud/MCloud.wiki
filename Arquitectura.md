# Arquitectura de la aplicación

Organizar el Stack de la aplicación utilizando frameworks como React o Node no es tarea facil, una de las formas que hemos utilizado para organizar el proyecto es usar la conocida librería create-react-app, con ella podemos organizar la estructura de react de una forma muy simple, además de que nos vienen los scripts preparados tanto como para desarrollar la aplicación, para testearla, pasarla a modo producción e incluso un servidor montado sobre el que organizar todo el front-end con Webpack.

![](http://i.imgur.com/15qu4FC.png)


Esto nos facilita mucho las cosas, sin embargo existe un **problema**.
* Nuestra aplicación además de la parte visual, requiere un gran modelo por detrás (backend) creado con node, pero nuestra aplicación ya tiene webpack por defecto y no habría forma de comunicar las dos partes.


Para resolver este problema, finalmente la arquitectura de la pagina ha quedado de esta forma:

[En construcción]

