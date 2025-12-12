<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Camps</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg,#8b0000,#330000);
    color:#fff;
    display:flex;
    flex-direction:column;
    align-items:center;
    padding:30px;
    min-height:100vh;
}

h1 {
    margin-bottom:30px;
    font-size:2.5rem;
    text-shadow:0 0 20px #ff4d4d;
    animation: glow 2s infinite alternate;
}

@keyframes glow {
    0% { text-shadow: 0 0 15px #ff4d4d, 0 0 25px #b30000; }
    50% { text-shadow: 0 0 25px #ff0000, 0 0 35px #ff4d4d; }
    100% { text-shadow: 0 0 20px #ff4d4d, 0 0 30px #b30000; }
}

table {
    width:90%;
    border-collapse: collapse;
    margin-bottom:30px;
    box-shadow:0 0 15px rgba(0,0,0,0.5);
    background: rgba(255,255,255,0.05);
    border-radius:10px;
    overflow:hidden;
}

th, td {
    padding:12px 15px;
    text-align:center;
}

th {
    background: linear-gradient(135deg,#ff4d4d,#b30000);
    text-transform: uppercase;
    letter-spacing:1px;
}

tr:nth-child(even) {
    background: rgba(255,255,255,0.02);
}

tr:hover {
    background: rgba(255,77,77,0.1);
    transform: scale(1.01);
    transition: 0.2s;
}

button {
    padding:8px 18px;
    border:none;
    border-radius:25px;
    color:#fff;
    cursor:pointer;
    font-weight:bold;
    position:relative;
    overflow:hidden;
    transition:0.3s ease;
}

.edit-btn { 
    background: linear-gradient(45deg,#ff4d4d,#b30000); 
}

.edit-btn::after {
    content:'';
    position:absolute;
    top:0; left:0;
    width:100%; height:100%;
    background: linear-gradient(to bottom, rgba(255,0,0,0.2) 0%, rgba(255,0,0,0.5) 50%, rgba(255,0,0,0.2) 100%);
    z-index:0;
    transform: translateY(-100%);
    transition: transform 2s linear;
    border-radius:25px;
}

.edit-btn:hover::after {
    transform: translateY(0%);
}

.edit-btn span {
    position:relative;
    z-index:1;
}

.edit-btn:hover {
    transform: scale(1.1);
}

.delete-btn { 
    background: linear-gradient(45deg,#000000,#b30000); 
}

.delete-btn:hover {
    transform: scale(1.05);
}

.form-container {
    background: rgba(255,255,255,0.08);
    padding: 25px;
    border-radius:20px;
    width:400px;
    box-shadow:0 0 20px rgba(0,0,0,0.5);
    margin-bottom:30px;
}

.form-container h2 {
    margin-bottom:20px;
    text-align:center;
    color:#ff4d4d;
    text-shadow:0 0 10px #b30000;
}

input[type=text], input[type=date] {
    width:100%;
    padding:12px;
    margin-bottom:15px;
    border-radius:25px;
    border:none;
    background: rgba(255,255,255,0.15);
    color:#fff;
    font-size:1rem;
}

input[type=submit] {
    width:100%;
    padding:12px;
    border-radius:25px;
    border:none;
    background: linear-gradient(45deg,#ff4d4d,#b30000);
    font-weight:bold;
    cursor:pointer;
    transition: all 0.3s ease;
}

input[type=submit]:hover {
    transform: scale(1.05);
    box-shadow:0 0 15px rgba(255,0,0,0.5);
}
 .button-container {
        display:flex;
        gap:30px; 
        justify-content:center;
        flex-wrap: wrap;
    }

    .button {
        position: relative;
        display:inline-block;
        padding:18px 50px;
        font-size:1.3rem;
        font-weight:bold;
        color:#fff;
        text-decoration:none;
        border-radius:50px;
        background: linear-gradient(45deg, #ff4d4d, #b30000);
        box-shadow: 0 5px 15px rgba(255,0,0,0.4);
        overflow: hidden;
        transition: all 0.3s ease;
    }

    /* Blood flow animation */
    .button::after {
        content:'';
        position:absolute;
        top:0;
        left:0;
        width:100%;
        height:100%;
        background: linear-gradient(to bottom, rgba(255,0,0,0.2) 0%, rgba(255,0,0,0.5) 50%, rgba(255,0,0,0.2) 100%);
        z-index:0;
        transform: translateY(-100%);
        transition: transform 2s linear;
        border-radius:50px;
    }

    .button:hover::after {
        transform: translateY(0%);
    }

    .button span {
        position: relative;
        z-index:1;
    }

    .button:hover {
        transform: scale(1.1) rotate(-2deg);
        box-shadow: 0 10px 25px rgba(255,0,0,0.6);
        background: linear-gradient(45deg, #b30000, #ff4d4d);
    }

@media (max-width: 600px) {
    table { width:100%; }
    .form-container { width:90%; }
}
</style>
</head>
<body>

<h1>Manage Camps</h1>

<%
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/blood_donation","root",""
    );
    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM camp");
%>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Date</th>
<th>Address</th>
<th>Actions</th>
</tr>

<%
while(rs.next()){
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
    <form action="editcamp.jsp" method="get" style="display:inline;">
        <input type="hidden" name="id" value="<%=id%>">
        <input type="hidden" name="name" value="<%=name%>">
        <input type="hidden" name="date" value="<%=date%>">
        <input type="hidden" name="address" value="<%=address%>">
        <button type="submit" class="edit-btn"><span>Edit</span></button>
    </form>
    <form action="deletecamp" method="post" style="display:inline;" onsubmit="return confirm('Are you sure?');">
        <input type="hidden" name="id" value="<%=id%>">
        <button type="submit" class="delete-btn">Delete</button>
    </form>


</td>
</tr>
<% } %>

</table>
      <a href="admindashboard.jsp" class="button"><span>HOME</span></a>
<%
    rs.close();
    stmt.close();
    conn.close();
} catch(Exception e){
    out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
}
%>

<%
String editId = request.getParameter("id");
if(editId != null){
%>
<div class="form-container">
    <h2>Edit Camp</h2>
    <form action="EditCampServlet" method="post">
        <input type="hidden" name="id" value="<%=request.getParameter("id")%>">
        <input type="text" name="name" value="<%=request.getParameter("name")%>" placeholder="Camp Name" required>
        <input type="date" name="date" value="<%=request.getParameter("date")%>" required>
        <input type="text" name="address" value="<%=request.getParameter("address")%>" placeholder="Address" required>
        <input type="submit" value="Update Camp">
    </form>
</div>
<% } %>

</body>
</html>
