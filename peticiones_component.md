# Peticiones

Este es el componente principal en el cual se representa el formulario para solicitar las nuevas peticiones de búsqueda y una tabla con los resultados (si los hubiera).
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


## NameForm

Este componente está incluido en el anterior, más concretamente es la parte que corresponde al formulario de búsqueda de nuevas peticiones.

 * Métodos: 
```
 1. `render`: Devuelve el codigo HTML relacionado con el componente.

 2. `handleSubmit`:Realiza la peticion post de una nueva búsqueda.

 3. `constructor`: Realiza la creacion de la clase del componente.

 4. `componentDidMount`: Muestra notificaciones sobre el éxito o fracaso de la solicitud de nuevaspeticiones.
```

# Table
Este es el otro componente que se incluye en _Peticiones_. Su finalidad es mostrar la tabla con los resultados de búsquedas que ya se han realizado previamente, mostrando en cada una de las filas los distintos contenidos relacionados con la misma.
Cuando pulsemos en alguna de ellas el sistema nos rediccionará al componente _Result_ que es encargado de mostrar el contenido.

## constructor

``` javaScript
    constructor(props) {
    super(props);
    this.rows = this.props.rows;
    this.handleSubmit = this.handleSubmit.bind(this);
  }
```
Crea el componente.

## handleSubmit

``` javaScript
    handleSubmit(event) {
    var params = {};
    params.success = function(request,response){
      browserHistory.push({
        pathname: '/result',
        state: { data: response }
      });
    }
    params.error = function(response){
      console.log(response);
    }
    params.data = event.target['id'];
    params.type = "wiki";
    if(params.data !== "")
      CommonActions.list(params, "getData");
    event.preventDefault();
  }
```
Cuando seleccionamos una fila de la tabla, se llama a esta función que nos trae el contenido con el que esta relacionado, si todo funciona correctamente se redirige al componente _Result_ por medio del _browserHistory.push_ añadiendo el salto a esa "ruta" (componente _Result_) y pasándole la información del contenido.

## render

``` javaScript
    render(){
    this.rows = this.props.rows;
    var length = 10;
    var that = this;
    if(this.rows){
      var rows = Object.keys(this.rows).map(function (key) { return that.rows[key]; });
      length = this.rows.length;
      return(
        <Table
          rowHeight={50}
          rowsCount={length}
          width={1200}
          height={50*(length+1)}
          headerHeight={50}>
          <Column
            header={<Cell>{"Description"}</Cell>}
            cell={<TextCellName data={rows} col="data" col2="name"/>}
            width={600}
            fixed={true}
            align={'center'}
          />
          <Column
            header={<Cell>{"leer"}</Cell>}
            cell={({rowIndex, ...props}) => (
              <Button id={rows[rowIndex]["name"]} onClick={this.handleSubmit}>Read</Button>
            )}
            width={600}
            fixed={true}
            align={'center'}
          />
        </Table>
      );
    }
    else 
      return(<div>"Enter search..."</div>);
  }
```
Esta función muestra la tabla de resultados en caso de que los haya (_if(this.rows)_) si no simplemente mostrará un texto indicando al usuario que introduzca una nueva búsqueda.

