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

@WebServlet("/EliminarTipServlet")
public class EliminarTipServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        try {
            Connection con = Conexion.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM tips WHERE id=?"
            );

            ps.setInt(1, id);
            ps.executeUpdate();

            response.sendRedirect("listarTips.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}