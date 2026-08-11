# Proyecto Ecommerce Básico

Este es un proyecto de frontend para una tienda en línea simple como parte del Trabajo práctico final de la materia Desarrollo de sistemas web Frontend de la carrera Tecnicatura Superior en Desarrollo de Software. 
Permite a los usuarios ver productos, buscar un artículo específico, agregarlo a un carrito de compras y ver el contenido del carrito.

## Características

- **Visualización de Productos**: Carga y muestra una lista de productos desde una API externa en la página principal.
- **Búsqueda de Productos**: Permite a los usuarios buscar un producto por su nombre.
- **Carrito de Compras**: Funcionalidad para agregar productos a un carrito y ver el total.
- **Persistencia de Datos**: El carrito de compras persiste entre sesiones del navegador gracias a `localStorage`.
- **Diseño Responsivo Básico**: La interfaz se adapta a diferentes tamaños de pantalla.

## Tecnologías Utilizadas

- **HTML5**: Para la estructura de las páginas web.
- **CSS3**: Para el diseño y la presentación visual.
- **JavaScript (ES6+)**: Para toda la lógica interactiva del lado del cliente.
- **Fake Store API**: Utilizada como backend para obtener datos de productos.

## Estructura del Proyecto

- `index.html`: La página de inicio que muestra todos los productos.
- `filtrarProductos.html`: Contiene un formulario para buscar un producto específico.
- `carrito.html`: Muestra los productos que han sido agregados al carrito.
- `contacto.html`: Una página de contacto simple.
- `styles.css`: La hoja de estilos que da formato a todas las páginas.
- `main.js`: El corazón del proyecto. Contiene todo el código JavaScript para la manipulación del DOM, la interacción con la API y la lógica del carrito.

## Conceptos Clave en `main.js`

El archivo `main.js` centraliza toda la funcionalidad. A continuación se explican los conceptos más importantes implementados.

### 1. Uso de la API `fetch`

La API `fetch` se utiliza para realizar solicitudes de red (HTTP) y obtener los datos de los productos desde la Fake Store API. Es una alternativa moderna y basada en promesas a `XMLHttpRequest`.

**Ejemplo (Cargando todos los productos en `index.html`):**

```javascript
fetch('https://fakestoreapi.com/products')
  .then(response => {
    // Se comprueba si la respuesta de la red fue exitosa (status 200-299)
    if (!response.ok) throw new Error(response.status);
    // Se convierte la respuesta a formato JSON
    return response.json();
  })
  .then(data => {
    // 'data' es ahora un array de objetos de productos
    // Aquí se procesan los datos para mostrarlos en la página
    data.forEach(producto => {
      // ... código para crear y mostrar cada producto
    });
  })
  .catch(error => {
    // Se captura cualquier error que ocurra durante la solicitud o el procesamiento
    console.error('Error al obtener los productos:', error);
  });
```

- **`.then(response => ...)`**: La primera promesa se resuelve con el objeto `Response` completo. Verificamos si la solicitud fue exitosa y luego usamos `.json()` para extraer y parsear el cuerpo de la respuesta como JSON.
- **`.then(data => ...)`**: La segunda promesa se resuelve con los datos ya en formato JSON (en este caso, un array de productos), listos para ser utilizados.
- **`.catch(error => ...)`**: Captura errores de red o problemas durante el encadenamiento de promesas, permitiendo una gestión de errores robusta.

### 2. Manipulación del DOM

JavaScript se utiliza para modificar dinámicamente el contenido y la estructura del HTML.

- **Selección de Elementos**: Se usan métodos como `document.getElementById()` para obtener una referencia a los contenedores donde se mostrará el contenido.
- **Creación de Elementos**: Con `document.createElement('div')`, se crean nuevos elementos HTML en memoria.
- **Modificación y Adición**: Se establece el contenido de los nuevos elementos usando la propiedad `innerHTML` y se añaden al DOM con `elemento.appendChild()`, haciéndolos visibles en la página.

**Ejemplo (Creación de la tarjeta de un producto):**
```javascript
const div = document.createElement('div');
div.className = 'producto';
div.innerHTML = `
  <img src="${producto.image}" alt="${producto.title}">
  <h2>${producto.title}</h2>
  <p>Precio: $${producto.price}</p>
  <button class="agregar-carrito-btn">Agregar al Carrito</button>
`;
contenedor.appendChild(div); // 'contenedor' es un elemento ya existente en el HTML
```

### 3. Gestión de Eventos

Para hacer la página interactiva, se utilizan `EventListeners` que "escuchan" acciones del usuario.

- **`addEventListener('click', ...)`**: Se asigna a los botones "Agregar al Carrito" y "Vaciar Carrito" para ejecutar una función cuando el usuario hace clic.
- **`addEventListener('submit', ...)`**: Se usa en el formulario de búsqueda para interceptar el envío, prevenir el comportamiento por defecto (recargar la página) y ejecutar la lógica de búsqueda.

### 4. `localStorage` para Persistencia del Carrito

Para que el carrito no se vacíe al recargar la página o cerrar el navegador, se utiliza el `localStorage` del navegador.

- **Guardar datos**: `localStorage.setItem('carrito', JSON.stringify(carrito));`
  - Antes de guardar un objeto o array en `localStorage`, debe ser convertido a una cadena de texto en formato JSON usando `JSON.stringify()`.
- **Leer datos**: `JSON.parse(localStorage.getItem('carrito')) || [];`
  - Al recuperar los datos, `localStorage.getItem()` devuelve una cadena. `JSON.parse()` la convierte de nuevo en un objeto/array de JavaScript. El `|| []` asegura que si no hay nada en el `localStorage`, se inicie con un carrito vacío.
- **Eliminar datos**: `localStorage.removeItem('carrito');`
  - Se utiliza para vaciar el carrito.

## Cómo Ejecutar el Proyecto

Dado que este es un proyecto de frontend puro, no requiere un servidor complejo. Simplemente abre los archivos `.html` (`index.html`, `filtrarProductos.html`, etc.) en tu navegador web preferido.