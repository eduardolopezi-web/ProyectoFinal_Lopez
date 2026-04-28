<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    <title>ITCA - Sistema</title>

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

        nav a:hover{
            text-decoration:underline;
        }

        .contenido{
            padding:30px;
            text-align:center;
        }

        table{
            margin:auto;
            border-collapse:collapse;
            width:70%;
            background:white;
        }

        th, td{
            padding:10px;
            border:1px solid #ccc;
        }

        th{
            background:#1e3a8a;
            color:white;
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
        
        .modal{
    display:none;
    position:fixed;
    z-index:1;
    left:0;
    top:0;
    width:100%;
    height:100%;
    background-color:rgba(0,0,0,0.6);
}

.modal-contenido{
    background:white;
    margin:10% auto;
    padding:20px;
    width:50%;
    border-radius:10px;
    position:relative;
}

.cerrar{
    position:absolute;
    top:10px;
    right:20px;
    font-size:25px;
    cursor:pointer;
}
    </style>
</head>

<body>

<header style="background:white; padding:15px; border-bottom:3px solid #1e3a8a; display:flex; justify-content:space-between; align-items:center;">

    <!-- LOGO -->
    <div style="display:flex; align-items:center;">
        <img src="<%= request.getContextPath() %>/img/logo.png" width="60">
        <h2 style="margin-left:10px;">ITCA</h2>
    </div>

    <!-- USUARIO -->
    <div>
        <%
        String usuario = (String) session.getAttribute("usuario");
        if(usuario != null){
        %>

        <span style="color:green; font-weight:bold;">
            Bienvenido: <%=usuario%> 👤
        </span>
        |
        <a href="LogoutServlet" style="color:red; text-decoration:none;">Cerrar sesión</a>

        <%
        } else {
        %>

        <a href="login.jsp">Iniciar Sesión</a> |
        <a href="registro.jsp">Registrarme</a>

        <%
        }
        %>
    </div>

</header>

<nav>
    <a href="index.jsp">Inicio</a>
    <a href="#">Buscar</a>
    <a href="#">Catálogo</a>
    <a href="#" onclick="abrirModal()">Acerca de</a>
    <a href="menuPublicaciones.jsp">Reglamentación</a>
</nav>

<div class="contenido">

    <h2>LISTA OFICIAL DE USUARIOS</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Usuario</th>
            <th>Password</th>
        </tr>

        <tr>
            <td>1</td>
            <td>admin1</td>
            <td>12345</td>
        </tr>

        <tr>
            <td>2</td>
            <td>user2</td>
            <td>abc123</td>
        </tr>

    </table>

    <p><b>Fecha y hora del sistema:</b> <%= new java.util.Date() %></p>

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

    <!-- MODAL -->
<div id="miModal" class="modal">
    <div class="modal-contenido">
        <span class="cerrar" onclick="cerrarModal()">&times;</span>

        <h2>Instituto Tecnológico ITCA</h2>

        <p>
            Somos una institución educativa enfocada en la formación de profesionales
            en tecnologías de la información, comprometidos con la innovación,
            la ciberseguridad y el desarrollo empresarial.
        </p>

        <p>
            Nuestro objetivo es preparar estudiantes con habilidades técnicas y éticas
            capaces de enfrentar los retos del mundo digital actual.
        </p>

        <p>
            Este sistema forma parte de un proyecto académico enfocado en la gestión
            de información sobre ciberseguridad empresarial.
        </p>
    </div>
</div>
    
    <script>
function abrirModal(){
    document.getElementById("miModal").style.display="block";
}

function cerrarModal(){
    document.getElementById("miModal").style.display="none";
}

// cerrar al dar clic fuera
window.onclick = function(event){
    let modal = document.getElementById("miModal");
    if(event.target == modal){
        modal.style.display = "none";
    }
}
</script>
    
</body>
</html>