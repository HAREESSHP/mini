package com.utils;

import java.io.IOException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class VerifyIntegrityServlet
 */
@WebServlet("/VerifyIntegrityServlet")
public class VerifyIntegrityServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public VerifyIntegrityServlet() {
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
		 String submittedData = request.getParameter("sensitiveData");

	        // Retrieve the stored hash (from a session, database, or the request itself)
	        String storedHash = (String) request.getAttribute("dataHash");

	        if (submittedData != null && storedHash != null) {
	            try {
	                // Generate the hash of the submitted sensitive data
	                String generatedHash = generateHash(submittedData);

	                // Compare the generated hash with the stored hash
	                if (generatedHash.equals(storedHash)) {
	                    // If they match, data integrity is verified
	                    response.getWriter().println("Data integrity verified: The hashes match.");
	                } else {
	                    // If they do not match, integrity check failed
	                    response.getWriter().println("Data integrity failed: The hashes do not match.");
	                }
	            } catch (NoSuchAlgorithmException e) {
	                e.printStackTrace();
	                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Hashing error");
	            }
	        } else {
	            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Sensitive data or stored hash is missing.");
	        }
	    }

	    // Method to generate the hash using SHA-256
	    private String generateHash(String sensitiveData) throws NoSuchAlgorithmException {
	        MessageDigest md = MessageDigest.getInstance("SHA-256");
	        byte[] hashBytes = md.digest(sensitiveData.getBytes(java.nio.charset.StandardCharsets.UTF_8));
	        StringBuilder sb = new StringBuilder();
	        for (byte b : hashBytes) {
	            sb.append(String.format("%02x", b)); // Convert bytes to hex
	        }
	        return sb.toString(); // Return hashed string
	    }
	
	}


