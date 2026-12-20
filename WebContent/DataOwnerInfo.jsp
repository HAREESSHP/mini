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
    color: #333;
}

/* Header */
.header {
    background: rgba(0,0,0,0.7);
    padding: 15px 0;
}

.header a {
    color: #fff !important;
    margin: 0 10px;
    font-weight: 500;
}

/* Card Design */
.card-custom {
    background: #fff;
    border-radius: 15px;
    padding: 30px;
    margin-top: 120px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

/* Title */
.title {
    text-align: center;
    font-weight: bold;
    margin-bottom: 25px;
    color: #444;
}

/* Table Styling */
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

tbody tr {
    transition: 0.3s;
}

tbody tr:hover {
    background: #f1f1f1;
}

/* Buttons */
.btn-custom {
    background: linear-gradient(45deg, #667eea, #764ba2);
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 20px;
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
<div class="header text-center">
    <a href="TrackData.jsp">HASH TRACE</a>
    <a href="BlocksData.jsp">BLOCKCHAIN DATA</a>
    <a href="DataOwnerInfo.jsp">CLIENT DETAILS</a>
    <a href="DataUserInfo.jsp">USER DETAILS</a>
    <a href="INDEX.jsp">LOGOUT</a>
</div>

<div class="container">
    <div class="card-custom">

        <h3 class="title">CLIENT DETAILS</h3>

        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>CLIENT NAME</th>
                    <th>CLIENT EMAIL</th>
                    <th>AGE</th>
                    <th>GENDER</th>
                </tr>
            </thead>
            <tbody>

            <%
                List<Document> owners = DBConnection.getOwnerDetails();
                for(Document r : owners)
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