<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login Failed</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
/* ===== Global Reset ===== */
* { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif; }

body {
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: radial-gradient(circle at top left, #8b0000, #330000 70%);
    overflow:hidden;
    color:#fff;
    position:relative;
}

/* ===== Blood Flow Animation ===== */
.blood-flow {
    position:absolute;
    top:0; left:0;
    width:100%; height:100%;
    overflow:hidden;
    z-index:0;
}

.drop {
    position:absolute;
    bottom:100%;
    width:12px;
    height:12px;
    background:#ff4d4d;
    border-radius:50%;
    animation:fall 5s linear infinite;
    opacity:0.7;
}

@keyframes fall {
    0% { transform: translateY(0); opacity:0.8; }
    100% { transform: translateY(110vh); opacity:0; }
}

/* ===== Popup Container ===== */
.fail-box {
    z-index:2;
    background: rgba(255,0,0,0.9);
    padding:40px 30px;
    border-radius:20px;
    text-align:center;
    width:350px;
    box-shadow: 0 0 25px rgba(255,0,0,0.7);
    animation: pulse 0.6s ease-in-out 3;
}

@keyframes pulse {
    0% { transform: scale(0.8); opacity:0; }
    50% { transform: scale(1.1); opacity:1; }
    100% { transform: scale(1); opacity:1; }
}

.fail-box h2 {
    font-size:1.5rem;
    margin-bottom:20px;
    text-shadow: 0 0 10px #fff;
}

.fail-box p {
    margin-bottom:25px;
    font-size:1.1rem;
}

/* ===== Buttons ===== */
.btn {
    display:inline-block;
    padding:12px 25px;
    margin:5px;
    background: linear-gradient(45deg,#b71c1c,#ff4d4d);
    color:#fff;
    font-weight:bold;
    border-radius:12px;
    text-decoration:none;
    box-shadow:0 5px 15px rgba(255,0,0,0.3);
    transition: all 0.3s ease;
}

.btn:hover {
    transform: scale(1.05);
    box-shadow:0 8px 25px rgba(255,0,0,0.6);
}

/* ===== Responsive ===== */
@media(max-width:400px) {
    .fail-box { width:90%; padding:30px 20px; }
}
</style>
</head>
<body>

<div class="blood-flow">
    <% 
      for(int i=0;i<15;i++){
        int left=(int)(Math.random()*100);
        int size=8+(int)(Math.random()*20);
        double delay=Math.random()*3;
        double dur=4+Math.random()*3;
        String delayStr=String.format("%.2f",delay);
        String durStr=String.format("%.2f",dur);
    %>
      <div class="drop" style="left:<%=left%>%; width:<%=size%>px; height:<%=size%>px; animation-delay:<%=delayStr%>s; animation-duration:<%=durStr%>s;"></div>
    <% } %>
</div>

<div class="fail-box">
    <h2>❌ Invalid Username or Password</h2>
    <p>Please try again or return to the dashboard.</p>
    <a href="login.jsp" class="btn">Go Back</a>
    <a href="index.html" class="btn">Home</a>
</div>

</body>
</html>
