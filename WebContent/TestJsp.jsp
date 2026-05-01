<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="com.utils.RandomNumbers"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>



		
							 <%
							if(request.getAttribute("error")!=null){%>
							
							<h3>Forgery Attack Occured</h3>
							<%
							
							
							long i= RandomNumbers.generateID();
							
							String s1= String.valueOf(i);
							
							String s= RandomNumbers.givenUsingPlainJava_whenGeneratingRandomStringBounded_thenCorrect();
							
							System.out.println(i+s);
							
							System.out.println(s.substring(1, 3));
							System.out.println(s1.substring(1,3));
							
					    String num= s.substring(1,3)+s1.substring(1,3);
							
							
							
							
							%>
							<p><%=num%></p> 
							<%}
							
							%> 
</body>
</html>