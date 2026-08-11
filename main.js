


// Código para la pagina index.html
if (document.getElementById('productos')) {
  fetch('https://fakestoreapi.com/products')
    .then(response => {
      if (!response.ok) throw new Error(response.status);
      return response.json();
    })
    .then(data => {
      const contenedor = document.getElementById('productos');
      data.forEach(producto => {
        const div = document.createElement('div');
        div.className = 'producto';
        div.innerHTML = `
        <img src="${producto.image}" alt="${producto.title}">
          <h2>${producto.title}</h2>
          <p>Precio: $${producto.price}</p>
          <p>Categoría: ${producto.category}</p>
          <button class="agregar-carrito-btn">Agregar al Carrito</button>
        `;
        contenedor.appendChild(div);

        // Añadimos el listener al botón recién creado
        div.querySelector('.agregar-carrito-btn').addEventListener('click', () => {
          agregarAlCarrito(producto);
        });
      });
    })
    .catch(error => {
      console.error('Error al obtener los productos:', error);
    })
    .finally(() => {
      console.log('Finalizado');
    });
}

// Código para la página de filtrado (filtrarProductos.html)
const filtrarForm = document.getElementById('filtrarForm');
if (filtrarForm) {
  filtrarForm.addEventListener('submit', function(event) {
    event.preventDefault(); 
    const productName = document.getElementById('productName').value.toLowerCase();
    const contenedor = document.getElementById('productoFiltrado');
    contenedor.innerHTML = '<p>Buscando producto...</p>'; 

    fetch('https://fakestoreapi.com/products')
      .then(response => response.json())
      .then(data => {
        const foundProduct = data.find(product => product.title.toLowerCase().includes(productName));

        if (foundProduct) {
          contenedor.innerHTML = `
            <div class="producto">
              <img src="${foundProduct.image}" alt="${foundProduct.title}">
              <h2>${foundProduct.title}</h2>
              <p>Precio: $${foundProduct.price}</p>
              <p>Categoría: ${foundProduct.category}</p>
              <button class="agregar-carrito-btn">Agregar al Carrito</button>
            </div>
          `;
          // Añadimos el listener al botón
          contenedor.querySelector('.agregar-carrito-btn').addEventListener('click', () => {
            agregarAlCarrito(foundProduct);
          });
        } else {
          contenedor.innerHTML = `<p>Producto no encontrado. Intenta con otro nombre.</p>`;
        }
      })
      .catch(error => {
        console.error('Error al obtener el producto:', error);
        contenedor.innerHTML = `<p>Ocurrió un error al realizar la búsqueda.</p>`;
      });
  });
}

// Función para agregar un producto al carrito
function agregarAlCarrito(producto) {
  // Obtenemos el carrito actual de localStorage o creamos un array vacío
  let carrito = JSON.parse(localStorage.getItem('carrito')) || [];

  // Comprobamos si el producto ya está en el carrito para no duplicarlo
  if (!carrito.find(item => item.id === producto.id)) {
    carrito.push(producto);
    // Guardamos el carrito actualizado en localStorage
    localStorage.setItem('carrito', JSON.stringify(carrito));
    alert('¡Producto agregado al carrito!');
  } else {
    alert('Este producto ya está en tu carrito.');
  }
}

// Código para la página del carrito (carrito.html)
const carritoContainer = document.getElementById('carrito-container');
if (carritoContainer) {
  const carrito = JSON.parse(localStorage.getItem('carrito')) || [];

  if (carrito.length === 0) {
    carritoContainer.innerHTML = '<p>Tu carrito está vacío.</p>';
  } else {
    let total = 0;
    carrito.forEach(producto => {
      const div = document.createElement('div');
      div.className = 'producto-carrito';
      div.innerHTML = `
        <img src="${producto.image}" alt="${producto.title}" width="100">
        <div>
            <h4>${producto.title}</h4>
            <p>Precio: $${producto.price}</p>
        </div>
      `;
      carritoContainer.appendChild(div);
      total += producto.price;
    });

    // Muestro el total
    const totalDiv = document.createElement('div');
    totalDiv.className = 'carrito-total';
    totalDiv.innerHTML = `<h3>Total: $${total.toFixed(2)}</h3>`;
    carritoContainer.appendChild(totalDiv);
  }

  // Funcionalidad para el botón de vaciar carrito
  const vaciarCarritoBtn = document.getElementById('vaciar-carrito-btn');
  if (vaciarCarritoBtn) {
    vaciarCarritoBtn.addEventListener('click', () => {
      localStorage.removeItem('carrito'); // Elimina el carrito del localStorage
      alert('El carrito ha sido vaciado.');
      location.reload(); // Recarga la página y muestra el carrito vacío
    });
  }
}

  