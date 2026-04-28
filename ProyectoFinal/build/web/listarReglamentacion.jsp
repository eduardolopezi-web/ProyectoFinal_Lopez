<%
if(session.getAttribute("usuario")==null){
    response.sendRedirect("login.jsp");
}
%>
<%@ page import="java.sql.*,conexion.Conexion" %>

<%!
public String categoriaTexto(int cat){
    switch(cat){
        case 1: return "Seguridad";
        case 2: return "Redes";
        case 3: return "Base de Datos";
        case 4: return "Hardware";
        case 5: return "Usuarios";
        default: return "Desconocido";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista Reglamentación</title>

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

        nav a:hover{
            text-decoration:underline;
        }

        .contenido{
            padding:30px;
        }

        table{
            width:95%;
            margin:auto;
            border-collapse:collapse;
            background:white;
        }

        th, td{
            padding:10px;
            border:1px solid #ccc;
            text-align:center;
        }

        th{
            background:#1e3a8a;
            color:white;
        }

        .btn{
            padding:6px 12px;
            text-decoration:none;
            color:white;
            border-radius:5px;
            font-size:14px;
        }

        .editar{
            background:green;
        }

        .editar:hover{
            background:#0f7a0f;
        }

        .eliminar{
            background:red;
        }

        .eliminar:hover{
            background:#a80000;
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

    <script>
        function confirmarEliminar(){
            return confirm("¿Seguro que deseas eliminar este registro?");
        }
    </script>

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

    <h2>Lista de Reglamentación</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Título</th>
            <th>Categoría</th>
            <th>Descripción</th>
            <th>Riesgo</th>
            <th>Recomendación</th>
            <th>Fecha</th>
            <th>Acciones</th>
        </tr>

<%
Connection con = Conexion.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM reglamentacion");

while(rs.next()){
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("titulo") %></td>
    <td><%= categoriaTexto(rs.getInt("categoria")) %></td>
    <td><%= rs.getString("descripcion") %></td>
    <td><%= rs.getString("riesgo") %></td>
    <td><%= rs.getString("recomendacion") %></td>
    <td><%= rs.getString("fecha_publicacion") %></td>

    <td>
        <!-- BOTÓN EDITAR -->
        <a class="btn editar"
           href="editar.jsp?id=<%=rs.getInt("id")%>">
           Editar
        </a>

        <!-- BOTÓN ELIMINAR -->
        <a class="btn eliminar"
           href="<%= request.getContextPath() %>/EliminarServlet?id=<%=rs.getInt("id")%>"
           onclick="return confirmarEliminar();">
           Eliminar
        </a>
    </td>
</tr>

<%
}
%>

    </table>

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