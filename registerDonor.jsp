<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Get the camp name and username from request parameters
    String campName = request.getParameter("camp") != null ? request.getParameter("camp") : "";
    String username = request.getParameter("username") != null ? request.getParameter("username") : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Donor Registration Form</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

    * { margin:0; padding:0; box-sizing:border-box; font-family: 'Poppins', sans-serif; }

    body {
        height: 100vh;
        display:flex;
        justify-content:center;
        align-items:center;
        background: linear-gradient(135deg,#8b0000,#300000);
    }

    .form-container {
        background: rgba(255,255,255,0.08);
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.6);
        backdrop-filter: blur(10px);
        width: 400px;
        animation: fadeIn 1.2s ease;
    }

    h2 { text-align:center; color:#ff4d4d; margin-bottom:30px; font-size:1.8rem; text-shadow:0 0 10px rgba(255,0,0,0.6); }

    .input-field { position:relative; margin-bottom:25px; }
    .input-field input, .input-field select {
        width:100%; padding:14px 18px; border-radius:50px; border:none; outline:none; font-size:1rem;
        background: rgba(255,255,255,0.1); color:#fff; transition: all 0.3s ease;
    }
    .input-field input:focus, .input-field select:focus { background: rgba(255,255,255,0.2); box-shadow:0 0 10px #ff4d4d; }

    .input-field label {
        position:absolute; left:18px; top:50%; transform:translateY(-50%);
        color: rgba(255,255,255,0.7); pointer-events:none; transition: all 0.3s ease;
    }
    .input-field input:focus + label,
    .input-field input:not(:placeholder-shown) + label,
    .input-field select:focus + label,
    .input-field select:not([value=""]) + label {
        top:-10px; left:15px; font-size:0.8rem; color:#ff4d4d; background: rgba(0,0,0,0.7); padding:0 5px; border-radius:5px;
    }

    input[type="submit"] {
        width:100%; padding:15px; border-radius:50px; border:none; font-size:1.1rem; font-weight:bold;
        background: linear-gradient(45deg,#ff4d4d,#b30000); color:#fff; cursor:pointer;
        box-shadow:0 5px 15px rgba(255,0,0,0.3); transition: all 0.3s ease;
    }
    input[type="submit"]:hover { transform:scale(1.05); box-shadow:0 8px 25px rgba(255,0,0,0.6); }

    @keyframes fadeIn { from{opacity:0; transform:translateY(30px);} to{opacity:1; transform:translateY(0);} }
</style>
</head>
<body>
<div class="form-container">
    <h2>Donor Registration</h2>
    
    <!-- Registration Form -->
    <form action="RegisterDonor" method="post">
        <div class="input-field">
            <input type="text" name="name" placeholder=" " required>
            <label>Full Name</label>
        </div>

        <div class="input-field">
            <select name="blood_group" required>
                <option value="" disabled selected>Select Blood Group</option>
                <option value="A+" style="color: #b30000;">A+</option>
                <option value="A-" style="color: #b30000;">A-</option>
                <option value="B+" style="color: #b30000;">B+</option>
                <option value="B-" style="color: #b30000;">B-</option>
                <option value="O+" style="color: #b30000;">O+</option>
                <option value="O-" style="color: #b30000;">O-</option>
                <option value="AB+" style="color: #b30000;">AB+</option>
                <option value="AB-" style="color: #b30000;">AB-</option>
            </select>
        </div>

        <div class="input-field">
            <input type="text" name="contact" placeholder=" " required>
            <label>Contact Number</label>
        </div>

        <div class="input-field">
            <input type="text" name="camp" placeholder=" " value="<%= campName %>" readonly required>
            <label>Camp Location</label>
        </div>

        <!-- Hidden username field -->
        <input type="hidden" name="username" value="<%= username %>">

        <input type="submit" value="Register Donor">
    </form>

    <!-- HOME button with username -->
    <form action="viewcamp.jsp" method="get">
        <input type="hidden" name="username" value="<%= username %>">
      
    </form>
   <form action="userDashboard.jsp" method="get">
    <input type="hidden" name="username" value="<%= username %>">
    <input type="submit" value="HOME" style="margin-top: 20px;">
</form>

</div>
</body>
</html>
