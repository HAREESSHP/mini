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
    background: linear-gradient(135deg, #1d2671, #c33764);
    font-family: 'Poppins', sans-serif;
    color: #fff;
}

/* Navbar */
.navbar {
    background: rgba(0,0,0,0.8);
    padding: 15px;
}

.navbar a {
    color: #fff !important;
    margin-right: 15px;
}

/* Upload Card */
.upload-card {
    margin-top: 120px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(12px);
    border-radius: 20px;
    padding: 40px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.4);
}

/* Inputs */
.form-control {
    border-radius: 10px;
}

/* Button */
.upload-btn {
    background: #ff7b00;
    border: none;
    padding: 12px;
    border-radius: 25px;
    color: white;
    width: 100%;
    transition: 0.3s;
}

.upload-btn:hover {
    background: #ff3c00;
    transform: scale(1.05);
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

<!-- Upload Form -->
<div class="container d-flex justify-content-center">
    <div class="col-md-8 upload-card">

        <h2 class="text-center mb-4"> Upload File</h2>

        <!-- SAME LOGIC -->
        <form method="post" action="FileUpload" enctype="multipart/form-data">

            <div class="mb-3">
                <input type="text" name="filename" id="filename" 
                       class="form-control" placeholder="File Name" required>
            </div>

            <div class="mb-3">
                <textarea name="content" id="content" 
                          class="form-control" rows="3"
                          placeholder="Enter File Description" required></textarea>
            </div>

            <div class="mb-3">
                <input type="file" name="file" id="file" 
                       class="form-control" required>
            </div>

            <button type="submit" class="upload-btn">
                Upload & Continue
            </button>

        </form>

    </div>
</div>

<!-- Footer -->
<footer>
    <p>© Data Integrity Blockchain | Secure Upload System</p>
</footer>

<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
</body>
</html>