<%@page contentType="text/html" pageEncoding="UTF-8"%>

<header>

<nav>

<!-- LOGO -->

<div class="logo">

<a href="${pageContext.request.contextPath}/cliente/catalogo.jsp">

<img src="${pageContext.request.contextPath}/img/LogoHorizontal.png" 
class="logo-img" 
alt="Antojo Frío">

</a>

</div>

<!-- MENÚ -->

<ul class="nav-links">

<li>
<a href="${pageContext.request.contextPath}/cliente/catalogo.jsp">
Inicio
</a>
</li>

<li>
<a href="${pageContext.request.contextPath}/cliente/catalogo.jsp">
Catálogo
</a>
</li>

<li>
<a href="${pageContext.request.contextPath}/cliente/carrito.jsp">
Carrito
</a>
</li>

<li>
<a href="${pageContext.request.contextPath}/cliente/perfil.jsp">
Perfil
</a>
</li>

<li>
<a href="${pageContext.request.contextPath}/cliente/historial.jsp">
Historial
</a>
</li>

</ul>

<!-- ICONO CARRITO -->

<div class="carrito-icono">

🛒

<span id="carrito-contador" style="display:none;">0</span>

</div>

</nav>

</header>

<main>