<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="../includes/header.jsp"/>

<h2 style="text-align:center">Catálogo</h2>
<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

<div class="catalogo-grid">

<div class="producto-card">
<div class="producto-imagen">🍓</div>

<h3>Granizado Fresa</h3>

<p class="producto-precio">$5500</p>

<button class="btn-agregar">
Agregar
</button>

</div>

<div class="producto-card">

<div class="producto-imagen">🥭</div>

<h3>Granizado Mango</h3>

<p class="producto-precio">$6000</p>

<button class="btn-agregar">
Agregar
</button>

</div>

</div>

<jsp:include page="../includes/footer.jsp"/>