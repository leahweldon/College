import java.util.Scanner;

public class ETest1 {
	
	public static final int DIVISION_VALUE = 10;
	
	public static boolean isNude( int number ) 
	{
		int digit = 0;
		int copy = number;
		
		while  (copy != 0)
		{
			if (digit == 0)
				return false;
			
			digit = copy % DIVISION_VALUE;
			digit = digit / DIVISION_VALUE;
			if (number % digit != 0)
				return false;
		}
		return true;			
	}
	
	public static int getNumberOfDigits( int number )
	{
		int count = 0;
		while (number != 0)
		{
			number = number / DIVISION_VALUE ;
			count = count +1;
		}
			return count;
	}
	
	public static int getDigit( int number, int digitNumber ) 
	{
		int totalNumberOfDigits = getNumberOfDigits(number);
		int digit = 0;
		if ( totalNumberOfDigits < digitNumber)
			return -1;
		else 
		{
			int remainder = totalNumberOfDigits - digitNumber + 1;
		    digit = 0;
			for ( int count = 1; count <=remainder;count++)
			{
				digit = number % DIVISION_VALUE;
				number = number / DIVISION_VALUE;
			}
		}
		return digit;
	}
	
	public static boolean isZygodrome( int number )
	{
		int lastDigitOfNumber = number % DIVISION_VALUE;
		int repeating = 1;
		int count = 2;
		while (getDigit(number, count) != -1)
		{
			int currentDigitOfNumber = getDigit(number, count);
			if (lastDigitOfNumber == currentDigitOfNumber)
				repeating ++;
			else
			{
				if ( repeating < 2)
					return false;
			    repeating = 1;
			    lastDigitOfNumber = getDigit(number, count);
			}
			count++;
		}
		if (repeating!=1)
			return true;
		else
			return false;
	}
	

	public static void main(String[] args) {
		Scanner input = new Scanner( System.in );
		boolean endLoop = false;
		
		while (!endLoop)
		{
			System.out.print("Enter the maximum positive whole number to be considered (or -1 to quit)> ");
			if (input.hasNextInt())
			{
				int userSubmittedNumber = input.nextInt();
				if ( userSubmittedNumber == -1)
				{
					endLoop = true;
				}
				else if ( userSubmittedNumber < 1)
				{
				System.out.println("Error: " + userSubmittedNumber + " is not a positive number.");
				}
				else
				{
					if (userSubmittedNumber < 11)
					{
						System.out.println("There are no numbers which are both zygodromes and nude up to " + userSubmittedNumber );
					}
					else
					{
						System.out.println("The numbers which are both zygodromes and nude up to " + userSubmittedNumber + " are ");
					}
					boolean moreThanOneZygodrome = false;
					
					for ( int currentNumber = 1 ; currentNumber <= userSubmittedNumber ; currentNumber++)
					{
					if (isZygodrome(currentNumber) && isNude(currentNumber))
					{
						if (moreThanOneZygodrome)
							System.out.print(", ");
						moreThanOneZygodrome = true;
						System.out.print(currentNumber);
					}
					}
					System.out.println();
				}
			}
			else 
			{
				String incorrectInputByUser = input.next();
				System.out.println("Error: " + incorrectInputByUser + " is not a positive number. ");
			}
		}
		input.close();
	}

}
