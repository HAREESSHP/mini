package com.servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class VerifyOTPServlet
 */
@WebServlet("/VerifyOTPServlet")
public class VerifyOTPServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public VerifyOTPServlet() {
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
		 HttpSession session = request.getSession();
	        Object otpObj = session.getAttribute("otp");
	        String userOtpStr = request.getParameter("userOtp");

	        if (otpObj != null && userOtpStr != null) {
	            int generatedOtp = (int) otpObj;

	            try {
	                int userOtp = Integer.parseInt(userOtpStr);

	                if (userOtp == generatedOtp) {
	                    // OTP matched - redirect to login page
	                    response.sendRedirect("DataUserLogin.jsp");
	                    return;
	                }
	            } catch (NumberFormatException e) {
	                // Handle non-integer input safely
	            }
	        }

	        // If OTP doesn't match or anything goes wrong, show error
	        response.setContentType("text/html");
	        response.getWriter().println("<h2>Invalid OTP. Please try again.</h2>");
	        response.getWriter().println("<a href='otpVerify.jsp'>Go back</a>");
	    }
	}