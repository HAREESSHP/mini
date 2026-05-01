package com.servlets;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class QuadMerkleTree {
	 public static String generateRootHash(String data) throws NoSuchAlgorithmException {
	        MessageDigest digest = MessageDigest.getInstance("SHA-256");
	        byte[] hash = digest.digest(data.getBytes(StandardCharsets.UTF_8));
	        return bytesToHex(hash);
	    }

	    private static String bytesToHex(byte[] bytes) {
	        StringBuilder hexStr = new StringBuilder();
	        for (byte b : bytes) {
	            hexStr.append(String.format("%02x", b));
	        }
	        return hexStr.toString();
	    }
	}


