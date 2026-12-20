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
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #0f2027, #2c5364);
    min-height: 100vh;
    color: #fff;
}

/* Navbar */
.navbar {
    background: rgba(0,0,0,0.7);
    backdrop-filter: blur(10px);
}

/* Card */
.main-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(15px);
    border-radius: 20px;
    padding: 30px;
    box-shadow: 0 8px 32px rgba(0,0,0,0.4);
}

/* Title */
.title {
    font-size: 32px;
    font-weight: bold;
    margin-bottom: 25px;
}

/* Table */
.table-custom {
    width: 100%;
    border-radius: 10px;
    overflow: hidden;
}

.table-custom thead {
    background: linear-gradient(45deg, #ff512f, #dd2476);
    color: white;
}

.table-custom tbody tr {
    background: rgba(255,255,255,0.1);
    transition: 0.3s;
}

.table-custom tbody tr:hover {
    background: rgba(255,255,255,0.25);
    transform: scale(1.01);
}

/* Button */
.btn-share {
    background: linear-gradient(45deg, #00c6ff, #0072ff);
    border: none;
    color: white;
    padding: 6px 14px;
    border-radius: 20px;
    font-weight: bold;
    transition: 0.3s;
}

.btn-share:hover {
    transform: scale(1.1);
}

/* Status badge */
.badge-status {
    background: #ffc107;
    color: #000;
    padding: 5px 10px;
    border-radius: 12px;
}

/* Footer */
footer {
    margin-top: 50px;
    padding: 15px;
    text-align: center;
    background: rgba(0,0,0,0.6);
}
</style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark fixed-top">
  <div class="container">
    <a class="navbar-brand fw-bold">DATA INTEGRITY</a>
  </div>
</nav>

<div class="container">
  <div class="main-card">

    <div class="text-center title">
      SHARE KEYS
    </div>

    <table class="table table-custom text-center">
      <thead>
        <tr>
          <th>RID</th>
          <th>FILE OWNER</th>
          <th>FROM</th>
          <th>FILE ID</th>
          <th>STATUS</th>
          <th>SEND KEYS</th>
        </tr>
      </thead>
      <tbody>

<%
String email=(String)request.getSession().getAttribute("email");
List<Document> requests=DBConnection.getApprovedRequests(email);
for(Document r : requests)
{
%>

<tr>
    <td><%= r.getString("rid") %></td>
    <td><%= r.getString("to1") %></td>
    <td><%= r.getString("from") %></td>
    <td><%= r.getString("fid") %></td>
    <td><span class="badge-status"><%= r.getString("Requests") %></span></td>
    <td>
        <a href="SendKey?fid=<%= r.getString("fid") %>&&to=<%= r.getString("from") %>" 
           class="btn btn-share">SHARE</a>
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