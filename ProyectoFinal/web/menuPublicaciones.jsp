<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Publicaciones</title>

    <style>
        body{
            margin:0;
            font-family:Arial;
            background:#f5f5f5;
        }

        header{
            background:white;
            padding:15px;
            border-bottom:3px solid #1e3a8a;
            display:flex;
            justify-content:space-between;
        }

        .logo{
            display:flex;
            align-items:center;
        }

        .logo img{
            width:60px;
            margin-right:10px;
        }

        nav{
            background:#1e3a8a;
            padding:10px;
        }

        nav a{
            color:white;
            margin:10px;
            text-decoration:none;
            font-weight:bold;
        }

        .contenido{
            padding:40px;
            text-align:center;
        }

        .card{
            display:inline-block;
            background:white;
            padding:30px;
            margin:20px;
            border-radius:10px;
            width:250px;
        }

        .btn{
            display:block;
            margin-top:15px;
            padding:10px;
            background:#1e3a8a;
            color:white;
            text-decoration:none;
        }
    </style>
</head>

<body>

<header>
    <div class="logo">
        <img src="<%= request.getContextPath() %>/img/logo.png">
        <h2>ITCA</h2>
    </div>
</header>

<nav>
    <a href="index.jsp">Inicio</a>
</nav>

<div class="contenido">

<h2>¿Qué deseas gestionar?</h2>

<div class="card">
    <h3>Consejos</h3>
    <a class="btn" href="formConsejos.jsp">Registrar</a>
    <a class="btn" href="listarConsejos.jsp">Ver publicaciones</a>
</div>

<div class="card">
    <h3>Tips</h3>
    <a class="btn" href="formTips.jsp">Registrar</a>
    <a class="btn" href="listarTips.jsp">Ver publicaciones</a>
</div>

<div class="card">
    <h3>Reglamentación</h3>
    <a class="btn" href="formReglamentacion.jsp">Registrar</a>
    <a class="btn" href="listarReglamentacion.jsp">Ver publicaciones</a>
</div>

</div>

</body>
</html>