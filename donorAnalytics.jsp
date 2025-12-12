<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Donor Camp Analysis</title>
<link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg,#8b0000,#330000);
        color: #fff;
        text-align: center;
        padding: 40px;
    }

    h2 {
        color: #ff4d4d;
        text-shadow: 0 0 15px #b30000;
        margin-bottom: 30px;
    }

    table {
        width: 70%;
        margin: 0 auto;
        border-collapse: collapse;
        background: rgba(255,255,255,0.1);
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 0 20px rgba(0,0,0,0.5);
    }

    th, td {
        padding: 14px 18px;
        text-align: center;
        border-bottom: 1px solid rgba(255,255,255,0.2);
    }

    th {
        background: linear-gradient(45deg, #ff4d4d, #b30000);
        color: #fff;
        text-transform: uppercase;
        font-weight: 600;
        letter-spacing: 1px;
    }

    tr:hover {
        background: rgba(255,255,255,0.15);
        transition: 0.3s ease;
    }

    td {
        font-size: 1rem;
    }

    .total {
        background: rgba(255,255,255,0.1);
        font-weight: bold;
        color: #ffe6e6;
    }

    .button {
        display: inline-block;
        margin-top: 30px;
        padding: 10px 25px;
        background: linear-gradient(45deg,#ff4d4d,#b30000);
        color: #fff;
        text-decoration: none;
        font-weight: bold;
        border-radius: 50px;
        transition: 0.3s ease;
    }

    .button:hover {
        transform: scale(1.05);
        box-shadow: 0 5px 15px rgba(255,0,0,0.5);
    }
</style>
</head>
<body>

<h2>Donor Count by Camp</h2>

<table>
<tr>
    <th>Camp Name</th>
    <th>Total Donors</th>
</tr>

<%
int totalDonors = 0;
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_donation","root","");
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT camp, COUNT(*) AS total_donors FROM donors GROUP BY camp");

    while (rs.next()) {
        String camp = rs.getString("camp");
        int count = rs.getInt("total_donors");
        totalDonors += count;
%>
<tr>
    <td><%= camp %></td>
    <td><%= count %></td>
</tr>
<%
    }
    rs.close();
    stmt.close();
    con.close();
} catch (Exception e) {
%>
<tr><td colspan="2" style="color:red;">Error: <%= e.getMessage() %></td></tr>
<%
}
%>

<tr class="total">
    <td>Total Donors (All Camps)</td>
    <td><%= totalDonors %></td>
</tr>
</table>

<a href="admindashboard.jsp" class="button">Back to Dashboard</a>

</body>
</html>
