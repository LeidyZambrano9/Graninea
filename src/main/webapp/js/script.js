// ===== SISTEMA DE CARRITO =====
let carrito = {
    items: [],
    total: 0,
    contador: 0
};

// Función para agregar al carrito
function agregarAlCarrito(producto) {
    // Validar que el producto tenga los datos necesarios
    if (!producto || !producto.id || !producto.nombre || !producto.precio) {
        console.error('Producto inválido');
        return;
    }
    
    // Agregar al array
    carrito.items.push({
        id: producto.id,
        nombre: producto.nombre,
        precio: producto.precio,
        cantidad: 1
    });
    
    // Actualizar contador y total
    carrito.contador = carrito.items.length;
    carrito.total = carrito.items.reduce((sum, item) => sum + item.precio, 0);
    
    // Actualizar UI
    actualizarCarritoUI();
    
    // Mostrar confirmación
    mostrarModalConfirmacion(
        '¡Producto agregado!',
        `${producto.nombre} se ha añadido al carrito`,
        'success'
    );
}

// Función para actualizar la interfaz del carrito
function actualizarCarritoUI() {
    const contadorElement = document.getElementById('carrito-contador');
    if (contadorElement) {
        contadorElement.textContent = carrito.contador;
        contadorElement.style.display = carrito.contador > 0 ? 'flex' : 'none';
    }
    
    // Si existe un elemento para mostrar el total, actualizarlo
    const totalElement = document.getElementById('carrito-total');
    if (totalElement) {
        totalElement.textContent = `$${carrito.total.toFixed(2)}`;
    }
}

// ===== VALIDACIÓN DE FORMULARIOS =====
function validarFormulario(formId) {
    const form = document.getElementById(formId);
    if (!form) return true;
    
    const inputs = form.querySelectorAll('input[required]');
    let isValid = true;
    let primerCampoVacio = null;
    
    inputs.forEach(input => {
        // Remover estilos de error previos
        input.style.borderColor = '';
        
        if (!input.value.trim()) {
            isValid = false;
            input.style.borderColor = '#ff4444';
            
            if (!primerCampoVacio) {
                primerCampoVacio = input;
            }
            
            // Crear o actualizar mensaje de error
            let errorMsg = input.parentNode.querySelector('.error-message');
            if (!errorMsg) {
                errorMsg = document.createElement('small');
                errorMsg.className = 'error-message';
                errorMsg.style.color = '#ff4444';
                errorMsg.style.fontSize = '0.8rem';
                errorMsg.style.marginTop = '0.25rem';
                input.parentNode.appendChild(errorMsg);
            }
            errorMsg.textContent = 'Este campo es obligatorio';
        } else {
            // Limpiar mensaje de error si existe
            const errorMsg = input.parentNode.querySelector('.error-message');
            if (errorMsg) {
                errorMsg.remove();
            }
        }
    });
    
    if (!isValid && primerCampoVacio) {
        primerCampoVacio.focus();
        mostrarModalConfirmacion(
            'Error de validación',
            'Por favor, completa todos los campos obligatorios',
            'error'
        );
    }
    
    return isValid;
}

// ===== SIMULACIÓN DE ROLES =====
function seleccionarRol(rol) {
    // Guardar el rol seleccionado (podría usarse para sesiones)
    localStorage.setItem('userRole', rol);
    
    let mensaje = '';
    let redirectUrl = '';
    
    if (rol === 'admin') {
        mensaje = '¡Bienvenido Administrador!';
        redirectUrl = 'catalogo.jsp?modo=admin'; // Vista de admin
    } else if (rol === 'cliente') {
        mensaje = '¡Bienvenido Cliente!';
        redirectUrl = 'catalogo.jsp'; // Vista normal
    }
    
    // Mostrar mensaje y redirigir
    mostrarModalConfirmacion(
        'Rol seleccionado',
        mensaje,
        'success',
        () => {
            // Simular redirección (en desarrollo solo muestra un mensaje)
            console.log(`Redirigiendo a: ${redirectUrl}`);
            // window.location.href = redirectUrl; // Descomentar en producción
        }
    );
}

// ===== MODALES DE CONFIRMACIÓN (SweetAlert) =====
function mostrarModalConfirmacion(titulo, mensaje, tipo = 'success', callback = null) {
    // Verificar si SweetAlert está disponible
    if (typeof Swal !== 'undefined') {
        Swal.fire({
            title: titulo,
            text: mensaje,
            icon: tipo,
            background: '#1a1a1a',
            color: '#ffffff',
            confirmButtonColor: '#39ff14',
            confirmButtonText: 'Aceptar',
            showClass: {
                popup: 'animate__animated animate__fadeInDown'
            },
            hideClass: {
                popup: 'animate__animated animate__fadeOutUp'
            }
        }).then((result) => {
            if (result.isConfirmed && callback) {
                callback();
            }
        });
    } else {
        // Fallback si SweetAlert no está cargado
        alert(`${titulo}: ${mensaje}`);
        if (callback) callback();
    }
}

