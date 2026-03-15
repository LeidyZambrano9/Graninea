<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="../includes/header.jsp"/>

<h2 style="text-align:center">
Panel Administrador
</h2>
<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

<div class="catalogo-grid">

<a href="productos.jsp" class="btn-submit">
Gestionar Productos
</a>

<a href="usuarios.jsp" class="btn-submit">
Gestionar Usuarios
</a>

<a href="pedidos.jsp" class="btn-submit">
Gestionar Pedidos
</a>

</div>

<jsp:include page="../includes/footer.jsp"/>