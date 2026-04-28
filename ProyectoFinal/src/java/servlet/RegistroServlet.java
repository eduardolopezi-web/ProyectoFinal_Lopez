package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/RegistroServlet")
public class RegistroServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String password = request.getParameter("password");
        String fecha = request.getParameter("fecha");

        try {
            Connection con = Conexion.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO usuarios (nombre, correo, password, fecha_registro) VALUES (?,?,?,?)"
            );

            ps.setString(1, nombre);
            ps.setString(2, correo);
            ps.setString(3, password);
            ps.setString(4, fecha);

            ps.executeUpdate();

            response.sendRedirect("listarUsuarios.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
