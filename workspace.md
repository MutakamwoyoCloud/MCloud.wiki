## Configurando el workspace donde trabajar en el proyecto


Forkea el proyecto desde este mismo repositorio de git.

_opcional : bajate el [Script](https://drive.google.com/file/d/0B3U8mjzmUP4dZzhmNjZrOUNVX3M/view?usp=sharing) hecho por Juan si usas Linux y quieres que se configure todo automaticamente._

Si quieres hacerlo tu manualmente estos son los pasos que realiza el script:

Variables del ejemplo:
* ${repositorio}: tu FORK https://github.com/[Nombre de tu usuario]/MCloud.git
* ${nombre_remoto}: como te de la gana llamar al remoto, por ej: upstream


```
git clone ${repositorio} 
git remote add ${nombre_remoto} https://github.com/MutakamwoyoCloud/MCloud.git 
git fetch --all
git branch development ${nombre_remoto}/development
git branch react ${nombre_remoto}/react 
git branch node ${nombre_remoto}/node 
git branch inetside ${nombre_remoto}/inetside 

```


Esto hace que cuando estes situado en tus ramas busque solo los remotos al usar los comando git push (a tu fork) o git pull (a MCloud) sin embargo esto tampoco es necesario.

Puedes hacer lo mismo usando los comandos:

```
git push [nombre remoto] [nombre rama]
git pull [nombre remoto] [nombre rama]
```

