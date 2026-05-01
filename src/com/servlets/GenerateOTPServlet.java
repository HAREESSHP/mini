package com.servlets;

import java.io.IOException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class GenerateOTPServlet
 */
@WebServlet("/GenerateOTPServlet")
public class GenerateOTPServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public GenerateOTPServlet() {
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
		  String contact = request.getParameter("contact");
	        int otp = new Random().nextInt(900000) + 100000; // 6-digit OTP

	        // Store OTP in session
	        HttpSession session = request.getSession();
	        session.setAttribute("otp", otp);
	        session.setAttribute("contact", contact);

	        // Simulate sending OTP (in real case, use email/SMS API)
	        System.out.println("OTP for " + contact + " is: " + otp);

	        // Redirect to OTP verification page
	        response.sendRedirect("otpVerify.jsp");
	
	}

}
