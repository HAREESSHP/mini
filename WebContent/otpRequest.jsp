<%@page import="com.utils.RandomNumbers"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Data Integrity Blockchain</title>

<link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #141e30, #243b55);
    font-family: 'Poppins', sans-serif;
    color: #fff;
}

/* Navbar */
.navbar {
    background: rgba(0,0,0,0.85);
    padding: 15px;
}
.navbar a {
    color: #fff !important;
    margin-right: 15px;
}

/* Card */
.otp-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(12px);
    border-radius: 20px;
    padding: 40px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.5);
    text-align: center;
}

/* Input */
.form-control {
    border-radius: 10px;
    height: 45px;
}

/* Button */
.btn-otp {
    background: #ff7b00;
    border: none;
    padding: 12px;
    border-radius: 25px;
    color: white;
    width: 100%;
    margin-top: 15px;
    transition: 0.3s;
}

.btn-otp:hover {
    background: #ff3c00;
    transform: scale(1.05);
}

/* Footer */
footer {
    margin-top: 80px;
    padding: 15px;
    text-align: center;
    background: rgba(0,0,0,0.8);
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar fixed-top d-flex justify-content-between">
    <h4>DATA INTEGRITY</h4>
    <div>
        <a href="DataOwnerRegister.jsp">Client</a>
        <a href="DataUserLogin.jsp">Data User</a>
        <a href="DataUserRegister.jsp">Register</a>
        <a href="Admin.jsp">Cloud</a>
        <a href="INDEX.jsp">Logout</a>
    </div>
</nav>

<!-- OTP Section -->
<div class="container d-flex justify-content-center">
    <div class="col-md-5 otp-card">

        <h2 class="mb-3"> OTP Verification</h2>
        <p>Enter your Email to receive OTP</p>

        <!-- SAME LOGIC -->
        <form action="GenerateOTPServlet" method="post">

            <input type="text" name="contact" 
                   class="form-control mb-3"
                   placeholder="Enter Email or Phone" required />

            <input type="submit" value="Get OTP" class="btn-otp" />

        </form>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>© Data Integrity Blockchain | Secure OTP System</p>
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>