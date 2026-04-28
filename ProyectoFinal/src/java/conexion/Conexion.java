package conexion;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {

    public static Connection getConnection() {

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/ciberseguridad",
                "root",
                ""
            );

            System.out.println("Conexión exitosa");

        } catch (Exception e) {
            System.out.println("Error en conexión");
            e.printStackTrace();
        }

        return con;
    }
}