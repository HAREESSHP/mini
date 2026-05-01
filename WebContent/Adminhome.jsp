<!DOCTYPE html>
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
    background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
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
    font-weight: 500;
}

/* Dashboard Cards */
.dashboard {
    margin-top: 120px;
}

.card-box {
    background: #ffffff;
    color: #333;
    border-radius: 15px;
    padding: 30px;
    text-align: center;
    box-shadow: 0px 8px 25px rgba(0,0,0,0.2);
    transition: 0.3s;
}

.card-box:hover {
    transform: translateY(-8px);
    box-shadow: 0px 12px 35px rgba(0,0,0,0.3);
}

/* Icons */
.card-box i {
    font-size: 40px;
    margin-bottom: 15px;
    color: #2c5364;
}

/* Buttons */
.btn-custom {
    background: linear-gradient(45deg, #36d1dc, #5b86e5);
    border: none;
    color: #fff;
    border-radius: 25px;
    padding: 8px 20px;
}

.btn-custom:hover {
    background: linear-gradient(45deg, #5b86e5, #36d1dc);
}

</style>

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar fixed-top navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand fw-bold text-white" href="#">DATA INTEGRITY</a>

        <div>
            <a href="INDEX.jsp" class="btn btn-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<!-- DASHBOARD -->
<div class="container dashboard">

    <div class="row text-center mb-4">
        <h2 class="fw-bold">ADMIN DASHBOARD</h2>
        <p>Blockchain Monitoring & User Management</p>
    </div>

    <div class="row g-4">

        <!-- Blockchain Trace -->
        <div class="col-md-3">
            <div class="card-box">
                <i class="bi bi-diagram-3"></i>
                <h5>Hashcode Trace</h5>
                <p>Track blockchain integrity using hash verification</p>
                <a href="TrackData.jsp" class="btn btn-custom">Open</a>
            </div>
        </div>

        <!-- Blockchain Data -->
        <div class="col-md-3">
            <div class="card-box">
                <i class="bi bi-hdd-network"></i>
                <h5>Blockchain Data</h5>
                <p>View all blocks stored in cloud system</p>
                <a href="BlocksData.jsp" class="btn btn-custom">Open</a>
            </div>
        </div>

        <!-- Client Details -->
        <div class="col-md-3">
            <div class="card-box">
                <i class="bi bi-people"></i>
                <h5>Client Details</h5>
                <p>Manage registered data owners</p>
                <a href="DataOwnerInfo.jsp" class="btn btn-custom">Open</a>
            </div>
        </div>

        <!-- Data User -->
        <div class="col-md-3">
            <div class="card-box">
                <i class="bi bi-person-check"></i>
                <h5>Data Users</h5>
                <p>View and control user access</p>
                <a href="DataUserInfo.jsp" class="btn btn-custom">Open</a>
            </div>
        </div>

    </div>

</div>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>