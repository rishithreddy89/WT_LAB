<%@ page import="jakarta.servlet.http.*,java.sql.*" %>
<html>
<head>
    <title>Add Expense</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 500px; margin: 40px auto; padding: 0 20px; }
        h2 { border-bottom: 1px solid #ccc; padding-bottom: 10px; }
        input[type="text"], input[type="number"] { width: 100%; padding: 10px; margin-bottom: 12px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; font-size: 14px; }
        input[type="submit"] { background: #333; color: #fff; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 14px; }
        .expense { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #eee; }
        .total { display: flex; justify-content: space-between; padding: 12px 0; font-weight: bold; }
    </style>
</head>
<body>
<%
String user = (String)session.getAttribute("user");
if(user == null) { response.sendRedirect("login.html"); return; }
%>
<h2>Add Expense</h2>
<form action="addExpense" method="post">
    <input type="text" name="title" placeholder="Expense Title">
    <input type="number" name="amount" placeholder="Amount" step="0.01">
    <input type="submit" value="Add Expense">
</form>

<h3>Your Expenses</h3>
<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/expense_db","rishith","Rishith@1289");
    PreparedStatement ps = con.prepareStatement("SELECT title, amount FROM expenses WHERE username=? ORDER BY id DESC");
    ps.setString(1, user);
    ResultSet rs = ps.executeQuery();
    double total = 0;
    boolean hasExpenses = false;
    while(rs.next()) {
        hasExpenses = true;
        double amount = rs.getDouble("amount");
        total += amount;
%>
<div class="expense">
    <span><%= rs.getString("title") %></span>
    <span>&#8377;<%= amount %></span>
</div>
<%
    }
    rs.close(); con.close();
    if(!hasExpenses) { %><p style="color:gray;">No expenses yet.</p><% }
    else { %>
<div class="total"><span>Total</span><span>&#8377;<%= total %></span></div>
<% } } catch(Exception e) { out.println("Error: " + e.getMessage()); } %>
</body>
</html>
