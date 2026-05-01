<%@page import="com.dao.DBConnection"%>
<%@page import="java.sql.ResultSet"%>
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
    background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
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

/* Welcome Card */
.dashboard-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(15px);
    border-radius: 20px;
    padding: 50px;
    text-align: center;
    box-shadow: 0 10px 40px rgba(0,0,0,0.5);
}

.dashboard-card h2 {
    font-size: 36px;
    font-weight: bold;
}

/* Action Buttons */
.action-btn {
    margin: 10px;
    padding: 12px 25px;
    border-radius: 30px;
    border: none;
    background: #ff7b00;
    color: white;
    transition: 0.3s;
}

.action-btn:hover {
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
        <a href="SearchFile.jsp">Search Data</a>
        <a href="Response.jsp">Response Keys</a>
        <a href="INDEX.jsp">Logout</a>
    </div>
</nav>

<!-- Dashboard -->
<div class="container d-flex justify-content-center">
    <div class="col-md-6 dashboard-card">

        <%
        String email = (String)session.getAttribute("name");
        %>

        <h2> Welcome <br> <strong><%=email %></strong></h2>

        <hr style="background:white;">

        <p>Access your secure data services below</p>

        <!-- Quick Actions -->
        <div>
            <a href="SearchFile.jsp">
                <button class="action-btn"> Search Data</button>
            </a>

            <a href="Response.jsp">
                <button class="action-btn"> Response Keys</button>
            </a>
        </div>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>© Data Integrity Blockchain | Secure User Dashboard</p>
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>