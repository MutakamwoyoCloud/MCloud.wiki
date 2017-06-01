
##### Peticiones

Este es el componente principal en el cual se representa el formulario para solicitar las nuevas peticiones de búsqueda y una tabla con los resultados (si los hubiera).
Como se comentó en la sección anterior una de las ventajas de ReactJS es que los componentes que la forman son reutilizables y muy fáciles de mantener al estar divididos en porciones pequeñas, por lo tanto este en concreto nos sirve para manejar tanto las peticiones del módulo de _Wikipedia_ como las de _YouTube_.
Este componente está formado por otros dos _NameForm_ y _Table_ que veremos más en detalle en la siguiente sección.

###### Descripción de las funciones contenidas en el componente:

####### constructor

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
Crea el componente, hereda las propiedades (props) del componente desde el cual es llamado (en este caso la propiedad name que recibe desde el componente _Principal_) y define los atributos propios del componente.

####### solicitaDatos

``` javaScript
     solicitaDatos(data, resource, path, myThis){
    var urlpath = path;
    $.ajax({
        url: urlpath,
        type: "POST",
        data: JSON.stringify(data),
        contentType: "application/json",
        success: function(response) {
          console.log(response);
        },
        error: function(response) {
          console.log("error");
        }
    });
  }
```
Se encargada de realizar las peticiones (POST) para obtener los datos que el usuario ha solicitado durante su búsqueda, a continuación podremos ver como esta función será pasada al componente _NameForm_ que será el encargado de recoger dichos parámetros para poder ser procesados y enviados.

###### Evento de cambio

``` javaScript
handleChange(event){
    var that = this;
    var params = {};
    params.success = function(request,response){
      that.table = response;
      that.render();
      that.forceUpdate();
    }
    params.data = event.target.value;
    if (this.name === "Wikipedia")
      params.type = "wiki";
    if (this.name === "Youtube")
      params.type = "youtube";
    if(params.data !== "")
      CommonActions.list(params, "search");
  }
``` 
Este método es el encargado de indicar si hay datos relacionados con los parámetros de búsqueda introducidos por el usuario,diferenciando si la búsqueda se está realizando desde el módulo de _Wikipedia_ o de _Youtube_ esta función será utilizada en el componente _Table_.que hará que la tabla se muestre o no en función de si existen coincidencias entre los datos introducidos y los previamente almacenados.

####### render

``` javaScript
 render() {
    return (
      <div>
        <form onSubmit={this.handleSubmit}>
        <Row>
          <Col sm={10} large={8}>
            <h1 className="texto_principal_peticiones App-header">
                   {this.name}
            </h1>
          </Col>
        </Row>
        </form>
        <Row>
          <div className="search">
            <fieldset>
              <legend><h3>{"Nueva Peticion"}</h3></legend>
              <NameForm Change={this.handleChange} 
                        solicitaDatos={this.solicitaDatos} 
                        that={this.thisPrincipal} 
                        name={this.name}/>
            </fieldset>
          </div>
          <div className="search">
            <fieldset>
              <legend>Resultados</legend>
              <Table rows={this.table} type={this.name}/>
            </fieldset>
          </div>
        </Row>
      </div>
    );
  }
``` 
Este es el método que hace visible el componente, puede apreciarse como se llama al componente _NameForm_ y el componente _Table_ pasándola como atributo los métodos mencionadas anteriormente para que ellos, como componente de forma independiente, realicen las funciones necesarias correspondientes.


###### NameForm

Este componente está incluido en el anterior, más concretamente es la parte que corresponde al formulario de búsqueda de nuevas peticiones. Pasamos a analizar los métodos principales que hemos comentado en el apartado anterior.

####### constructor 
``` javaScript
      constructor(props) {
    super(props);
    this.props = props
    this.name = props.name;
    this.solicitaDatos = props.solicitaDatos;
    this.thisPrincipal = props.that;
    this._notificationSystem = null
    this.handleSubmit = this.handleSubmit.bind(this);
  }
```
Método que crea el componente, podremos apreciar cómo hereda las propiedades(props) del componente que lo está utilizando (en este capo _Peticiones_) entre ellos el método _solicitaDatos_ que habíamos comentado en el apartado anterior.

