<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Get data from request attributes
    String username = (String) request.getAttribute("username");
    String name = (String) request.getAttribute("name");
    String bloodGroup = (String) request.getAttribute("bloodGroup");
    String contact = (String) request.getAttribute("contact");
    String camp = (String) request.getAttribute("camp");
    String message = (String) request.getAttribute("message");
    Boolean success = (Boolean) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Registration Result</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg,#8b0000,#300000);
        display:flex;
        justify-content:center;
        align-items:center;
        height:100vh;
        color:#fff;
        flex-direction:column;
        text-align:center;
    }
    .message-box {
        background: rgba(255,255,255,0.08);
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.6);
        backdrop-filter: blur(10px);
        animation: fadeIn 1s ease;
        width: 400px;
    }
    .message-box h2 { color:#ff4d4d; text-shadow:0 0 10px rgba(255,0,0,0.6); margin-bottom:20px; }
    .details p { margin: 8px 0; font-size: 1rem; color: #fff; }
    .button {
        display:inline-block;
        margin:10px;
        padding:12px 30px;
        background: linear-gradient(45deg,#ff4d4d,#b30000);
        color:#fff;
        text-decoration:none;
        font-weight:bold;
        border-radius:50px;
        transition: all 0.3s ease;
        box-shadow:0 5px 15px rgba(255,0,0,0.3);
    }
    .button:hover { transform: scale(1.05); box-shadow: 0 8px 25px rgba(255,0,0,0.6); }
    @keyframes fadeIn { from{opacity:0; transform:translateY(30px);} to{opacity:1; transform:translateY(0);} }
</style>
</head>
<body>

<div class="message-box">
    <h2><%= success ? "✅ Donor Registered Successfully!" : "❌ Registration Failed" %></h2>
    <p><%= message %></p>

    <% if (success) { %>
    <div class="details">
        <p><strong>Name:</strong> <%= name %></p>
        <p><strong>Blood Group:</strong> <%= bloodGroup %></p>
        <p><strong>Contact:</strong> <%= contact %></p>
        <p><strong>Camp:</strong> <%= camp %></p>
        <p><strong>Username:</strong> <%= username %></p>
    </div>
    <% } %>

    <a href="registerDonor.jsp?username=<%= username %>&camp=<%= camp %>" class="button">Back to Registration</a>
    <a href="viewdonors.jsp?username=<%= username %>" class="button">View Donors</a>
</div>

</body>
</html>
