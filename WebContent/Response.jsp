<!DOCTYPE html>
<%@page import="com.dao.DBConnection"%>
<%@page import="java.util.List"%>
<%@page import="org.bson.Document"%>
<html lang="en">

<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Data Integrity Blockchain</title>

<link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">

<style>

/* Background */
body {
    background: linear-gradient(135deg, #1e3c72, #2a5298);
    font-family: 'Segoe UI', sans-serif;
    color: #fff;
}

/* Card Container */
.main-card {
    margin-top: 120px;
    background: #ffffff;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0px 8px 30px rgba(0,0,0,0.2);
}

/* Heading */
.page-title {
    text-align: center;
    font-weight: bold;
    color: #2a5298;
    margin-bottom: 25px;
}

/* Table */
.table {
    border-radius: 10px;
    overflow: hidden;
}

.table thead {
    background: #2a5298;
    color: #fff;
}

.table tbody tr:hover {
    background-color: #f2f7ff;
    transition: 0.3s;
}

/* Buttons */
.btn-custom {
    background: linear-gradient(45deg, #1e90ff, #00c6ff);
    border: none;
    color: white;
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 14px;
}

.btn-custom:hover {
    background: linear-gradient(45deg, #00c6ff, #1e90ff);
}

/* Navbar */
.navbar {
    background: rgba(0,0,0,0.7);
    backdrop-filter: blur(10px);
}

.navbar a {
    color: #fff !important;
    font-weight: 500;
}

</style>

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar fixed-top navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand text-white fw-bold" href="#">DATA INTEGRITY</a>

        <div>
            <a href="SearchFile.jsp" class="btn btn-sm btn-light">Search</a>
            <a href="Response.jsp" class="btn btn-sm btn-light">Responses</a>
            <a href="INDEX.jsp" class="btn btn-sm btn-danger">Logout</a>
        </div>
    </div>
</nav>

<!-- MAIN CONTENT -->
<div class="container">
    <div class="main-card">

        <h3 class="page-title">
            RESPONSE <span style="color:#1e90ff;">CLOUD DOWNLOAD</span>
        </h3>

        <div class="table-responsive">
            <table class="table table-bordered text-center align-middle">
                <thead>
                    <tr>
                        <th>CLIENT OWNER</th>
                        <th>FILE USER</th>
                        <th>FID</th>
                        <th>FILE KEY</th>
                        <th>ENCRYPTED FILE</th>
                        <th>DECRYPTED FILE</th>
                    </tr>
                </thead>

                <tbody>

<%
String email=(String)request.getSession().getAttribute("email");
List<Document> requestedFiles=DBConnection.getMyRequestedFiles(email);

for(Document r : requestedFiles)
{
%>

<tr>
    <td><%= r.getString("from") %></td>
    <td><%= r.getString("to1") %></td>
    <td><%= r.getString("fid") %></td>
    <td><%= r.getString("filekey") %></td>

    <td>
        <a class="btn btn-custom"
           href="ViewData?fid=<%= r.getString("fid") %>&&key=<%= r.getString("filekey") %>">
           Download Encrypted
        </a>
    </td>

    <td>
        <a class="btn btn-success"
           href="ViewData1?fid=<%= r.getString("fid") %>&&key=<%= r.getString("filekey") %>">
           Download File
        </a>
    </td>
</tr>

<%
}
%>

                </tbody>
            </table>
        </div>

    </div>
</div>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>