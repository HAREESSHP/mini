package com.utils;

import java.util.Random;

public class RandomNumbers {
	public static long generateID() { 
	    Random rnd = new Random();
	    char [] digits = new char[11];
	    digits[0] = (char) (rnd.nextInt(9) + '1');
	    for(int i=1; i<digits.length; i++) {
	        digits[i] = (char) (rnd.nextInt(10) + '0');
	    }
	    return Long.parseLong(new String(digits));
	}
	
	
	
	public static String givenUsingPlainJava_whenGeneratingRandomStringBounded_thenCorrect() {
		 
	    int leftLimit = 97; // letter 'a'
	    int rightLimit = 122; // letter 'z'
	    int targetStringLength = 10;
	    Random random = new Random();
	    StringBuilder buffer = new StringBuilder(targetStringLength);
	    for (int i = 0; i < targetStringLength; i++) {
	        int randomLimitedInt = leftLimit + (int) 
	          (random.nextFloat() * (rightLimit - leftLimit + 1));
	        buffer.append((char) randomLimitedInt);
	    }
	    String generatedString = buffer.toString();

	    return generatedString;
	}
	
	
	public  String randomValue1() {
		
		long i= RandomNumbers.generateID();
		
		String s1= String.valueOf(i);
		
		String s= RandomNumbers.givenUsingPlainJava_whenGeneratingRandomStringBounded_thenCorrect();
		
		System.out.println(i+s);
		
		System.out.println(s.substring(1, 3));
		System.out.println(s1.substring(1,3));
		
		return s.substring(1,3)+s1.substring(1, 3);
		
		
	}
	
	
}

