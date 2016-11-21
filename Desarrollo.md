## Metodología de trabajo

Para trabajar en el proyecto vamos a seguir una metodología de trabajo "segura" que nos permita trabajar en equipo de una forma satisfactoria.

## Explicación


Ramas:

* **master**
  * Es la rama que tendrá una versión mas o menos correcta del proyecto, en la que se pueda mostrar lo trabajado
  * No debemos subir nunca a esta rama cambios por nuestra cuenta
  * Solo la actualizaremos cuando tengamos un software totalmente funcional y se pueda mostrar
  * La actualización se hace directamente haciendo un safe merge desde develop
  * Tiempo de vida: infinito


* **develop**
  * Rama por excelencia donde estará el trabajo del equipo hasta que decidamos actualizarlo a master.
  * Tampoco debemos subir cambios directamente a esta rama
  * Los cambios que se suban a esta rama tienen que ser antes comprobados en nuestras ramas individuales
  * Tiempo de vida: infinito


* **rama individual o FORK**
  * Rama o REMOTO donde trabajas, de nombre puede ser el tuyo propio o el que quieras
  * Es la rama/remoto donde realizará todo su trabajo una determinada persona
  * La interacción de cada persona con su rama es directa y puede tener el proyecto en el estado que quiera (errores de compilación)
  * Una vez la rama este "limpia" y con todos los cambios ok se procedera un mergeo para actualizar tus cambios individuales a develop
  * En caso de trabajar con un remoto en lugar de con una rama se procedera a hacer un pull request en vez del punto anterior.
  * Tiempo de vida: infinito o temporal

ej:

  git branch semedi -> rama donde trabajare yo


* **fixes determinados**
  * Rama para arreglar determinados problemas que surjan a la hora de desarrollar (o que le surjan a otro) y no quieras comprometer tu rama
  * Son ramas temporales que solo viven para arreglar determinados problemas
  * Pueden usarse para arreglar bugs averiguados en fase master: hotfixes
  * Tiempo de vida: temporal

ej

  git branch arreglando_las_manos

Rama que hemos creado al darnos cuenta en master de que hay un bug con las manos que debe ser resuelto inmediatamente, como nuestra rama puede no estar presentable podemos arreglarlo directamente aquí reverenciando la rama master o develop ya que deberían ser funcionales.


## Ejemplo de diagrama con una metodología casi idéntica:

![http://nvie.com/posts/a-successful-git-branching-model/](http://nvie.com/img/git-model@2x.png)


1. feature branches -> nuestras ramas individuales
2. master & develop -> exactamente igual
3. hotfixes -> una forma de usar las ramas de fixes determinados
