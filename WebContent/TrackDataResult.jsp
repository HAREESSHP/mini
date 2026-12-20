<!DOCTYPE html>
<%@page import="java.util.StringTokenizer"%>
<%@page import="com.dao.Encryption"%>
<%@page import="java.util.Date"%>
<%@page import="com.dao.DBConnection"%>
<%@page import="java.util.List"%>
<%@page import="org.bson.Document"%>

<html lang="en">

<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Blockchain Trace Data</title>

<link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">

<style>

/* Background */
body {
    background: linear-gradient(135deg, #1d2671, #c33764);
    font-family: 'Segoe UI', sans-serif;
    color: #fff;
}

/* Navbar */
#header {
    background: rgba(0,0,0,0.7);
}

/* Card container */
.main-card {
    background: #ffffff;
    color: #333;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.3);
}

/* Title */
.page-title {
    text-align: center;
    font-weight: bold;
    color: #1d2671;
    margin-bottom: 25px;
}

/* Table Styling */
.table-custom {
    border-radius: 10px;
    overflow: hidden;
}

.table-custom thead {
    background: linear-gradient(45deg, #1d2671, #c33764);
    color: #fff;
}

.table-custom tbody tr:hover {
    background-color: #f2f2f2;
    transition: 0.3s;
}

/* Footer */
#footer {
    background: #111;
    color: #aaa;
}

/* Responsive spacing */
.section-space {
    margin-top: 120px;
}

</style>

</head>

<body>

<!-- Header -->
<header id="header" class="fixed-top d-flex align-items-center">
    <div class="container d-flex justify-content-between align-items-center">
        <h4 style="color:white;">DATA INTEGRITY BLOCKCHAIN</h4>
        <nav>
            <a href="TrackData.jsp" class="btn btn-danger btn-sm">Trace</a>
            <a href="BlocksData.jsp" class="btn btn-danger btn-sm">Blocks</a>
            <a href="INDEX.jsp" class="btn btn-danger btn-sm">Logout</a>
        </nav>
    </div>
</header>

<!-- Main -->
<div class="container section-space">
    <div class="main-card">

        <h2 class="page-title"> BLOCKCHAIN TRACED DATA</h2>

        <div class="table-responsive">
            <table class="table table-bordered table-hover text-center table-custom">
                <thead>
                    <tr>
                        <th>Data In Peer</th>
                        <th>Stored Date</th>
                    </tr>
                </thead>

                <tbody>

<%
    String content=request.getParameter("prehash");
    String content1=request.getParameter("currhash");																	
    List<Document> blocks=DBConnection.getAllHash(content,content1);

    for(Document r : blocks)
    {
%>

                    <tr>
                        <td><%= r.getString("data") %></td>
                        <td><%= r.getString("da") %></td>
                    </tr>

<%
    }
%>

                </tbody>
            </table>
        </div>

    </div>
</div>

<!-- Footer -->
<footer id="footer" class="text-center p-3 mt-5">
    © 2026 Blockchain Data Integrity System
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>