package com.utils;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.List;

public class MerkleTree {
	 private List<String> transactions;
	    private String merkleRoot;

	    public MerkleTree(List<String> transactions) {
	        this.transactions = transactions;
	        this.merkleRoot = buildTree();
	    }

	    private String buildTree() {
	        List<String> currentLayer = new ArrayList<>(transactions);

	        while (currentLayer.size() > 1) {
	            List<String> nextLayer = new ArrayList<>();

	            for (int i = 0; i < currentLayer.size(); i += 2) {
	                String left = currentLayer.get(i);
	                String right = (i + 1 < currentLayer.size()) ? currentLayer.get(i + 1) : "";
	                String combined = left + right;
	                String hash = calculateHash(combined);
	                nextLayer.add(hash);
	            }

	            currentLayer = nextLayer;
	        }

	        return (currentLayer.size() == 1) ? currentLayer.get(0) : "";
	    }

	    private String calculateHash(String input) {
	        try {
	            MessageDigest md = MessageDigest.getInstance("SHA-256");
	            byte[] hashBytes = md.digest(input.getBytes());

	            StringBuilder hexString = new StringBuilder();
	            for (byte hashByte : hashBytes) {
	                String hex = Integer.toHexString(0xff & hashByte);
	                if (hex.length() == 1)
	                    hexString.append('0');
	                hexString.append(hex);
	            }

	            return hexString.toString();
	        } catch (NoSuchAlgorithmException e) {
	            e.printStackTrace();
	        }

	        return "";
	    }

	    public String getMerkleRoot() {
	        return merkleRoot;
	    }

	    public static void main(String[] args) {
	        List<String> transactions = new ArrayList<>();
	        transactions.add("blocks 1");
	        transactions.add("blocks 2");
	        transactions.add("blocks 3");
	     

	        MerkleTree merkleTree = new MerkleTree(transactions);
	        System.out.println("Merkle Root: " + merkleTree.getMerkleRoot());
	    }
	}
	

