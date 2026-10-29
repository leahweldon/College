/*
 * Write a Java program to repeatedly determine (& tell the user) whether
 * numbers entered by the user are "Factorian" numbers. Your program should
 * terminate only when “quit” is entered by the user. As part of your solution you
 * must write and use the following routines/methods:
 * 
 * 1)computeFactorial() which takes a single integer and returns the associated
 * factorial value.
 * 
 * 2)isFactorian() which takes a single integer and returns whether or not it is a
 * Factorian number. For example, 145 is a Factorian because 145 = 1!+ 4!+5!=1+24+120
 */

import java.util.Scanner;


public class Factorian {

	public static void main(String[] args) {
	    Scanner input = new Scanner( System.in );
	    String inputString="";
		do {
			System.out.print("Enter number (or 'quit')>");
			input = new Scanner( System.in );
			if (input.hasNextInt())
			{
				int number = input.nextInt();
				System.out.println("The number " + number + " is " +
				        (isFactorian( number ) ? "" : "not ") + "a Factorian.");
				
			}
			else if (input.hasNext())
				inputString = input.next();
		} while (!inputString.equalsIgnoreCase("QUIT"));
	}

	public static int computeFactorial(int number)
	{
		int result = 1;
		for (int index=2; (index<=number); index++)
			result *= index;
		return result;
	}
	
	public static boolean isFactorian(int number)
	{
		int currentNumber = number;
		int sumOfFactorials = 0;
		do {
			sumOfFactorials += computeFactorial(currentNumber % 10);
			currentNumber /= 10;
		} while (currentNumber != 0);
		return (number == sumOfFactorials);
	}

}