// Función específica para confirmación de admin
function confirmarEliminacionProducto(productoId, productoNombre) {
    if (typeof Swal !== 'undefined') {
        Swal.fire({
            title: '¿Eliminar producto?',
            text: `¿Estás seguro de eliminar ${productoNombre}?`,
            icon: 'warning',
            background: '#1a1a1a',
            color: '#ffffff',
            showCancelButton: true,
            confirmButtonColor: '#39ff14',
            cancelButtonColor: '#ff4444',
            confirmButtonText: 'Sí, eliminar',
            cancelButtonText: 'Cancelar'
        }).then((result) => {
            if (result.isConfirmed) {
                // Aquí iría la lógica de eliminación
                console.log(`Producto ${productoId} eliminado`);
                Swal.fire({
                    title: '¡Eliminado!',
                    text: 'El producto ha sido eliminado.',
                    icon: 'success',
                    background: '#1a1a1a',
                    color: '#ffffff',
                    confirmButtonColor: '#39ff14'
                });
            }
        });
    } else {
        if (confirm(`¿Eliminar ${productoNombre}?`)) {
            console.log(`Producto ${productoId} eliminado`);
            alert('Producto eliminado');
        }
    }
}

// Función específica para confirmación de pedido (cliente)
function confirmarPedido() {
    if (carrito.items.length === 0) {
        mostrarModalConfirmacion(
            'Carrito vacío',
            'Agrega productos antes de confirmar el pedido',
            'warning'
        );
        return;
    }
    
    if (typeof Swal !== 'undefined') {
        Swal.fire({
            title: '¿Confirmar pedido?',
            html: `Total a pagar: <strong>$${carrito.total.toFixed(2)}</strong><br>
                   Productos: ${carrito.contador}`,
            icon: 'question',
            background: '#1a1a1a',
            color: '#ffffff',
            showCancelButton: true,
            confirmButtonColor: '#39ff14',
            cancelButtonColor: '#ff4444',
            confirmButtonText: 'Sí, confirmar',
            cancelButtonText: 'Seguir comprando'
        }).then((result) => {
            if (result.isConfirmed) {
                // Vaciar carrito después de confirmar
                carrito.items = [];
                carrito.contador = 0;
                carrito.total = 0;
                actualizarCarritoUI();
                
                Swal.fire({
                    title: '¡Pedido confirmado!',
                    text: 'Tu granizado estará listo pronto.',
                    icon: 'success',
                    background: '#1a1a1a',
                    color: '#ffffff',
                    confirmButtonColor: '#39ff14'
                });
            }
        });
    } else {
        if (confirm(`¿Confirmar pedido por $${carrito.total.toFixed(2)}?`)) {
            carrito.items = [];
            carrito.contador = 0;
            carrito.total = 0;
            actualizarCarritoUI();
            alert('¡Pedido confirmado!');
        }
    }
}

// ===== INICIALIZACIÓN =====
document.addEventListener('DOMContentLoaded', function() {
    // Inicializar contador del carrito
    actualizarCarritoUI();
    
    // Agregar event listeners a botones de agregar al carrito
    const botonesAgregar = document.querySelectorAll('.btn-agregar');
    botonesAgregar.forEach(boton => {
        boton.addEventListener('click', function(e) {
            const card = this.closest('.producto-card');
            if (card) {
                const producto = {
                    id: card.dataset.productoId || Date.now(),
                    nombre: card.querySelector('h3')?.textContent || 'Producto',
                    precio: parseFloat(card.querySelector('.producto-precio')?.textContent?.replace('$', '') || '0')
                };
                agregarAlCarrito(producto);
            }
        });
    });
    
    // Agregar validación a formularios
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        loginForm.addEventListener('submit', function(e) {
            if (!validarFormulario('loginForm')) {
                e.preventDefault(); // Prevenir envío si no es válido
            }
        });
    }
    
    const registroForm = document.getElementById('registroForm');
    if (registroForm) {
        registroForm.addEventListener('submit', function(e) {
            if (!validarFormulario('registroForm')) {
                e.preventDefault();
            }
        });
    }
    
    // Agregar event listeners a botones de rol
    const btnAdmin = document.getElementById('btn-admin');
    const btnCliente = document.getElementById('btn-cliente');
    
    if (btnAdmin) {
        btnAdmin.addEventListener('click', () => seleccionarRol('admin'));
    }
    
    if (btnCliente) {
        btnCliente.addEventListener('click', () => seleccionarRol('cliente'));
    }
    
    // Botón de confirmar pedido
    const btnConfirmarPedido = document.getElementById('confirmar-pedido');
    if (btnConfirmarPedido) {
        btnConfirmarPedido.addEventListener('click', confirmarPedido);
    }
});