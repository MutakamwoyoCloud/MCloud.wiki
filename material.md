
### 3.2.1 Material y consideraciones
Debido a las dificultades a las que se tiene que enfrentar el proyecto, como la escasez de electricidad y el bajo presupuesto, optamos por la construcción de la intranet mediante miniordenadores de bajo coste y repetidores tipo Airfiber Wireless.

Para elegir el modelo de miniordenador, buscamos la opción más ajustada en relación potencia-precio del mercado (vease [Figura 1]). Elegimos la Odroid-XU4 ya que satisface las necesidades de potencia del proyecto teniendo un precio ajustado.
Las bondades de la Odroid-XU4 han sido demostradas en numerosos benchmarks, donde consigue resultados superiores a la Rapsberry Pi 2 y la Odroid-U3.
![](http://www.hardkernel.com/main/_Files/prdt/2016/201602/201506301905569693.jpg)
<p class="footer_image">Figura 1: Benchmarks entre miniordenadores</p>

Especificaciones Odroid-XU4:  
```
Procesador: Samsung Exynos5422 Cortex™-A15 2Ghz and Cortex™-A7 Octa core CPUs
GPU: Mali-T628 MP6
Memoría RAM: 2Gbyte LPDDR3 RAM (750Mhz, 12GB/s de ancho de banda, 2x32 bit bus)
Periféricos: 
 2 x USB 3.0, 1 x USB 2.0 
 Gigabit Ethernet port
 HDMI 1.4a for display
Toma de corriente: 5V - 4A
Sistema operativo: Ubuntu 15.4
Dimensiones: 82 x 58 x 22 mm approx. (peso: 60 g incluyendo ventilador / 38 g sin ventilador)
```
Especificaciones AirFiber Wireless Adapter:
```
Tasas de transferencía mayores a 1.4 Gbps
Álcance mayor de 13 Km.
```
 
A la hora de construir cada uno de los servidores utilizaremos 4 Odroid-XU4 por cada uno, de tal manera que cada Odroid se encargue de diferentes módulos del sistema. Con esto tratamos de aliviar la carga de trabajo que tiene que soportar el servidor, juntando los servicios menos demandados y dando prioridad a los servicios que más se usan.


Distinguimos dos etapas para la implementación _Hardware_:
1. **Implantación en el cibercafé**: Modelo básico de componentes mostrados en la [Figura 2] con un sólo puesto montado en el cibercafé con todos los servicios disponibles, sin utilizar repetidores ni estar conectado a otro lugar.

![image1]
<p class="footer_image">Figura 2: Presupuesto cibercafé</p>

2. **Extensión del servicio**: Ampliación de la intranet a más lugares, lo que conllevaría el montaje de más mini ordenadores y de repetidores, nombrados en la [Figura 3], en cada uno de los puestos de la intranet. 
A continuación presentamos una lista con los componentes _Hardware_ necesarios para llevar a cabo este despliegue:

![image2]
<p class="footer_image">Figura 3: Presupuesto extension</p>
           





