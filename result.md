
<div style="page-break-after: always;"></div>
#### 3.3.2.2.2 Módulo Resultados 

Este es el componente más sencillo de todos, podríamos decir que es el componente mínimo que podemos crear en _ReactJS_, ya que su única funcionalidad es mostrar información, los únicos métodos que tiene son el _constructor_ y el _render_ para mostrar la información en formato _HTML_.

#### Métodos

###### constructor

El componente se crea y recibe una array con los datos que deberá mostrar en su método render.

``` javaScript
    constructor(props){
    super(props);
    if (Array.isArray(props.location.state.data))
      this.datos = props.location.state.data[0].data;
    else
      this.datos = props.location.state.data.data;
  }
```

###### render

Este método render simplemente muestra el título del contenido que se está visualizando y a continuación el desarrollo del mismo.
En la [figura 12] se refleja la vista del componente, siguiendo con el ejemplo de la [figura 10] del componente peticiones donde se mostraba una tabla con los resultados de la búsqueda.

``` javaScript
    render() {
    return (
      <div>
        <Row isColumn>
         <h1 className="texto_principal_peticiones">{this.datos.name}</h1>
        </Row>
        <Row isColumn>
          <div className="search">
            <fieldset>
              <legend><h3>Contenido</h3></legend>
                {this.datos.content}
            </fieldset>
          </div>
        </Row>
      </div>
    );
  }
```

![image11]
<p class="footer_image">Figura 11: Muestra datos wikipedia</p>

 <div style="page-break-after: always;"></div>
