<!DOCTYPE html>
<%@page import="java.util.Date"%>
<%@page import="java.util.StringTokenizer"%>
<%@page import="com.dao.Encryption"%>
<%@page import="java.util.List"%>
<%@page import="org.bson.Document"%>
<%@page import="com.dao.DBConnection"%>

<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Data Integrity Blockchain</title>

<link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg, #16222A, #3A6073);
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
.result-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.08);
    backdrop-filter: blur(12px);
    border-radius: 20px;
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
    text-decoration: none;
}

.download-btn {
    background: #28a745;
    color: white;
}

.request-btn {
    background: #007bff;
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
        <a href="SearchFile.jsp">Search Data</a>
        <a href="Response.jsp">Response Keys</a>
        <a href="INDEX.jsp">Logout</a>
    </div>
</nav>

<!-- Results Section -->
<div class="container">
    <div class="result-card">

        <h2 class="text-center mb-4"> Cloud Files</h2>

        <table class="table table-bordered text-center">
            <thead>
                <tr>
                    <th>FILE ID</th>
                    <th>OWNER</th>
                    <th>NAME</th>
                    <th>CONTENT</th>
                    <th>DOWNLOAD</th>
                    <th>REQUEST KEY</th>
                </tr>
            </thead>

            <tbody>

<%
String content=request.getParameter("content");
DBConnection.addActivity((String)request.getSession().getAttribute("email"),
        "Searched for files", new Date().toLocaleString());

List<Document> files=DBConnection.getAllFiles();

for(Document r : files) {
    int i=0;
    String hash=Encryption.decrypt(r.getString("hash"));
    StringTokenizer st=new StringTokenizer(content," ,");

    while(st.hasMoreTokens()) {
        if(DBConnection.getFileContent(hash).contains(st.nextToken())) {
            i++;
        }
    }

    if(i>0) {
%>

<tr>
    <td><%= r.getString("fid") %></td>
    <td><%= r.getString("email") %></td>
    <td><%= r.getString("filename") %></td>
    <td><%= DBConnection.getFileContent(hash) %></td>

    <td>
        <a href="ViewData?fid=<%= r.getString("fid") %>&&key=<%= r.getString("filekey") %>"
           class="btn-action download-btn">Download</a>
    </td>

    <td>
        <a href="SendRequest?fid=<%= r.getString("fid") %>&&to=<%= r.getString("email") %>"
           class="btn-action request-btn">Request</a>
    </td>
</tr>

<%
    }
}
%>

            </tbody>
        </table>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>© Data Integrity Blockchain | Secure Search Results</p>
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>