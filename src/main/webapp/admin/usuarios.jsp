<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="../includes/header.jsp"/>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

<h2 style="text-align:center">
Usuarios registrados
</h2>

<div class="usuarios-container">

<!-- Usuario 1 -->

<div class="usuario-card">

<div class="usuario-info">
<h3>Usuario #1</h3>
<p>Información del usuario</p>
</div>

<div class="usuario-acciones">

<a href="editarUsuario.jsp?id=1" class="btn-editar">
✏
</a>

</div>

</div>


<!-- Usuario 2 -->

<div class="usuario-card">

<div class="usuario-info">
<h3>Usuario #2</h3>
<p>Información del usuario</p>
</div>

<div class="usuario-acciones">

<a href="editarUsuario.jsp?id=2" class="btn-editar">
✏
</a>

</div>

</div>


<!-- Usuario 3 -->

<div class="usuario-card">

<div class="usuario-info">
<h3>Usuario #3</h3>
<p>Información del usuario</p>
</div>

<div class="usuario-acciones">

<a href="editarUsuario.jsp?id=3" class="btn-editar">
✏
</a>

</div>

</div>


<!-- Usuario 4 -->

<div class="usuario-card">

<div class="usuario-info">
<h3>Usuario #4</h3>
<p>Información del usuario</p>
</div>

<div class="usuario-acciones">

<a href="editarUsuario.jsp?id=4" class="btn-editar">
✏
</a>

</div>

</div>


<!-- Usuario 5 -->

<div class="usuario-card">

<div class="usuario-info">
<h3>Usuario #5</h3>
<p>Información del usuario</p>
</div>

<div class="usuario-acciones">

<a href="editarUsuario.jsp?id=5" class="btn-editar">
✏
</a>

</div>

</div>

</div>


<div style="text-align:center;margin-top:30px">

<a href="dashboard.jsp" class="btn-submit">
Volver
</a>

</div>

<jsp:include page="../includes/footer.jsp"/>