# Reunion (2-11-2016)
En esta reunion principalmente hablamos sobre el protocolo de envio de datos desde la maquina situada en el Congo hasta la maquina situada en Madrid.
## Procedimiento de envio de datos
Los datos se enviarán via **FTP**, en Madrid se activará un protocolo que unicamente estará mirando si, en una carpeta determinada, algo ha cambiado.
 * Envio de datos con NodeJS.
 * El servidor FTP recibe datos en Madrid.
 * El protocolo se activa al notar el cambio y e inicia el procedimiento de descarga (utilizar watchdog)

## Prioridad segun el tipo de petición
Se realizará un parseo de las peticiones de descargas realizadas y estas se descargarán y enviarán a el Congo segun un orden de prioridad, en el Congo se realizará el mismo procedimiento para dar prioridad de red a ciertos datos

### Orden de prioridad
   1. Wikipedia
   2. Email
   3. Vademecum
   4. YouTube
