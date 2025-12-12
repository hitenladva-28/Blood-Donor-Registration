<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

body {
    font-family: 'Poppins', sans-serif;
    height: 100vh;
    margin: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    flex-direction: column;
    color: #fff;
    overflow: hidden;
    background: linear-gradient(-45deg, #8b0000, #330000, #ff0000, #b30000);
    background-size: 400% 400%;
    animation: gradientBG 15s ease infinite;
}

/* Animated gradient background */
@keyframes gradientBG {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

h1 {
    font-size: 3rem;
    text-align: center;
    margin-bottom: 50px;
    text-shadow: 0 0 20px #ff4d4d, 0 0 30px #b30000;
    animation: glowText 2s infinite alternate;
}

/* Glowing heading */
@keyframes glowText {
    0% { text-shadow: 0 0 20px #ff4d4d, 0 0 30px #b30000; }
    50% { text-shadow: 0 0 30px #ff0000, 0 0 40px #ff4d4d; }
    100% { text-shadow: 0 0 25px #ff4d4d, 0 0 35px #b30000; }
}

.button-container {
    display: flex;
    gap: 30px;
    justify-content: center;
    flex-wrap: wrap;
}

.button {
    position: relative;
    display: inline-block;
    padding: 20px 60px;
    font-size: 1.3rem;
    font-weight: 600;
    color: #fff;
    text-decoration: none;
    border-radius: 20px;
    background: rgba(255, 255, 255, 0.05);
    border: 2px solid rgba(255,255,255,0.2);
    backdrop-filter: blur(10px);
    box-shadow: 0 8px 20px rgba(255,0,0,0.4);
    transition: all 0.4s ease;
    overflow: hidden;
}

.button span {
    position: relative;
    z-index: 2;
}

/* Hover effects */
.button::before {
    content: "";
    position: absolute;
    top: -50%;
    left: -50%;
    width: 200%;
    height: 200%;
    background: rgba(255,255,255,0.1);
    transform: rotate(45deg) scale(0);
    transition: transform 0.5s ease;
}

.button:hover::before {
    transform: rotate(45deg) scale(1);
}

.button:hover {
    transform: scale(1.1) rotate(-2deg);
    box-shadow: 0 12px 35px rgba(255,0,0,0.6), 0 0 20px rgba(255,77,77,0.4);
    border-color: rgba(255,255,255,0.5);
}

/* 3D glow animation on hover */
.button:hover span {
    animation: glowHover 1.5s infinite alternate;
}

@keyframes glowHover {
    0% { text-shadow: 0 0 5px #ff4d4d, 0 0 10px #b30000; }
    50% { text-shadow: 0 0 15px #ff0000, 0 0 25px #ff4d4d; }
    100% { text-shadow: 0 0 10px #ff4d4d, 0 0 20px #b30000; }
}

/* Responsive layout */
@media (max-width: 700px) {
    .button-container {
        flex-direction: column;
        gap: 25px;
    }
    .button {
        width: 80%;
        text-align: center;
        padding: 18px 40px;
    }
}
</style>
</head>
<body>

<h1>Welcome, Admin!</h1>
<div class="button-container">
    <a href="addcamp.jsp" class="button"><span>Add New Camp</span></a>
    <a href="editcamp.jsp" class="button"><span>View/Edit Camps</span></a>
    <a href="donorAnalytics.jsp" class="button"><span>View Donor Analytics</span></a>
     <a href="login.jsp" class="button"><span>LogOut</span></a>
</div>

</body>
</html>
