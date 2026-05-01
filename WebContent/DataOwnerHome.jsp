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
    background: linear-gradient(135deg, #667eea, #764ba2);
    font-family: 'Poppins', sans-serif;
    color: #fff;
}

/* Navbar */
.navbar {
    background: rgba(0,0,0,0.7);
    padding: 15px;
}

.navbar a {
    color: #fff !important;
    margin-right: 15px;
    font-weight: 500;
}

/* Welcome Card */
.welcome-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(10px);
    border-radius: 15px;
    padding: 50px;
    text-align: center;
    box-shadow: 0 8px 32px rgba(0,0,0,0.3);
}

.welcome-card h2 {
    font-size: 40px;
    font-weight: bold;
}

/* Buttons */
.menu-btn {
    margin: 10px;
    padding: 12px 25px;
    border-radius: 30px;
    border: none;
    background: #ff6a00;
    color: white;
    transition: 0.3s;
}

.menu-btn:hover {
    background: #ff3c00;
    transform: scale(1.05);
}

/* Footer */
footer {
    margin-top: 100px;
    padding: 20px;
    text-align: center;
    background: rgba(0,0,0,0.7);
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar fixed-top d-flex justify-content-between">
    <h4>DATA INTEGRITY</h4>
    <div>
        <a href="UploadFile.jsp">Upload</a>
        <a href="ViewOwnFiles.jsp">My Files</a>
        <a href="Request.jsp">Requests</a>
        <a href="SendKey.jsp">Share Keys</a>
        <a href="INDEX.jsp">Logout</a>
    </div>
</nav>

<!-- Main Section -->
<div class="container">
    <div class="welcome-card">

        <%
            String email = (String)session.getAttribute("name");
        %>

        <h2>Welcome <br> <strong><%=email %></strong></h2>

        <hr style="background:white;">

        <!-- Action Buttons -->
        <div>
            <a href="UploadFile.jsp"><button class="menu-btn">Upload Data</button></a>
            <a href="ViewOwnFiles.jsp"><button class="menu-btn">Show My Files</button></a>
            <a href="Request.jsp"><button class="menu-btn">Key Requests</button></a>
            <a href="SendKey.jsp"><button class="menu-btn">Share Keys</button></a>
        </div>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>© Data Integrity Blockchain | Designed Clean UI</p>
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>