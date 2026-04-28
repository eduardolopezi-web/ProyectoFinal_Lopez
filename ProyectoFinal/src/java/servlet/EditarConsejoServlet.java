HttpSession sesion = request.getSession();
if(sesion.getAttribute("usuario")==null){
    response.sendRedirect("login.jsp");
    return;
}
package servlet;

import conexion.Conexion;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/EditarConsejoServlet")
public class EditarConsejoServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String titulo = request.getParameter("titulo");
        int categoria = Integer.parseInt(request.getParameter("categoria"));
        String descripcion = request.getParameter("descripcion");
        String riesgo = request.getParameter("riesgo");
        String recomendacion = request.getParameter("recomendacion");
        String fecha = request.getParameter("fecha");

        try {
            Connection con = Conexion.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE consejos SET titulo=?, categoria=?, descripcion=?, riesgo=?, recomendacion=?, fecha_publicacion=? WHERE id=?"
            );

            ps.setString(1, titulo);
            ps.setInt(2, categoria);
            ps.setString(3, descripcion);
            ps.setString(4, riesgo);
            ps.setString(5, recomendacion);
            ps.setString(6, fecha);
            ps.setInt(7, id);

            ps.executeUpdate();

            response.sendRedirect("listarConsejos.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}