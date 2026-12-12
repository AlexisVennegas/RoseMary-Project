<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro - RoseMary</title>
</head>
<body>

<h1>Crear cuenta</h1>

<form action="registro" method="post">

    <label>Nombre:</label>
    <input type="text" name="nombre" required>

    <br><br>

    <label>Email:</label>
    <input type="email" name="email" required>

    <br><br>

    <label>Contraseña:</label>
    <input type="password" name="password" required>

    <br><br>
<label>Repite la contraseña:</label>
<input type="password" name="password2" required>
   <br><br>
   <p style="color:red">${error}</p>
      <br><br>
    <button type="submit">
        Registrarse
    </button>

</form>

<p>
    ¿Ya tienes cuenta?
    <a href="login.jsp">Inicia sesión aquí</a>
</p>

</body>
</html>