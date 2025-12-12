<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*" %>
<%
    String errorMessage = null;
    String username = request.getParameter("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Registered Donors</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

    * { margin:0; padding:0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }

    body {
        min-height: 100vh;
        background: linear-gradient(135deg, #ff4d4d, #990000);
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 40px 20px;
        color: #fff;
    }

    h2 {
        font-size: 2rem;
        margin-bottom: 30px;
        text-shadow: 0 0 10px rgba(0,0,0,0.5);
        text-align: center;
    }

    table {
        width: 90%;
        border-collapse: collapse;
        background: rgba(0,0,0,0.6);
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 5px 20px rgba(0,0,0,0.5);
    }

    th, td {
        padding: 15px 10px;
        text-align: center;
        border-bottom: 1px solid rgba(255,255,255,0.2);
        font-size: 16px;
    }

    th {
        background: linear-gradient(45deg, #b71c1c, #ff4d4d);
        color: #fff;
        font-weight: 600;
        letter-spacing: 0.5px;
    }

    tr:nth-child(even) { background: rgba(255,255,255,0.1); }
    tr:hover { background: rgba(255,255,255,0.2); transform: scale(1.01); transition: all 0.3s ease; }

    a.button {
        display: inline-block;
        margin: 30px auto 0;
        padding: 12px 30px;
        background: linear-gradient(45deg,#b71c1c,#ff4d4d);
        color: #fff;
        font-weight: 600;
        text-decoration: none;
        border-radius: 50px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        transition: all 0.3s ease;
        text-align: center;
    }

    a.button:hover {
        transform: scale(1.05);
        box-shadow: 0 8px 20px rgba(0,0,0,0.5);
    }

    p.error {
        color: yellow;
        font-weight: bold;
        margin: 20px 0;
        text-align: center;
        font-size: 1rem;
        text-shadow: 0 0 5px rgba(0,0,0,0.5);
    }

    @media screen and (max-width: 768px) {
        table, th, td { font-size: 14px; }
        a.button { padding: 10px 25px; font-size: 14px; }
    }
</style>
</head>
<body>
<h2>Registered Donors</h2>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/blood_donation", "root", ""
    );
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM donors");
%>

<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Blood Group</th>
    <th>Contact</th>
    <th>Camp</th>
</tr>

<%
    boolean hasData = false;
    while(rs.next()) {
        hasData = true;
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("blood_group") %></td>
    <td><%= rs.getString("contact") %></td>
    <td><%= rs.getString("camp") %></td>
</tr>
<%
    }
    if(!hasData){
%>
<tr><td colspan="5" style="color:yellow; text-align:center;">No donors found</td></tr>
<%
    }
    rs.close();
    stmt.close();
    con.close();
} catch(Exception e){
    errorMessage = e.getMessage();
%>
<p class="error">Error: <%= errorMessage %></p>
<%
    e.printStackTrace();
}
%>
</table>

<a class="button" href="viewcamp.jsp?username=<%= username %>">Register a New Donor</a>
<a class="button" href="userDashboard.jsp?username=<%= username %>">HOME</a>
</body>
</html>
