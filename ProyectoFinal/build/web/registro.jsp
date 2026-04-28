<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro</title>

    <style>
        body{font-family:Arial;background:#f5f5f5;}
        form{
            background:white;
            padding:20px;
            width:40%;
            margin:auto;
            margin-top:50px;
            border-radius:10px;
        }
        input{
            width:100%;
            padding:10px;
            margin:10px 0;
        }
        button{
            background:#1e3a8a;
            color:white;
            padding:10px;
            border:none;
        }
    </style>
</head>

<body>

<form action="<%= request.getContextPath() %>/RegistroServlet" method="post">

<h2>Registrarme</h2>

<input type="text" name="nombre" placeholder="Nombre">
<input type="email" name="correo" placeholder="Correo">
<input type="password" name="password" placeholder="Contraseña">
<input type="date" name="fecha">

<button type="submit">Registrar</button>

</form>

</body>
</html>