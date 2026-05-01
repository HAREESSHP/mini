package com.dao;

import java.security.Key;
import javax.crypto.Cipher;
import java.util.Base64;

public class Encryption {

    public static String encrypt(String data) throws Exception {
        Key key = SKey.generateKey();
        Cipher cipher = Cipher.getInstance("AES");
        cipher.init(Cipher.ENCRYPT_MODE, key);

        byte[] encVal = cipher.doFinal(data.getBytes());

        // ✅ Correct Base64 encoding
        String encryptedValue = Base64.getEncoder().encodeToString(encVal);

        return encryptedValue;
    }

    public static String decrypt(String encryptedData) throws Exception {
        Key key = SKey.generateKey();
        Cipher cipher = Cipher.getInstance("AES");
        cipher.init(Cipher.DECRYPT_MODE, key);

        // ✅ Correct Base64 decoding
        byte[] decodedValue = Base64.getDecoder().decode(encryptedData);

        byte[] decValue = cipher.doFinal(decodedValue);
        String decryptedValue = new String(decValue);

        return decryptedValue;
    }
}