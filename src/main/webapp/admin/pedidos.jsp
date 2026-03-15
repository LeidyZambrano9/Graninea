<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="../includes/header.jsp"/>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

<h2 style="text-align:center">
Pedidos pendientes
</h2>

<div class="pedidos-container">

<!-- Pedido -->

<div class="pedido-card">

<div class="pedido-info">
<h3>Pedido #32</h3>
<p>Detalle del pedido</p>
</div>

<div class="pedido-acciones">

<button class="btn-detalle">
Ver detalle
</button>

<button class="btn-entregado">
✔
</button>

</div>

</div>


<div class="pedido-card">

<div class="pedido-info">
<h3>Pedido #33</h3>
<p>Detalle del pedido</p>
</div>

<div class="pedido-acciones">

<button class="btn-detalle">
Ver detalle
</button>

<button class="btn-entregado">
✔
</button>

</div>

</div>

</div>


<div style="text-align:center; margin-top:30px">

<a href="todosPedidos.jsp" class="btn-submit">
Mostrar todos
</a>

</div>

<jsp:include page="../includes/footer.jsp"/>