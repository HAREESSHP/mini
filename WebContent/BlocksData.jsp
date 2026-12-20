<!DOCTYPE html>
<%@page import="com.dao.DBConnection"%>
<%@page import="java.util.List"%>
<%@page import="org.bson.Document"%>

<html lang="en">

<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Blockchain Data Info</title>

<link href="assets/vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css" rel="stylesheet">

<style>

/* Background */
body {
    background: linear-gradient(120deg, #0f2027, #203a43, #2c5364);
    font-family: 'Segoe UI', sans-serif;
    color: #fff;
}

/* Header */
#header {
    background: rgba(0,0,0,0.8);
    padding: 10px 0;
}

/* Card Container */
.card-box {
    background: #fff;
    color: #333;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 10px 35px rgba(0,0,0,0.4);
}

/* Title */
.title {
    text-align: center;
    font-weight: bold;
    color: #2c5364;
    margin-bottom: 25px;
}

/* Table Styling */
.table-modern {
    border-radius: 10px;
    overflow: hidden;
}

.table-modern thead {
    background: linear-gradient(45deg, #2c5364, #0f2027);
    color: #fff;
}

.table-modern tbody tr:hover {
    background: #f5f5f5;
    transition: 0.3s;
}

/* Status Badge */
.badge-status {
    padding: 6px 12px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: 600;
}

/* Footer */
#footer {
    background: #111;
    color: #aaa;
}

/* spacing */
.main-section {
    margin-top: 120px;
}

</style>

</head>

<body>

<!-- Header -->
<header id="header" class="fixed-top">
    <div class="container d-flex justify-content-between align-items-center">
        <h4 style="color:white;">DATA INTEGRITY</h4>

        <nav>
            <a href="TrackData.jsp" class="btn btn-danger btn-sm">Trace</a>
            <a href="BlocksData.jsp" class="btn btn-danger btn-sm">Blocks</a>
            <a href="INDEX.jsp" class="btn btn-danger btn-sm">Logout</a>
        </nav>
    </div>
</header>

<!-- Main Section -->
<div class="container main-section">
    <div class="card-box">

        <h2 class="title"> BLOCKCHAIN DATA INFORMATION</h2>

        <div class="table-responsive">
            <table class="table table-bordered text-center table-modern">

                <thead>
                    <tr>
                        <th>BLOCK CHAIN DATA</th>
                        <th>STATUS</th>
                    </tr>
                </thead>

                <tbody>

<%
    List<Document> blocks=DBConnection.getBlocksInfo();
    for(Document r : blocks)
    {
%>

                    <tr>
                        <td><%= r.getString("data") %></td>

                        <td>
                            <span class="badge bg-success badge-status">
                                <%= r.getString("da") %>
                            </span>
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

<!-- Footer -->
<footer id="footer" class="text-center p-3 mt-5">
    © 2026 Blockchain Data Integrity System
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>

</body>

</html>