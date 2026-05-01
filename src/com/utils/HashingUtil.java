package com.utils;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class HashingUtil {

    // Method to generate a hash of sensitive data (e.g., email or password)
    public static String generateHash(String sensitiveData) throws NoSuchAlgorithmException {
        if (sensitiveData == null || sensitiveData.isEmpty()) {
            throw new IllegalArgumentException("Input data must not be null or empty");
        }

        // Using UTF-8 encoding to handle special characters properly
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        
        // Convert the string into bytes using UTF-8 encoding
        byte[] hashBytes = md.digest(sensitiveData.getBytes(java.nio.charset.StandardCharsets.UTF_8));

        // Convert the byte array into a hex string
        StringBuilder sb = new StringBuilder();
        for (byte b : hashBytes) {
            sb.append(String.format("%02x", b)); // Convert bytes to hex
        }

        return sb.toString(); // Return hashed string
    }

    // Method to verify if the provided sensitive data matches the stored hash
    public static boolean verifyHash(String sensitiveData, String storedHash) throws NoSuchAlgorithmException {
        String generatedHash = generateHash(sensitiveData);
        return generatedHash.equals(storedHash);
    }
}
