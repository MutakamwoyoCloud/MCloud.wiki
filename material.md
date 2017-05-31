
## Componentes Hardware y Presupuesto.
Debido a las dificultades a las que se tiene que enfrentar el proyecto, como la escasez de electricidad y el bajo presupuesto, optamos por la construcción de la intranet mediante miniordenadores de bajo coste y repetidores tipo Airfiber Wireless.

Para elegir el modelo de miniordenador, buscamos la opción más ajustada en relación potencia-precio del mercado. Elegimos la Odroid-XU4 ya que satisface las necesidades de potencia del proyecto teniendo un precio ajustado.

Especificaciones Odroid-XU4:  
```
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
1. **Implantación en el cibercafé**: Modelo básico de componentes mostrados en la [Figura 15] con un solo puesto montado en el cibercafé con todos los servicios disponibles, sin utilizar repetidores ni estar conectado a otro lugar.

![presupuesto1](http://i.imgur.com/DYEk2Ij.png)
<p class="footer_image">Figura 15</p>

2. **Extensión del servicio**: Ampliación de la intranet a más lugares, lo que conllevaría el montaje de más mini ordenadores y de repetidores, nombrados en la [Figura 16], en cada uno de los puestos de la intranet. 
A continuación presentamos una lista con los componentes _Hardware_ necesarios para llevar a cabo este despliegue:

![](http://i.imgur.com/w5icv69.png)
<p class="footer_image">Figura 16</p>
           





