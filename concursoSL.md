###  Nombre del proyecto 
Mutokamwoyo Cloud

### Descripción corta

«Mutoka Mwoyo Cloud» es un proyecto de voluntariado coordinado por varios estudiantes
de la Facultad de Informática de la Universidad Complutense de Madrid  que cursan su 
último año académico de Ingeniería informática (2016-2017). En colaboración con la ONG «Projet Ditunga» 
Tiene como objetivo implementar una red Intranet en el pueblo congoleño de Ngandanjika
para poder abastecer de información básica a su población y, en especial, a los médicos
del hospital «Virgen de Guadalupe» y a los estudiantes y profesores del colegio «La Robertanna».


### Descripción larga

Nuestro proyecto hará posible que muchas más personas puedan tener acceso a esta importante 
herramienta necesaria en casi cualquier ámbito a cualquier hora del día gracias a la infraestructura
que implementaremos allí.

Las principales estructuras a las que este proyecto quiere dar servicio inicialmente son:
 1. Cibercafé.
 2. Hospital «Virgen de Guadalupe».
 3. Colegio «La Robertanna».


Empezaremos instalando los sistemas en el cibercafé para proporcionar servicio a los ciudadanos de la zona 
y posteriormente se enviará la señal al hospital para que los médicos que trabajan en este, 
puedan tener un acceso rápido a ciertos recursos necesarios para realizar su actividad laboral.


Cuando estas dos estructuras estén completamente abastecidas y estables, se podrá ampliar el sistema para que 
pueda dar soporte también a las escuelas y centros cercanos que tenga la ONG.


#### Conexión:
Esta conexión se realiza a través de un satélite, este satélite tiene una baja velocidad tanto de subida como de bajada,  en su mayoría, el cibercafé es el principal consumidor de este servicio de Internet, pero también es importante para los médicos, para que estos puedan consultar informaciones referentes con su trabajo.
Toda esta demanda de información no puede ser sostenida por el sistema actual, debido a su baja capacidad y a la cantidad de demandantes. Este es el gran problema que pretende resolver este proyecto.
Dado el gran problema de capacidad que tiene la red proporcionada por el satélite, el sistema se dedicará a guardar, durante el día, todas las peticiones que realicen los usuarios del sistema, de esta forma, todas las peticiones que no sean urgentes, podrán guardarse y no saturan el sistema, dejando así todo el ancho de red a las peticiones urgentes que puedan surgir durante el día. 
Al llegar una hora determinada de la noche,cuando el uso de la red sea el mínimo posible,el sistema desencadenará todo su potencial,procesando todas las peticiones realizadas durante el día, para ello el sistema comprime lo máximo posible las peticiones y, a través del satélite, envía una petición con el paquete comprimido a Madrid para procesarlas y transformarlas en documentos con la información solicitada.
Estos documentos se separaran por contenido y serán enviados con la máxima comprensión posible de vuelta al sistema instalado en el Congo, cuando los paquetes comprimidos lleguen al Congo, el sistema procederá a la descompresión del mismo,de esta forma, todas las peticiones solicitadas por los usuarios durante el día, se convertirán en información LOCAL almacenada para que pueda ser mostrada en el formato preferible como puede ser una página web.

#### Objetivos
* Implementar un servicio de Internet a disposición de todos habitantes de Ngandanjika (RD Congo).
* Fomentar el uso de Internet para incrementar los conocimientos médicos del personal del hospital.
* Fomentar el uso de Internet para incrementar los conocimientos del profesorado y los estudiantes del colegio.

#### Acciones y Medios usados
* Conexión vía satélite a Internet, con un ancho de banda de 128 a 384 kbps.
* Un servidor que gestione las peticiones de la red de una manera útil con los medios que disponemos.
  Para ello recurriremos al diseño de uno propio buscando optimizar el consumo y la gestión de los recursos a nuestro      alcance.
* Antenas Wifi de baja frecuencia para conectar redes a grandes distancias, ya que debemos plantear una etapa del proyecto   en la que conectaremos el cibercafé al hospital.
* Un servidor alojado en España que se encargaría de realizar las peticiones del servidor en el Congo con el fin de   optimizar el uso de la red y de los recursos.

#### Primera fase: 
Prototipo del servicio funcional situado en el cibercafé que ya dispone de una conexión a Internet totalmente limitada:
Este prototipo actuará como ordenador en el nuevo servicio y sobre el que implementaremos directamente el software que creemos exclusivamente para este proyecto.

#### Segunda fase:
Extensión del prototipo funcional a zonas de gran importancia como el Hospital o el Colegio, para ello necesitamos comprar antenas que permitan extender el servicio de forma inalámbrica.

#### Fase final
Servicio global en todo el área con la posibilidad de añadir maquinas que extiendan el servicio a otros lugares, dependiendo del nivel de expansión del servicio necesitaremos presupuesto para más clientes (máquinas) además de la infraestructura necesaria para extender la red.

### Bibliotecas externas 
* archiver
* babel 
* concurrently
* express
* fixed-data-table
* foundation-sites
* fs
* ftp
* jquery
* node
* react

### Lenguajes de programación
* python
* javaScript:
    1. nodejs
    2. reactjs

### Licencia del proyecto 
GNU Affero General Public License (AGPL) version 3. 

#### [Link del concurso] (http://www.concursosoftwarelibre.org/1617/)