<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Get username from request parameter
    String username = request.getParameter("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<link rel="website icone" type="jpg" href="icone.jpg">
<style>
  * { margin: 0; padding: 0; box-sizing: border-box; font-family: "Poppins", sans-serif; }
  body {
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(270deg, #8b0000, #ff4d4d, #b30000);
    background-size: 600% 600%;
    animation: bloodGradient 10s ease infinite;
    color: #fff;
  }

  @keyframes bloodGradient {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
  }

  .dashboard {
    text-align: center;
    background: rgba(255,255,255,0.1);
    padding: 50px 40px;
    border-radius: 25px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.7);
    backdrop-filter: blur(10px);
    animation: fadeIn 1.5s ease;
    min-width: 600px;
  }

  h1 {
    font-size: 2rem;
    margin-bottom: 15px;
    color: #ff0000;
    text-shadow: 0 0 15px #ff6666;
  }

  p {
    font-size: 1.1rem;
    margin-bottom: 40px;
    color: #fff5f5;
  }

  .options {
    display: flex;
    justify-content: center;
    gap: 30px;
  }

  .btn {
    text-decoration: none;
    background: linear-gradient(45deg, #ff1a1a, #990000, #ff4d4d);
    background-size: 300% 300%;
    color: white;
    padding: 20px 30px;
    border-radius: 15px;
    font-size: 1.1rem;
    font-weight: bold;
    text-align: center;
    box-shadow: 0 5px 20px rgba(255,0,0,0.4);
    transition: all 0.4s ease;
    animation: btnGradient 6s ease infinite;
  }

  .btn:hover {
    transform: scale(1.1);
    box-shadow: 0 8px 25px rgba(255,0,0,0.7);
  }

  @keyframes btnGradient {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
  }

  .logout {
    display: block;
    margin-top: 35px;
    font-size: 0.95rem;
    color: #ffcccc;
    text-decoration: none;
  }

  .logout:hover {
    text-decoration: underline;
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }
</style>
</head>
<body>
  <div class="dashboard">
    <h1>Welcome, <%= username %> 👋</h1>
    <p>Thank you for supporting blood donation. Choose an action below to continue:</p>
    <div class="options">
      <a href="viewcamp.jsp?username=<%= username %>" class="btn">🩸 DONATE</a>
      <a href="viewdonors.jsp?username=<%= username %>" class="btn">👥 VIEW DONORS</a>

    </div>
    <a href="login.jsp" class="logout">Logout</a>
  </div>
</body>
</html>
