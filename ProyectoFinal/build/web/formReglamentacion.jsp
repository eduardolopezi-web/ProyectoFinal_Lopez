<%
if(session.getAttribute("usuario")==null){
    response.sendRedirect("login.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registrar Reglamentación</title>

    <style>
        body{
            margin:0;
            font-family: Arial;
            background:#f5f5f5;
        }

        header{
            background:white;
            padding:15px;
            border-bottom:3px solid #1e3a8a;
            display:flex;
            justify-content:space-between;
            align-items:center;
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
            padding:30px;
        }

        form{
            background:white;
            padding:20px;
            width:50%;
            margin:auto;
            border-radius:10px;
        }

        input, select, textarea{
            width:100%;
            padding:10px;
            margin:10px 0;
        }

        button{
            background:#1e3a8a;
            color:white;
            padding:10px;
            border:none;
            cursor:pointer;
        }

        footer{
            background:#0f172a;
            color:white;
            padding:30px;
            margin-top:50px;
        }

        .footer-container{
            display:flex;
            justify-content:space-around;
        }
    </style>
</head>

<body>

<header>
    <div class="logo">
        <img src="<%= request.getContextPath() %>/img/logo.png">
        <h2>ITCA</h2>
    </div>

    <div>
        <a href="#">Iniciar Sesión</a> |
        <a href="#">Registrarme</a>
    </div>
</header>

<nav>
    <a href="index.jsp">Inicio</a>
    <a href="#">Buscar</a>
    <a href="#">Catálogo</a>
    <a href="#">Acerca de</a>
    <a href="formReglamentacion.jsp">Reglamentación</a>
</nav>

<div class="contenido">

    <h2>Registrar Reglamentación</h2>

    <form action="ReglamentacionServlet" method="post">

        <input type="text" name="titulo" placeholder="Título" required>

        <select name="categoria">
            <option value="1">Seguridad</option>
            <option value="2">Redes</option>
            <option value="3">Base de Datos</option>
            <option value="4">Hardware</option>
            <option value="5">Usuarios</option>
        </select>

        <textarea name="descripcion" placeholder="Descripción"></textarea>

        <textarea name="riesgo" placeholder="Riesgo"></textarea>

        <textarea name="recomendacion" placeholder="Recomendación"></textarea>

        <input type="date" name="fecha">

        <button type="submit">Guardar</button>

    </form>

    <br>
    <center>
        <a href="listarReglamentacion.jsp">Ver publicaciones</a>
    </center>

</div>

<footer>
    <div class="footer-container">

        <div>
            <h3>CONTÁCTANOS</h3>
            <p>Tecnológico ITCA</p>
            <p>Av. Seguridad #123</p>
            <p>Tel: 55 1234 5678</p>
        </div>

        <div>
            <h3>ACERCA DE</h3>
            <p>Nosotros</p>
            <p>Horarios</p>
            <p>Avisos de privacidad</p>
        </div>

        <div>
            <h3>ITCA</h3>
            <p>Sistema Universitario</p>
        </div>

    </div>
</footer>

</body>
</html>