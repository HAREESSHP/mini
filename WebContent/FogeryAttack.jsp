<%@ page import RandomStringUtils %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>


<form action="FogeryAttack" method="post">
  <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
  <!-- Other form fields -->
  <input type="submit" value="Submit">
</form>

<%
  java.security.SecureRandom random = new java.security.SecureRandom();
  byte[] bytes = new byte[20];
  random.nextBytes(bytes);
 /*  String csrfToken = org.apache.commons.codec.binary.Base64.encodeBase64URLSafeString(bytes); */
 /* String csrfToken=org.apache.commons.codec.binary.Base64.encodeBase64URLSafeString(bytes);  */
 /*  session.setAttribute("csrfToken", csrfToken); */
%>

</body>
</html>


