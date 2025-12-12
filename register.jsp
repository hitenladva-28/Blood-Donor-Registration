<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
      <link rel="icon" type="image/jpeg" href="icone.jpg">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif; }

        body {
            height: 100vh;
            display:flex; justify-content:center; align-items:center;
            background:linear-gradient(135deg,#8b0000,#300000);
            overflow:hidden;
        }

        .container {
            background: rgba(255,255,255,0.08);
            padding:40px 35px;
            border-radius:20px;
            box-shadow:0 10px 25px rgba(0,0,0,0.6);
            backdrop-filter:blur(10px);
            width:400px;
            animation: fadeIn 1.2s ease;
        }

        h1 {
            text-align:center; color:#ff4d4d; font-size:1.8rem; margin-bottom:30px;
            text-shadow:0 0 10px rgba(255,0,0,0.6);
        }

        label { display:block; margin-bottom:8px; color:#ff9999; font-weight:600; }

        input[type="text"], input[type="password"] {
            width:100%; padding:14px 18px; border-radius:50px; border:none; outline:none;
            font-size:1rem; background:rgba(255,255,255,0.1); color:#fff; margin-bottom:20px;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            background:rgba(255,255,255,0.2);
            box-shadow:0 0 10px #ff4d4d;
        }

        input[type="submit"] {
            width:100%; padding:15px; border-radius:50px; border:none; font-size:1.1rem; font-weight:bold;
            background:linear-gradient(45deg,#ff4d4d,#b30000); color:#fff; cursor:pointer;
            transition: all 0.3s ease; box-shadow:0 5px 15px rgba(255,0,0,0.3);
        }

        input[type="submit"]:hover { transform:scale(1.05); box-shadow:0 8px 25px rgba(255,0,0,0.6); }

        .footer-text { text-align:center; margin-top:20px; font-size:1rem; color:#000; }
        .footer-link { color:#d32f2f; font-weight:bold; text-decoration:none; position:relative; transition:all 0.3s ease; }
        .footer-link::after { content:''; position:absolute; width:100%; height:2px; background:#d32f2f; left:0; bottom:-3px; transform:scaleX(0); transform-origin:right; transition:transform 0.3s ease; }
        .footer-link:hover::after { transform:scaleX(1); transform-origin:left; }
        .footer-link:hover { text-shadow:0 0 8px rgba(211,47,47,0.7); color:#ff5252; animation:hoverGlow 0.5s ease-in-out; }

        @keyframes hoverGlow {0%{text-shadow:0 0 5px rgba(211,47,47,0.5);} 50%{text-shadow:0 0 12px rgba(211,47,47,1);} 100%{text-shadow:0 0 5px rgba(211,47,47,0.5);} }
        @keyframes fadeIn { from{opacity:0; transform:translateY(30px);} to{opacity:1; transform:translateY(0);} }
    </style>
</head>
<body>
    <div class="container">
        <h1>User Registration</h1>
        <form action="register" method="post">
            <label>Full Name:</label>
            <input type="text" name="fullname" placeholder="Enter full name" required>

            <label>Username:</label>
            <input type="text" name="username" placeholder="Enter username" required>

            <label>Password:</label>
            <input type="password" name="password" placeholder="Enter password" required>

            <input type="submit" value="Register">

            <div class="footer-text">
                Already have an account? <a href="login.jsp" class="footer-link">Login</a>
            </div>
        </form>
    </div>
</body>
</html>
