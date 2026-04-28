<%@ page import="java.sql.*,conexion.Conexion" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Connection con = Conexion.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT * FROM reglamentacion WHERE id=?"
);
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Editar</title>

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
            background:green;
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
    <a href="listarReglamentacion.jsp">Reglamentación</a>
</nav>

<div class="contenido">

<h2>Editar Reglamentación</h2>

<form action="<%= request.getContextPath() %>/EditarServlet" method="post">

    <input type="hidden" name="id" value="<%=id%>">

    <input type="text" name="titulo" value="<%=rs.getString("titulo")%>">

    <select name="categoria">
        <option value="1">Seguridad</option>
        <option value="2">Redes</option>
        <option value="3">Base de Datos</option>
        <option value="4">Hardware</option>
        <option value="5">Usuarios</option>
    </select>

    <textarea name="descripcion"><%=rs.getString("descripcion")%></textarea>

    <textarea name="riesgo"><%=rs.getString("riesgo")%></textarea>

    <textarea name="recomendacion"><%=rs.getString("recomendacion")%></textarea>

    <input type="date" name="fecha" value="<%=rs.getString("fecha_publicacion")%>">

    <button type="submit">Actualizar</button>

</form>

</div>

<footer>
    <div class="footer-container">
        <div><h3>ITCA</h3></div>
    </div>
</footer>

</body>
</html>