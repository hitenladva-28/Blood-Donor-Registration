<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add New Camp</title>
  <link rel="icon" type="image/jpeg" href="icone.jpg">
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg,#8b0000,#330000);
        display:flex;
        justify-content:center;
        align-items:center;
        height:100vh;
        color:#fff;
    }

    .form-container {
        background: rgba(255,255,255,0.08);
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.6);
        backdrop-filter: blur(10px);
        width: 400px;
        text-align: center;
    }

    h2 {
        color:#ff4d4d;
        text-shadow: 0 0 10px rgba(255,0,0,0.6);
        margin-bottom: 30px;
    }

    input[type="text"], input[type="date"] {
        width:100%;
        padding: 12px 15px;
        margin: 10px 0;
        border-radius:50px;
        border:none;
        outline:none;
        background: rgba(255,255,255,0.1);
        color:#fff;
        font-size:1rem;
    }

    input[type="submit"] {
        width:100%;
        padding: 15px;
        border-radius:50px;
        border:none;
        font-size:1.1rem;
        font-weight:bold;
        background: linear-gradient(45deg,#ff4d4d,#b30000);
        color:#fff;
        cursor:pointer;
        margin-top: 20px;
        box-shadow:0 5px 15px rgba(255,0,0,0.3);
        transition: all 0.3s ease;
    }

    input[type="submit"]:hover {
        transform: scale(1.05);
        box-shadow:0 8px 25px rgba(255,0,0,0.6);
        background: linear-gradient(45deg,#b30000,#ff4d4d);
    }
</style>
</head>
<body>
<div class="form-container">
    <h2>Add New Camp</h2>
    <form action="addcamp" method="post">
        <input type="text" name="campName" placeholder="Camp Name" required>
        <input type="date" name="campDate" placeholder="Camp Date" required>
        <input type="text" name="campAddress" placeholder="Camp Address" required>
        <input type="submit" value="Add Camp">
    </form>
</div>
</body>
</html>
