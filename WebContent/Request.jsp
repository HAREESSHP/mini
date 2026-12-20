<!DOCTYPE html>
<%@page import="java.util.List"%>
<%@page import="org.bson.Document"%>
<%@page import="com.dao.DBConnection"%>
<html lang="en">

<head>
<meta charset="utf-8">
<meta content="width=device-width, initial-scale=1.0" name="viewport">

<title>Data Integrity Blockchain</title>

<link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #1d2671, #c33764);
    min-height: 100vh;
    color: #fff;
}

/* Navbar */
.navbar {
    background: rgba(0,0,0,0.6);
    backdrop-filter: blur(10px);
    padding: 15px;
}

/* Card Container */
.main-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(15px);
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 8px 32px rgba(0,0,0,0.3);
}

/* Title */
.title {
    font-size: 32px;
    font-weight: bold;
    margin-bottom: 20px;
}

/* Table Styling */
.table-custom {
    width: 100%;
    border-radius: 10px;
    overflow: hidden;
}

.table-custom thead {
    background: linear-gradient(45deg, #ff416c, #ff4b2b);
    color: #fff;
}

.table-custom tbody tr {
    background: rgba(255,255,255,0.1);
    transition: 0.3s;
}

.table-custom tbody tr:hover {
    background: rgba(255,255,255,0.25);
    transform: scale(1.01);
}

/* Buttons */
.btn-approve {
    background: linear-gradient(45deg, #00c853, #64dd17);
    border: none;
    padding: 6px 12px;
    border-radius: 20px;
    color: #fff;
    font-weight: bold;
    transition: 0.3s;
}

.btn-approve:hover {
    transform: scale(1.1);
}

/* Footer */
footer {
    margin-top: 50px;
    text-align: center;
    padding: 15px;
    background: rgba(0,0,0,0.6);
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar fixed-top navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand fw-bold">DATA INTEGRITY</a>
    </div>
</nav>

<div class="container">
    <div class="main-card">

        <div class="text-center title">
            SHOW REQUEST KEYS
        </div>

        <table class="table table-custom text-center">
            <thead>
                <tr>
                    <th>RID</th>
                    <th>OWNER ID</th>
                    <th>FROM</th>
                    <th>FILE ID</th>
                    <th>APPROVE</th>
                </tr>
            </thead>
            <tbody>

<%
String owner=(String)session.getAttribute("email");
List<Document> requests=DBConnection.getAllRequest(owner);
for(Document r : requests)
{
%>

<tr>
    <td><%= r.getString("rid") %></td>
    <td><%= r.getString("to1") %></td>
    <td><%= r.getString("from") %></td>
    <td><%= r.getString("fid") %></td>
    <td>
        <a href="Approve?fid=<%= r.getString("fid") %>&&rid=<%= r.getString("rid") %>" 
           class="btn btn-approve">APPROVE</a>
    </td>
</tr>

<%
}
%>

            </tbody>
        </table>

    </div>
</div>

<footer>
    © 2026 Data Integrity Blockchain System
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>