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

/* Background */
body {
    background: linear-gradient(135deg, #141e30, #243b55);
    font-family: 'Segoe UI', sans-serif;
    color: #fff;
}

/* Navbar */
.navbar {
    background: rgba(0,0,0,0.7);
    backdrop-filter: blur(10px);
}

.navbar a {
    color: #fff !important;
}

/* Card */
.main-card {
    margin-top: 120px;
    background: #ffffff;
    border-radius: 15px;
    padding: 35px;
    box-shadow: 0px 10px 30px rgba(0,0,0,0.3);
    color: #333;
}

/* Title */
.title {
    text-align: center;
    font-weight: bold;
    color: #243b55;
    margin-bottom: 25px;
}

/* Inputs */
.form-control {
    border-radius: 25px;
    padding: 12px;
    margin-bottom: 15px;
}

/* Button */
.btn-track {
    background: linear-gradient(45deg, #00c6ff, #0072ff);
    border: none;
    border-radius: 25px;
    padding: 10px 25px;
    color: #fff;
    font-weight: 500;
}

.btn-track:hover {
    background: linear-gradient(45deg, #0072ff, #00c6ff);
}

/* Icon */
.icon {
    font-size: 50px;
    text-align: center;
    color: #0072ff;
    margin-bottom: 10px;
}

</style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar fixed-top navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand fw-bold text-white" href="#">DATA INTEGRITY</a>

        <div>
            <a href="TrackData.jsp" class="btn btn-light btn-sm">Trace</a>
            <a href="BlocksData.jsp" class="btn btn-light btn-sm">Blocks</a>
            <a href="INDEX.jsp" class="btn btn-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<!-- MAIN CONTENT -->
<div class="container">
    <div class="main-card">

        <div class="icon">
            <i class="bi bi-shield-lock"></i>
        </div>

        <h3 class="title">
            BLOCKCHAIN <span style="color:#0072ff;">HASH CODE TRACE</span>
        </h3>

        <!-- FORM (UNCHANGED LOGIC) -->
        <form action="TrackDataResult.jsp" class="form-horizontal">

            <div class="row justify-content-center">
                <div class="col-md-6">

                    <input class="form-control"
                           placeholder="Enter Pre-Hash CODE"
                           name="prehash"
                           type="text">

                    <input class="form-control"
                           placeholder="Enter Curr-Hash CODE"
                           name="currhash"
                           type="text">

                    <div class="text-center mt-3">
                        <input type="submit"
                               class="btn btn-track"
                               value="Track Data">
                    </div>

                </div>
            </div>

        </form>

    </div>
</div>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>