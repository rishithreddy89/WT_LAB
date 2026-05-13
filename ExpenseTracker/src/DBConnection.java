import java.sql.*;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/expense_db",
                "rishith",
                "Rishith@1289"
            );
        } catch(Exception e) {
            System.out.println(e);
        }
        return con;
    }
}
