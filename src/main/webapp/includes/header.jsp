<%@page contentType="text/html" pageEncoding="UTF-8"%>

<header>
    <nav>
        <div class="logo">
            <h1>Antojo <span>Frío</span></h1>
        </div>

        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/cliente/catalogo.jsp">Inicio</a></li>
            <li><a href="${pageContext.request.contextPath}/cliente/catalogo.jsp">Catálogo</a></li>
            <li><a href="${pageContext.request.contextPath}/cliente/carrito.jsp">Carrito</a></li>
            <li><a href="${pageContext.request.contextPath}/cliente/perfil.jsp">Perfil</a></li>
        </ul>

        <div class="carrito-icono">
            🛒
            <span id="carrito-contador" style="display:none;">0</span>
        </div>
    </nav>
</header>

<main>