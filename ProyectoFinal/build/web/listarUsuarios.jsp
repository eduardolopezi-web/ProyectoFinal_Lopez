<%@ page import="java.sql.*,conexion.Conexion" %>

<%
Connection con = Conexion.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM usuarios");
%>

<h2>Usuarios Registrados</h2>

<table border="1">
<tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Correo</th>
    <th>Fecha</th>
</tr>

<%
while(rs.next()){
%>

<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("nombre")%></td>
    <td><%=rs.getString("correo")%></td>
    <td><%=rs.getString("fecha_registro")%></td>
</tr>

<%
}
%>

</table>