<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

<title>Login</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/estilos.css">

</head>

<body>

<div class="form-container">

<h2>Iniciar Sesión</h2>

<form action="LoginServlet" method="POST">

<div class="form-group">
<label>Correo</label>
<input type="email" name="email" required>
</div>

<div class="form-group">
<label>Contraseña</label>
<input type="password" name="password" required>
</div>

<button class="btn-submit">Entrar</button>

</form>

<p>
¿No tienes cuenta?
<a href="registro.jsp">Registrarse</a>
</p>

</div>

</body>
</html>