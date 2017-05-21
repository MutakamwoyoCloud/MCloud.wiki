# Peticiones

Este es el componente principal en el cual se representa el formulario para solicitar las nuevas peticiones de búsqueda y una tabla con los resultados (si los hubuera).
Como se comentó en la sección anterior una de las ventajas de ReactJS es que los componentes que la forman son reutilizables y muy fáciles de mantener al estar divididos en porciones pequeñas, por lo tanto este en concreto nos sirve para manejar tanto las peticiones del módulo de _Wipikedia_ como las de _YouTube_ y las de _Vademecum_.
Este componente está formado por otros dos _NameForm_ y _Table_ que veremos más en detalle en la siguiente sección.

## Descripción de las funciones contenidas en el componente:

### constructor

``` javascript
      constructor(props){
      super(props);
      this.name = props.route.name;
      this.handleChange = this.handleChange.bind(this);
      this.table = undefined;
      this.thisPrincipal = props.AppThat;
      this.handleSubmit = this.handleSubmit.bind(this);
  }
```
Esta función es la encargada de crear el componente, hereda las propiedades (props) del componente desde el cual es llamado y define los atributos propios del componente.


