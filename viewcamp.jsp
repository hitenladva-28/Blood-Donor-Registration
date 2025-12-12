<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*" %>
<%
    // Optional: capture error message
    String errorMessage = null;
    String username = request.getParameter("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Available Camps</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(120deg, #ff4d4d, #990000);
        color: #fff;
        min-height: 100vh;
        padding: 20px;
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    h2 { text-align:center; margin-bottom:20px; text-shadow:0 0 10px #fff; }
    table {
        width: 90%;
        border-collapse: collapse;
        background: rgba(0,0,0,0.6);
        box-shadow: 0 2px 8px rgba(0,0,0,0.3);
        border-radius:10px;
        overflow:hidden;
        margin-bottom:20px;
    }
    th, td {
        padding: 12px;
        text-align: center;
        border: 1px solid #fff;
    }
    th {
        background: linear-gradient(45deg, #ff1a1a, #990000);
        color: #fff;
        font-weight: bold;
    }
    tr:nth-child(even) { background: rgba(255,255,255,0.1); }
    tr:hover { background: rgba(255,255,255,0.2); transition:0.3s; }

    .register-btn {
        padding: 6px 15px;
        background: linear-gradient(45deg,#b71c1c,#ff4d4d);
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-weight: bold;
        transition: all 0.3s ease;
        text-decoration: none;
    }
    .register-btn:hover { transform: scale(1.05); box-shadow: 0 4px 8px rgba(0,0,0,0.3); }
    p.error { color: yellow; font-weight:bold; text-align:center; }

    .center-button {
    text-align: center;      /* Center the button */
    margin-top: 20px;        /* Space above the button */
}

.home-btn {
    display: inline-block;
    padding: 12px 30px;
    background: linear-gradient(45deg, #ff1a1a, #990000, #ff4d4d);
    color: white;
    font-weight: bold;
    font-size: 16px;
    border-radius: 10px;
    text-decoration: none;
    box-shadow: 0 5px 15px rgba(255,0,0,0.3);
    transition: all 0.3s ease;
}

.home-btn:hover {
    transform: scale(1.05);
    box-shadow: 0 8px 25px rgba(255,0,0,0.6);
}

</style>
</head>
<body>
<h2>Available Camps</h2>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/blood_donation", "root", ""
    );
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM camp");

%>
<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Date</th>
    <th>Address</th>
    <th>Action</th>
</tr>

<%
    boolean hasData = false;
    while(rs.next()) {
        hasData = true;
        int id = rs.getInt("id");
        String name = rs.getString("name");
        String date = rs.getString("date");
        String address = rs.getString("address");
%>
<tr>
    <td><%= id %></td>
    <td><%= name %></td>
    <td><%= date %></td>
    <td><%= address %></td>
    <td>
        <form action="registerDonor.jsp?username=<%= username %>" method="post">
            <input type="hidden" name="camp" value="<%= name %>">
            <input type="submit" class="register-btn" value="Register">
        </form>
    </td>
</tr>
<%
    }

    if(!hasData){
%>
<tr><td colspan="5" style="color:yellow; text-align:center;">No camps found</td></tr>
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
  <!-- After your table -->
<div class="center-button">
    <a href="userDashboard.jsp?username=<%= username %>" class="home-btn">HOME</a>
</div>

</body>
</html>
