<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<h2>Verify Integrity of Sensitive Data (Email)</h2>
    <form action="VerifyIntegrity" method="post">
        <label for="sensitiveData">Enter Sensitive Data (Email):</label>
        <input type="email" id="sensitiveData" name="sensitiveData" required>
        <button type="submit">Verify</button>
    </form>
</body>
</html>