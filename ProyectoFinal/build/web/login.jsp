<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión</title>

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

<form action="<%= request.getContextPath() %>/LoginServlet" method="post">

<h2>Iniciar Sesión</h2>

<input type="email" name="correo" placeholder="Correo">
<input type="password" name="password" placeholder="Contraseña">

<button type="submit">Entrar</button>

</form>

</body>
</html>