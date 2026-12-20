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
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    min-height: 100vh;
}

/* Header */
#header {
    background: rgba(0,0,0,0.75);
    padding: 15px 0;
}

#header a {
    color: white !important;
    margin: 0 10px;
    font-weight: 500;
    text-decoration: none;
}

/* Card */
.card-box {
    background: #fff;
    margin-top: 110px;
    padding: 30px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

/* Title */
.title {
    text-align: center;
    font-weight: bold;
    margin-bottom: 25px;
    color: #333;
}

/* Table */
table {
    width: 100%;
    border-radius: 10px;
    overflow: hidden;
}

thead {
    background: #667eea;
    color: white;
}

th, td {
    padding: 12px;
    text-align: center;
}

tbody tr:hover {
    background: #f2f2f2;
    transition: 0.3s;
}

/* Buttons */
.btn-custom {
    background: linear-gradient(45deg, #667eea, #764ba2);
    color: white;
    border-radius: 25px;
    padding: 8px 18px;
    border: none;
    transition: 0.3s;
}

.btn-custom:hover {
    transform: scale(1.05);
    color: white;
}
</style>
</head>

<body>

<!-- Header -->
<header id="header" class="fixed-top">
  <div class="container d-flex justify-content-between align-items-center">
    <h4 style="color:white;">DATA INTEGRITY</h4>

    <nav>
      <a href="TrackData.jsp">HASH TRACE</a>
      <a href="BlocksData.jsp">BLOCKCHAIN DATA</a>
      <a href="DataOwnerInfo.jsp">CLIENT DETAILS</a>
      <a href="DataUserInfo.jsp">USER DETAILS</a>
      <a href="INDEX.jsp">LOGOUT</a>
    </nav>
  </div>
</header>

<div class="container">
  <div class="card-box">

    <h3 class="title">DATA USER DETAILS</h3>

    <table class="table table-bordered">
      <thead>
        <tr>
          <th>DATA USER NAME</th>
          <th>DATA USER EMAIL ID</th>
          <th>AGE</th>
          <th>GENDER</th>
        </tr>
      </thead>

      <tbody>
      <%
        List<Document> users = DBConnection.getUserDetails();
        for(Document r : users)
        {
      %>
        <tr>
          <td><%= r.getString("name") %></td>
          <td><%= r.getString("email") %></td>
          <td><%= r.getString("age") %></td>
          <td><%= r.getString("gender") %></td>
        </tr>
      <%
        }
      %>
      </tbody>
    </table>

    <div class="text-center mt-4">
        <a href="#" class="btn btn-custom">View Plans</a>
        <a href="#" class="btn btn-custom">All Features</a>
    </div>

  </div>
</div>

</body>
</html>