
## 3.3 Sistema

En esta sección de la memoria se procederá a explicar en detalle todo lo relacionado con el sistema que se ha desarrollado, para empezar, este sistema esta separado en dos secciones principales como podemos ver en la [figura 5]:

![image4]
<p class="footer_image">Figura 5: Esquema del sistema</p>

* Zona cliente

En nuestro sistema, esta será la zona que no disponga de banda ancha y su población no tenga acceso a internet, en nuestro caso esa zona es el Congo, en ella dispondremos como mínimo de una máquina con acceso a datos a través del satélite de una forma muy lenta con alto coste y a unas horas determinadas del día.

El sistema operativo utilizado sera una distribución GNU/Linux como Ubuntu, la máquina correrá dos procesos para nuestra zona cliente, uno de interfaz gráfica que permite a otros clientes conectarse remotamente a la GUI de la aplicación y el proceso core que ejecutará las distintas acciones necesarias del sistema que corren por debajo (demonio).

Para desarrollar el software de la zona cliente como ya hemos comentado en el cápitulo anterior _JavaScript_ será nuestro lenguaje principal, la zona cliente ademas deberá de tener algún tipo de conexión exterior por mala que sea, en nuestro caso usamos un satélite que ya se encuentra disponible y dispositivos hardware inalámbricos que nos permitan extender una intranet de la capacidad deseada.

* Zona Proovedor

Esta parte del sistema se instalará en una zona que tenga disponible banda ancha a internet como puede ser ADSL, VDSL o fibra óptica, en nuestro caso la zona proovedor se encontrará en una empresa de Madrid con disponibilidad de internet, el despliegue en fase de producción es recomendable que se haga en una maquina virtual o container para conseguir una capa de abstracción portable de esta parte de la aplicación.

El sistema operativo utilizado será una distribución de GNU/Linux como puede ser Debian o Ubuntu, sobre ella correremos un proceso de Python que se encargará de manejar el acceso real a los recursos solicitados por la zona cliente, aunque la zona cliente tenga una mala conexion y solo pueda acceder a internet a determinadas horas del día, la zona proovedor sin embargo estará activa las 24h y no tendrá ninguna restricción a la hora de acceder al contenido.

<div style="page-break-after: always;"></div>

### Funcionamiento

MCloud no solo funciona como un proveedor de internet en sitios donde hay difícil acceso, también gestiona el modo en el que se va a realizar la sincronización (vease [Figura 6]).

Como ya sabemos, el sistema está compuesto por varios módulos, un ejemplo podría ser Wikipedia y YouTube. Las peticiones de Wikipedia entonces al ser de finalidad didáctica deberían tener preferencia sobre las otras, al igual que el módulo Vademécum (medicina) que independientemente de las demás peticiones se actualizara automáticamente para que los usuarios puedan conseguir información sobre los medicamentos.

<img class="caso_de_uso_modelo" src="DocsMCloud/images/diagrama_completo.png"/>
<p class="footer_image">Figura 6: Esquema de funcionamiento del sistema</p>

Debido al problema horario y que la descarga solo se efectuara a determinadas horas, MCloud tiene que contar con un sistema de cola que guarde preferencia sobre ciertos tipos de peticiones y como no sobre la hora a la que se pidió o lo que es lo mismo, el orden de prioridad sin contar el tipo lo da la hora en el que la realices. Esto no es suficiente si queremos tener en cuenta que habrá peticiones para el ocio, para la educación y para la medicina.

Para solucionar este problema MCloud tiene un sistema de prioridades. Todas las peticiones se encolaran de igual forma solo que las de medicina (Vademécum) se descargaran automáticamente antes de cualquier otro procesado y las de Wikipedia tendrán prioridad sobre las de YouTube.

<div style="page-break-after: always;"></div>

### Directorio
Organizar el directorio de trabajo de este sistema no es tarea fácil como podemos ver en la [figura 7], usamos varios lenguajes y en cada uno tiene que quedar bien separada cada parte correspondiente. Para poder agilizar esta tarea hemos usado la aplicación _Create-React-App_ que nos brinda una arquitectura base para la parte de la _GUI_, está organizado con _Webpack_ y nos permite tener separadas algunas zonas importantes como la carpeta public.

Una vez teniendo la base, nosotros hemos adaptado nuestra arquitectura creando las carpetas para los demás sistemas que queremos conectar como pueden ser el _back-end_ o la parte proveedor, todo organizado de una forma en la que se intenta que nunca tengas problema en reconocer la zona en la que estas y su código.

![image5]
<p class="footer_image">Figura 7: Esquema del directorio</p>
