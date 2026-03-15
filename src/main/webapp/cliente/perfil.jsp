<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="../includes/header.jsp"/>

<h2 style="text-align:center">
Mi Perfil
</h2>
<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

<div class="form-container">

<p>Nombre: Usuario</p>

<p>Email: usuario@email.com</p>

<button class="btn-submit">
Editar información
</button>

</div>

<jsp:include page="../includes/footer.jsp"/>