####### handleSubmit

```  javaScript
handleSubmit(event) {
    event.preventDefault();
    var urlpath = "/api/form";
    var data = {}
    if (this.name === "Wikipedia")
      data.type = "wiki";
    if (this.name === "Youtube")
      data.type = "youtube";
    data.search = this.refs.search.value;
    data.num= (this.refs.number.value!=="") ? this.refs.number.value : 1;
    if(data.search !== ""){
      this.solicitaDatos(data, "", urlpath, this.thisPrincipal);
      this._notificationSystem.addNotification({
          message: 'Peticion enviada',
          level: 'success'
        });
    }
    else {
      if (this._notificationSystem)
        this._notificationSystem.addNotification({
          message: 'Rellena el campo de busqueda',
          level: 'error'
        });
    }
  }
```

Este método se encarga de recoger los datos introducidos en el formulario y utilizando la función _solicitarDatos_ del componente _NameForm_ realiza las peticiones, se muestra un mensaje de confirmación en caso de que la petición se haya realizado con éxito o de error si por el contrario, no se ha introducido ningún criterio de búsqueda en el formulario.

####### render
``` javaScript
   render() {
    var numAndSearch = "";
    if (this.name !== "Vademecum") {
      numAndSearch =  <Row className="search">
                        <Column small={5} large={3}>
                          <label>{"Numero de coincidencias"}</label>
                          <input placeholder="3" 
                                 ref="number" 
                                 type="number"/>
                        </Column>
                        <Column small={2} large={3}>
                          <Button type="submit">
                                 <Send size={Sizes.small} />
                          </Button>
                          <NotificationSystem ref="notificationSystem" />
                        </Column>
                      </Row>;
    }
        
    return (
      <div className="grid_form_request">
       <form onSubmit={this.handleSubmit}>
        <Row className="search">
          <Column small={12} large={12}>
            <label>search:</label> 
            <input 
                  placeholder={"introduce la busqueda"} 
                  onChange={this.props.Change} 
                  ref="search" 
                  type="text"/>
          </Column>
        </Row>
        {numAndSearch}
       </form>
      </div>
    );
  }
```
Pinta el componente teniendo en cuenta, en primer lugar que no se trate del módulo vademécum ya que este no tendrá una opción de búsqueda en el que se especifiquen el número de resultados que se desea recibir. El resto del método muestra el formulario que podemos apreciar en la [figura 10].

![image10]
<p class="footer_image">Figura 11: Tabla resultados busqueda</p>


###### Table
Este es el otro componente que se incluye en _Peticiones_. Su finalidad es mostrar la tabla con los resultados de búsquedas que ya se han realizado previamente, mostrando en cada una de las filas los distintos contenidos relacionados con la misma.
Cuando pulsemos en alguna de ellas el sistema nos reaccionará al componente _Result_ que es encargado de mostrar el contenido.

####### constructor

``` javaScript
    constructor(props) {
    super(props);
    this.rows = this.props.rows;
    this.handleSubmit = this.handleSubmit.bind(this);
  }
```
Crea el componente.

####### handleSubmit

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
Cuando seleccionamos una fila de la tabla, se llama a esta función que nos trae el contenido con el que esta relacionado, si todo funciona correctamente se redirige al componente _Result_ por medio del _browserHistory.push_ añadiendo el salto a esa "ruta" (componente _Result_) y pesándola la información del contenido.

####### render

``` javaScript
    render(){
    this.rows = this.props.rows;
    var length = 10;
    var that = this;
    if(this.rows){
      var rows = Object.keys(this.rows).map(function (key) { 
          return that.rows[key]; 
      });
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
              <Button id={rows[rowIndex]["name"]} 
                     onClick={this.handleSubmit}>
                 Read
              </Button>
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

