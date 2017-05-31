
# Sistema

En esta sección de la memoria se procederá a explicar en detalle todo lo relacionado con el sistema que se ha desarrollado, para empezar, este sistema esta separado en dos secciones principales como podemos ver en la _figura [1]_:

![Esquema_principal](DocsMCloud/images/Complete system.png)
<p class="footer_image">Figura 1</p>

* Zona cliente

En nuestro sistema, esta sera la zona que no disponga de banda ancha y su población no tenga acceso a internet, en nuestro caso esa zona es el Congo, en ella dispondremos como mínimo de una maquina con acceso a datos a través del satélite de una forma muy lenta con alto coste y a unas horas determinadas del día.

El sistema operativo utilizado sera una distribución GNU/Linux como Ubuntu, la maquina correrá dos procesos para nuestra zona cliente, uno de interfaz gráfica que permite a otros clientes conectarse remotamente a la GUI de la aplicación y el proceso core que ejecutara las distintas acciones necesarias del sistema que corren por debajo (demonio).

Para desarrollar el software de la zona cliente como ya hemos dicho Javascript sera nuestro lenguaje principal, la zona cliente ademas deberá de tener algún tipo de conexión exterior por mala que sea, en nuestro caso usamos un satélite que ya se encuentra disponible y dispositivos hardware inalámbricos que nos permitan extender una intranet de la capacidad deseada.

* Zona Proovedor

Esta parte del sistema se instalara en una zona que tenga disponible banda ancha a internet como puede ser ADSL, VDSL o fibra optica, en nuestro caso la zona proovedor se encontrara en una empresa de Madrid con disponibilidad de internet, el despliegue en fase de produccion es recomendable de que se haga en una maquina virtual o container para conseguir una capa de abstraccion portable de esta parte de la aplicacion.

El sistema operativo utilizado sera una distribucion de GNU/Linux como puede ser Debian o Ubuntu, sobre ella correremos un proceso de Python que se encargara de manejar el acceso real a los recursos solicitados por la zona cliente, aunque la zona cliente tenga una mala conexion y solo pueda acceder a internet a determinadas horas del dia, la zona proovedor sin embargo estara activa las 24h y no tendra ninguna restriccion a la hora de acceder al contenido.

### Directorio
Organizar el directorio de trabajo de este sistema no es tarea fácil como podemos ver en la __figura 2__, usamos varios lenguajes y en cada uno tiene que quedar bien separada cada parte correspondiente. Para poder agilizar esta tarea hemos usado la aplicación **Create-React-App** que nos brinda una arquitectura base para la parte de la **GUI**, esta organizado con web pack y nos permite tener separadas algunas zonas importantes como la carpeta public.

Una vez teniendo la base, hemos adaptado nosotros nuestra arquitectura creando las carpetas para los demás sistemas que queremos conectar como pueden ser el back End o la parte proveedor, todo organizado de una forma en la que se intenta que nunca tengas problema en reconocer la zona en la que estas y su código.

![esquema_principal](http://i.imgur.com/vCjKuwz.png)
<p class="footer_image">Figura 2</p>