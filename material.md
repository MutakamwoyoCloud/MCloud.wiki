
## Componentes Hardware y Presupuesto.
Debido a las dificultades a las que se tiene que enfrentar el proyecto, como la escasez de electricidad y el bajo presupuesto, optamos por la construcción de la intranet mediante miniordenadores de bajo coste y repetidores tipo Airfiber Wireless.

Para elegir el modelo de miniordenador, buscamos la opción más ajustada en relación potencia-precio del mercado. Elegimos la Odroid-XU4 ya que satisface las necesidades de potencia del proyecto teniendo un precio ajustado.

Especificaciones Odroid-XU4:  
```
* Samsung Exynos5422 Cortex™-A15 2Ghz and Cortex™-A7 Octa core CPUs
* Mali-T628 MP6(OpenGL ES 3.1/2.0/1.1 and OpenCL 1.2 Full profile)
* 2Gbyte LPDDR3 RAM PoP stacked
* eMMC5.0 HS400 Flash Storage
* 2 x USB 3.0 Host, 1 x USB 2.0 Host
* Gigabit Ethernet port
* HDMI 1.4a for display
* Size : 83 x 58 x 20 mm approx.(excluding cooler)
5V - 4A
70 MB/s
Ubuntu 15.4
82 x 58 x 22 mm approx. (peso: 60 g incluyendo ventilador / 38 g sin ventilador)
```
Especificaciones AirFiber Wireless Adapter:
```
1.4+ Gbps
13+ Km
```
 
A la hora de construir cada uno de los servidores utilizaremos 4 Odroid-XU4 por cada uno, de tal manera que cada Odroid se encargue de diferentes módulos del sistema. Con esto tratamos de aliviar la carga de trabajo que tiene que soportar el servidor, juntando los servicios menos demandados y dando prioridad a los servicios que más se usan.


Distinguimos dos etapas para la implementación _Hardware_:
1. **Implantación en el cibercafé**: Modelo básico de componentes mostrados en la [Figura 1] con un solo puesto montado en el cibercafé con todos los servicios disponibles, sin utilizar repetidores ni estar conectado a otro lugar.

![image1]
<p class="footer_image">Figura 1: Presupuesto cibercafé</p>

2. **Extensión del servicio**: Ampliación de la intranet a más lugares, lo que conllevaría el montaje de más mini ordenadores y de repetidores, nombrados en la [Figura 2], en cada uno de los puestos de la intranet. 
A continuación presentamos una lista con los componentes _Hardware_ necesarios para llevar a cabo este despliegue:

![image2]
<p class="footer_image">Figura 2: Presupuesto extension</p>
           





