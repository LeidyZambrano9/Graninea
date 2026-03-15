<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
<title>Registro</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

</head>

<body>

<div class="form-container">

<h2>Crear Cuenta</h2>

<form action="RegistroServlet" method="POST">

<div class="form-group">
<label>Nombre</label>
<input type="text" name="nombre" required>
</div>

<div class="form-group">
<label>Correo</label>

<input type="email" name="email" required>
</div>

<div class="form-group">
<label>Contraseña</label>
<input type="password" name="password" required>
</div>

<button class="btn-submit">
Registrarse
</button>

</form>

</div>

</body>
</html>