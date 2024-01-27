/*  SELF ASSESSMENT of whether my code is easy to understand.
   1. Did I use easy-to-understand meaningful variable and constant names?
       Mark out of 10:10   
       Comment:Yes, I used meaningful and easy-to-understand variable and constant names such as 
       "totalNumberOfStudents" for the number of all the students in the class and "PASS_SCORE"
       for the score that needed to be obtained by the student to pass the class.  
   2. Did I format the variable and constant names properly (in lowerCamelCase and UPPERCASE)?
       Mark out of 5:5   
       Comment: Yes, I formated all variables and constants using the correct format such as the
       constant "FIRST_CLASS_HONOURS_SCORE" and the variable "passPercentage".
   3. Did I indent the code appropriately?
       Mark out of 10:10  
       Comment: Yes, I did indent my code correctly.
   4. Did I implement a for loop to read the input as required?
       Mark out of 10:10   
       Comment: Yes, I did implement a for loop within my code to read the input as required.
      Total Mark out of  35 (Add all the previous marks):35  
*/
import java.util.Scanner;

public class FirstsAndPasses {
	
	public static final double MINIMUM_NO_OF_STUDENTS_IN_CLASS = 0;
	public static final double MINIMUM_PERCENTAGE = 0;
	public static final double MAXIMUM_PERCENTAGE = 100;
	public static final double PASS_SCORE = 40;
	public static final double FIRST_CLASS_HONOURS_SCORE = 70;
	public static final double FULL_MARKS = 1;
	public static final double FRACTION_TO_DECIMAL_VALUE = 100;

	public static void main(String[] args) {
		System.out.print("Enter the number of students in the class>");
		Scanner inputScanner = new Scanner( System.in );
		int totalNumberOfStudents = inputScanner.nextInt();
		
		int number = 1;
		double studentPercentage = 0;
		double numberOfFails = 0;
		double numberOfFirstClassHonours = 0;
		

		
		if (totalNumberOfStudents > MINIMUM_NO_OF_STUDENTS_IN_CLASS)
		{
			for ( number = 1; (totalNumberOfStudents >= number); number++)
			{
				System.out.printf("Enter the percentage obtained by student " + number + ">");
				studentPercentage = inputScanner.nextDouble();
				
			  if ((studentPercentage < MINIMUM_PERCENTAGE) || (studentPercentage > MAXIMUM_PERCENTAGE))
			  {
				System.out.println("Invalid percentage.  Please enter the mark again for this student.");
				number = number-1;
			  }
			  else if (Math.round(studentPercentage) < PASS_SCORE)
			  {
				numberOfFails += 1;
			  }
			  else if (Math.round(studentPercentage) >= FIRST_CLASS_HONOURS_SCORE)
			  {
				numberOfFirstClassHonours += 1;
			  }
		    }
		inputScanner.close();
		double fractionThatFailed = ( numberOfFails / totalNumberOfStudents );
		double passPercentage = ((FULL_MARKS - fractionThatFailed) * FRACTION_TO_DECIMAL_VALUE);
		System.out.printf("In this class of %d students, %.0f got a first class honour and %.1f%% passed the class",
				totalNumberOfStudents, numberOfFirstClassHonours, passPercentage);
		}
		else
		{
			System.out.print("Error:  The number of students must be greater than 0");
		}
	}
	
}
