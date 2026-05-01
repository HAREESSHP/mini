package com.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.Connection;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.DBConnection;

/**
 * Servlet implementation class Admin
 */
@MultipartConfig
@WebServlet("/Admin")
public class Admin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Admin() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		PrintWriter pw=response.getWriter();
		String uid=request.getParameter("email");
		String pwd=request.getParameter("password");
      
		try{
			if(uid.equals("cloud")==pwd.equals("cloud"))
        {
        	response.sendRedirect("Adminhome.jsp");
        }else{
        	pw.println("<script type=\"text/javascript\">");
        	pw.println("alert('failed to login');");
        	pw.println("window.location='index.html'</script>");
		}
	}catch (Exception e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	}
}


		/* try {
	            // Simulate fetching stored hashed password from the database
	            String storedHash = getStoredPasswordHash("cloud"); // This should be retrieved from DB

	            // Hash the entered password
	            String enteredHash = hashPassword(pwd);

	            if (uid.equals("cloud") && storedHash.equals(enteredHash)) {
	                response.sendRedirect("Adminhome.jsp");
	            } else {
	                pw.println("<script type=\"text/javascript\">");
	                pw.println("alert('Failed to login');");
	                pw.println("window.location='index.html';</script>");
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }

	    // Method to hash a password
	    private String hashPassword(String password) throws NoSuchAlgorithmException {
	        MessageDigest md = MessageDigest.getInstance("SHA-256");
	        byte[] hashBytes = md.digest(password.getBytes());
	        StringBuilder hexString = new StringBuilder();
	        for (byte b : hashBytes) {
	            hexString.append(String.format("%02x", b));
	        }
	        return hexString.toString();
	    }

	    // Simulate getting the stored password hash from the database
	    private String getStoredPasswordHash(String username) {
	        if (username.equals("cloud")) {
	            // Simulate the hashed password in the database (hashed "cloud")
	            return "e3afed0047b08059d0fada10f400c1e5e3e4edc720fed82b4b3cc9dcb67f0c0e"; // SHA-256 hash of "cloud"
	        }
	        return "";
	    }
	}*/