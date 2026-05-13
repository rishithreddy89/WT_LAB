import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.sql.*;

public class AddExpenseServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String title = request.getParameter("title");
        double amount = Double.parseDouble(request.getParameter("amount"));

        HttpSession session = request.getSession();
        String user = (String)session.getAttribute("user");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "insert into expenses(title,amount,username) values(?,?,?)"
            );
            ps.setString(1, title);
            ps.setDouble(2, amount);
            ps.setString(3, user);
            ps.executeUpdate();
            response.sendRedirect("addExpense.jsp");
        } catch(Exception e) {
            System.out.println(e);
        }
    }
}
