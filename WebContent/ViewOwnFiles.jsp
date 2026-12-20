<%@page import="com.dao.DBConnection"%>
<%@page import="java.util.List"%>
<%@page import="org.bson.Document"%>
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

/* Card */
.table-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(12px);
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.5);
}

/* Table */
.table {
    color: #fff;
}
.table thead {
    background: #ff7b00;
}
.table tbody tr:hover {
    background: rgba(255,255,255,0.1);
}

/* Buttons */
.btn-action {
    padding: 5px 12px;
    border-radius: 20px;
    font-size: 13px;
}

.view-btn {
    background: #28a745;
    color: white;
}

.delete-btn {
    background: #dc3545;
    color: white;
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
        <a href="UploadFile.jsp">Upload</a>
        <a href="ViewOwnFiles.jsp">My Files</a>
        <a href="Request.jsp">Requests</a>
        <a href="SendKey.jsp">Share Keys</a>
        <a href="INDEX.jsp">Logout</a>
    </div>
</nav>

<!-- Table Section -->
<div class="container">
    <div class="table-card">

        <h2 class="text-center mb-4"> Show My Files</h2>

        <table class="table table-bordered text-center">
            <thead>
                <tr>
                    <th>FILE ID</th>
                    <th>DATA NAME</th>
                    <th>KEY</th>
                    <th>VIEW</th>
                    <th>DELETE</th>
                </tr>
            </thead>

            <tbody>

            <%
            String email = (String)request.getSession().getAttribute("email");
            List<Document> files = DBConnection.getMyFiles(email);

            for(Document r : files) {
            %>

                <tr>
                    <td><%= r.getString("fid") %></td>
                    <td><%= r.getString("filename") %></td>
                    <td><%= r.getString("filekey") %></td>

                    <!-- SAME LOGIC -->
                    <td>
                        <a href="ViewData?fid=<%= r.getString("fid") %>&&key=<%= r.getString("filekey") %>"
                           class="btn btn-action view-btn">View</a>
                    </td>

                    <td>
                        <a href="DeleteFile?fid=<%= r.getString("fid") %>"
                           class="btn btn-action delete-btn">Delete</a>
                    </td>
                </tr>

            <%
            }
            %>

            </tbody>
        </table>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>© Data Integrity Blockchain | Secure File Dashboard</p>
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>