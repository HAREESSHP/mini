package com.servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.sql.DriverManager;



/**
 * Servlet implementation class FogeryAttack
 */
@WebServlet("/FogeryAttack")
public class FogeryAttack extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FogeryAttack() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		String csrfToken = request.getParameter("csrfToken");
		  HttpSession session = request.getSession();
		  String sessionToken = (String) session.getAttribute("csrfToken");

		  if (csrfToken == null || !csrfToken.equals(sessionToken)) {
		    // Invalid or missing CSRF token, reject the request
		    response.sendError(HttpServletResponse.SC_FORBIDDEN, "CSRF Attack Detected");
		    return;
		  }

		/*  try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/DataintegrityBlockchain-2023", "root", "root"))){
				    // Perform database operations
				  } catch (SQLException e) {
					  
					  
				  }*/
		
			  
}
	
}
			    // Handle exceptions

