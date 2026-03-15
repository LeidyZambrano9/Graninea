<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="../includes/header.jsp"/>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

<h2 style="text-align:center">Catálogo</h2>

<!-- CATEGORIAS -->
<div class="rol-selector">

<button class="btn-rol">
Sin licor
</button>

<button class="btn-rol">
Con licor
</button>

<button class="btn-rol">
XL
</button>

</div>
<div class="catalogo-grid">

<!-- EL CHIKI -->
<div class="producto-card">

<div class="producto-imagen">
<img src="${pageContext.request.contextPath}/img/chiki.png" width="100%">
</div>

<h3>El Chiki</h3>

<p class="producto-precio">$5.000</p>

<button class="btn-agregar">+</button>

</div>

<!-- EL NEITA -->
<div class="producto-card">

<div class="producto-imagen">
<img src="${pageContext.request.contextPath}/img/neita.png" width="100%">
</div>

<h3>El Neita</h3>

<p class="producto-precio">$6.000</p>

<button class="btn-agregar">+</button>

</div>

<!-- CHOCOPA -->
<div class="producto-card">

<div class="producto-imagen">
<img src="${pageContext.request.contextPath}/img/chocopa.png" width="100%">
</div>

<h3>Chocopa</h3>

<p class="producto-precio">$7.000</p>

<button class="btn-agregar">+</button>

</div>

<!-- LITROSKI -->
<div class="producto-card">

<div class="producto-imagen">
<img src="${pageContext.request.contextPath}/img/litroski.png" width="100%">
</div>

<h3>Litroski</h3>

<p class="producto-precio">$9.000</p>

<button class="btn-agregar">+</button>

</div>

<!-- MAS GRANIZADOS -->
<div class="producto-card">

<div class="producto-imagen">🍓</div>

<h3>Granizado Fresa</h3>

<p class="producto-precio">$5.500</p>

<button class="btn-agregar">+</button>

</div>

<div class="producto-card">

<div class="producto-imagen">🥭</div>

<h3>Granizado Mango</h3>

<p class="producto-precio">$6.000</p>

<button class="btn-agregar">+</button>

</div>

<div class="producto-card">

<div class="producto-imagen">🍍</div>

<h3>Granizado Piña</h3>

<p class="producto-precio">$6.000</p>

<button class="btn-agregar">+</button>

</div>

<div class="producto-card">

<div class="producto-imagen">🍋</div>

<h3>Granizado Limón</h3>

<p class="producto-precio">$5.500</p>

<button class="btn-agregar">+</button>

</div>

</div>

<jsp:include page="../includes/footer.jsp"/>