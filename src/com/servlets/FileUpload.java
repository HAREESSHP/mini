package com.servlets;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.security.Key;
import java.util.Base64;
import java.util.Date;

import javax.crypto.KeyGenerator;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.dao.DBConnection;
import com.dao.ImageEncrypt;
import com.dao.NoobChain;
import com.dao.RandomeString;



/**
 * Servlet implementation class FileUpload
 */
@MultipartConfig(maxFileSize = 16177215)
@WebServlet("/FileUpload")
public class FileUpload extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int BUFFER_SIZE = 4096; 
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FileUpload() {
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
        InputStream inputStream = null;
        String filename;
        PrintWriter out=response.getWriter();
        String id=RandomeString.getID();
        Part filePart = request.getPart("file");
        String ctype=filePart != null ? filePart.getContentType() : null;
        String email=(String)request.getSession().getAttribute("email");
       		 
        filename=request.getParameter("filename");
       String content=request.getParameter("content");
       
       if(filename==null || filename.isEmpty() || content==null || content.isEmpty()) {
    	   
    	System.out.println("fraud attack detected");
    	   
    	out.println("Fraud Attack Detected");
    	
       }else {
       
        if (filePart != null) 
        {
       	     System.out.println(filePart.getName());
       	     System.out.println(filePart.getSize());
       	     System.out.println(filePart.getContentType());
       	 
       	     try {
       	     System.out.println(email);
       	     
       	     inputStream = filePart.getInputStream();
       	     ByteArrayOutputStream bs = new ByteArrayOutputStream();

       	     byte[] buffer = new byte[BUFFER_SIZE];
       	     int bytesRead;
       	     while ((bytesRead = inputStream.read(buffer)) != -1) 
       	     {
       	    	 	bs.write(buffer, 0, bytesRead);
       	     }

       	     KeyGenerator keyGenerator;
				
						keyGenerator = KeyGenerator.getInstance("AES");
					
				
       	        keyGenerator.init(128);
       	        Key key = keyGenerator.generateKey();
       	        System.out.println(key);
       	        byte[] keybit=key.getEncoded();
       	        
       	        

       	        byte[] encrypted = ImageEncrypt.encryptPdfFile(key, bs.toByteArray() );
       	        System.out.println(Base64.getEncoder().encodeToString(encrypted));
       	        
       	        String k=Base64.getEncoder().encodeToString(key.getEncoded());
       	  // Generate Quad Merkle Hash Root (simulate for now)
                String rootHash = QuadMerkleTree.generateRootHash(content); // Generate the file integrity root hash.
                System.out.println("Generated Quad Merkle Root Hash: " + rootHash);
       	     
       	    	 String hash=NoobChain.getBlock(content);
				boolean saved = DBConnection.saveUpload(id, hash, email, filename, ctype, encrypted, k, keybit);

				if (saved)
       	    	 	{
       	    	 		DBConnection.addActivity((String)request.getSession().getAttribute("email"), "Uploaded file "+filename+" successfully", new Date().toLocaleString());
       	    	 	//DBConnection.addActivity(cspid, email);
       	    	 		out.println("<script type=\"text/javascript\">");
       					out.println("alert('Uploaded Successfully');");
       					out.println("window.location='UploadFile.jsp'</script>");
       	    	 	}else{
       	    	 		out.println("<script type=\"text/javascript\">");
       					out.println("alert('File Uploading Failed');");
       					out.println("window.location='UploadFile.jsp'</script>");
       	    	 	}
       	     	} catch (Exception e) {
						throw new ServletException("Could not save uploaded file to MongoDB Atlas.", e);
					} finally {
						if (inputStream != null) {
							try {
								inputStream.close();
							} catch (IOException e) {
								throw new ServletException("Could not close uploaded file stream.", e);
							}
						}
       }    
   }
       
	}
	}
}
