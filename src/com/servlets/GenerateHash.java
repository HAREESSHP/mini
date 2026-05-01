package com.servlets;

import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class GenerateHash
 */
@WebServlet("/GenerateHash")
public class GenerateHash extends HttpServlet {
	
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public GenerateHash() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String sensitiveData = "ir2@gmail.com";

        try {
            // Generate a hash of the sensitive data
            String hash = generateHash(sensitiveData);

            // Set hash as a request attribute to be used in JSP or send it directly to the client
            request.setAttribute("dataHash", hash);

            // Forward to a JSP to display or use the hash in the client-side code
            RequestDispatcher dispatcher = request.getRequestDispatcher("integrityCheck.jsp");
            dispatcher.forward(request, response);

        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Hashing error");
        }
    }
private String generateHash(String sensitiveData) throws NoSuchAlgorithmException {
	 MessageDigest md = MessageDigest.getInstance("SHA-256");
     byte[] hashBytes = md.digest(sensitiveData.getBytes());
     StringBuilder sb = new StringBuilder();
     for (byte b : hashBytes) {
         sb.append(String.format("%02x", b)); // Convert bytes to hex
     }
     return sb.toString(); // Return hashed string
 }



	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

}
