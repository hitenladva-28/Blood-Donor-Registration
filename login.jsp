<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Blood Donation | Login</title>
    <link rel="icon" type="image/jpeg" href="icone.jpg">
  <style>
    /* ===== Global Reset ===== */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: 'Poppins', sans-serif;
    }

    body {
      background: radial-gradient(circle at top left, #8b0000, #330000 70%);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
      position: relative;
      color: #fff;
    }

    /* ===== Animated Background Blood Drops ===== */
    .blood-drops {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      overflow: hidden;
      z-index: 0;
    }

    .drop {
      position: absolute;
      bottom: 100%;
      width: 12px;
      height: 12px;
      background: #ff4d4d;
      border-radius: 50%;
      animation: fall 5s linear infinite;
      opacity: 0.7;
    }

    @keyframes fall {
      0% { transform: translateY(0); opacity: 0.8; }
      100% { transform: translateY(110vh); opacity: 0; }
    }

    /* ===== Login Card ===== */
    .login-card {
      z-index: 2;
      width: 380px;
      background: rgba(255, 255, 255, 0.07);
      border-radius: 20px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.6);
      backdrop-filter: blur(10px);
      padding: 40px 35px;
      text-align: center;
      color: #fff;
    }

    .login-card h1 {
      font-size: 1.8rem;
      margin-bottom: 25px;
      text-shadow: 0 0 15px rgba(255,0,0,0.7);
      letter-spacing: 1px;
    }

    .login-card label {
      display: block;
      text-align: left;
      margin: 15px 0 6px;
      color: #ffbaba;
      font-weight: 500;
    }

    .login-card input[type="text"],
    .login-card input[type="password"] {
      width: 100%;
      padding: 12px 15px;
      border: none;
      outline: none;
      border-radius: 30px;
      background: rgba(255,255,255,0.15);
      color: #fff;
      font-size: 1rem;
      transition: 0.3s ease;
    }

    .login-card input[type="text"]:focus,
    .login-card input[type="password"]:focus {
      background: rgba(255,255,255,0.25);
      box-shadow: 0 0 10px rgba(255,0,0,0.6);
    }

    .login-card input::placeholder {
      color: rgba(255,255,255,0.6);
    }

    /* ===== Button ===== */
    .login-card input[type="submit"] {
      width: 100%;
      background: linear-gradient(45deg, #ff4d4d, #b30000);
      color: #fff;
      border: none;
      padding: 12px;
      border-radius: 30px;
      font-size: 1.1rem;
      font-weight: bold;
      cursor: pointer;
      margin-top: 25px;
      transition: all 0.3s ease;
      box-shadow: 0 5px 15px rgba(255,0,0,0.3);
    }

    .login-card input[type="submit"]:hover {
      background: linear-gradient(45deg, #b30000, #ff4d4d);
      transform: scale(1.05);
      box-shadow: 0 8px 20px rgba(255,0,0,0.6);
    }

    /* ===== Footer Text ===== */
 .footer-text {
    text-align: center;
    margin-top: 20px;
    font-size: 1rem;
    color: #000; /* 'New user?' text color black */
}

.footer-link {
    color: #d32f2f;           /* Red color for link text */
    font-weight: bold;         /* Bold text */
    text-decoration: none;     /* Remove underline */
    position: relative;        /* Needed for pseudo-elements */
    transition: all 0.3s ease;
}

.footer-link::after {
    content: '';
    position: absolute;
    width: 100%;
    height: 2px;
    background: #d32f2f;
    left: 0;
    bottom: -3px;
    transform: scaleX(0);
    transform-origin: right;
    transition: transform 0.3s ease;
}

.footer-link:hover::after {
    transform: scaleX(1);
    transform-origin: left;
}

.footer-link:hover {
    text-shadow: 0 0 8px rgba(211, 47, 47, 0.7); /* Shady glowing effect */
    color: #ff5252;
    animation: hoverGlow 0.5s ease-in-out;
}

@keyframes hoverGlow {
    0% { text-shadow: 0 0 5px rgba(211, 47, 47, 0.5); }
    50% { text-shadow: 0 0 12px rgba(211, 47, 47, 1); }
    100% { text-shadow: 0 0 5px rgba(211, 47, 47, 0.5); }
}

    /* ===== Heart Animation ===== */
    .heart {
      position: absolute;
      top: 40px;
      left: 50%;
      transform: translateX(-50%);
      width: 80px;
      height: 70px;
      background: transparent;
      z-index: 3;
    }

    .heart::before, .heart::after {
      content: "";
      position: absolute;
      top: 0;
      width: 40px;
      height: 65px;
      border-radius: 50px 50px 0 0;
      background: #ff4d4d;
    }

    .heart::before {
      left: 40px;
      transform: rotate(-45deg);
      transform-origin: 0 100%;
    }

    .heart::after {
      left: 0;
      transform: rotate(45deg);
      transform-origin: 100% 100%;
    }

    .heart { animation: beat 1s infinite; }

    @keyframes beat {
      0%,100% { transform: scale(1) translateX(-50%); }
      50% { transform: scale(1.1) translateX(-50%); }
    }

    /* ===== Responsive ===== */
    @media (max-width: 480px) {
      .login-card {
        width: 90%;
        padding: 30px 25px;
      }
      .login-card h1 {
        font-size: 1.5rem;
      }
    }
  </style>
</head>
<body>
  <!-- Animated Blood Drops -->
  <div class="blood-drops">
    <% 
      for (int i = 0; i < 18; i++) { 
        int left = (int)(Math.random() * 100);
        int size = 8 + (int)(Math.random() * 20);
        double delay = Math.random() * 3.5;
        double dur = 4 + Math.random() * 3.5;
        String delayStr = String.format("%.2f", delay);
        String durStr = String.format("%.2f", dur);
    %>
      <div class="drop" style="left:<%=left%>%; width:<%=size%>px; height:<%=size%>px;
        animation-delay:<%=delayStr%>s; animation-duration:<%=durStr%>s;"></div>
    <% } %>
  </div>

  <!-- Heartbeat Animation -->
  <div class="heart"></div>

  <!-- Login Card -->
  <div class="login-card">
    <h1>Welcome to Blood Donation</h1>
    <form action="login" method="POST">
      <label>Username:</label>
      <input type="text" name="unm" placeholder="Enter username" required />

      <label>Password:</label>
      <input type="password" name="pass" placeholder="Enter password" required />

      <input type="submit" value="LOGIN" />
    </form>
    <div class="footer-text">
    Alrey have an account? <a href="register.jsp" class="footer-link">Register here</a>
</div>
  </div>
</body>
</html>
