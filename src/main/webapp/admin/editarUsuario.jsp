<%@page contentType="text/html" pageEncoding="UTF-8"%>

<jsp:include page="../includes/header.jsp"/>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

<h2 style="text-align:center">
Editar usuario
</h2>

<div class="form-container">

<h3 style="text-align:center;margin-bottom:20px">
Usuario #1
</h3>

<form action="UsuarioServlet" method="post">

<div class="form-group">

<label>Nombre y Apellido</label>

<input type="text"
name="nombre"
value="Daniel Rodríguez"
required>

</div>


<div class="form-group">

<label>Correo electrónico</label>

<input type="email"
name="correo"
value="drodriguez@ucompensar.edu.co"
required>

</div>


<div class="form-group">

<label>Número celular</label>

<input type="text"
name="celular"
value="3133062544"
required>

</div>


<div class="form-group">

<label>Rol</label>

<select name="rol" class="input-select">

<option value="cliente">Cliente</option>

<option value="admin">Administrador</option>

</select>

</div>


<input type="hidden" name="accion" value="actualizar">

<button type="submit" class="btn-submit">
Guardar
</button>

</form>

</div>

<jsp:include page="../includes/footer.jsp"/>