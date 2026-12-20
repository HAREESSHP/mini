package com.servlets;

import java.io.IOException;
import java.io.OutputStream;
import java.util.Date;

import javax.crypto.SecretKey;
import javax.crypto.spec.SecretKeySpec;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.bson.Document;

import com.dao.DBConnection;
import com.dao.ImageEncrypt;

/**
 * Servlet implementation class ViewData
 */
@WebServlet("/ViewData")
public class ViewData extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ViewData() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String iid=request.getParameter("fid");
		String	file_key=request.getParameter("key");
		try {
			Document upload = DBConnection.getUpload(iid, file_key);
			if (upload == null) {
				response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found.");
				return;
			}
			byte[] image = upload.get("data", byte[].class);
			byte[] key = upload.get("en_key", byte[].class);
			if (image == null || key == null) {
				throw new ServletException("Stored file data or encryption key is missing.");
			}
			String filename = upload.getString("filename");
			response.setContentType(upload.getString("contenttype"));
			DBConnection.addActivity((String)request.getSession().getAttribute("email"), "Downloaded file "+filename+" successfully", new Date().toLocaleString());
			SecretKey key2 = new SecretKeySpec(key, 0, key.length, "AES");
			byte[] imgData = ImageEncrypt.encryptPdfFile(key2, ImageEncrypt.decryptPdfFile(key2, image));
			OutputStream o = response.getOutputStream();
			o.write(imgData);
			o.flush();
			o.close();
		} catch (Exception e) {
			throw new ServletException("Could not retrieve the file from MongoDB Atlas.", e);
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

}
