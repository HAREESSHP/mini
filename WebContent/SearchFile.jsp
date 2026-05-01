<!DOCTYPE html>
<%@page import="com.dao.DBConnection"%>
<%@page import="java.sql.ResultSet"%>
<html lang="en">

<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Data Integrity Blockchain</title>

<link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #1f4037, #99f2c8);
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

/* Search Card */
.search-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(12px);
    border-radius: 20px;
    padding: 40px;
    text-align: center;
    box-shadow: 0 10px 40px rgba(0,0,0,0.4);
}

/* Input */
.form-control {
    border-radius: 25px;
    height: 50px;
    text-align: center;
}

/* Button */
.btn-search {
    margin-top: 15px;
    background: #ff7b00;
    border: none;
    padding: 12px 30px;
    border-radius: 30px;
    color: white;
    transition: 0.3s;
}

.btn-search:hover {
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

<!-- Search Section -->
<div class="container d-flex justify-content-center">
    <div class="col-md-6 search-card">

        <h2 class="mb-3"> Search Data in Cloud</h2>
        <p>Enter keyword to find your encrypted files</p>

        <!-- SAME LOGIC -->
        <form action="SearchResult.jsp" class="form-horizontal">

            <input class="form-control mb-3"
                   id="email"
                   name="content"
                   type="text"
                   placeholder="Search content..." required>

            <input type="submit"
                   class="btn-search"
                   value="Search">

        </form>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>© Data Integrity Blockchain | Secure Search System</p>
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>

</html>